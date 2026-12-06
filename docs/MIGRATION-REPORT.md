# Migration Report

## Delivery identity

| Field | Value |
| --- | --- |
| Plugin ID | `generator-1.21.10` |
| Target MCreator | 2026.3 stable, build 48716, through 2026.3.x |
| Source baseline | Supplied `generator-1.21.8` NeoForge, data pack, and resource pack generators |
| Target Minecraft | 1.21.10 |
| Target NeoForge | 21.10.64 |
| Plugin build Java | 25 |
| Generated mod Java | 21 |
| Generator workspace Gradle | 9.9.2 |
| Plugin license | GPL-3.0 |

The source baseline is the supplied 1.21.8 generator tree. The target is the
first MCreator 2026.3 generator for Minecraft 1.21.10 / NeoForge 21.10.64. No
official MCreator 1.21.10 generator was available in the supplied references.

This delivery was rebased from the MCreator 2026.3 pre-release sources to the
2026.3 stable build 48716. The stable source snapshot was compared with the
pre-release source snapshot: 19,042 files are common, 97 changed, no file was
removed, and 50 files were added. The additions are chiefly localization,
help, and plugin metadata resources. The generator templates and the relevant
stable core fixes were audited before applying the rebase.

The compatibility metadata retains the data-table EAP build plus the exact
stable build number. MCreator's stable compatibility check requires the exact
`versionlong`, so the stable build cannot load from a range endpoint alone.

## Stable 2026.3 source audit

The stable source changes were reviewed for generator impact. The following
compatible safeguards were ported:

- JSON string escaping for data pack advancement titles/descriptions and
  enchantment descriptions.
- Newline-preserving escaping for pack descriptions and NeoForge mod metadata.
- Unmapped key value handling for mouse-bound key mappings.
- The portable `canUsePortal(true)` predicate for the non-boss entity
  procedure.
- Null client player/level guard in animated item renderer updates.

Stable core changes such as fragment deduplication, case-insensitive orphan
detection, recipe validation, and item metadata minimums require no additional
generator template changes for this delivery. Changes that depend on
post-1.21.10 block tags, data maps, block transformers, or 26.3 rendering APIs
were not copied because they are unavailable in NeoForge 21.10.64.

The build tooling now follows the current data table: the plugin build and all
generated workspaces use Gradle 9.9.2, and the plugin build requires JDK 25.
The generated mod remains Java 21 because that is the Java level of Minecraft
1.21.10 and NeoForge 21.10.64.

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
| Feature base type | Corrected the Feature definition to use the mapped `type: feature` form. The malformed list entry prevented `base_features` from populating and could fail base-type evaluation. |
| Resource-pack formats | Replaced 1.21.8 `pack_format` values with 1.21.10 `min_format`/`max_format` 88.0 and 69.0. |
| Build tooling | Updated the workspace base to ModDevGradle 2.0.148, Java 21, and Gradle 9.9.2. The plugin build requires JDK 25. |
| Mod metadata | Removed obsolete `modLoader`/`loaderVersion`; retained 1.21.10 `logoFile` and dependency declarations. |
| Mixins | Kept the `net.mcreator.<modid>.mixin` package and changed injector default requirement to 0. |
| Source layout | Moved generator trees under `src/`; the ZIP task maps them back to the archive root. |
| Archive naming | The v1.6 rule is used: `generator-1.21.10.zip`, without a version number. |
| Documentation layout | `LICENSE` and `CHANGELOG.md` remain at the source root; all other delivery documents are under `docs/`. |
| Installation | The build creates only the archive. Installation into a target MCreator environment is external to the project. |
| Archive contents | The installable ZIP contains only `plugin.json`, `LICENSE`, `apis/`, and the three generator directories. Development documents and the changelog are excluded. |

## Validation evidence

