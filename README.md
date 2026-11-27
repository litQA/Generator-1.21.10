# Minecraft 1.21.10 Generator

Generator plugin for MCreator 2026.3 targeting Minecraft 1.21.10 and NeoForge
21.10.64. The plugin contains three generator flavors:

- `neoforge-1.21.10`: NeoForge mod generator
- `datapack-1.21.10`: data pack generator
- `resourcepack-1.21.10`: resource pack generator

The NeoForge generator imports the data pack generator, matching the
composition used by the reference 1.21.8 generator.

## Requirements

| Component | Version |
| --- | --- |
| MCreator | 2026.3.44621 through 2026.3.x |
| Minecraft | 1.21.10 |
| NeoForge | 21.10.64 |
| Generated mod Java | 21 |
| Generator workspace Gradle | 9.9.1 |
| Plugin build JDK | 21 or newer; MCreator 2026.3 runs on Java 25 |

## Source layout

```text
plugin.json                         Plugin metadata and version
build.gradle                        Validation and ZIP packaging
settings.gradle
gradle.properties
gradle/wrapper/                     Gradle 9.9.1 wrapper
apis/neoforge-1.21.10.yaml          Generator API descriptor
src/neoforge-1.21.10/               NeoForge generator sources
src/datapack-1.21.10/               Data pack generator sources
src/resourcepack-1.21.10/           Resource pack generator sources
README.md
CHANGELOG.md
MIGRATION-REPORT.md
TEST-SELF-CHECK.md
LICENSE
```

All generator resources stay under `src/`. The ZIP task maps those directories
to the archive root, so the installed layout is:

```text
plugin.json
LICENSE
apis/
neoforge-1.21.10/
datapack-1.21.10/
resourcepack-1.21.10/
```

## Build

Run from this directory with a JDK that Gradle can use:

```text
gradlew.bat clean build
```

On Unix-like hosts use `./gradlew clean build`.

The build performs deterministic structural validation before creating the
archive:

- plugin ID and supported MCreator versions;
- presence of all three `generator.yaml` entry points;
- NeoForge version and `datapack-1.21.10` import;
- data pack and resource pack formats;
- Gradle 9.9.1 wrapper URLs;
- absence of `datapack-1.21.8` references in generator sources.

The output is:

```text
build/dist/generator-1.21.10-2026.3.zip
```

The standards document contains two conflicting archive-name rules. Section
4.5.1 requires `{plugin_id}-{mcreator_version}.zip` and declares that rule the
single source of truth; a later section mentions `{plugin_id}.zip`. This project
follows section 4.5.1 and keeps the version out of the archive name. The
inconsistency is recorded in `MIGRATION-REPORT.md`.

## Installation for testing

1. Build the plugin ZIP.
2. Close MCreator.
3. Copy the ZIP into the MCreator installation's `plugins` directory.
4. Start MCreator 2026.3.44621 or a later 2026.3.x build.
5. Create a NeoForge workspace with Minecraft 1.21.10.
6. Run workspace setup, create a block, an item, and a procedure, then generate
   and build the workspace.

The plugin does not require a Java plugin entry point. MCreator's generator
discovery loads the three `generator.yaml` files from the archive root.

## Versioning

The version is stored in `plugin.json` and read by `build.gradle`. Format:

```text
2026.3-<major>.<minor>.<patch>.<modification>-beta
```

The modification component is monotonic. The patch component is advanced once
at the end of a development round. The archive name intentionally omits the
plugin version.

## License

GPL-3.0. See `LICENSE`.
