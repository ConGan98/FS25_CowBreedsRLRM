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
}

local TAG = "[CowBreedsRLRM] Trailer:"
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
                    { slot = slot, visual = visual, animal = animal, animalType = animalType })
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
            end
        end
    end

    return superFunc(vehicle)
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
