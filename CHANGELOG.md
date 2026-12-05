# Changelog

Version format: `{mcreator_version}-MAJOR.MINOR.PATCH.REVISION[-TYPE]`. The patch number is incremented once per dialogue round and the revision is incremented for source changes.

## 2026.3-1.0.7.32-beta

### Changes
- Generated NeoForge code now uses the 1.21.10 resource-handler capability API for item inventories, entity inventories, fluid tanks, and buckets.
- GUI screens consume the new key event type, and block entity-inside callbacks use the current signature and inside-block effect applier.
- Inventory menus clear custom slots through either the legacy modifiable view or the new resource-handler transaction API.
- The dragon breath fluid particle is emitted as a power particle option compatible with the current particle registry type.

### Fixes
Fixed 8 bug(s).
- Blocks with entity-inside procedures did not compile because the callback gained an inside-block effect applier and a boolean argument.
- GUI screens did not compile because the key-pressed callback now receives a key event object.
- Item inventories did not compile because item capabilities moved from the removed item-handler namespace to resource handlers.
- Entity inventories did not compile because entity item capabilities moved to resource handlers.
- Fluid buckets did not compile because the item fluid capability moved to a resource handler and requires an item access context.
- Fluid tanks did not compile because block fluid capabilities and stored tank implementations moved to resource handlers.
- Menus failed to compile when checking the client side because the level side field is no longer public.
- Dragon breath fluid particles did not compile because the particle registry now returns a typed particle option factory.

### Known Limitations
- The converted advanced workspace still reports deprecation warnings for legacy item and fluid compatibility bridges. These bridges remain available in NeoForge 21.10.64 and do not block compilation.
- Fresh Minecraft artifact creation still requires a real-device run because the local NeoForm source recompilation fails on a Minecraft `package-info` source before generated mod compilation.

## 2026.3-1.0.6.31-beta

### Changes
- Generated NeoForge code now follows the 1.21.10 particle, projectile renderer, block callback, item capability, key mapping, and durability APIs.
- Block and plant templates use the renamed collision property, blocks receive the analog-output direction argument, and the generated client-player helper no longer depends on the removed loader distribution accessor.

### Fixes
Fixed 9 bug(s).
- Particle elements failed to compile because the 1.21.8 particle base class, provider signature, layer API, and rotated rendering entry point no longer exist in 1.21.10.
- Projectile renderers failed to compile because the old entity renderer entry point was replaced by render-state submission.
- Blocks and plants failed to compile because the collision property setter was renamed.
- Blocks with destruction procedures failed because the block-destruction callback gained a tool stack parameter.
- Blocks with inventories failed to compile because the item capability type and sided wrapper moved to the resource-handler API.
- Key bindings failed to compile because key mappings now require a category object instead of a translation-key string.
- Items with durability procedures failed to compile because the hand-to-slot helper was removed from living entities.
- Blocks with comparator output failed because the analog-output callback gained a direction parameter.
- Generated client-player procedures failed on the dedicated side because the loader distribution accessor used by the old helper was removed.

### Known Limitations
- The converted workspace verified generated mod compilation with cached Minecraft artifacts. Fresh artifact creation still needs a real-device run because the local NeoForm source recompilation fails on a Minecraft `package-info` source before mod compilation.

## 2026.3-1.0.5.30-beta

### Changes
- Generated NeoForge workspaces default to the `auto` repository profile, which keeps the public repositories when the official NeoForge host is reachable and selects a locale-appropriate regional profile when it is not.
- Automatic selection distinguishes China and Russia, and the NeoForged CDN is attempted before the Google mirror that can be reset in restricted networks.
- The NeoForge generator declares a workspace subversion so existing and converted workspaces refresh their build files during workspace setup.

### Known Limitations
- The automatic probe needs a working route to the official NeoForge host; otherwise it relies on the selected regional CDN and mirrors.
- Region selection uses the system locale. Explicit `public`, `china`, `russia`, or `mirrors` selection remains available for unusual network layouts.

## 2026.3-1.0.4.28-beta

### Changes
- NeoForge workspace builds support optional China, Russia, and combined Maven mirror profiles through `mcreatorMavenMirror`; the default profile remains the standard public repositories.
- Regional profiles place the NeoForged CDN and local mirrors before the official NeoForged repository.
- Dependency repositories for generated NeoForge workspaces are declared at settings level so ModDevGradle cannot reorder the official repository ahead of the mirrors.
- China mode uses Aliyun, Tencent Cloud, Huawei Cloud, BMCLAPI, and the NeoForged CDN; Russia mode uses GitVerse, the Google Maven Central mirror, and the NeoForged CDN.
- The workspace `gradle.properties` documents the optional mirror profile, and the README explains property and environment-variable selection.

### Known Limitations
- Mirrors are third-party services and may themselves be unavailable. The public profile remains the default.
- The mirror profiles are shared by the generated NeoForge workspace only; data pack and resource pack generators are unchanged.

## 2026.3-1.0.3.27-beta

### Changes
- The changelog records every released version in a separate section, with the newest version first.

