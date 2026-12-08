# composite-java-action

Sets up a JDK with [actions/setup-java](https://github.com/actions/setup-java) and installs Maven from the Apache
archive (verified against its SHA-512 checksum, kept in the runner's tool cache).

## Usage

```yaml
- uses: evryfs/composite-java-action@v0
  with:
    java-version: 25
```

Use the major tag (`@v0`) to get fixes and updates automatically, or a release tag (`@v0.5.0`) or commit SHA to pin
an exact version.

## Inputs

| Input | Required | Default | Description |
|---|---|---|---|
| `java-version` | yes | | Major version of the JDK |
| `distribution` | no | `temurin` | JDK distribution (see actions/setup-java) |
| `maven-version` | no | `3.9.16` | Maven version |
| `overwrite-settings` | no | `false` | Let actions/setup-java write its own `~/.m2/settings.xml` (see below) |
| `cache` | no | `false` | Cache `~/.m2/repository` with actions/setup-java (needs a `pom.xml`) |

Keep `overwrite-settings` at `false` on self-hosted runners that provide their own settings.xml.

Maven 3.9.6 or later is recommended: older Maven ships Sisu 0.3.5, which cannot load Maven plugins built for Java 17.

## Releasing

Publish a GitHub release with a tag of the form `vX.Y.Z`. The `release` workflow then moves the major tag (e.g. `v0`)
to that release. Dependabot keeps the actions used here up to date.
