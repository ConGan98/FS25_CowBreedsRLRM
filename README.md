# FS25_CowBreedsRLRM

> [!NOTE]
> The [Ritter version of FS25 Realistic Livestock](https://github.com/rittermod/FS25_RealisticLivestockRM) is required for this mod to work.

<img src="images/icon1.png">

A companion pack for **FS25 Realistic Livestock (RM)** that adds **13 new cow breeds** with their own textures, plus custom bull and calf models, per‑breed horns, and visual accessories for the base breeds. Breed economics (weight, feed, and outputs) are calibrated against RLRM's base breeds so each breed behaves the way you'd expect.

> [!WARNING]
> **Back up your save before installing.** Existing animals are migrated automatically on load, but migration **cannot guarantee every possible save state** — if an animal's breed can't be resolved, RLRM may drop it. Always test on a **copy** of your save first.
>
> **Map compatibility.** This pack replaces the game's cow husbandry configuration, so it will **not** work alongside maps that add their **own** extra cow breeds. It is **not compatible with Le Mechet** (its Charolaise / Simmental / Montbeliarde / Vosgienne breeds will not load), and the same likely applies to other breed‑adding maps. It **is** compatible with **Witcombe Park**.

## Requires
- **[FS25_RealisticLivestockRM](https://github.com/rittermod/FS25_RealisticLivestockRM)** — required, v1.5.0.0 or later. Tested against v1.5.0.0-dev.3, the 1.5 pre-release. On v1.4.3 the pack still loads, but its cattle grow heavier than intended and sell on the per‑kg ladder alone (see *Prices on RLRM 1.4.3*).
- **Beans and Alpacas DLC** — only for the Brahman; everything else works without it.

## The breeds

**Dairy (6)** — Red Holstein · Ayrshire · Jersey · Guernsey · Kerry · Shorthorn Milkers
**Beef (7)** — Red Angus · Charolais · Shorthorn · Irish Moiled · British Blue · Belted Galloway · Simmental

> Hereford is **not** a separate pack breed — it's folded into RLRM's own Hereford, which this pack re‑skins with custom models and textures (see *Compatibility*).

<p align="center">
  <img src="images/breeds.png" alt="The 13 pack breeds and the pack's Hereford: their grown cows as the store shows them" width="720"/>
</p>

## Features

- **Cow bodies and udders** — every adult dairy and beef cow has young (12–24 months), adult and old (6 years and over) bodies (Highland, buffalo and Brahman cows keep their own). Her belly shows from 40 % of the way through a pregnancy and is full from 75 %, and her udder follows her state: a heifer's, filling up late in her first pregnancy, full while she's in milk, small when she's dry, and bagging up again just before calving.
- **Bull and steer bodies** — dairy and beef bulls have young (12–24 months), adult and old (5 years and over) bodies with the scrotum and sheath on bare skin, and steers a smaller pouch; Highland bulls have their own bull body. Males are no longer just the cow model.
- **Custom calf models**, including male calf variants, for dairy, beef and Highland.
- **Dairy breed sizes** — dairy cows and bulls are sized by breed: Holstein, Red Holstein and Brown Swiss at full size, Shorthorn Milkers, Ayrshire and Guernsey about 9% smaller, Jersey and Kerry about 18% smaller. Young stock (12–24 months) is a step smaller again, and pedigree bulls a size up. Each size moves with its own scaled animation.
- **Beef sizes and builds** — adult beef cattle are sized by the breed's height (Belted Galloway and Irish Moiled compact, Charolais, Limousin and Simmental tall) and built native, continental or double‑muscled (British Blue), with a lean / normal / heavy body that follows each animal's weight. Young stock is a step smaller and pedigree bulls a size up.
- **Growing beef calves** — beef calves from 6 to 12 months come in four sizes, set by age (6–9 / 9–12 months) and the breed's height (compact, standard, tall), so they grow steadily into the young adults. Heifer, bull and steer calves each have their own body, with the breed's build and a lean / normal / heavy body that follows their weight. Bull calves show the scrotum and steers a smaller pouch, on bare skin. Baby beef calves are a size bigger from 3 months. Each size moves with its own scaled animation.
- **Growing dairy calves** — dairy calves grow the same way, on the same calf models with their own dairy coats: sized by age and the breed's dairy size (Jersey and Kerry the smallest, Holstein, Red Holstein and Brown Swiss the biggest), with heifer, bull and steer bodies that follow their weight. Dairy babies are a size bigger from 3 months too.
- **Baby calves** — newborns wobble on the unsteady baby walk for their first two months, then walk and run like calves from 2 months (the calf animations fitted to the baby). Bull babies show a small scrotum and steers a pouch, on bare skin, with a sheath — beef and dairy, at both baby sizes.
- **Per‑breed horns** — a runtime system picks the right horns per animal:
  - **Highland** — always horned.
  - **Swiss Brown, Kerry** — mostly horned.
  - **Hereford, Limousin, Charolais, Shorthorn, British Blue, Simmental** — occasionally horned (bulls more often than cows).
  - All other breeds — polled.
  - Each animal's horned/polled state is fixed for its life (seeded from its ID), so a herd shows a natural mix.
- **Pedigree bulls** — an entire bull of 24 months or older with Extremely Good overall genetics may be a pedigree bull, and only about 1 in 10 of those has the type for it, fixed per bull by his ID. They're bred, not bought: the dealer next to never has one (about 1 in 40,000 premium‑dealer bulls), and even a herd bred up to the top genetics, which takes years of breeding to your best bulls, turns out only about 1 in 13 of its bulls as pedigree. Pedigree bulls get the bigger pedigree model, a "Pedigree: Yes" line in the look‑at box, the RL menu and the Animals page, and a breeding‑stock price (see *Prices*).
- **Visual accessories on the base breeds** — monitors, ear tags, sprayed markers and nose rings are wired onto Holstein, Swiss Brown, Limousin, Angus, Hereford and Highland, as on the pack breeds.
- **Monitor collar** — a GEA‑style activity collar with the animal's last four ID digits on its tags, fitted to every adult body. Pedigree bulls and heavy adult bulls go without (the monitor still works). Monitors applied with "apply to all" show straight away.
- **Ear tags** — an Irish or UK style official number tag in the left ear and a name tag in the right. Switch with the console command `cowEarTags IE` or `cowEarTags UK`; the choice is saved.
- **Spray marks and bum IDs** fitted to each body's back and rump.
- **Long coat on Belted Galloway and Irish Moiled** — a long, shaggy coat of hair on every body, from newborn calves to pedigree bulls. Adults wear a lighter version from 10 m away.
- **Shop icons** — each pack breed has its own icons for the cow, the bull, the calf and the newborn (Highland: the bull), rendered from the pack's own models with their coats and horns.
- **Custom Highland** textures and models (adult, kid, baby, plus bull variants).
- **Water Buffalo** models bundled and remapped through the pack atlases. Buffalo bulls and bull calves have male bodies (bare‑skin groin, scrotum and sheath).
- **Brahman** (Beans and Alpacas DLC) — fitted into the pack's model slots, with male bodies for bulls and bull calves.
- **Coats kept on update** — animals from an older version of the pack, or from plain RLRM, keep their coat.
- **Cattle in trailers** — animals in a livestock trailer look as they do in the pen: their own coat, size, body, horns, collar and ear tags, standing in an idle pose and drawn no bigger than the stock adult so they fit the trailer. The game drew every pack animal in a trailer as its stock posed model, with a zoomed‑in corner of the stock texture.
- **Lighter on performance** — the small accessories stop being drawn sooner (the printing on the tags from 20 m, collar tags and bum ID tiles from 30 m, ear tag pieces and the collar's buckle and sensor from 50 m), and none of those small parts casts a shadow any more (the collar strap still does).
- **Multiplayer and dedicated servers** — every player sees each animal the same: its body, size, coat, horns, hair and ear tags, and a lean / normal / heavy body changes on every screen at once.

## Breed value calibration

Every pack breed is anchored to RLRM's **base breeds** by size and type. Values below are the **peak (adult) per‑day** figures. Milk is set per breed's real dairy ability — dual‑purpose beef breeds keep a useful yield, pure‑beef breeds stay low.

**Base reference:** straw is a type constant (dairy `95`, beef/Highland `130`); dairy milk ref Holstein `330`, beef milk ref Angus `160`. Target weight is the breed's mature weight and max weight 1.5× that, as RLRM 1.5 sets its own breeds (Red Angus and Red Holstein keep Angus's and Holstein's).

### Dairy cows
| Breed | Target wt | Max wt | Food | Straw | Water | Manure | Liq. manure | Milk |
|---|--:|--:|--:|--:|--:|--:|--:|--:|
| Red Holstein | 700 | 1200 | 335 | 95 | 125 | 200 | 250 | 335 |
| Ayrshire | 550 | 825 | 320 | 95 | 120 | 195 | 245 | 305 |
| Jersey | 430 | 650 | 290 | 95 | 110 | 180 | 220 | 270 |
| Guernsey | 480 | 725 | 300 | 95 | 115 | 185 | 230 | 290 |
| Kerry | 400 | 600 | 285 | 95 | 110 | 175 | 220 | 250 |
| Shorthorn Milkers | 625 | 950 | 335 | 95 | 125 | 200 | 250 | 320 |

### Beef cows
| Breed | Target wt | Max wt | Food | Straw | Water | Manure | Liq. manure | Milk |
|---|--:|--:|--:|--:|--:|--:|--:|--:|
| Red Angus | 625 | 1200 | 440 | 130 | 180 | 300 | 250 | 160 *(low)* |
| Charolais | 850 | 1275 | 510 | 130 | 195 | 315 | 255 | 180 *(low)* |
| Shorthorn | 700 | 1050 | 455 | 130 | 175 | 290 | 240 | 235 *(good)* |
| Irish Moiled | 575 | 875 | 400 | 130 | 160 | 255 | 215 | 225 *(good)* |
| British Blue | 800 | 1200 | 495 | 130 | 190 | 310 | 255 | 150 *(low)* |
| Belted Galloway | 525 | 800 | 395 | 130 | 150 | 245 | 205 | 170 *(low)* |
| Simmental | 800 | 1200 | 490 | 130 | 190 | 300 | 250 | 255 *(good)* |

### Dairy bulls
| Breed | Target wt | Max wt | Food | Straw | Water | Manure | Liq. manure |
|---|--:|--:|--:|--:|--:|--:|--:|
| Red Holstein | 1100 | 1650 | 420 | 95 | 130 | 200 | 230 |
| Ayrshire | 850 | 1275 | 375 | 95 | 125 | 185 | 220 |
| Jersey | 700 | 1050 | 315 | 95 | 115 | 165 | 205 |
| Guernsey | 750 | 1125 | 340 | 95 | 120 | 175 | 215 |
| Kerry | 600 | 900 | 305 | 95 | 110 | 160 | 200 |
| Shorthorn Milkers | 950 | 1425 | 385 | 95 | 125 | 190 | 225 |

### Beef bulls
| Breed | Target wt | Max wt | Food | Straw | Water | Manure | Liq. manure |
|---|--:|--:|--:|--:|--:|--:|--:|
| Red Angus | 925 | 1400 | 450 | 130 | 180 | 275 | 225 |
| Charolais | 1250 | 1875 | 535 | 130 | 200 | 310 | 245 |
| Shorthorn | 1000 | 1500 | 465 | 130 | 175 | 280 | 230 |
| Irish Moiled | 850 | 1275 | 420 | 130 | 165 | 250 | 210 |
| British Blue | 1150 | 1725 | 515 | 130 | 190 | 300 | 240 |
| Belted Galloway | 800 | 1200 | 410 | 130 | 155 | 245 | 205 |
| Simmental | 1200 | 1800 | 510 | 130 | 190 | 300 | 240 |

### Prices on RLRM 1.4.3
Every cattle breed, base breeds included, sells on a **per‑kg ladder** by market class (water buffalo is left as RLRM has it). Each sell curve is worked back through RLRM's price formula, so a standard animal (average genetics, healthy, grown on RLRM's well‑fed curve) sells at its liveweight × its class's price per kg × an age factor. RLRM's own modifiers stay on top: weight, meat‑quality genetics, steer +15 %, pregnant, lactating, health and disease. The animal dealer charges this sale value plus its markup; the `<buyPrice>` curves aren't used for cattle.

| Class | Breeds | €/kg finished |
|---|---|--:|
| Double‑muscled | British Blue | 4.40 |
| Continental | Charolais, Limousin | 4.10 |
| Simmental | Simmental | 3.90 |
| Premium native | Angus, Red Angus, Hereford | 3.80 |
| Native | Shorthorn, Highland, Belted Galloway, Irish Moiled | 3.60 |
| Dairy | Holstein, Red Holstein, Ayrshire, Swiss Brown, Shorthorn Milkers | 3.20 |
| Light dairy | Jersey, Guernsey, Kerry | 2.70 |

- **By age:** calves and weanlings fetch the most per kg (continental / British Blue weanlings a little more, and weanling heifers a little under weanling bulls), 20–28 months is the finishing window the ladder is set on, over‑30‑month cattle are discounted and old culls fetch the least (about 85 % of the finished price per kg for beef cows, 75 % for beef bulls and steers).
- **Dairy cows** have no premium of their own from 18 months: RLRM's +25 % in calf and +15 % in milk carry their value, so an in‑calf Holstein heifer sells for about 2,040 and a cow in milk for about 2,160. Culls fetch about 92 % of the finished price per kg (2.94 €/kg from 72 months). Dairy bull calves are cheap, and Jersey / Guernsey / Kerry bull calves are nearly worthless (a few tens until they're weaned).
- **Entire bulls** are priced like steers less RLRM's +15 % steer bonus.
- **Heavy beef animals and pedigree bulls** get no premium of their own on RLRM 1.4.3. The pack doesn't change RLRM's pricing with a script any more: it prices through RLRM 1.5's own value data and its interface for animal packs, which 1.4.3 doesn't have. Use RLRM 1.5 for the breeds' full values (below).
- The ladder and age factors are checked against Irish 2026 mart and factory prices (per kg liveweight): calves, weanlings, stores, finished cattle, dairy heifers, culls and pedigree bulls.
- Transport cost is unchanged (cow 200 / bull 500).

### Prices on RLRM 1.5
RLRM 1.5 prices every animal itself — the higher of its meat value and its breeding value, each worked from a value anchor per breed — and grows every animal along a weight‑for‑age curve. The pack sets both for every cattle breed, base breeds included, so the same per‑kg ladder holds (water buffalo and Brahman are left as RLRM has them):

- **Growth:** each pack breed grows on a curve of its type, set from real breed weights — continental (Charolais, British Blue, Simmental), native (Shorthorn, Irish Moiled), hardy (Belted Galloway), dairy (Ayrshire, Shorthorn Milkers) and light dairy (Jersey, Guernsey, Kerry); Red Angus and Red Holstein grow as RLRM's Angus and Holstein. Cattle are fully grown at 4½–5 years.
- **Meat value:** the ladder's €/kg × the breed's finish weight at its finish age (bulls / heifers: continental and native 22 / 20 months, Angus, Hereford and Red Angus 20 / 18, Belted Galloway and Highland 24, dairy 24 / 22). Every kg past that pays at the ladder price while the animal is in its prime. Younger stock fetches more per kg: beef weanling bulls above weanling heifers, continental calves the most, Jersey / Guernsey / Kerry bull calves nearly nothing.
- **Breeding value:** an average in‑calf cow at 4 years is worth 1.43× a finished heifer of her breed (beef), 1.6× (dairy) or 2× (light dairy); good milk genetics add to it. A cow that has calved sells for meat at 85 % of her breed's finished price per kg (beef, RLRM's own), 88 % (dairy) or 80 % (light dairy).
- **Pedigree bulls:** RLRM already pays for a bull's genetics. On top of that his papers add ×1.15 (Extremely Good, the least a pedigree bull has) to ×1.3 (the best genetics) to his breeding value, full until 7 years old and gone by 11. So he fetches it when he sells as a breeder, above all at about 2 years old; a bull that's worth more as beef sells as beef.
- **Other bulls** sell as beef. RLRM 1.5 would price any entire bull with better than average genetics as breeding stock, even a newborn calf, so the pack holds the breeding value of a bull that isn't a pedigree bull at his meat value (`commercialBullsAtMeat = false` in `CONFIG.prices` turns that off).
- **Heavy animals:** RLRM pays for every kg, so there is no heavy premium on top. The lean and heavy bodies follow RLRM 1.5's curve for the breed: 8 % under or over what an average animal of that age weighs.
- **Highland** keeps RLRM 1.5's own weights, growth and feed.
- **No script in RLRM's pricing:** every breed's value is RLRM's own value data in `animals.xml`. The only things the pack adds are the pedigree premium and beef prices for the other bulls, and both go through `RealisticLivestockAPI.adjustAnimalValues`, the interface RLRM provides for animal packs, so every sale, the dealer, payouts and RLRM's value displays all show them. Both are set in `Script/CowVariants.lua` (`CONFIG.prices`).

