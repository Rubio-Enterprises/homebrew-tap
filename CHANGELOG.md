# Changelog

## [2.4.0](https://github.com/Rubio-Enterprises/homebrew-tap/compare/v2.3.0...v2.4.0) (2027-01-02)


### Features

* bump mo to v1.8.2-strubio.2 ([deb393a](https://github.com/Rubio-Enterprises/homebrew-tap/commit/deb393a18b83a800022ce944ad27a6da68743743))

## [2.3.0](https://github.com/Rubio-Enterprises/homebrew-tap/compare/v2.2.0...v2.3.0) (2026-12-30)


### Features

* bump mo to v1.8.2-strubio.1 ([4239310](https://github.com/Rubio-Enterprises/homebrew-tap/commit/4239310c285839ae8cb0aa85f571ce98b40198fb))

## [2.2.0](https://github.com/Rubio-Enterprises/homebrew-tap/compare/v2.1.0...v2.2.0) (2026-12-30)


### Features

* bump mo to v1.8.2-strubio.1 ([32e9b9b](https://github.com/Rubio-Enterprises/homebrew-tap/commit/32e9b9b5c7d925fb970bb7778c1bcae88390875f))

## [2.1.0](https://github.com/Rubio-Enterprises/homebrew-tap/compare/v2.0.1...v2.1.0) (2026-12-26)


### Features

* bump mo to v1.8.2-strubio.1 ([74782fd](https://github.com/Rubio-Enterprises/homebrew-tap/commit/74782fd3843978c85b16c0c0ccc11f19490cc3f8))

## [2.0.1](https://github.com/Rubio-Enterprises/homebrew-tap/compare/v2.0.0...v2.0.1) (2026-12-13)


### Bug Fixes

* **deps:** take new standards base and scope check-macos brew style ([#326](https://github.com/Rubio-Enterprises/homebrew-tap/issues/326)) ([e77bbe9](https://github.com/Rubio-Enterprises/homebrew-tap/commit/e77bbe9c35fff53ec26e6b3388bf94ce33d00b67))

## [2.0.0](https://github.com/Rubio-Enterprises/homebrew-tap/compare/v1.2.3...v2.0.0) (2026-11-24)


### ⚠ BREAKING CHANGES

* adopt the shared recipe vocabulary ([#298](https://github.com/Rubio-Enterprises/homebrew-tap/issues/298))

### Features

* adopt the shared recipe vocabulary ([#298](https://github.com/Rubio-Enterprises/homebrew-tap/issues/298)) ([1e101ad](https://github.com/Rubio-Enterprises/homebrew-tap/commit/1e101ad8e6d30ef57e35218110db71fc788de052))

## [1.2.3](https://github.com/Rubio-Enterprises/homebrew-tap/compare/v1.2.2...v1.2.3) (2026-11-21)


### Bug Fixes

* **just:** read the macos npm fallback version from the base tag, not its digest ([#289](https://github.com/Rubio-Enterprises/homebrew-tap/issues/289)) ([12171c3](https://github.com/Rubio-Enterprises/homebrew-tap/commit/12171c396cba0fec4ce4bd9d74efab1de0a22f3c))

## [1.2.2](https://github.com/Rubio-Enterprises/homebrew-tap/compare/v1.2.1...v1.2.2) (2026-11-21)


### Bug Fixes

* **ci:** use the shared macos mise download cache ([#286](https://github.com/Rubio-Enterprises/homebrew-tap/issues/286)) ([833cca5](https://github.com/Rubio-Enterprises/homebrew-tap/commit/833cca5342920a2dfdad4da804453b7f707efebb))

## [1.2.1](https://github.com/Rubio-Enterprises/homebrew-tap/compare/v1.2.0...v1.2.1) (2026-11-19)


### Bug Fixes

* **checks:** take the 7.1.0 macos check config starter ([#284](https://github.com/Rubio-Enterprises/homebrew-tap/issues/284)) ([200572d](https://github.com/Rubio-Enterprises/homebrew-tap/commit/200572d726cf65f774cc21603fd1e022065bfd09))

## [1.2.0](https://github.com/Rubio-Enterprises/homebrew-tap/compare/v1.1.0...v1.2.0) (2026-11-17)


### Features

* add reelbird cask ([06029a7](https://github.com/Rubio-Enterprises/homebrew-tap/commit/06029a79ccf4a67cc6ed28adff0278d67232f14b))
* **formula:** add the clippy fork with teams markdown support ([#232](https://github.com/Rubio-Enterprises/homebrew-tap/issues/232)) ([f4de35e](https://github.com/Rubio-Enterprises/homebrew-tap/commit/f4de35e3bba95a7557352e9245bb315b81023ddd))
* **taskjuggler:** add formula for the private TaskJuggler fork ([#171](https://github.com/Rubio-Enterprises/homebrew-tap/issues/171)) ([80d99b4](https://github.com/Rubio-Enterprises/homebrew-tap/commit/80d99b43939c0aebbfe6e80258cdefa18675b9b3))


### Bug Fixes

* bootstrap the pinned mise version ([#279](https://github.com/Rubio-Enterprises/homebrew-tap/issues/279)) ([9a99803](https://github.com/Rubio-Enterprises/homebrew-tap/commit/9a9980370fd58401418c98ea396c0b9fb19f104b))
* **casks:** remove redundant macOS minimum ([#182](https://github.com/Rubio-Enterprises/homebrew-tap/issues/182)) ([be0e554](https://github.com/Rubio-Enterprises/homebrew-tap/commit/be0e5543f15d4d6165326e5282311e9bb7907639))
* **ci:** run native macos ci without docker ([#267](https://github.com/Rubio-Enterprises/homebrew-tap/issues/267)) ([d1f9bf0](https://github.com/Rubio-Enterprises/homebrew-tap/commit/d1f9bf05f68a078d4e93f1b18a4b8d2fa10d6815))
* **devcontainer:** drop image-inherited features from the feature lock ([#265](https://github.com/Rubio-Enterprises/homebrew-tap/issues/265)) ([85773a7](https://github.com/Rubio-Enterprises/homebrew-tap/commit/85773a74891c6c66c7e25aac2a3eb7ffadfb33be))
* **style:** satisfy brew style shell cops ([#164](https://github.com/Rubio-Enterprises/homebrew-tap/issues/164)) ([a5baddf](https://github.com/Rubio-Enterprises/homebrew-tap/commit/a5baddf062f3e101c3f41b0c2c1a05ca95fe8fb6))
* **tap:** adopt post_install_steps and postflight_steps ([#172](https://github.com/Rubio-Enterprises/homebrew-tap/issues/172)) ([b89dc04](https://github.com/Rubio-Enterprises/homebrew-tap/commit/b89dc0426f109b08dd770d8e3702aff207b1d3f6))
* use HTTPS for formula Git sources ([#221](https://github.com/Rubio-Enterprises/homebrew-tap/issues/221)) ([b4af486](https://github.com/Rubio-Enterprises/homebrew-tap/commit/b4af486031adb3c17263f611b5b8e64d74d0cdcc))

## [1.1.0](https://github.com/Rubio-Enterprises/homebrew-tap/compare/v1.0.0...v1.1.0) (2026-08-17)


### Features

* bump mo to v1.6.7-strubio.1 ([a0915c5](https://github.com/Rubio-Enterprises/homebrew-tap/commit/a0915c5506d21e0fd92c284c69f30b09b19bf310))

## 1.0.0 (2026-08-08)


### Features

* add clipssh formula for private repo distribution ([8bed0c8](https://github.com/Rubio-Enterprises/homebrew-tap/commit/8bed0c86504cab2427f32394ed6159dd6a371dbd))
* add clipssh-paste Swift compilation, remove pngpaste dependency ([42413d3](https://github.com/Rubio-Enterprises/homebrew-tap/commit/42413d33080a4eb4a68191cc6a72037aa673ed92))
* add config file install and update SHA256 for v0.1.0 ([10a7c79](https://github.com/Rubio-Enterprises/homebrew-tap/commit/10a7c79f2afcddbb21838e7b85e38dfc636c8464))
* add darfio formula at v1.0.0 ([d1bed12](https://github.com/Rubio-Enterprises/homebrew-tap/commit/d1bed12edcca7e8acb554687da893c5a5e897fad))
* add gmaps-sync 0.1.0 formula ([bac73cd](https://github.com/Rubio-Enterprises/homebrew-tap/commit/bac73cd121807f642298c3c1572676a7b6d1d413))
* add marvin-cli formula ([38574d7](https://github.com/Rubio-Enterprises/homebrew-tap/commit/38574d7d2db17a6b552c16f5f041b2e084ceece1))
* add marvin-relay formula and update tap references ([43399e5](https://github.com/Rubio-Enterprises/homebrew-tap/commit/43399e548a53329d45b786fd7fd461c471805cf0))
* add mo formula (patched fork with cross-file anchor fix) ([379a170](https://github.com/Rubio-Enterprises/homebrew-tap/commit/379a17030b7fe007dfc7f20f1ba60e54ebeba303))
* add omlx formula ([#44](https://github.com/Rubio-Enterprises/homebrew-tap/issues/44)) ([533833d](https://github.com/Rubio-Enterprises/homebrew-tap/commit/533833dc382f7c2414ad3486b4feb0097057b4da))
* add syntax-highlight and qlmarkdown casks with quarantine removal ([fb40f8c](https://github.com/Rubio-Enterprises/homebrew-tap/commit/fb40f8c7589efeeb49e7840470b5c5edccc5311a))
* add vm-ward formula ([4d15d88](https://github.com/Rubio-Enterprises/homebrew-tap/commit/4d15d880d3c79a7984c8f38906260ee4cf80ed5c))
* bump mo to strubio-v0.1.0 ([d784f6b](https://github.com/Rubio-Enterprises/homebrew-tap/commit/d784f6b78479ab0635a9368e83f5c17b9c45c42c))
* bump mo to strubio-v0.2.0 ([51bec39](https://github.com/Rubio-Enterprises/homebrew-tap/commit/51bec3958b9cab963c15b1e49847b6b998cd866a))
* bump mo to strubio-v0.21.0 ([0b47eec](https://github.com/Rubio-Enterprises/homebrew-tap/commit/0b47eecb3c93c12d6bb577617c7b77043d5f9fb0))
* bump mo to strubio-v0.21.1 ([5e6b171](https://github.com/Rubio-Enterprises/homebrew-tap/commit/5e6b17192394ab91775bec91d9fd54046b3eba69))
* bump mo to strubio-v0.22.0 ([11b6309](https://github.com/Rubio-Enterprises/homebrew-tap/commit/11b6309feb64c8c79e31f5341fab4d057c841189))
* bump mo to strubio-v0.23.0 ([5b8b0db](https://github.com/Rubio-Enterprises/homebrew-tap/commit/5b8b0dba2f3ef5656964abdfc903782063dacd94))
* bump mo to strubio-v0.24.0 ([ee47b24](https://github.com/Rubio-Enterprises/homebrew-tap/commit/ee47b241dab077697e1376e6e4cc69d6c596b512))
* bump mo to strubio-v0.25.0 ([dc874ed](https://github.com/Rubio-Enterprises/homebrew-tap/commit/dc874ed8eee689f6902a92a7c73866045e142c75))
* bump mo to strubio-v0.25.1 ([46314ed](https://github.com/Rubio-Enterprises/homebrew-tap/commit/46314ed2704280630cf8928df7cc995ed2a661e0))
* bump mo to strubio-v0.25.2 ([4b5cae1](https://github.com/Rubio-Enterprises/homebrew-tap/commit/4b5cae1f594a4e7ca1033e3d53e6e68eb15f2857))
* bump mo to strubio-v0.25.3 ([5d4e526](https://github.com/Rubio-Enterprises/homebrew-tap/commit/5d4e526e2dff1da82473f2d6065392f1d6209660))
* bump mo to strubio-v0.25.4 ([10bcfa2](https://github.com/Rubio-Enterprises/homebrew-tap/commit/10bcfa24b383b9c6fcc1ba56a7f513e8dd4de9f7))
* bump mo to strubio-v0.25.5 ([00cb7fc](https://github.com/Rubio-Enterprises/homebrew-tap/commit/00cb7fc91819c8b36c51fdab644837a19532d04d))
* bump mo to strubio-v0.26.0 ([1ddb985](https://github.com/Rubio-Enterprises/homebrew-tap/commit/1ddb985896a0e02657e644028cfeac17dbeb788f))
* bump mo to strubio-v0.27.0 ([911ef99](https://github.com/Rubio-Enterprises/homebrew-tap/commit/911ef99c059d15b9b728c57f55958859c2929e9d))
* convert to general-purpose tap with marvin-relay formula ([09e2f2f](https://github.com/Rubio-Enterprises/homebrew-tap/commit/09e2f2fca62abefa06c113195bcf04d32cc9b168))
* enable the brew style pre-commit hook ([#84](https://github.com/Rubio-Enterprises/homebrew-tap/issues/84)) ([49e110c](https://github.com/Rubio-Enterprises/homebrew-tap/commit/49e110c311673547579dd54d42ea28c7104d1088))
* **formulae:** fetch private sources via :git over SSH ([#36](https://github.com/Rubio-Enterprises/homebrew-tap/issues/36)) ([2cdb5d9](https://github.com/Rubio-Enterprises/homebrew-tap/commit/2cdb5d9f61bd4f52387bf111779b5e89f90ff321))
* gmaps-sync 0.2.0 — brew services scheduling, remove schedule command ([08e3d3d](https://github.com/Rubio-Enterprises/homebrew-tap/commit/08e3d3d00a1e7db61e6b850f3f5e5994ae69ffdc))
* **gmaps-sync:** switch to pnpm workspace build from source ([865a53f](https://github.com/Rubio-Enterprises/homebrew-tap/commit/865a53fc8eabce0c38dc0796309c522fd6127589))
* **gmaps-sync:** switch to pnpm workspace build from source ([1a62740](https://github.com/Rubio-Enterprises/homebrew-tap/commit/1a627403121b11bf56fa0c96dec5d11cc58abb0f))
* use GITHUB_TOKEN and inline lint in bump workflow ([640a3ea](https://github.com/Rubio-Enterprises/homebrew-tap/commit/640a3ea9c4f324ff00efae24a55aea1f29263a29))
* **vm-ward:** add Go TUI binary to formula ([bffa840](https://github.com/Rubio-Enterprises/homebrew-tap/commit/bffa840599fcc0eddc41e784659aaae7b7f1a807))


### Bug Fixes

* build typescript before npm global install in gmaps-sync formula ([245c846](https://github.com/Rubio-Enterprises/homebrew-tap/commit/245c84607675984aa5712c2d26799a302a3ade1e))
* **ci:** whitelist org config variables for brew style actionlint ([#90](https://github.com/Rubio-Enterprises/homebrew-tap/issues/90)) ([4de9291](https://github.com/Rubio-Enterprises/homebrew-tap/commit/4de929162ffe56cb4dea37e37b9c4011c6444025))
* clear extra auth header before create-pull-request step ([35e4bbf](https://github.com/Rubio-Enterprises/homebrew-tap/commit/35e4bbff429be01596f9a118a2a4c8ee4d803479))
* correct SHA256 for v0.1.0 tarball ([9730a7e](https://github.com/Rubio-Enterprises/homebrew-tap/commit/9730a7e0e9c5e06f1cfd4d6aaae6c629595665bc))
* **darfio:** distribute via :git over SSH for the private repo ([#38](https://github.com/Rubio-Enterprises/homebrew-tap/issues/38)) ([c562e14](https://github.com/Rubio-Enterprises/homebrew-tap/commit/c562e14590cc24c8e398557ea2ca191378854797))
* disable auto-update in lint workflow to prevent fetch failures ([d77b468](https://github.com/Rubio-Enterprises/homebrew-tap/commit/d77b46832e1912f43e52cc8dba163dc266f93399))
* **gmaps-sync:** address review findings and lint errors ([a2718e4](https://github.com/Rubio-Enterprises/homebrew-tap/commit/a2718e454bec312d0299a58f807377b209582d49))
* improve ldflags handling and update version assertion in test ([282c45c](https://github.com/Rubio-Enterprises/homebrew-tap/commit/282c45c81456c6205d354e5bfbd6a15132c876c1))
* **lint:** satisfy Homebrew/OSDependsOn cop and update setup-homebrew ref ([2791d29](https://github.com/Rubio-Enterprises/homebrew-tap/commit/2791d29b759c3ba50c84f92235f8c5fede0f637f))
* **marvin-relay:** drop redundant post_install_steps dir creation ([#32](https://github.com/Rubio-Enterprises/homebrew-tap/issues/32)) ([51b7557](https://github.com/Rubio-Enterprises/homebrew-tap/commit/51b7557d3b72522bc816253165b8b84fb1f51aea))
* **omlx:** cap transformers below 5.13 (mlx-lm register incompat) ([#54](https://github.com/Rubio-Enterprises/homebrew-tap/issues/54)) ([acb4783](https://github.com/Rubio-Enterprises/homebrew-tap/commit/acb4783a4afb323139aec45431f3957d6cf89182))
* **omlx:** expose post release version to homebrew ([b2d1cba](https://github.com/Rubio-Enterprises/homebrew-tap/commit/b2d1cba2bf0e7cf804a95d0127f0d08c544f80da))
* **omlx:** keep mlx-audio resource pin stable ([bb6d761](https://github.com/Rubio-Enterprises/homebrew-tap/commit/bb6d76168556dfe4fcd6f433ce29f9a92fa50e1b))
* only run bump-cask-pr when livecheck detects outdated casks ([69f2393](https://github.com/Rubio-Enterprises/homebrew-tap/commit/69f23932747e74cb9f6c74eb7bd2406d4f593770))
* pass token to setup-homebrew to authenticate git fetches ([7c47256](https://github.com/Rubio-Enterprises/homebrew-tap/commit/7c472569275f95f90880aee125233951610d28aa))
* remove broken livecheck blocks and CI step ([213ec1e](https://github.com/Rubio-Enterprises/homebrew-tap/commit/213ec1eecb9ebcd1d34d911026349c5b8aaa9e42))
* remove redundant tap step that conflicts with setup-homebrew ([5f52136](https://github.com/Rubio-Enterprises/homebrew-tap/commit/5f52136eb79656370e794a3b0522d08cac8720b7))
* remove redundant version, hardcode in URL, update SHA256 ([09e1272](https://github.com/Rubio-Enterprises/homebrew-tap/commit/09e1272302cfa9af45f64d3d7e0e19f69a99336a))
* remove unsupported cask dependency from gmaps-sync formula ([113c784](https://github.com/Rubio-Enterprises/homebrew-tap/commit/113c7843b8dabb1a13fce303e6988b2430c44103))
* update mo SHA256s to CI-built binaries ([ac7a061](https://github.com/Rubio-Enterprises/homebrew-tap/commit/ac7a061713e08017452abf2ec6685b542474a614))
* update SHA256 for v0.1.0 ([29a58e3](https://github.com/Rubio-Enterprises/homebrew-tap/commit/29a58e3860673ddd640b2389712b7c6bc1b5d0bd))
* use fully-qualified cask names for brew style in CI ([a33aaef](https://github.com/Rubio-Enterprises/homebrew-tap/commit/a33aaef9e4507b328af4528aebf8e01a1289416d))
* use npm ci instead of npm install to satisfy homebrew lint ([be67483](https://github.com/Rubio-Enterprises/homebrew-tap/commit/be674835ec29f5684c6c1f1bad79e183a19514e2))
* use OS.mac?/OS.linux? instead of on_macos/on_linux ([8409b37](https://github.com/Rubio-Enterprises/homebrew-tap/commit/8409b3775c00ba69f6dab32bc2ea15fb2e6441d7))
* use persist-credentials false to prevent duplicate auth header ([3c65da3](https://github.com/Rubio-Enterprises/homebrew-tap/commit/3c65da3fa9e0b346003151cf7b2ba7069b16f14a))
* use write-only bump with peter-evans/create-pull-request ([192008a](https://github.com/Rubio-Enterprises/homebrew-tap/commit/192008ab56392fac1a1f5e718e5925cf9f72caab))
