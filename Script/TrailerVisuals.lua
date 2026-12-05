-- =============================================================================
-- TrailerVisuals.lua  -  Cow Breeds Pack for RLRM
-- The pack's cattle in a livestock trailer look as they do in a pen.
--
-- The game draws the animals in a livestock trailer from each visual's posed model
-- (filenamePosed in models/cow/animals.xml: the game's own posed Holstein, Angus,
-- Highland, calves ..., painted with the game's 2 x 2 texture) and gives it the
-- visual's FIRST texture tile (LivestockTrailer.onAnimalLoaded). It also asks for the
-- visual without the animal, so the pack's size routing never runs. The pack's tiles
-- are on 4 x 4 atlases of its own, so every pack animal showed a zoomed-in corner of
-- the game's texture on the stock body: no breed coat, size, bull / steer / beef
-- body, udder, horns, collar or ear tags.
--
-- So when the animal's visual is one of the pack's models, the trailer loads that
-- model instead - the one on the slot the pack routes the animal to (its size: the
-- routed visual keeps the base slot's coat list and node paths, the slot's own entry
-- names the model) - which stands in its rest pose (the posed and animated models
-- share the skeleton's root at the origin). It gives every shape the animal's own coat
-- tile, as a pen does, and dresses the model as RLRM dresses an animal in a pen: a
-- VisualAnimal on the loaded model. The bodies, parts, horns, collar, rump marks and
-- ear tags all come from the same hooks on VisualAnimal.load (CowVariants.lua,
-- HornSelector.lua, EarTags.lua). Any other visual (another mod's cattle, other
-- animal types) loads as before.
--
-- The game's posed models are static meshes standing in a natural pose; ours are the
-- rigged pen models, which with nothing driving the skeleton stand stiff in its rest
-- (bind) pose - head straight out, tail straight back. So, as the game's AnimatedObject
-- holds a clip at a time, each one gets the clips of its slot's own animation file
-- (models/cow/animals.xml: the size step's scaled copy) cloned onto its skeleton and is
-- held on the first frame of its standing idle. It stays hidden until then.
--
-- The trailer's spots (one set per animal type, calves and grown cattle alike) are laid
-- out for the game's own adult cattle. The pack's larger sizes, pedigree, bull and
-- muscled bodies are bigger and poked through the roof, front and sides. So each loaded
-- model is drawn just small enough to be no bigger than its family's stock adult model
-- (height, reach forward, width; both measured in the rest pose, so the head and tail
-- cancel out): CowTrailerFits (Script/TrailerFits.lua, measured per model file and body
-- by blender/measure_trailer_fit.py), for the body CowVariants shows. Console
-- cowTrailerFit sets how far over that they may be drawn (1.05 = 5 %; off = full size)
-- for the session.
--
-- The same as the Sheep Breeds pack's Script/TrailerVisuals.lua: with both installed,
-- each passes the other's animals on.
--
-- Wraps LivestockTrailer.updateAnimals and clearAnimals at source time. The vehicle
-- types take the functions when they are registered, after the mods are sourced, as
-- with RLRM's own LivestockTrailer overrides.
-- =============================================================================

local modDirectory = g_currentModDirectory

CowTrailerVisuals = {
    installed = false,
    allowance = 1,          -- how far over the stock adult a trailer animal may be drawn (false = full size)
    slots = setmetatable({}, { __mode = "k" }),     -- trailer slots holding a fitted pack model
}

local TAG = "[CowBreedsRLRM] Trailer:"
local POSE_CLIPS = { "idle1Source", "idleBabySource" }  -- the cattle animations' standing idle (adults / calves, babies)
local POSE_TIME = 0                                     -- ms into it: its first frame
local TILE_PARAM = "atlasInvSizeAndOffsetUV"
local warned = false

local function normalise(path)
    return string.lower((string.gsub(path, "\\", "/")))
end

local PACK_DIR = type(modDirectory) == "string" and normalise(modDirectory) or nil
-- The COW model config (animals.xml: configOverrides) and the models it names live here. RLRM resolves
-- a visual's filename against the mod's root instead (".../FS25_CowBreedsRLRM/holstein/cattleHolstein.i3d"):
-- the game itself reads the config for the pens, so only the Lua side has the wrong path.
local CONFIG_DIR = type(modDirectory) == "string" and modDirectory .. "models/cow/" or nil

local modelFiles = {}   -- model entry filename -> the pack model file it is, or false


local function report(err)
    if warned then return end
    warned = true
    print(string.format("%s %s", TAG, tostring(err)))
end


-- The pack model file for a model entry's filename, or nil when it isn't one of this pack's.
local function packFile(filename)
    if type(filename) ~= "string" or PACK_DIR == nil then return nil end

    local known = modelFiles[filename]
    if known ~= nil then return known or nil end

    local file = false
    if string.sub(normalise(filename), 1, #PACK_DIR) == PACK_DIR then
        local inConfigDir = CONFIG_DIR .. string.sub(filename, #PACK_DIR + 1)
        if fileExists(filename) then
            file = filename
        elseif fileExists(inConfigDir) then
            file = inConfigDir
        else
            report("no model file for " .. filename .. " - the trailer shows the game's posed animal")
        end
    end

    modelFiles[filename] = file
    return file or nil
end


-- The model entry of the slot a visual is on. CowVariants' routed visuals (the sizes) move only the slot
-- and keep the base slot's visualAnimal, so the slot's own entry in the type's list names the model.
local function slotEntry(visual, animalType)
    local entries = animalType ~= nil and animalType.animals or nil
    local entry = entries ~= nil and visual.visualAnimalIndex ~= nil and entries[visual.visualAnimalIndex] or nil
    return entry or visual.visualAnimal
end


-- The pack model file a visual shows (its slot's animated model), or nil when it isn't one of this pack's.
local function packModelFile(visual, animalType)
    if visual == nil or visual.visualAnimal == nil then return nil end
    local entry = slotEntry(visual, animalType)
    return packFile(entry ~= nil and entry.filename or nil)
end


-- The fit key of a model file: its path under models/cow/, lower case (as in CowTrailerFits).
local function fitKey(file)
    local path = normalise(file)
    if PACK_DIR ~= nil and string.sub(path, 1, #PACK_DIR) == PACK_DIR then path = string.sub(path, #PACK_DIR + 1) end
    return (string.gsub(path, "^models/cow/", ""))
end


-- How much smaller a model's body is drawn in a trailer to fit (1 = as it is): its body's, else - the body
-- isn't known (no dressing) - the file's smallest.
local function fitOf(file, body)
    local fits = type(file) == "string" and CowTrailerFits ~= nil and CowTrailerFits[fitKey(file)] or nil
    if fits == nil then return 1 end
    if body ~= nil then return fits[body] or 1 end
    return fits["*"] or 1
end


local function applyFit(slot)
    local node = slot.loadedMesh
    if node == nil or slot.cvFit == nil or not entityExists(node) then return end
    local allowance = CowTrailerVisuals.allowance
    local s = allowance and math.min(1, slot.cvFit * allowance) or 1
    setScale(node, s, s, s)
end


-- Each pack slot's animation file and skeleton path (models/cow/animals.xml), read once: slot -> { animation,
-- skeleton }. The slots are numbered in document order, as the game numbers them (AnimalSystem).
local slotPoses = nil

local function posesBySlot()
    if slotPoses ~= nil then return slotPoses end
    slotPoses = {}
    if CONFIG_DIR == nil then return slotPoses end

    local xmlFile = XMLFile.load("cowTrailerPoses", CONFIG_DIR .. "animals.xml")
    if xmlFile == nil then
        report("can't read models/cow/animals.xml - trailer cattle keep their rest pose")
        return slotPoses
    end
    for index, key in xmlFile:iterator("animalHusbandry.animals.animal") do
        local animation = xmlFile:getString(key .. ".assets#animation")
        local skeleton = xmlFile:getString(key .. ".assets#skeletonIndex")
        if animation ~= nil and skeleton ~= nil then
            slotPoses[index] = { animation = Utils.getFilename(animation, CONFIG_DIR), skeleton = (string.gsub(skeleton, ">", "|")) }
        end
    end
    xmlFile:delete()
    return slotPoses
end


-- The standing idle clip of a character set: by name, else the first clip named idle..., else nil.
local function idleClip(set)
    for _, name in ipairs(POSE_CLIPS) do
        local index = getAnimClipIndex(set, name)
        if index ~= nil and index >= 0 then return index end
    end
    for index = 0, getAnimNumOfClips(set) - 1 do
        local name = getAnimClipName(set, index)
        if type(name) == "string" and string.sub(string.lower(name), 1, 4) == "idle" then return index end
    end
    return nil
end


-- Give the model the animation file's clips (onto its skin root, else its skeleton: the game reads an animation
-- file's character set off the skin root) and hold it on the standing idle's first frame. True when posed.
local function poseModel(root, animationRoot, skeletonPath)
    local animationSkeleton = I3DUtil.indexToObject(animationRoot, skeletonPath)
    local skeleton = I3DUtil.indexToObject(root, skeletonPath)
    if animationSkeleton == nil or skeleton == nil
            or getNumOfChildren(animationSkeleton) == 0 or getNumOfChildren(skeleton) == 0 then
        return false
    end

    local target = getChildAt(skeleton, 0)
    if not cloneAnimCharacterSet(getChildAt(animationSkeleton, 0), target) then
        target = skeleton
        if not cloneAnimCharacterSet(animationSkeleton, skeleton) then return false end
    end
    local set = getAnimCharacterSet(target)
    if set == nil or set == 0 then return false end
    local clip = idleClip(set)
    if clip == nil then return false end

    assignAnimTrackClip(set, 0, clip)
    setAnimTrackLoopState(set, 0, false)
    enableAnimTrack(set, 0)
    setAnimTrackTime(set, 0, POSE_TIME, true)
    disableAnimTrack(set, 0)
    return true
end


-- The slot's animation file has loaded: pose the model if it is still the slot's, then show it.
function CowTrailerVisuals.onPoseLoaded(_, animationRoot, _, args)
    local slot, node = args.slot, args.node
    local current = node ~= nil and slot.loadedMesh == node and entityExists(node)
    if animationRoot ~= nil and animationRoot ~= 0 then
        if current then
            local ok, posed = pcall(poseModel, node, animationRoot, args.skeleton)
            if not ok then
                report(posed)
            elseif not posed then
                report("no standing idle for " .. tostring(slot.filename) .. " - it keeps its rest pose")
            end
        end
        delete(animationRoot)
    end
    if current then setVisibility(node, true) end
end


-- Ask for the slot's animation file (shared, and kept loaded while the slot holds the model) to pose the model
-- with; the model is hidden until it has.
local function requestPose(slot, node, slotIndex)
    local pose = posesBySlot()[slotIndex]
    if pose == nil then return end
    setVisibility(node, false)
    slot.cvPoseRequest = g_i3DManager:loadSharedI3DFileAsync(pose.animation, false, false,
        CowTrailerVisuals.onPoseLoaded, nil, { slot = slot, node = node, skeleton = pose.skeleton })
end


-- The visual the animal has in a pen (RLRM's AnimalClusterHusbandry asks the same way; CowVariants routes it).
local function visualOf(animal)
    local animalSystem = g_currentMission ~= nil and g_currentMission.animalSystem or nil
    if animalSystem == nil or animal == nil then return nil end

    return animalSystem:getVisualByAge(animal:getSubTypeIndex(), animal:getAge(), animal)
end


-- Dress the loaded model as a pen animal: an RLRM VisualAnimal on it (the hooks on its load do the rest)
-- and the animal type's ear tag colours. Returns the VisualAnimal, to delete with the model.
local function dress(root, animal, animalType, slotIndex)
    local rlrm = FS25_RealisticLivestockRM
    local VisualAnimal = rlrm ~= nil and rlrm.VisualAnimal or nil
    if VisualAnimal == nil or animal == nil then return nil end

    -- the fields VisualAnimal.new sets, with the loaded model for the pen's animal root
    local visual = setmetatable({
        animal = animal,
        nodes = { root = root },
        texts = { earTagLeft = {}, earTagRight = {} },
        leftTextColour = { 0, 0, 0 },
        rightTextColour = { 0, 0, 0 },
        cvTrailer = true,
    }, { __index = VisualAnimal })

    -- CowVariants places the bull parts for the size of the slot the animal is on (a pen sets it): this
    -- model's, for the load, then the animal's own again
    local penSlot = animal.visualAnimalIndex
    animal.visualAnimalIndex = slotIndex
    local ok, err = pcall(visual.load, visual)
    animal.visualAnimalIndex = penSlot
    if not ok then error(err, 0) end

    local animalSystem = g_currentMission.animalSystem
    local colours = animalType ~= nil and animalType.colours or nil
    if colours == nil or colours.earTagLeft == nil or colours.earTagLeft_text == nil
        or colours.earTagRight == nil or colours.earTagRight_text == nil then
        colours = animalSystem.baseColours
    end
    if colours ~= nil then
        visual:setEarTagColours(colours.earTagLeft, colours.earTagLeft_text, colours.earTagRight, colours.earTagRight_text)
    end

    return visual
end


-- A pack model has loaded into a trailer slot (as LivestockTrailer.onAnimalLoaded, plus the dressing).
function CowTrailerVisuals.onAnimalLoaded(_, node, _, args)
    if node == nil or node == 0 then return end

    local slot = args.slot
    link(slot.linkNode, node)
    slot.loadedMesh = node
    slot.meshLoadingInProgress = false

    -- the animal's own tile on every shape, as the pen does (RLRM: the variation the animal was given)
    local variations = args.visual.visualAnimal.variations or {}
    local variation = variations[args.animal.variation or 1] or variations[1]
    if variation ~= nil then
        I3DUtil.setShaderParameterRec(node, TILE_PARAM, 1 / variation.numTilesU, 1 / variation.numTilesV,
            variation.tileUIndex / variation.numTilesU, variation.tileVIndex / variation.numTilesV)
    end
    I3DUtil.setShaderParameterRec(node, "dirt", 0, nil, nil, nil)

    local ok, result = pcall(dress, node, args.animal, args.animalType, args.visual.visualAnimalIndex)
    if ok then
        slot.cvVisual = result
    else
        report(result)
    end

    -- small enough for the spot, for the body it shows
    slot.cvFit = fitOf(args.file, ok and result ~= nil and result.cvBody or nil)
    CowTrailerVisuals.slots[slot] = true
    applyFit(slot)

    -- standing in its idle's first frame, hidden until then
    local okPose, poseError = pcall(requestPose, slot, node, args.visual.visualAnimalIndex)
    if not okPose then
        report(poseError)
        setVisibility(node, true)
    end
end


-- LivestockTrailer.updateAnimals, with the pack's models (dressed) in place of the posed ones.
function CowTrailerVisuals.updateAnimals(vehicle, superFunc)
    local spec = vehicle.spec_livestockTrailer
    local animalType = vehicle:getCurrentAnimalType()
    local clusters = spec ~= nil and spec.clusterSystem ~= nil and spec.clusterSystem:getClusters() or nil
    if animalType == nil or clusters == nil or animalType.typeIndex ~= AnimalType.COW then return superFunc(vehicle) end

    local visuals, anyPack = {}, false
    for i, animal in ipairs(clusters) do
        visuals[i] = visualOf(animal)
        if packModelFile(visuals[i], animalType) ~= nil then anyPack = true end
    end
    if not anyPack then return superFunc(vehicle) end

    vehicle:clearAnimals()

    local places = spec.animalTypeIndexToPlaces[animalType.typeIndex]
    if places == nil then return end
    places.usedSlots = 0

    local slotIndex = 1
    for i, animal in ipairs(clusters) do
        local visual = visuals[i]
        for _ = 1, animal:getNumAnimals() do
            local slot = places.slots[slotIndex]
            if slot == nil or visual == nil or visual.visualAnimal == nil then break end

            slot.meshLoadingInProgress = true
            local modelFile = packModelFile(visual, animalType)
            if modelFile ~= nil then
                slot.filename = modelFile
                slot.sharedLoadRequestId = g_i3DManager:loadSharedI3DFileAsync(slot.filename, false, false,
                    CowTrailerVisuals.onAnimalLoaded, vehicle,
                    { slot = slot, visual = visual, animal = animal, animalType = animalType, file = modelFile })
            else
                slot.filename = visual.visualAnimal.filenamePosed
                slot.sharedLoadRequestId = g_i3DManager:loadSharedI3DFileAsync(slot.filename, false, false,
                    vehicle.onAnimalLoaded, vehicle, { slot = slot, visual = visual })
            end

            slotIndex = slotIndex + 1
            places.usedSlots = places.usedSlots + 1
        end
    end
end


-- LivestockTrailer.clearAnimals: delete the dressing (ear tag texts, add-ons) before the models go.
function CowTrailerVisuals.clearAnimals(vehicle, superFunc)
    local spec = vehicle.spec_livestockTrailer
    if spec ~= nil and spec.animalTypeIndexToPlaces ~= nil then
        for _, places in pairs(spec.animalTypeIndexToPlaces) do
            for _, slot in ipairs(places.slots) do
                if slot.cvVisual ~= nil then
                    local ok, err = pcall(slot.cvVisual.delete, slot.cvVisual)
                    if not ok then report(err) end
                    slot.cvVisual = nil
                end
                slot.cvFit = nil
                CowTrailerVisuals.slots[slot] = nil
                if slot.cvPoseRequest ~= nil then
                    g_i3DManager:releaseSharedI3DFile(slot.cvPoseRequest)
                    slot.cvPoseRequest = nil
                end
            end
        end
    end

    return superFunc(vehicle)
end


-- Console cowTrailerFit [allowance | off]: how far over the stock adult trailer cattle may be drawn, for the
-- session (1 = no bigger, 1.05 = up to 5 % over, off = full size); redraws the loaded ones. No value: the state.
function CowTrailerVisuals:consoleCommandFit(value)
    if value ~= nil and value ~= "" then
        local text = string.lower(tostring(value))
        local number = tonumber(text)
        if text == "off" then
            self.allowance = false
        elseif number ~= nil and number >= 0.5 and number <= 2 then
            self.allowance = number
        else
            return "Usage: cowTrailerFit [0.5-2 | off] - 1 = no bigger than the stock adult, 1.05 = up to 5 % over it, off = full size"
        end
        for slot in pairs(self.slots) do applyFit(slot) end
    end

    local loaded, smaller = 0, 0
    for slot in pairs(self.slots) do
        if slot.loadedMesh ~= nil and slot.cvFit ~= nil then
            loaded = loaded + 1
            if self.allowance and slot.cvFit * self.allowance < 0.9995 then smaller = smaller + 1 end
        end
    end
    return string.format("Cattle trailer fit: %s - %d of %d pack animals in trailers drawn smaller",
        self.allowance and string.format("allowance %.2f", self.allowance) or "off (full size)", smaller, loaded)
end


function CowTrailerVisuals.install()
    if CowTrailerVisuals.installed then return end

    if LivestockTrailer == nil or LivestockTrailer.updateAnimals == nil or LivestockTrailer.clearAnimals == nil then
        print(TAG .. " LivestockTrailer not found - trailers keep the game's posed animals")
        return
    end

    LivestockTrailer.updateAnimals = Utils.overwrittenFunction(LivestockTrailer.updateAnimals, CowTrailerVisuals.updateAnimals)
    LivestockTrailer.clearAnimals = Utils.overwrittenFunction(LivestockTrailer.clearAnimals, CowTrailerVisuals.clearAnimals)

    CowTrailerVisuals.installed = true
end


CowTrailerVisuals.install()