Home‑bred, average genetics, healthy (sale value; the dealer adds its markup):

| Breed | 24‑month steer | 24‑month heifer | In‑calf heifer | Cow in milk (3 yr) | Cull cow (7 yr) | Pedigree bull, 2 yr (Extremely Good / best) |
|---|--:|--:|--:|--:|--:|--:|
| British Blue | 3,461 | 2,314 | 2,391 | 2,859 | 2,993 | 8,922 / 11,401 |
| Charolais | 3,502 | 2,289 | 2,365 | 2,827 | 2,962 | 9,027 / 11,535 |
| Limousin | 3,519 | 2,051 | 2,103 | 2,514 | 2,527 | 9,220 / 11,782 |
| Simmental | 3,196 | 2,048 | 2,115 | 2,529 | 2,652 | 8,237 / 10,526 |
| Angus / Red Angus | 2,712 | 1,646 | 1,703 | 2,036 | 2,018 | 6,733 / 8,604 |
| Hereford | 2,891 | 1,894 | 1,890 | 2,260 | 2,180 | 7,228 / 9,236 |
| Shorthorn | 2,584 | 1,760 | 1,817 | 2,172 | 2,142 | 6,645 / 8,491 |
| Irish Moiled | 2,198 | 1,448 | 1,496 | 1,789 | 1,759 | 5,654 / 7,224 |
| Belted Galloway | 1,905 | 1,333 | 1,518 | 1,815 | 1,607 | 5,116 / 6,538 |
| Highland | 1,802 | 1,111 | 1,265 | 1,513 | 1,454 | 4,840 / 6,184 |
| Holstein / Red Holstein | 2,551 | 1,946 | 2,289 | 2,538 | 1,971 | 3,426 / 4,378 |
| Swiss Brown | 2,578 | 1,962 | 2,308 | 2,558 | 1,944 | 3,462 / 4,424 |
| Shorthorn Milkers | 2,080 | 1,740 | 2,047 | 2,270 | 1,760 | 2,793 / 3,569 |
| Ayrshire | 1,862 | 1,533 | 1,804 | 2,000 | 1,549 | 2,501 / 3,195 |
| Guernsey | 1,409 | 1,286 | 1,513 | 1,773 | 1,037 | 1,892 / 2,418 |
| Jersey | 1,313 | 1,150 | 1,353 | 1,585 | 929 | 1,763 / 2,253 |
| Kerry | 1,128 | 1,070 | 1,259 | 1,475 | 864 | 1,515 / 1,936 |

