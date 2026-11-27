# Test Self-Check

This checklist is the handoff gate for the real-device test. Complete every
item in a normal MCreator desktop session and record the result.

## Test setup

1. Build the plugin with `gradlew.bat clean build` or `./gradlew clean build`.
2. Confirm `build/dist/generator-1.21.10-2026.3.zip` exists.
3. Close MCreator.
4. Copy the ZIP into the `plugins` directory of a clean MCreator
   2026.3.44621 or later 2026.3.x installation.
5. Start MCreator with Java plugins enabled.
6. Confirm the log contains the plugin ID and the three generator names.

## Plugin load

- [ ] MCreator starts without a plugin compatibility error.
- [ ] The plugin appears as `Minecraft 1.21.10 Generator`.
- [ ] `NeoForge for 1.21.10 (21.10.64)` is selectable when creating a workspace.
- [ ] The data pack and resource pack generator options are selectable.
- [ ] No `ClassNotFoundException`, YAML merge error, or unsupported-generator
      message appears in the log.

## Minimal workspace

- [ ] Create a NeoForge 1.21.10 workspace.
- [ ] Run workspace setup and Gradle synchronization.
- [ ] Create one block with a block item.
- [ ] Create one item.
- [ ] Create one procedure.
- [ ] Save, close, and reopen the workspace.
- [ ] The block, item, and procedure are still present and editable.
- [ ] Run code generation.
- [ ] Build the generated workspace with its Gradle 9.9.1 wrapper.

## Output checks

- [ ] The generated mod JAR exists under `build/libs`.
- [ ] `META-INF/neoforge.mods.toml` parses and declares NeoForge 21.10.64 and
      Minecraft 1.21.10.
- [ ] The generated `pack.mcmeta` uses data format 88.0 or resource format
      69.0 as appropriate.
- [ ] The block, item, and procedure registration code is present.
- [ ] No generated Java source contains `types["base:`.
- [ ] No generated build file targets a Gradle version other than 9.9.1.
- [ ] The generated workspace has no duplicate registry or missing base-type
      error.

## Optional feature checks

- [ ] A generated biome mixin uses package `net.mcreator.<modid>.mixin`.
- [ ] The mixin configuration uses `defaultRequire = 0`.
- [ ] The workspace log shows the generator's source roots and template roots.

## Real-device acceptance baseline

The delivery is accepted only when the plugin loads in MCreator 2026.3, the
minimal workspace above generates and builds without a generator error, and the
output checks pass. Optional 2026.2/2026.3 features not listed in this
delivery's migration report are outside the blocking acceptance scope.

## Current local status

- Plugin Gradle build: passed.
- ZIP structure and metadata validation: passed.
- Headless MCreator plugin and generator configuration load: passed. The
  target plugin loaded, and all three generators initialized with their
  expected roots and `experimental` status. Auxiliary official core,
  localization, and theme plugins report missing `supportedversions` warnings
  in the harness.
- MCreator GUI load: not completed because the available headless Windows
  session could not create the MCreator window. This is the remaining
  real-device check.
- Generated block/item/procedure workspace build: pending the same real-device
  check. A separate official-MDK API build was blocked by a
  `maven.neoforged.net` connection timeout while resolving
  `neoform-runtime:2.0.31`.
