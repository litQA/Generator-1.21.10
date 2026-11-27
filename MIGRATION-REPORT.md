# Migration Report

## Delivery identity

| Field | Value |
| --- | --- |
| Plugin ID | `generator-1.21.10` |
| Target MCreator | 2026.3.44621 through 2026.3.x |
| Source baseline | Supplied `generator-1.21.8` NeoForge, data pack, and resource pack generators |
| Target Minecraft | 1.21.10 |
| Target NeoForge | 21.10.64 |
| Generated mod Java | 21 |
| Generator workspace Gradle | 9.9.1 |
| Plugin license | GPL-3.0 |

The source baseline is the supplied 1.21.8 generator tree. The target is the
first MCreator 2026.3 generator for Minecraft 1.21.10 / NeoForge 21.10.64. No
official MCreator 1.21.10 generator was available in the supplied references.

## Applicable feature interval

The baseline is the 1.21.8 generator line. The applicable post-baseline
interval in `new_features_from_2021.md` is therefore:

- 2025.4.x
- 2026.1.x
- 2026.2.x
- 2026.3.x

The 2025.3.x and earlier sections are baseline-excluded and are not mapped in
this report.

Status vocabulary:

- **BASELINE**: present in the supplied 1.21.8 source baseline and retained by
  the port. Not individually re-tested by the headless validation.
- **N/A**: MCreator application/editor behavior, an MCreator core capability
  that is not generator-specific, or an API unavailable in NeoForge 21.10.64.
- **OPEN**: optional post-baseline generator feature not implemented in this
  delivery. It is not a blocking acceptance item.
- **PORTED**: implemented or actively adapted by this port.

The requirements document states that no applicable new-feature item is marked
blocking. The OPEN items below are therefore recorded as known limitations
rather than silently omitted.

## 2026.3.x

| Feature | Status | Reason |
| --- | --- | --- |
| Armor unbreakable with durability 0 | OPEN | Optional 2026.3 armor behavior; not required for the minimal acceptance workspace. |
| Synced data as entity layer conditions | OPEN | Optional 2026.3 rendering feature. |
| Attribute-modifier enchantment component | OPEN | Optional 2026.3 enchantment component. |
| Creative tab hide-title parameter | OPEN | Optional 2026.3 tab parameter. |
| Custom-attack entity AI task | OPEN | Optional 2026.3 procedure/AI feature. |
| Is-entity-moving procedure block | OPEN | Optional 2026.3 procedure block. |
| New item procedure blocks | OPEN | Optional 2026.3 procedure blocks. |
| Multipart block states | OPEN | Requires a broader block-state generator redesign. |
| Synced data as animation conditions | OPEN | Optional 2026.3 animation feature. |
| Shadow blocks in procedure blocks | OPEN | Optional 2026.3 procedure UI behavior. |
| Forced redstone conduction | OPEN | Optional 2026.3 block property. |
| Custom loot tables as loot modifiers | OPEN | Optional 2026.3 loot feature. |
| Void dimension world-generation type | OPEN | Optional 2026.3 dimension type. |
| New enchantment effects | OPEN | Optional 2026.3 enchantment effects. |
| Ordered value modifiers | OPEN | Optional 2026.3 enchantment value modifier. |
| Level-based enchantment values | OPEN | Optional 2026.3 enchantment input modes. |
| Raytrace water/fall reset modes | OPEN | Optional 2026.3 procedure behavior. |
| Strong-power face check | OPEN | Optional 2026.3 procedure block. |
| Vector dot/cross product | OPEN | Optional 2026.3 procedure blocks. |
| New entity LOS/combat blocks | OPEN | Optional 2026.3 procedure blocks. |
| Dry foliage biome color | N/A | Marked `[NF 26.1.2]`; NeoForge 21.10.64 does not provide this API. |
| Dry foliage tint source | N/A | Marked `[NF 26.1.2]`; NeoForge 21.10.64 does not provide this API. |

## 2026.2.x