RLRM 1.4.3 reads none of the value data or growth curves and has no interface for the pedigree premium, so there the breeds sell on the per‑kg ladder alone (above).

## Installation
1. Place `FS25_CowBreedsRLRM.zip` in your `mods/` folder.
2. Make sure `FS25_RealisticLivestockRM` is enabled.
3. If adding to an existing save, refresh the animal dealer in settings so the new breeds appear straight away — otherwise wait a few in‑game days.

## Compatibility
- **Existing saves.** Existing animals keep their breed and new breeds become purchasable once you refresh the dealer — but **back up first** (see the warning above): migration covers the known name histories, not every possible edge case.
- **Maps.** Works with **Witcombe Park**. **Not** compatible with **Le Mechet** or other maps that add their own extra cow breeds, because this pack overrides the cow husbandry configuration and only one such override can win.
- **Automatic migration.** Old subtype names are upgraded on load by `Script/Migration.lua`:
  - Pre‑release names (unsuffixed or lowercase `_pack`) → the current `_PACK` names.
  - `HEREFORD_PACK` animals → RLRM's base **Hereford** (the pack Hereford was consolidated into it; migrated animals keep the custom models but use RLRM's Hereford economics).
  - Leftover subtypes from earlier bridge builds (`_vanilla` / `_mechet`) → their base or `_PACK` equivalent.
  - No manual action needed — load, then save once to bake the new names in.