| Check | Result |
| --- | --- |
| Plugin Gradle build | Passed with Gradle 9.9.2 and JDK 25. |
| Metadata/schema validation task | Passed. |
| Base-type definition validation | Passed; every mapped `base_types` entry declares a `type`, including `type: feature`. |
| ZIP structure | Plugin-only archive with `plugin.json`, `LICENSE`, `apis/`, and the three generator directories; no `docs/`, `CHANGELOG.md`, or `src/` entries. |
| Plugin archive size | 1,201 entries, 797,989 bytes, SHA-256 `1021C2F8276ED12A0626724AC99BBC0A7688F7E9AEAF4312D6E407AC994436F9`. |
| Data/resource pack format checks | Passed for 88.0 and 69.0. |
| Old `datapack-1.21.8` references | None in `src/`. |
| Obsolete bracket type lookups | None in `src/`. |
| Feature base type | Passed in a stable headless check; a Feature with generation conditions resolves `[feature]` and `feature_base_type_present=true`. |
| MCreator stable headless generator configuration load | Passed against the stable build with `loaded_plugins=5`, `failed_plugins=0`, and `target_plugin_loaded=true`. The NeoForge, data pack, and resource pack configurations initialized with the expected roots and `experimental` status. |
| Supported-version metadata | Covers the data-table EAP build and the stable build 48716 required by MCreator's exact-version compatibility check. |
| Automatic repository selection | Passed. `auto` probes real metadata responses, selects the fastest reachable regional candidate when any official endpoint is unavailable, and caches the result for thirty minutes. Forced `official`, `cn`, and `ru` profiles and the environment/property aliases were exercised. |
| Network probe hardening | Passed. The probe uses GET, checks status and body content, rejects empty or HTML responses, and reports `forced`, `cached`, `probed`, or `fallback`. Invalid profile names fail before dependency resolution. |
| Repository consistency | Passed. Plugin management and dependency resolution consume one profile decision, and settings-level `PREFER_SETTINGS` prevents a build plugin from moving its own official repository ahead of the regional order. |
| Converted workspace network path | Passed. `test-melon` reached `createMinecraftArtifacts` after the refreshed settings, with no requests to the original NeoForge host. |
| Workspace build-file refresh | Implemented through the NeoForge generator `subversion`; stable MCreator compares the full generator version in `setupInfo` and reruns workspace setup when it changes. |
| MCreator GUI plugin load | Not completed; the available headless environment could not create the MCreator window. |
| Minimal block/item/procedure workspace build | Pending the real-device test. |
| NeoForge 1.21.10 API compilation of generated samples | Passed for `test-melon` (zero Java errors, eight deprecation warnings) and `test-cp-lite` (zero Java errors, 53 deprecation warnings). The latter used an extracted javac classpath when local Gradle output cleanup was unavailable. Cached Minecraft artifacts were reused. |
| Generated API migration coverage | Compiled particles, projectile renderers, GUI screens, entity-inside callbacks, item and entity inventories, fluid tanks and buckets, key mappings, durability procedures, and client-player helpers. |
| Capability adapter compile probe | Passed. The probe compiled the resource-handler implementations used by item inventories, entity inventories, and fluid tanks, plus the legacy `IItemHandler` and `IFluidHandler` bridges. |

## Known Limitations

- **Real-device validation is outstanding.** The plugin archive, metadata, and
  stable source audit have passed automated or local checks, but MCreator was
  not able to open a usable window in the headless execution environment. The
  checklist in `TEST-SELF-CHECK.md` remains the acceptance gate.
- **Post-baseline optional features are not implemented.** The OPEN entries
  above are deliberate scope exclusions, not silent omissions. No blocking
  new-feature item was identified.
- **Advanced elements were not independently compiled.** The converted
  workspaces cover the block, item, GUI, particle, projectile, block-entity,
  fluid, capability, key-binding, and procedure paths that they use. Biome
  mixins, dimensions, structures, and other advanced templates still need
  real-workspace compilation.
- **Legacy compatibility bridges emit deprecation warnings.** Item and fluid
  handlers use the supported `IItemHandler` and `IFluidHandler` bridges where a
  full resource-handler migration would change generated procedure semantics.
  The advanced workspace compiled with 53 such warnings and no Java errors.
- **The 1.21.10 API surface was not exhaustively verified.** The port uses the
  supplied MDK, NeoForge 21.10.64 sources, client artifact, and the converted
  workspace compiles. Generated code outside those workspaces should still be
  compiled before release.
- **NeoForm source recompilation fails in the local environment.** The converted
  `test-melon` workspace reached `createMinecraftArtifacts` without network
  errors, but NeoForm then failed while recompiling the Minecraft `package-info`
  source before mod code compilation. Reusing the existing artifacts proved the
  generated mod sources compile. Fresh artifact creation remains part of the
  real-workspace validation.
- **The baseline generator had no `apis/` directory or standalone language
  directory.** A name-only NeoForge API descriptor was added. Language output
  continues through the generator's `language_file` specification.