| Feature | Status | Reason |
| --- | --- | --- |
| Advancement trigger setup import/export buttons | N/A | MCreator UI behavior, not a generator template feature. |
| Advancement trigger templates | OPEN | Optional 2026.2 trigger templates. |
| Blockly enchantment-effect builder | OPEN | Optional 2026.2 editor/generator feature. |
| Armor attribute modifiers | OPEN | Optional 2026.2 armor parameter. |
| Custom skybox, sun, and moon | OPEN | Optional 2026.2 dimension rendering. |
| Armor trims mod element | OPEN | New mod element type not present in the 1.21.8 baseline. |
| Raft and chest-raft special entities | OPEN | Optional 2026.2 entity types. |
| Special-entity rarity | OPEN | Optional 2026.2 entity parameter. |
| XP/unequip/vanish enchantment effects | OPEN | Optional 2026.2 enchantment effects. |
| Set/multiply/increase value modifiers | OPEN | Optional 2026.2 enchantment value modifiers. |
| Follow-item-hand list and tags | OPEN | Optional 2026.2 AI input support. |
| Damage and enchantment advancement predicates | OPEN | Optional 2026.2 predicate components. |
| Item predicates for item triggers | OPEN | Optional 2026.2 trigger support. |
| Item-with-use-duration trigger | OPEN | Optional 2026.2 advancement trigger. |
| Wind-charge explosion source | OPEN | Optional 2026.2 procedure source. |
| Clamp and lerp math blocks | OPEN | Optional 2026.2 procedure blocks. |
| Point-inside-solid-block check | OPEN | Optional 2026.2 procedure block. |
| Eye position vector | OPEN | Optional 2026.2 procedure block. |
| `[NF 26.1.2]` special-entity triggers | N/A | Marked `[NF 26.1.2]`; unavailable in NeoForge 21.10.64. |
| Wandering-villager trade category | OPEN | Optional 2026.2 trade parameter. |
| Block-inventory insert/extract/get-result | OPEN | Optional 2026.2 procedure blocks. |

## 2026.1.x

These entries are part of the 1.21.8 source baseline and are retained unless
they are MCreator UI/core behavior.

| Feature | Status | Reason |
| --- | --- | --- |
| SemVer mod versioning | OPEN | Baseline uses the legacy version field; SemVer is optional and not required by the acceptance workspace. |
| Custom-tool attribute modifiers | BASELINE | Retained through the baseline tool templates. |
| Armor rarity | BASELINE | Retained through the baseline armor templates. |
| Item repair items | BASELINE | Retained through the baseline item templates. |
| Tool rarity | BASELINE | Retained through the baseline tool templates. |
| Tool dropped/destroyed triggers | BASELINE | Retained through the baseline trigger definitions. |
| Wood pack maker improvements | N/A | MCreator UI/pack-maker behavior. |
| Hanging-sign block base | OPEN | Not present as a generator base in the 1.21.8 source. |
| Global vector variables | N/A | MCreator core variable system. |
| Leaves shears/silk-touch behavior | BASELINE | Retained through the baseline plant templates. |
| Particle rotation vectors | N/A | MCreator core procedure/particle editor behavior. |
| Luminance procedures and blockstates | BASELINE | Retained through the baseline block definitions. |
| Custom light opacity | BASELINE | Retained through the baseline block definitions. |
| Item NBT item-stack blocks | N/A | MCreator core procedure blocks. |
| Block NBT item-stack blocks | N/A | MCreator core procedure blocks. |
| Entity NBT item-stack blocks | N/A | MCreator core procedure blocks. |
| Font ligatures | N/A | MCreator code-editor preference. |
| Item attack speed | BASELINE | Retained through the baseline item templates. |
| Sign block base | OPEN | Not present as a generator base in the 1.21.8 source. |
| Item attribute modifiers | BASELINE | Retained through the baseline item templates. |
| Item type-check tool | N/A | MCreator core procedure block. |
| Particle size variation control | N/A | MCreator core particle editor behavior. |
| Boat special entities | OPEN | Not present as a baseline special-entity subtype. |
| Projectiles remain on ground | BASELINE | Retained through the baseline projectile templates. |
| Block-state models/textures/bounding boxes | OPEN | Requires a block-state template extension. |
| Shears/special-tool repair items | BASELINE | Retained through the baseline tool templates. |
| `[NF 1.21.8]` leaves particle type/chance | BASELINE | Part of the 1.21.8 baseline; retained. |

## 2025.4.x

These entries predate the 1.21.8 baseline and are retained unless they are
MCreator UI/core behavior.

| Feature | Status | Reason |
| --- | --- | --- |
| Blockly preference entries | N/A | MCreator UI preference. |
| Image flip tools | N/A | MCreator image editor. |
| Mouse buttons in keybind element | BASELINE | Retained through the baseline keybind definitions. |
| Cave biomes in custom dimensions | BASELINE | Retained through the baseline dimension templates. |
| Text shadow in GUI labels | N/A | MCreator UI editor behavior. |
| Translucent armor textures | BASELINE | Retained through the baseline armor templates. |
| Custom cave-biome depth range | BASELINE | Retained through the baseline dimension templates. |
| Optional conditioned item GUI | BASELINE | Retained through the baseline item templates. |
| Global session entity variable | N/A | MCreator core variable system. |
| Resource-location command suggestions | N/A | MCreator core command argument type. |
| Craft/unlock recipe advancement triggers | BASELINE | Retained through the baseline advancement definitions. |
| New entity procedure blocks | N/A | MCreator core procedure blocks. |
| Advancement selector for any item in list | BASELINE | Retained through the baseline advancement definitions. |