- **Coat migration.** RLRM saves only each animal's place in its model's coat list, and those lists have changed between pack versions. `Script/CoatMigration.lua` sees which version (or plain RLRM) the save was last made with and moves each animal to the same coat in today's list, so nobody changes colour on update. Saves from plain RLRM need no change.
- **New models need no migration.** Which model a breed uses is resolved from breed + age at load, so existing animals adopt the new bull/calf models instantly.
- **Multiplayer and dedicated servers supported** (install the mod zipped; the server and every player need the same version).

## Console commands
- `cowEarTags IE` / `cowEarTags UK` — the ear tag style (saved).
- `cowVariants` — re‑check every adult's body and parts and report the counts.
- `cowVariantsWeights` — list every beef animal's weight against its breed's, and the body it shows.
- `cowVariantsYoung` — list every animal under 12 months: the model slot it shows and the one it belongs on.
- `cowTrailerFit [0.5–2 | off]` — how big cattle in trailers may be drawn, for the session: 1 (the default) is no bigger than the stock adult, 1.05 up to 5 % over it, `off` full size. With no value it reports how many are drawn smaller.

## Changelog

### 1.4.0.0
**RLRM 1.5**
- Made for RLRM 1.5's new pricing: every cattle breed, base breeds included, now has RLRM 1.5's value data and a weight‑for‑age growth curve set from real breed weights, so the per‑kg price ladder holds (see *Prices on RLRM 1.5*). Water buffalo and Brahman are left as RLRM has them, and Highland keeps RLRM 1.5's own weights, growth and feed.
- Each breed's target weight is now its mature weight, with max weight 1.5× that, as RLRM 1.5 sets its own breeds (see *Breed value calibration*).
- The pack no longer changes RLRM's prices with a script. Its only additions are the pedigree premium and beef prices for the other bulls (below), which go through `RealisticLivestockAPI.adjustAnimalValues`, the interface RLRM provides for animal packs, so every sale, the dealer, payouts and RLRM's value displays all show them.
- The lean and heavy bodies follow RLRM 1.5's growth curve for the breed: 8 % under or over what an average animal of that age weighs. There's no heavy premium any more: RLRM 1.5 pays for every kg.
- Tested against RLRM 1.5.0.0-dev.3, the 1.5 pre-release. On RLRM 1.4.3 the pack still loads, but its cattle grow heavier than intended and sell on the per‑kg ladder alone, with no pedigree premium.

