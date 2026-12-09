<img width="1600" alt="neoforge generator banner 1 21 10" src="https://github.com/user-attachments/assets/47f7b19f-325f-423e-b609-cff6785b9838" />


# Minecraft 1.21.10 Generator

Generator plugin for MCreator 2026.3, targeting Minecraft 1.21.10 and NeoForge
21.10.64. The plugin contains three generator flavors:

- `neoforge-1.21.10`: NeoForge mod generator
- `datapack-1.21.10`: data pack generator
- `resourcepack-1.21.10`: resource pack generator

The NeoForge generator imports the data pack generator, matching the
composition used by the reference 1.21.8 generator.

## Compatibility

| Component | Version |
| --- | --- |
| Plugin | `2026.3-1.0.10.37-beta` |
| MCreator | 2026.3 stable, all patch builds |
| Supported MCreator metadata | `2026003` for stable, `202600344621` for the specified EAP |
| Minecraft | 1.21.10 |
| NeoForge | 21.10.64 |
| Plugin build Java | 25 |
| Generated mod Java | 21 |
| Generated workspace Gradle | 9.9.2 |

The plugin compatibility metadata covers every stable 2026.3 patch build via
the shared `2026003` main version, while retaining the exact test build number
for the specified pre-release build.

## Installation

1. Obtain or build `generator-1.21.10.zip`.
2. Place the archive in MCreator's `plugins` directory.
3. Start MCreator and create a NeoForge 1.21.10 workspace.

The plugin does not require a Java plugin entry point. MCreator discovers the
three `generator.yaml` files from the archive root.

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

## Building

Run from this directory with JDK 25:

```text
gradlew.bat clean build
```

On Unix-like hosts use `./gradlew clean build`.

The build validates the plugin ID, compatibility metadata, generator entry
points, NeoForge build version, data pack import, pack formats, Gradle wrapper
versions, obsolete type lookups, and stale generator references before creating
the archive.

The output is:

```text
build/dist/generator-1.21.10.zip
```

The archive name intentionally omits the plugin version. The build creates only
the archive; installation into a target MCreator environment is external to the
project.

## Network-restricted workspace builds

Generated NeoForge workspaces use the `auto` network profile by default. At
settings evaluation, `auto` probes real metadata files with `GET`, checks the
HTTP status, reads a response body, and rejects HTML proxy/interstitial pages.
Only when every official endpoint succeeds does it keep the standard public
repositories. Otherwise it probes the China and Russia candidates and uses the
fastest reachable regional profile. The result is cached for 30 minutes under
`GRADLE_USER_HOME/caches/neoforge-generator/network-profile.properties`.

The cache is read only in `auto` mode. Forced profiles bypass it. Invalid
profile names fail with a clear error instead of silently using the public
repositories.

```text
gradlew.bat build -PmcreatorMavenMirror=auto
gradlew.bat build -PmcreatorMavenMirror=official
gradlew.bat build -PmcreatorMavenMirror=cn
gradlew.bat build -PmcreatorMavenMirror=ru
```

`public`, `china`, `russia`, and `mirrors` remain accepted aliases. The setting
can also be added to the generated workspace's `gradle.properties` or supplied
through `MCREATOR_MAVEN_MIRROR`. `networkProfile` and
`MCREATOR_NETWORK_PROFILE` are accepted as portable aliases.

China mode uses Aliyun, Tencent Cloud, Huawei Cloud, BMCLAPI, and the NeoForged
CDN. Russia mode uses GitVerse, the Google Maven Central mirror, and the
NeoForged CDN. Probed regional profiles place the CDN before local mirrors so a
dead local mirror cannot block the fallback. Repository ordering is defined in
the generated workspace `settings.gradle` so ModDevGradle cannot move its own
official repository ahead of the mirrors. The selected profile is printed once
as `[network] profile=<profile> (<forced|cached|probed|fallback>)`.

The Gradle wrapper itself has one `distributionUrl`; multi-URL fallback for the
Gradle distribution requires an outer bootstrap script.

## Generated code

Generated NeoForge sources target the Minecraft 1.21.10 / NeoForge 21.10.64
APIs, including the resource-handler capability model, current block callbacks,
key event handling, particle APIs, and entity render-state contracts. Run the
workspace's normal Gradle build after generation to validate the complete mod
in the target environment.

## License and source

This distribution is licensed under GPL-3.0. See `LICENSE`.

The plugin sources are maintained in this repository. `plugin.json` and
`CHANGELOG.md` are at the branch root; generator resources are under `src/`.
