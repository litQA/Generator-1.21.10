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
build.gradle                        Validation and packaging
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
to the archive root, so the installable layout is:

```text
plugin.json
LICENSE
apis/
neoforge-1.21.10/
datapack-1.21.10/
resourcepack-1.21.10/
```

Development documentation and the changelog remain in the source tree and are
not included in the installable archive.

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

The build does not copy the archive anywhere. After creating it, copy it
manually to the two locations used for validation:

1. the workspace `apps/2026.3/plugins` directory, relative to the MCreator
   workspace root;
2. the local MCreator installation's `plugins` directory.

These locations are intentionally outside the build script so the project
remains portable and contains no machine-specific paths.

## Installation for testing

1. Build the plugin ZIP.
2. Close MCreator.
3. Copy the ZIP to the workspace `apps/2026.3/plugins` directory.
4. Copy the ZIP to the local MCreator installation's `plugins` directory.
5. Start MCreator with Java plugins enabled.
6. Create a NeoForge workspace with Minecraft 1.21.10.
7. Run workspace setup, create a block, an item, and a procedure, then generate
   and build the workspace.

## Network-restricted workspace builds

Generated NeoForge workspaces use the `auto` repository profile by default. At
settings evaluation, `auto` probes the official NeoForge repository. Healthy
connections keep the standard public repositories; when the official host is
unreachable, the profile selects China or Russia from the system locale and
places regional mirrors and the NeoForged CDN before the public URL.

A profile can be selected explicitly:

```text
gradlew.bat build -PmcreatorMavenMirror=public
gradlew.bat build -PmcreatorMavenMirror=china
gradlew.bat build -PmcreatorMavenMirror=russia
gradlew.bat build -PmcreatorMavenMirror=mirrors
```

The setting can also be added to the generated workspace's `gradle.properties`
or supplied through the `MCREATOR_MAVEN_MIRROR` environment variable.

Regional profiles place mirrors and the NeoForged CDN before the public
NeoForged repository. China mode uses Aliyun, Tencent Cloud, Huawei Cloud, the
BMCLAPI Minecraft library mirror, and the NeoForged CDN. Russia mode uses
GitVerse and the Google Maven Central mirror plus the NeoForged CDN. The CDN is
ordered before the Google mirror so a reset from one mirror cannot prevent the
CDN attempt. Repository ordering is defined in the generated workspace
`settings.gradle` so ModDevGradle cannot move its own official repository ahead
of the mirrors.

The NeoForge generator declares a workspace `subversion`, so workspace setup
detects changed build files and refreshes them for existing workspaces. If a
converted workspace still runs old build files, run setup again for that
workspace before invoking Gradle.

The plugin does not require a Java plugin entry point. MCreator's generator
discovery loads the three `generator.yaml` files from the archive root.

## Generated code compatibility

The NeoForge templates follow the Minecraft 1.21.10 client and NeoForge 21.10.64
source APIs. The converted `test-melon` workspace compiles the generated
particles, projectile renderers, block inventory capabilities, block callbacks,
key mappings, durability procedures, and client-player helpers. Its fresh
artifact-creation task still needs the real-device environment because the local
NeoForm source recompilation fails on a Minecraft `package-info` source. Reusing
existing artifacts confirms that the generated mod sources compile.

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