**Fixed**
- Multiplayer and dedicated servers: every player other than the host saw each animal as a Brown Swiss underneath, because RLRM doesn't send an animal's breed to the other players. Beef bulls showed the stock cow body, breeds lost their sizes, beef calves wore dairy coats, horns followed the Brown Swiss on every breed, Belted Galloway and Irish Moiled lost their long coat, and ear tags sat as on dairy cattle. The pack now reads the breed from the animal's own subtype, so every player sees the same body, size, coat, horns, hair and ear tags as the host.
- In multiplayer, a lean / normal / heavy body now changes on every player's screen when it changes on the server. Weight is worked out on the server only, and the other players got it only when the whole pen was sent again; the server now sends the pen again when an animal's body would change.

**Changed**
- Bulls that aren't pedigree bulls now sell as beef. RLRM 1.5 prices every entire bull with better than average genetics as breeding stock, even a newborn calf, so good‑genetics bull calves and young bulls at the dealer cost up to twice their beef value: a 2‑month British Blue bull calf with Very Good genetics was 2,875 and is now 1,100.
- Pedigree bulls are much rarer. An entire bull of 24 months or older now needs Extremely Good overall genetics (was Very Good), and only about 1 in 10 of those has the type for it (was about 1 in 4). The dealer next to never has one, and even a herd bred up to the top genetics turns out only about 1 in 13 of its bulls as pedigree.
- A pedigree bull's papers add ×1.15 (Extremely Good) to ×1.3 (the best genetics) to his breeding value, on top of what RLRM pays for his genetics, in full until 7 years old and gone by 11 (was up to ×2 on his sale price).
- In existing saves, pedigree bulls that don't meet the new rules become normal bulls again: the normal bull model and price.

