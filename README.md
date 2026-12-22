# Freeform Pastures 1.1.0.5

[Illustrated player guide](docs/Freeform-Pastures-Player-Guide.pdf) · [Derwen Modding downloads](https://github.com/MX5Marc/Derwen-Modding-Downloads/releases)

**Mod for Farming Simulator** · FS25 · PC

Use the fences and gates on your farm to make a working paddock. The animals graze what actually grows inside the boundary, so the same field can carry different numbers through the seasons.

### Start a paddock

Make a continuous enclosure on your land with a working gate. Drive a compatible livestock trailer inside, close the gate and press **R** to unload. Opening the gate pauses grazing. Close it again to resume.

### Feed and water

- Supply water with a portable **Tarter** or **Watson** trough.
- Sheep and goats can browse shrubs and eat extra grass, hay or silage from a **Ring Feeder**.
- Cattle and supported alpacas depend on ground forage. Keep alpacas separate. They need a compatible animal setup with forage demand.

### Collect the animals

Return with an empty trailer. If the paddock contains several animal types, use **comma** and **full stop** to select a compatible type, then press **R** at the prompt. If the paddock is not recognised, check the gate and look for gaps in the fence.

### Missing livestock

With Welsh Fencing & Stone Walls enabled, check your head count and inspect damaged sections with the mallet. Tracks at a section indicate where an animal got out. Bracing helps, and a sound repair removes that section's escape risk. Escapes and unsuccessful searches are silent.

If a neighbour finds an animal, expect a message one to two game days after the escape. Look on Mobile Phone, in the RFA inbox or at the top right. Follow the marker to an unowned, untenanted field entrance or a clear public production or selling bay. Keep the gate and loading area clear. Park a suitable livestock trailer within 12 m of the finder and press **R** to collect. The finder waits until the animal is safely aboard. With Realistic Livestock RM, the waiting animal uses its own model, idle animation and ear tags where supported. A posed model is used if the live visual is unavailable. If no clear vehicle entrance is available, the search for a pickup site continues.

For an unsuccessful search, check RFA's livestock claim form after one game day. Comprehensive cover must have been active when the animal left. File within two periods of confirmation. The insurer pays 85% of the original animal value less a 50 excess, subject to assessment.

### Install

Download **`FS25_DM_FreeformPastures.zip`** from **Assets**. Keep it zipped in `Documents/My Games/FarmingSimulator2025/mods`. Select **Freeform Pastures** when you load your save.

The illustrated **`Freeform-Pastures-Player-Guide.pdf`** is a separate download. Only the mod ZIP goes in the mods folder.

Watson trough model by Second Chance Gaming.

### Use and sharing

You can play, make private edits and share gameplay videos. Multiplayer use is welcome where supported. Please share the official download link. Get written permission before redistributing files, publishing edits, bundling the mod with a map or reusing scripts or assets. Third-party rights remain in place.

Read the [Derwen Modding Licence v1.0](LICENSE.txt) or see the end of `modDesc.xml` in the ZIP.

The standalone animation approach was informed by [Animal Herding Lite](https://github.com/Arrow-kb/FS25_AnimalHerdingLite) by Arrow-kb. It works without installing that mod.

## Packaging

From the repository root, run `git archive --format=zip -o ../FS25_DM_FreeformPastures.zip HEAD`. The archive contains the game files with `modDesc.xml` at the root. Upload the PDF separately.

The 1.0.0.0 package passed 14 of 15 GIANTS Test Runner 0.9.24 groups with zero package warnings. PublicLuaCheck flagged 381 protected calls. These remain in place to handle failures, including errors from optional integrations. The checks included GIANTS Editor 10.0.14. Gameplay testing remains separate.
