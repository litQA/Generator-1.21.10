# Test Self-Check

This checklist is the handoff gate for the real-device test. Complete every
item in a normal MCreator desktop session and record the result.

## Test setup

1. Build the plugin with `gradlew.bat clean build` or `./gradlew clean build`.
2. Confirm `build/dist/generator-1.21.10.zip` exists.
3. Close MCreator.
4. Install the ZIP into the target MCreator installation's `plugins`
   directory.
5. Start MCreator with Java plugins enabled.
6. Confirm the log contains the plugin ID and the three generator names.

## Plugin load

- [ ] MCreator 2026.3 stable starts without a plugin compatibility error.
- [ ] The plugin appears as `Minecraft 1.21.10 Generator`.
- [ ] `NeoForge for 1.21.10 (21.10.64)` is selectable when creating a workspace.
- [ ] The data pack and resource pack generator options are selectable.
- [ ] No `ClassNotFoundException`, YAML merge error, or unsupported-generator
      message appears in the log.

## Minimal workspace

- [ ] Create a NeoForge 1.21.10 workspace.
- [ ] Run workspace setup and Gradle synchronization.
- [ ] Confirm `settings.gradle` uses `dependencyResolutionManagement` with
      `PREFER_SETTINGS` and `gradle.properties` defaults to the `auto` mirror
      profile.
- [ ] Run the workspace once with `auto`, then confirm the cache under
      `GRADLE_USER_HOME/caches/neoforge-generator` is reused without probing.
- [ ] Force `official`, `cn`, and `ru` with `-PmcreatorMavenMirror` and confirm
      each reports the selected profile in one `[network]` line.
- [ ] Supply an invalid profile and confirm settings fail with the accepted
      values before dependency resolution starts.
- [ ] Reopen an existing or converted workspace and confirm workspace setup
      refreshes both build files from the generator.
- [ ] Create one block with a block item.
- [ ] Create one item.
- [ ] Create one procedure.
- [ ] Save, close, and reopen the workspace.
- [ ] The block, item, and procedure are still present and editable.
- [ ] Run code generation.
- [ ] Build the generated workspace with its Gradle 9.9.2 wrapper.

## Output checks

- [ ] The generated mod JAR exists under `build/libs`.
- [ ] `META-INF/neoforge.mods.toml` parses and declares NeoForge 21.10.64 and
      Minecraft 1.21.10.
- [ ] The generated `pack.mcmeta` uses data format 88.0 or resource format
      69.0 as appropriate.
- [ ] The block, item, and procedure registration code is present.
- [ ] No generated Java source contains `types["base:`.
- [ ] No generated build file targets a Gradle version other than 9.9.2.
- [ ] The generated workspace has no duplicate registry or missing base-type
      error.
- [ ] Advancement, enchantment, and pack metadata containing quotes or line
      breaks produce valid JSON and TOML.

## Feature generation

- [ ] Create a Feature with a generation condition.
- [ ] Generated sources contain `<FeatureName>Feature.java` and the Feature
      registry in the mod initializer.
- [ ] The configured-feature and placed-feature JSON files are present under
      `data/<modid>/worldgen/`.
- [ ] The workspace has no missing `base_features` guard, base-type error, or
      Feature template failure.

## Optional feature checks

- [ ] A generated biome mixin uses package `net.mcreator.<modid>.mixin`.
- [ ] The mixin configuration uses `defaultRequire = 0`.
- [ ] The workspace log shows the generator's source roots and template roots.

## Real-device acceptance baseline

The delivery is accepted only when the plugin loads in MCreator 2026.3 stable,
the minimal workspace above generates and builds without a generator error, and
the output checks pass. Optional 2026.2/2026.3 features not listed in this
delivery's migration report are outside the blocking acceptance scope.

## Current local status

- Plugin Gradle build with JDK 25 and Gradle 9.9.2: passed.
- Final archive: `generator-1.21.10.zip`, 1,201 entries, 796,528 bytes,
  SHA-256 `EAD0268ECAEB6598271EF3222A775C12E6483495A7C3F0E3630B4B3F48193CA4`;
  ZIP structure, archive-content, and metadata validation passed.
- Headless MCreator 2026.3 stable generator configuration load: passed with
  `loaded_plugins=5`, `failed_plugins=0`, `target_plugin_loaded=true`. The
  target plugin loaded, and the NeoForge, data pack, and resource pack
  generator configurations initialized with the expected roots and status.
- Feature base-type resolution: passed. The stable headless check resolved the
  `feature` base type for a Feature with generation conditions.
- Deployment is outside the build and is not tracked in source documentation.
- Automatic repository selection: passed against the converted `test-melon`
  workspace. The official host was unreachable, `auto` selected China, and
  NeoForge and Mojang artifacts came from the CDN, BMCLAPI, and Aliyun without
  any request to the original NeoForge host.
- Workspace refresh rule: implemented by the generator `subversion`. Stable
  MCreator compares the full generator version in `setupInfo` and reruns setup,
  which refreshes the converted workspace build files.
- MCreator GUI load: not completed because the available headless environment
  could not create the MCreator window. This is the remaining real-device
  check.
- Generated block/item/procedure workspace build: the converted `test-melon`
  workspace passed a forced `compileJava` rerun with zero Java errors and eight
  deprecation warnings. The run reused cached Minecraft artifacts and skipped
  fresh artifact creation because the local NeoForm source recompilation fails
  at a Minecraft `package-info.java` source before mod compilation.
- NeoForge 1.21.10 API migration: passed for generated particles, projectile
  renderers, GUI screens, block callbacks, item and entity inventories, fluid
  tanks and buckets, key mappings, durability procedures, and client-player
  helpers in the converted workspaces.
- Advanced workspace compile: `test-cp-lite` reached zero Java errors and 53
  deprecation warnings after the capability migration. A separate compile probe
  passed for the new item, entity, and fluid resource-handler adapters.
- Warning cleanup: optional and not completed. Remaining warnings are for
  NeoForge compatibility bridges that are still present in 21.10.64.