### 1.3.0.0
**Added**
- Belted Galloway and Irish Moiled have a long, shaggy coat, on every body from newborn calves to pedigree bulls. Adults wear a lighter version from 10 m away.
- New shop icons for every pack breed, rendered from the pack's own models with their coats and horns. Bulls now have their own icon instead of the cow's, Highland bulls included.

**Fixed**
- Cattle in livestock trailers stood in a T‑pose, and the bigger bodies (pedigree, heavy and tall beef) poked through the trailer's walls and roof. They now stand in an idle pose and are drawn no bigger than the stock adult; the console command `cowTrailerFit` changes that for the session.

**Changed**
- The pack's cattle breeds now calve after 9 months instead of 10, as RLRM 1.4.3.0's own cattle do. Pregnancies already under way keep their due date.
- Tested against RLRM 1.4.3.0.

**Prices**
- Well‑fed calves of average genetics were priced as heavy for most of every month (up to ×2.3 in their first month), and beef calves of 6–12 months could show the heavy body. RLRM counts age in whole months but grows animals every hour, so a calf's normal weight now runs to what it weighs by the end of its month.
- The heavy premium stops growing at 30 % over the breed's weight (×1.34). The best metabolism genes grow a calf more than twice as fast, and RLRM already pays for them, so a top‑genetics herd's calves were selling for about twice what they should.
- In existing saves calves are worth less after this update (heavy adults with the best genes up to about 9 % less too), and some beef calves of 6–12 months change from the heavy body to the normal one.

