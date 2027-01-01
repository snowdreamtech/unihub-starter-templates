# Changelog

## [0.3.1](https://github.com/snowdreamtech/unihub-starter-templates/compare/v0.3.0...v0.3.1) (2027-01-01)


### Bug Fixes

* **ci:** verify .uni artifact instead of checksums.txt in gh attestation verify ([2852d49](https://github.com/snowdreamtech/unihub-starter-templates/commit/2852d497eb7a559c16b0dccd2bb2041569cabedf))

## [0.3.0](https://github.com/snowdreamtech/unihub-starter-templates/compare/v0.2.0...v0.3.0) (2027-01-01)


### Features

* **ci:** add windows/arm64 build target for go-process ([dcc1ef2](https://github.com/snowdreamtech/unihub-starter-templates/commit/dcc1ef2ea4c81b50bbf25ea017a7cd2aa9362202))


### Bug Fixes

* **ci:** disable implicit cache in goreleaser.yml to pass zizmor ([b4d8379](https://github.com/snowdreamtech/unihub-starter-templates/commit/b4d83798ff8d3f7e6654cdbabfc4704f6f6a5057))
* **ci:** use open-source gitleaks CLI v8.30.1 instead of gitleaks-action ([9bdbda0](https://github.com/snowdreamtech/unihub-starter-templates/commit/9bdbda04ab536ad14a667c0035cd0ab2b8e2935a))
* **ci:** use zizmor CLI v1.32.0 directly instead of broken zizmor-action ([f4eee9d](https://github.com/snowdreamtech/unihub-starter-templates/commit/f4eee9da8568a6ead5a231adc7ba3a7c9dec89b8))

## [0.2.0](https://github.com/snowdreamtech/unihub-starter-templates/compare/v0.1.0...v0.2.0) (2027-01-01)


### Features

* **templates:** add i18n support and metadata.i18n.zh-CN to bridge templates ([ff1950f](https://github.com/snowdreamtech/unihub-starter-templates/commit/ff1950f66481ed6c9ecfa195c8434464e00f5bb3))
* **templates:** expand all bridge templates and manifests to 11 UniHub locales ([faf67f0](https://github.com/snowdreamtech/unihub-starter-templates/commit/faf67f003fcedaf9fe4b034b6736a368aab766a0))


### Bug Fixes

* anchor /index.html in Vue template .uniignore ([c8d926b](https://github.com/snowdreamtech/unihub-starter-templates/commit/c8d926bacffbe4a613a3110eb9443916d323cb08))
* **ci:** output .uni packages to artifacts/ to avoid goreleaser --clean wipe ([fac4df2](https://github.com/snowdreamtech/unihub-starter-templates/commit/fac4df20ad05543ff08641d7ea5dd6d7f299c974))
* **container-compose:** set internal: true default network to satisfy network:internet policy ([5b82210](https://github.com/snowdreamtech/unihub-starter-templates/commit/5b82210f6ab9a043222fc04e318daa413e2e7dea))
* exclude README_zh-CN.md in template .uniignore files ([2f71c0e](https://github.com/snowdreamtech/unihub-starter-templates/commit/2f71c0eba03e91feefa08d4b8feadaefe99f7692))
* **plugin-vue:** declare host.app in manifest.toml ([7b423e9](https://github.com/snowdreamtech/unihub-starter-templates/commit/7b423e96f14ab6d10b5d7a25a77c54cad979b8f2))
