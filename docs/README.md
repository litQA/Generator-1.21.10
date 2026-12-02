# Minecraft 1.21.10 Generator

Generator plugin for MCreator 2026.3 stable, targeting Minecraft 1.21.10 and
NeoForge 21.10.64. The plugin contains three generator flavors:

- `neoforge-1.21.10`: NeoForge mod generator
- `datapack-1.21.10`: data pack generator
- `resourcepack-1.21.10`: resource pack generator

The NeoForge generator imports the data pack generator, matching the
composition used by the reference 1.21.8 generator.

## Requirements

| Component | Version |
| --- | --- |
| MCreator | 2026.3 stable, build 48716, through the supported 2026.3.x range |
| Minecraft | 1.21.10 |
| NeoForge | 21.10.64 |
| Plugin build Java | 25 |
| Generated mod Java | 21 |
| Generated workspace Gradle | 9.9.2 |

The supported MCreator version numbers are declared in `plugin.json` and are
validated by the build.

## Source layout

```text
plugin.json                         Plugin metadata and version
build.gradle                        Validation, packaging, and installation
settings.gradle
gradle.properties
gradle/wrapper/                     Gradle 9.9.2 wrapper
apis/neoforge-1.21.10.yaml          Generator API descriptor
src/neoforge-1.21.10/               NeoForge generator sources
src/datapack-1.21.10/               Data pack generator sources
src/resourcepack-1.21.10/           Resource pack generator sources
docs/README.md
docs/MIGRATION-REPORT.md
docs/TEST-SELF-CHECK.md
CHANGELOG.md
LICENSE
```

All generator resources stay under `src/`. The ZIP task maps those directories
to the archive root, so the installed layout is:

```text
plugin.json
LICENSE
apis/
docs/
CHANGELOG.md
neoforge-1.21.10/
datapack-1.21.10/
resourcepack-1.21.10/
```

## Build

Run from this directory with JDK 25:

```text
gradlew.bat clean build
```

On Unix-like hosts use `./gradlew clean build`.

The build validates the plugin ID, supported MCreator versions, delivery
documents, generator entry points, NeoForge build version, data pack import,
pack formats, Gradle wrapper versions, obsolete type lookups, and stale
generator references before creating the archive.

The output is:

```text
build/dist/generator-1.21.10.zip
```

After creating the archive, the build installs it into:

- the workspace `apps/2026.3/plugins` directory;
- the MCreator installation passed through `-PmcreatorAppDir` or the
  `MCREATOR_APP_DIR` environment variable, when provided;
- the standards-mandated project QA archive directory.

The QA archive copy is specific to this project's internal verification
workflow. Other consumers can use the workspace plugin directory or provide
their own MCreator installation path.

## Installation for testing

1. Build the plugin ZIP.
2. Close MCreator.
3. Install the ZIP in the MCreator 2026.3 `plugins` directory.
4. Start MCreator with Java plugins enabled.
5. Create a NeoForge workspace with Minecraft 1.21.10.
6. Run workspace setup, create a block, an item, and a procedure, then generate
   and build the workspace.

The plugin does not require a Java plugin entry point. MCreator's generator
discovery loads the three `generator.yaml` files from the archive root.

## Versioning

The version is stored in `plugin.json` and read by `build.gradle`. Format:

```text
2026.3-<major>.<minor>.<patch>.<revision>-beta
```

The revision component is monotonic. The patch component is advanced once at
the end of a development round. The archive name intentionally omits the
plugin version.

## License

GPL-3.0. See `LICENSE`.