### 1.2.1.0
**Fixed**
- Cattle in livestock trailers now look as they do in the pen: their own coat, size, body, horns, collar and ear tags. Before, every pack animal showed the stock posed model with a zoomed‑in corner of the stock texture.

**Prices** (checked against Irish 2026 mart and factory prices)
- Dairy cows no longer get a premium of their own from 18 months on top of RLRM's in‑calf and in‑milk bonuses: an in‑calf Holstein heifer now sells for about 2,040 and a cow in milk for about 2,160.
- Cull cows fetch more: about 85 % of the finished price per kg for beef cows and 92 % for dairy cows.
- Weanling heifers sell a little under weanling bulls per kg, as at the marts.
- Jersey, Guernsey and Kerry bull calves are nearly worthless until they're weaned.
- Pedigree bulls with the best genetics are now worth ×2, not ×3.
- Heavy beef steers need 8 % over their breed's weight, the same as bulls (was 4 %).
- The heavy premium and the heavy body now go by the weight an animal settles at. Dealer stock that's only heavy for now (it loses the extra within a few days in the pen) is priced and shown as normal.

### 1.2.0.0
**New**
- Cow bodies by age with pregnancy bellies and udders that follow the cow's state; bull and steer bodies by age.
- Dairy breed sizes, beef sizes and builds, and lean / normal / heavy bodies that follow each animal's weight.
- Growing beef and dairy calves (6–12 months, by age and breed size); baby calves walk from 2 months and are a size bigger from 3 months.
- Pedigree bulls: Very Good genetics plus the type for it (about 1 in 4), a bigger model, a "Pedigree: Yes" line in the info boxes and a breeding‑stock price.
- Per‑kg sale prices by age and market class, with heavy beef and pedigree premiums.
- GEA‑style monitor collar with the animal's ID on its tags, fitted to every adult body; none on pedigree or heavy adult bulls.
- Irish / UK ear tags (`cowEarTags IE` / `UK`), and spray marks and bum IDs fitted to each body.
- Male bodies for water buffalo and Brahman bulls and bull calves; Brahman support for owners of the Beans and Alpacas DLC.
- Coat migration for saves from older versions; support for RLRM 1.4.2.0.
- Lighter accessories: shorter draw distances and no shadows on the small parts.

**Fixed**
- Monitors applied with "apply to all" now show straight away, not after a reload.
- Other species (RLRM's pigs, sheep, horses, chickens) are no longer sent to cattle models.
- The ear tag style is saved, and a style change updates both ears.
- A castration by the animal worker now updates the animal's look at once.
- No errors from the Brahman lines for players without the DLC.

**Tidied**
- About 10 MB of old models and textures removed; an unused model slot no longer loads a model of its own.
- Breed names and descriptions in French, Dutch, Polish, Portuguese and Ukrainian now come from RLRM's own translations.
- Quieter load messages in the log.

## License
Released under the GPL‑3 license. See the [LICENSE](LICENSE) file for details.

## Credit
- [rittermod](https://github.com/rittermod) — the base structure of the mod that this pack builds on.