## Baseline exclusions

Sections 2025.3.x and earlier in `new_features_from_2021.md` are outside the
applicable interval and are intentionally not mapped.

## Breaking changes and compatibility handling

| Area | Handling |
| --- | --- |
| Types map shape | Replaced obsolete `types["base:..."]` lookups with `types.base_*?has_content`. |
| Base types | Added `block`, `item`, `blockentity`, `entity`, and `feature` base types to the relevant definitions so 2026.3 global templates run. |
| Resource-pack formats | Replaced 1.21.8 `pack_format` values with 1.21.10 `min_format`/`max_format` 88.0 and 69.0. |
| Build tooling | Updated the workspace base to ModDevGradle 2.0.148, Java 21, and Gradle 9.9.1. |
| Mod metadata | Removed obsolete `modLoader`/`loaderVersion`; retained 1.21.10 `logoFile` and dependency declarations. |
| Mixins | Kept the `net.mcreator.<modid>.mixin` package and changed injector default requirement to 0. |
| Source layout | Moved generator trees under `src/`; the ZIP task maps them back to the archive root. |
| Archive naming | Standards section 4.5.1 is used: `generator-1.21.10-2026.3.zip`. The conflicting later `{plugin_id}.zip` wording is recorded here and is not implemented. |

## Validation evidence

| Check | Result |
| --- | --- |
| Plugin Gradle build | Passed with Gradle 9.9.1 and JDK 25. |
| Metadata/schema validation task | Passed. |
| ZIP structure | 1,205 entries; root `plugin.json`, `LICENSE`, `apis/`, delivery documents, and three generator directories; no `src/` prefix. |
| Data/resource pack format checks | Passed for 88.0 and 69.0. |
| Old `datapack-1.21.8` references | None in `src/`. |
| Headless MCreator generator configuration load | Passed: the target plugin loaded, and `neoforge-1.21.10`, `datapack-1.21.10`, and `resourcepack-1.21.10` all initialized with the expected source/resource roots and `experimental` status. Auxiliary core/localization/theme plugins report missing `supportedversions` warnings in the harness. |
| MCreator GUI plugin load | Not completed; the headless Windows session could not create the MCreator window. |
| Minimal block/item/procedure workspace build | Pending the real-device test. |
| MDK NeoForge sample API build | Blocked by dependency fetch: `net.neoforged:neoform-runtime:2.0.31` could not be resolved from `https://maven.neoforged.net/releases/` (`Connection timed out`). |
| NeoForge 1.21.10 API compilation of generated samples | Pending a real MCreator workspace build. |

## Known Limitations

- **Real-device validation is outstanding.** The plugin archive, metadata,
  headless plugin load, and all three generator configurations have passed
  validation, but MCreator was not able to open a usable window in the headless
  execution environment. The checklist in `TEST-SELF-CHECK.md` remains the
  acceptance gate.
- **Post-baseline optional features are not implemented.** The OPEN entries
  above are deliberate scope exclusions, not silent omissions. No blocking
  new-feature item was identified.
- **Advanced elements were not independently compiled.** The minimal
  block/item/procedure path is the acceptance target. Biome mixins, dimensions,
  structures, GUIs, and other advanced templates still need real-workspace
  compilation.
- **The 1.21.10 API surface was not exhaustively verified.** The port uses the
  supplied MDK, NeoForge 21.10.64 sources, and client artifact. Generated code
  should be compiled in a real workspace before release.
- **The MDK dependency endpoint was unavailable during verification.** The
  official 1.21.10 MDK build stopped while resolving
  `net.neoforged:neoform-runtime:2.0.31` from `maven.neoforged.net`. This was a
  remote connection timeout, so it does not establish a generated-code compile
  result either way.
- **The standards document has an internal archive-name conflict.** This
  delivery follows section 4.5.1 and documents the conflict above.
- **The baseline generator had no `apis/` directory or standalone language
  directory.** A name-only NeoForge API descriptor was added. Language output
  continues through the generator's `language_file` specification.
