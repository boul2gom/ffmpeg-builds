# 📦 ffmpeg-builds

[![Build](https://img.shields.io/github/actions/workflow/status/boul2gom/ffmpeg-builds/auto-release.yml?branch=master)](https://github.com/boul2gom/ffmpeg-builds/actions)
[![Release](https://img.shields.io/github/release/boul2gom/ffmpeg-builds.svg)](https://github.com/boul2gom/ffmpeg-builds/releases)
[![Downloads](https://img.shields.io/github/downloads/boul2gom/ffmpeg-builds/total.svg)](https://github.com/boul2gom/ffmpeg-builds/releases)

📦 **ffmpeg-builds** is an automation workflow that produces static builds of [FFmpeg](https://ffmpeg.org) for an array of different platforms.
You can find ready to download assets for each target in the [releases](https://github.com/boul2gom/ffmpeg-builds/releases) of this repository.

### Supported targets

| Architecture               | Windows | Linux | macOS |
| -------------------------- | ------- | ----- | ----- |
| `arm64` / `aarch64`        | ✅      | ✅    | ✅    |
| `x64` / `x86_64` / `amd64` | ✅      | ✅    | ✅    |
| `x86` / `i386`             | ✅      | ✅    | ❌    |

Linux builds are made on Ubuntu 22.04: they need glibc 2.35 or later (Debian 12, Ubuntu 22.04 and newer).

### How it works

Twice a week, [yt-dlp](https://github.com/boul2gom/yt-dlp) compares the FFmpeg version of [vcpkg](https://github.com/microsoft/vcpkg) with the latest release.
When it is a new one, it starts the [workflow](.github/workflows/auto-release.yml), which builds each target, runs it on a clean machine ([`test.sh`](test.sh)), then publishes a release if they all work.

The enabled FFmpeg features are listed in the [manifest file](vcpkg.json), and the target settings are in [`triplets`](triplets).
To rebuild the current version, start the workflow by hand; its dry run publishes nothing.

### Download

- **[Latest version](https://github.com/boul2gom/ffmpeg-builds/releases/latest)**
- [All versions](https://github.com/boul2gom/ffmpeg-builds/releases)

To programmatically fetch a specific release, use the following URL pattern:

```
https://github.com/boul2gom/ffmpeg-builds/releases/download/${VERSION}/ffmpeg-${OS}-${ARCH}.zip
```

`${OS}` is `windows`, `linux` or `osx`, and `${ARCH}` is `arm64`, `x64` or `x86`.

### License

The scripts of this repository are under the [MIT license](license.txt), and started as a fork of [Tyrrrz/FFmpegBin](https://github.com/Tyrrrz/FFmpegBin).
The FFmpeg builds include GPL libraries such as x264 and x265: they are under the [GPL v3](https://www.gnu.org/licenses/gpl-3.0.html).
