# Changelog

## New Content

- Initial Minecraft 1.21.10 generator delivery for MCreator 2026.3.44621.
- NeoForge 21.10.64 mod generator with Java 21 and ModDevGradle 2.0.148.
- Data pack and resource pack generators for Minecraft 1.21.10.
- Generator API descriptor for NeoForge 21.10.64.
- Base-type registration for blocks, items, block entities, entities, and
  generated features.
- Gradle 9.9.1 wrappers for the plugin build and all generated workspaces.

## Changes

- Generator sources use the `src/<generator>-1.21.10` layout while the
  installed archive keeps generator directories at its root.
- Data pack format is 88.0 and resource pack format is 69.0 using
  `min_format` and `max_format`.
- Generated NeoForge metadata omits obsolete `modLoader` and `loaderVersion`
  fields and retains the 1.21.10 `logoFile` field.
- Mixin injectors default to `require = 0` as required by the project
  requirements.
- The plugin archive follows standards section 4.5.1:
  `generator-1.21.10-2026.3.zip`.

## Fixes

Fixed 3 bug(s).

- Empty base-type collections no longer suppress block, item, entity,
  block-entity, and feature registry generation.
- Obsolete bracket-style `types["..."]` lookups no longer appear in the mod
  initializer template.
- The data pack and resource pack metadata now use 1.21.10 format values.

## Known Limitations

- The new optional MCreator 2026.2 and 2026.3 mod-element features are not
  ported in this delivery. The complete item-by-item status is recorded in
  `MIGRATION-REPORT.md`.
- The plugin has passed Gradle structural validation, archive inspection, and
  a headless MCreator generator-configuration load, but a complete GUI
  plugin-load and generated-workspace build still requires the real-device
  test checklist in `TEST-SELF-CHECK.md`.
- The separate official-MDK API build was blocked by a connection timeout to
  `maven.neoforged.net` while resolving `neoform-runtime:2.0.31`; no generated
  code compile result is claimed from that attempt.
- The 1.21.8 generator did not contain an `apis/` directory or a standalone
  language directory. The API descriptor is supplied; language files continue
  to be generated through the existing `language_file` specification.
- The workspace base wrapper configuration targets Gradle 9.9.1, while the
  upstream MDK snapshot uses 9.9.2. The project specification takes precedence.