### Known Limitations
- The new optional MCreator 2026.2 and 2026.3 mod-element features are not ported in this delivery. The complete item-by-item status is recorded in `docs/MIGRATION-REPORT.md`.
- The plugin has passed Gradle structural validation, archive inspection, and stable generator-configuration checks. A complete GUI plugin-load and generated-workspace build still requires the real-device checklist in `docs/TEST-SELF-CHECK.md`.
- Generated block, item, and procedure code has not been compiled in a real workspace for this delivery. The official-MDK dependency check was affected by a remote connection timeout during an earlier attempt.
- The 1.21.8 generator did not contain a standalone language directory. Language files continue to be generated through the existing `language_file` specification.

## 2026.3-1.0.3.26-beta

### Changes
- The build produces only the plugin archive; copying it into a workspace or MCreator plugin directory is a manual step.
- The test checklist uses `MCreator20263/plugins` for the local MCreator installation path.

### Fixes
Fixed 11 bug(s).
- Empty base-type collections suppressed block, item, entity, block-entity, and feature registry generation.
- Obsolete bracket-style `types["..."]` lookups were present in the mod initializer template.
- Data pack and resource pack metadata used 1.21.8 format values.
- Advancement and enchantment JSON output was invalid when names or descriptions contained quotes.
- Pack and mod metadata descriptions containing line breaks were emitted verbatim.
- Mouse-bound key mappings were classified as keyboard bindings.
- The non-boss entity procedure used a non-portable teleport predicate.
- Animated item rendering could dereference a missing client player or level.
- MCreator 2026.3 stable rejected the plugin because its compatibility list contained only the pre-release build number.
- The Feature definition used a malformed base-type entry, so generated Feature registries could be omitted from the mod initializer.
- Development documents and the changelog were included in the installable plugin archive.

## 2026.3-1.0.2.25-beta

### New Content
- MCreator 2026.3 stable build 48716 support for Minecraft 1.21.10.
- NeoForge 21.10.64 mod generator with Java 21 and ModDevGradle 2.0.148.
- Data pack and resource pack generators for Minecraft 1.21.10.
- Generator API descriptor for NeoForge 21.10.64.
- Base-type registration for blocks, items, block entities, entities, and features.
- Gradle 9.9.2 wrappers for the plugin build and all generated workspaces.
- Automatic installation of the plugin archive into workspace and QA plugin directories.

### Changes
- The plugin build requires JDK 25 to match MCreator 2026.3.
- Generator sources use the `src/<generator>-1.21.10` layout while the installed archive keeps generator directories at its root.
- Delivery documents other than `LICENSE` and `CHANGELOG.md` are located under `docs/`.
- The plugin archive is named `generator-1.21.10.zip`.
- Compatibility metadata covers both the pre-release data-table build and the exact stable build 48716.
- Stable generator templates were audited for JSON escaping, pack metadata, key mappings, entity procedures, and animated item rendering.
- Data pack format is 88.0 and resource pack format is 69.0 using `min_format` and `max_format`.
- Generated NeoForge metadata omits obsolete `modLoader` and `loaderVersion` fields and retains the 1.21.10 `logoFile` field.
- Mixin injectors default to `require = 0` as required by the project requirements.

### Fixes
Fixed 9 bug(s).
- Empty base-type collections suppressed block, item, entity, block-entity, and feature registry generation.
- Obsolete bracket-style `types["..."]` lookups were present in the mod initializer template.
- Data pack and resource pack metadata used 1.21.8 format values.
- Advancement and enchantment JSON output was invalid when names or descriptions contained quotes.
- Pack and mod metadata descriptions containing line breaks were emitted verbatim.
- Mouse-bound key mappings were classified as keyboard bindings.
- The non-boss entity procedure used a non-portable teleport predicate.
- Animated item rendering could dereference a missing client player or level.
- MCreator 2026.3 stable rejected the plugin because its compatibility list contained only the pre-release build number.

## 2026.3-1.0.1.19-beta

### New Content
- Initial Minecraft 1.21.10 generator delivery for MCreator 2026.3.44621.
- NeoForge 21.10.64 mod generator with Java 21 and ModDevGradle 2.0.148.
- Data pack and resource pack generators for Minecraft 1.21.10.
- Generator API descriptor for NeoForge 21.10.64.
- Base-type registration for blocks, items, block entities, entities, and features.
- Gradle 9.9.1 wrappers for the plugin build and all generated workspaces.

### Changes
- Generator sources use the `src/<generator>-1.21.10` layout while the installed archive keeps generator directories at its root.
- Data pack format is 88.0 and resource pack format is 69.0 using `min_format` and `max_format`.
- Generated NeoForge metadata omits obsolete `modLoader` and `loaderVersion` fields and retains the 1.21.10 `logoFile` field.
- Mixin injectors default to `require = 0` as required by the project requirements.
- The plugin archive follows the then-current standards rule: `generator-1.21.10-2026.3.zip`.

### Fixes
Fixed 3 bug(s).
- Empty base-type collections no longer suppress block, item, entity, block-entity, and feature registry generation.
- Obsolete bracket-style `types["..."]` lookups no longer appear in the mod initializer template.
- The data pack and resource pack metadata now use 1.21.10 format values.
