## [2.0.3] - 2026-03-07

### 🚀 Features

- Update ZenMoney Go SDK to v3.0.1
- Persist tag archive status and merchant MCC values

### 🐛 Bug Fixes

- Upgrades Go version in Docker build image (#22)
## [2.2.5](https://github.com/nemirlev/zenmoney-export/compare/v2.2.4...v2.2.5) (2027-01-01)


### 📦 Build System

* **deps:** bump zenmoney-go-sdk from v3.0.2 to v3.0.4 ([0e9f25c](https://github.com/nemirlev/zenmoney-export/commit/0e9f25cbec1a90728a0c8b4366bba047d430c216))


### 👷 Continuous Integration

* **release:** reuse verified CI archives for GitHub and Docker ([e1930bf](https://github.com/nemirlev/zenmoney-export/commit/e1930bf800fcd9c34343e34d1caeb05eb26d5818))

## [2.2.4](https://github.com/nemirlev/zenmoney-export/compare/v2.2.3...v2.2.4) (2027-01-01)

### Upgrade notes

* PostgreSQL 18 is the only supported database version. Upgrade older clusters before deploying this release.
* Compose now keeps PostgreSQL private. Add `docker/docker-compose.local-db.yml` for loopback access.
* MCP requires a private `ZENMCP_BEARER_TOKEN` and honors `ZENMCP_USER_IDS`. Replace any previously shared fallback token on both server and client.

### 🐛 Bug Fixes

* **compose:** require MCP credentials, honor user scope and isolate PostgreSQL ([5bc4d43](https://github.com/nemirlev/zenmoney-export/commit/5bc4d430303ca4aa9cf8db36cb757e95a5a431c0))
* **docker:** ship time zone data and smoke test the Compose stack in CI ([790c038](https://github.com/nemirlev/zenmoney-export/commit/790c0385150b86855991f15cd1772b4cb82861b1))


### ⚡ Performance

* **docker:** cross-compile both binaries on the native build platform ([f2d4318](https://github.com/nemirlev/zenmoney-export/commit/f2d4318ab773e33fb14844dbd296ab9f540e0eae))


### 📚 Documentation

* **ci:** document local checks, branch rules and release recovery ([63f43ec](https://github.com/nemirlev/zenmoney-export/commit/63f43ec23b91b5c6132e26df30ec788137e243ae))


### 🧪 Testing

* **postgres:** require the storage and analytics integration tests to pass ([c258c46](https://github.com/nemirlev/zenmoney-export/commit/c258c46c830c099aedb96c9322d6cd66ba2e3f77))
* **release:** cover partial uploads, checksum mismatches and latest promotion ([03e216e](https://github.com/nemirlev/zenmoney-export/commit/03e216e9a5dcaa9d21279da921eeed6ef025494e))
* **release:** name mock client arguments explicitly ([3a09c93](https://github.com/nemirlev/zenmoney-export/commit/3a09c9323333b55fc332c3daa79055b4125ede8e))


### 👷 Continuous Integration

* **lint:** enforce standard checks and formatting without modifying sources ([1e347f0](https://github.com/nemirlev/zenmoney-export/commit/1e347f013e7d89d1af2cd2254a176008015762ec))
* **postgres:** support PostgreSQL 18 only and run integration tests once with race detection ([583039a](https://github.com/nemirlev/zenmoney-export/commit/583039ac149ce4799ccf151899b681f037ee22fd))
* **release:** bind privileged checkout to the trusted main event commit ([2b59b07](https://github.com/nemirlev/zenmoney-export/commit/2b59b076a25071c62be84ce223dfaeaeadab998f))
* **release:** gate tagged drafts on main CI and resume publication safely by tag ([70e4ffd](https://github.com/nemirlev/zenmoney-export/commit/70e4ffd3ff14b0b56acd4078848ba0eb17d9f276))
* validate release archives and aggregate all required checks ([14c4356](https://github.com/nemirlev/zenmoney-export/commit/14c435628a7bfd32a78d2b3158ccccb7e2552fb0))

## [2.2.3](https://github.com/nemirlev/zenmoney-export/compare/v2.2.2...v2.2.3) (2026-12-31)


### ⚙️ Miscellaneous Tasks

* **deps:** migrate to Go 1.27 and update dependencies ([dac9b48](https://github.com/nemirlev/zenmoney-export/commit/dac9b48e7a3bebe971cfefe22995d90d93563099)), closes [#30](https://github.com/nemirlev/zenmoney-export/issues/30)

## [2.2.2](https://github.com/nemirlev/zenmoney-export/compare/v2.2.1...v2.2.2) (2026-12-29)


### ⚙️ Miscellaneous Tasks

* **deps:** bump github.com/klauspost/compress from 1.19.2 to 1.20.2 ([#38](https://github.com/nemirlev/zenmoney-export/issues/38)) ([3f9e844](https://github.com/nemirlev/zenmoney-export/commit/3f9e8445611d02902db07e78dfec016316658e77))
* **deps:** bump go.opentelemetry.io/otel/trace from 1.45.0 to 1.47.0 ([#37](https://github.com/nemirlev/zenmoney-export/issues/37)) ([8026a4a](https://github.com/nemirlev/zenmoney-export/commit/8026a4aa4e383263575557c3ba60bbac71b2593d))

## [2.2.1](https://github.com/nemirlev/zenmoney-export/compare/v2.2.0...v2.2.1) (2026-08-25)


### 🐛 Bug Fixes

* **postgres:** support nullable tag static IDs ([606f588](https://github.com/nemirlev/zenmoney-export/commit/606f5883593778c3988526c08501f5bdcb2dd844))


### 🧪 Testing

* **postgres:** cover nullable tag static IDs ([026f129](https://github.com/nemirlev/zenmoney-export/commit/026f129d9a249099ad9afabec1de739a590a338c))

## [2.2.0](https://github.com/nemirlev/zenmoney-export/compare/v2.1.4...v2.2.0) (2026-08-25)


### 🚀 Features

* **analytics:** add financial reporting domain ([dccdeea](https://github.com/nemirlev/zenmoney-export/commit/dccdeea2b8722260babd0ceca07b270cd5a98c1f))
* **docker:** add local MCP compose stack ([2d9ba20](https://github.com/nemirlev/zenmoney-export/commit/2d9ba20da29d4a45a18acbfd17c08c175b97e325))
* **mcp:** add stateless finance analytics server ([30ed4fe](https://github.com/nemirlev/zenmoney-export/commit/30ed4fe944da1dbaea78dbb5f11e708924901fdf))
* **mcp:** discover database users automatically ([c83dd9d](https://github.com/nemirlev/zenmoney-export/commit/c83dd9d22a3362e3132d0cb3416292a14a64e413))
* **pg:** add port pg for local access ([0405830](https://github.com/nemirlev/zenmoney-export/commit/04058301f905a7741340731861c6136b68638e98))
* **postgres:** add read-only financial analytics store ([1637133](https://github.com/nemirlev/zenmoney-export/commit/16371331bf79e53145bfcb3ebb1ed046e135eb0e))
* **zenmcp:** add secure runtime configuration ([8bea308](https://github.com/nemirlev/zenmoney-export/commit/8bea308e3d3711fc92b8ba24aa8014bcb321b57d))


### 🐛 Bug Fixes

* **analytics:** harden chart report contracts ([a3f894e](https://github.com/nemirlev/zenmoney-export/commit/a3f894e6e6e2e5fb2fd66bda4d77390eb8fe38c2))
* **analytics:** implement period comparisons ([51597b7](https://github.com/nemirlev/zenmoney-export/commit/51597b76a5baa6bba28e5bd62ea1b1a46cbb4a8d))
* **analytics:** scope freshness metadata to database ([2778c48](https://github.com/nemirlev/zenmoney-export/commit/2778c48f602ac65707d19f73514bc1775211006a))
* **analytics:** validate budget report scope ([be5169e](https://github.com/nemirlev/zenmoney-export/commit/be5169ece47a7bb916510cdb52147503ac5c6065))
* **docker:** remove docker network on mcp service ([6582904](https://github.com/nemirlev/zenmoney-export/commit/658290476080bbef5c3f52e90815ec06245c66fb))
* **docker:** reuse exporter database network ([6ee3bdb](https://github.com/nemirlev/zenmoney-export/commit/6ee3bdb8ff2ae430ec118757b24c6c995a7da5db))
* **mcp-ui:** log initialization failures ([3535785](https://github.com/nemirlev/zenmoney-export/commit/3535785bc0434b84152fb19cfd655494620af726))
* **mcp-ui:** log number formatting failures ([160d443](https://github.com/nemirlev/zenmoney-export/commit/160d443f5c4e8cb6aeb3f3806fc2a1bd8ddba3ae))
* **mcp-ui:** use Object.hasOwn for response ids ([bc2e5ce](https://github.com/nemirlev/zenmoney-export/commit/bc2e5ceaa80a7d98780b847a919350710aced1d7))
* **mcp:** add static table header ([0eb0b2d](https://github.com/nemirlev/zenmoney-export/commit/0eb0b2d9146fe55a4bd739c60f0c589a61f81d76))
* **mcp:** disclose truncated category rows ([c3e8ded](https://github.com/nemirlev/zenmoney-export/commit/c3e8dedbf33a379aeadcd88ccb8d458df89b2c62))
* **mcp:** honor chart presentation contracts ([70d913a](https://github.com/nemirlev/zenmoney-export/commit/70d913a209409cfc7177daef3c1a54feb85798c7))
* **mcp:** parse integer limits without narrowing ([b8046c1](https://github.com/nemirlev/zenmoney-export/commit/b8046c1a50ef2d0c9e28d1efd8bac1cbeb4b3f31))
* **mcp:** use native status output ([4efdaf1](https://github.com/nemirlev/zenmoney-export/commit/4efdaf170d8f4ced140ec85138264f091ce98de7))
* **postgres:** make analytics snapshots consistent ([1de1c7f](https://github.com/nemirlev/zenmoney-export/commit/1de1c7fa9fd5c425684b8aba3ed4f672dfc72c3c))
* **zenmcp:** harden request security ([808be94](https://github.com/nemirlev/zenmoney-export/commit/808be945d162b9fa7f136080d7ed91a40d40e038))


### 🚜 Refactor

* **analytics:** split chart data mapping ([cace4e9](https://github.com/nemirlev/zenmoney-export/commit/cace4e9ff6338991f25b80b52d95be1841c98418))
* **analytics:** split chart normalization ([3accb54](https://github.com/nemirlev/zenmoney-export/commit/3accb543b01cf0a7d7ad9be330c18b368efd0cbb))
* **analytics:** split chart presentation ([e193fc8](https://github.com/nemirlev/zenmoney-export/commit/e193fc8bf4bacb806f07d7b4a370b740a0ffa56e))
* **analytics:** split chart validation ([8e379fe](https://github.com/nemirlev/zenmoney-export/commit/8e379fe63e140acb57e596ae24367dc46538a03c))
* **config:** split MCP validation ([dee125f](https://github.com/nemirlev/zenmoney-export/commit/dee125fe1a4759805be1179c2d49fe5910ae8315))
* **mcp-ui:** brace line segment reset ([8dd7a16](https://github.com/nemirlev/zenmoney-export/commit/8dd7a1646122318c1462d928a7b8f2a5e7db3e7b))
* **mcp-ui:** clarify chart mode update scope ([dfeed77](https://github.com/nemirlev/zenmoney-export/commit/dfeed77596bc897436e5aaf1060b455eafba2d24))
* **mcp-ui:** normalize series with object spread ([cce6f99](https://github.com/nemirlev/zenmoney-export/commit/cce6f9965e0949728307fe95de410c32becee36d))
* **mcp-ui:** remove unused tool call bridge ([1247528](https://github.com/nemirlev/zenmoney-export/commit/12475287332b1948b59763eb85d6c5906d6058ac))
* **mcp:** reuse user scope description ([776796d](https://github.com/nemirlev/zenmoney-export/commit/776796d5487b105db6511107dbedd9abf4821c62))
* **postgres:** split analytics user loading ([428bc26](https://github.com/nemirlev/zenmoney-export/commit/428bc2695cf5764435de45f2b86d7168b0c6e6a7))
* **postgres:** split budget progress loading ([22bccf2](https://github.com/nemirlev/zenmoney-export/commit/22bccf243a5e61c9a8a15f5b22df40ed080d5145))
* **postgres:** split spending summary loading ([72479d7](https://github.com/nemirlev/zenmoney-export/commit/72479d7972c80cbb51ee5cbb66cb28d09d18bad5))
* **postgres:** split transaction search loading ([0c8e905](https://github.com/nemirlev/zenmoney-export/commit/0c8e905c28d302fc9e18fa68cce66c2e9a0e179c))


### 📚 Documentation

* **mcp:** add architecture and deployment guide ([ec340c8](https://github.com/nemirlev/zenmoney-export/commit/ec340c8cdd3f6fbe101e20b28464f4589db66b60))
* **mcp:** add read-only quick start ([97fc875](https://github.com/nemirlev/zenmoney-export/commit/97fc875633f4216105d1eea9d6319905b80a62c9))
* **mcp:** describe shared database user scope ([6169e68](https://github.com/nemirlev/zenmoney-export/commit/6169e6874f1a345ddb225488cc0d87bf7aa5aac3))
* **mcp:** document Compose and Codex setup ([17c2f19](https://github.com/nemirlev/zenmoney-export/commit/17c2f196b10b7e2ebfe17f54653b8c9665ca92b4))
* **mcp:** explain embedded chart import ([524f481](https://github.com/nemirlev/zenmoney-export/commit/524f481291a5f939be9070472138ebbc2d323228))
* **mcp:** preserve existing local environment ([4c6500a](https://github.com/nemirlev/zenmoney-export/commit/4c6500a6997d0e7abd6610137fec1def060b7110))
* **readme:** add MCP badge ([7dec946](https://github.com/nemirlev/zenmoney-export/commit/7dec94651a089882ad96f714ef6e9e138e417618))


### 🧪 Testing

* **postgres:** cover multi-user currency scope ([680a3d6](https://github.com/nemirlev/zenmoney-export/commit/680a3d6f2e08680a725014178eda14affe7be1e9))

## [2.1.4](https://github.com/nemirlev/zenmoney-export/compare/v2.1.3...v2.1.4) (2026-08-24)


### ⚙️ Miscellaneous Tasks

* **deps:** update testcontainers and transitive dependencies ([e83be20](https://github.com/nemirlev/zenmoney-export/commit/e83be204b05b8c01508889ed76fcbfbfbbb7b713))

## [2.1.3](https://github.com/nemirlev/zenmoney-export/compare/v2.1.2...v2.1.3) (2026-08-24)


### ⚙️ Miscellaneous Tasks

* **deps:** bump github.com/moby/go-archive from 0.2.0 to 0.3.0 ([#29](https://github.com/nemirlev/zenmoney-export/issues/29)) ([8c83321](https://github.com/nemirlev/zenmoney-export/commit/8c83321bd6e25520e947cf03c9afe734f33cc8b3))
* **deps:** bump golang.org/x/crypto from 0.48.0 to 0.52.0 ([#28](https://github.com/nemirlev/zenmoney-export/issues/28)) ([fb7d708](https://github.com/nemirlev/zenmoney-export/commit/fb7d708ab7471bcc8e49cc247e8d808704c53be6))

## [2.1.2](https://github.com/nemirlev/zenmoney-export/compare/v2.1.1...v2.1.2) (2026-08-24)


### 🧪 Testing

* **postgres:** run compatibility checks with testcontainers ([cfe92b9](https://github.com/nemirlev/zenmoney-export/commit/cfe92b9c4df9f4cbe491f0249252191d32922379))
* regenerate interface mocks with mockery v3 ([fd6afb8](https://github.com/nemirlev/zenmoney-export/commit/fd6afb82db5577ee9c7d55c0caf454cb41aa59a2))

## [2.1.1](https://github.com/nemirlev/zenmoney-export/compare/v2.1.0...v2.1.1) (2026-08-24)


### 🐛 Bug Fixes

* **ci:** remove codeql from configs fot use github deafult ([f3ad8dd](https://github.com/nemirlev/zenmoney-export/commit/f3ad8dd21fffc2c87fd8ec8972a1f0501049c1dd))
* **sync:** persist actual synchronization type ([322d45d](https://github.com/nemirlev/zenmoney-export/commit/322d45d912eea51dcaeee192e096aa6e4dd48389))


### 🚜 Refactor

* **postgres:** consolidate persistence helpers ([5261178](https://github.com/nemirlev/zenmoney-export/commit/5261178236a5ae064e2defd23a53839d1a9a27f9))
* **postgres:** rename sync lock connector ([f78439f](https://github.com/nemirlev/zenmoney-export/commit/f78439f83371d1f42a5bffb6673f0b8da6b7e9c9))
* **postgres:** simplify response persistence ([35bdce4](https://github.com/nemirlev/zenmoney-export/commit/35bdce42b759ed7f19f36f998be38c69f02ff35c))
* rename sync lock interface ([119fe9b](https://github.com/nemirlev/zenmoney-export/commit/119fe9b369cefc02a8940d3a5695e2cc0b210f00))


### 🧪 Testing

* **cmd:** simplify sync cleanup scenarios ([da0e5f1](https://github.com/nemirlev/zenmoney-export/commit/da0e5f139d39f461e5f7b1f9540101e52c76fe00))
* **postgres:** consolidate shared fixtures ([ae49110](https://github.com/nemirlev/zenmoney-export/commit/ae49110fef5313f0f4282beab6d37b24b1c6c5cf))


### 📦 Build System

* **docker:** upgrade compose to PostgreSQL 18 ([c5c15c7](https://github.com/nemirlev/zenmoney-export/commit/c5c15c70fa8ae83f9843081e1c42644d486843f0))


### 👷 Continuous Integration

* pin workflow actions to commit SHAs ([2167181](https://github.com/nemirlev/zenmoney-export/commit/216718130b2e8614998cde1776f0b63af7b8ab7f))

## [2.1.0](https://github.com/nemirlev/zenmoney-export/compare/v2.0.3...v2.1.0) (2026-08-24)


### 🚀 Features

* migrate to zenmoney sdk v3 ([e041e01](https://github.com/nemirlev/zenmoney-export/commit/e041e0161564c998922b3e0649cd8f43f0db6543))
* **postgres:** add transaction copy write mode ([6623ae3](https://github.com/nemirlev/zenmoney-export/commit/6623ae35350cc61f602c2112f0b32ffa9ef66264))
* **postgres:** chunk sync batches ([2433852](https://github.com/nemirlev/zenmoney-export/commit/2433852ffc1213901e25484ba10197e442817c3d))
* **postgres:** use analytical storage types ([f5688c9](https://github.com/nemirlev/zenmoney-export/commit/f5688c911e1b6e1653ea3c52bcf8f7fa090c1cf9))
* **sync:** serialize postgres synchronization ([521edb9](https://github.com/nemirlev/zenmoney-export/commit/521edb9c81ac058dcf9fffe956b122b18aa5cf67))


### 🐛 Bug Fixes

* **config:** align CLI and configuration contract ([5e252ad](https://github.com/nemirlev/zenmoney-export/commit/5e252ad9a715180523bdb6fa124b3707422e8f27))
* **docker:** build exporter with matching migrations ([edf6ab2](https://github.com/nemirlev/zenmoney-export/commit/edf6ab23d6b3d8db2f25b16fe930ec93a6f43a1a))
* **docker:** exclude secrets from build context ([fc24642](https://github.com/nemirlev/zenmoney-export/commit/fc24642b96e999bcee0b297b14368a995f6476cb))
* **logging:** install configured slog logger ([9a0d7cd](https://github.com/nemirlev/zenmoney-export/commit/9a0d7cd48eb4ede44bddfa09a490dab6e4dfb9d7))
* **migrations:** drop enum types on rollback ([e5409d4](https://github.com/nemirlev/zenmoney-export/commit/e5409d43333653800f7ef05ed4419ac41b8c9b8b))
* **postgres:** format dates independently of datestyle ([36b32f6](https://github.com/nemirlev/zenmoney-export/commit/36b32f655e2c0a914be7319fe3853825e36dd108))
* **postgres:** keep public batch saves atomic ([40b2e47](https://github.com/nemirlev/zenmoney-export/commit/40b2e47082d7b330f3a6c6fbb0008e15f15eb40d))
* **postgres:** normalize UUIDs before copy dedup ([d03bba1](https://github.com/nemirlev/zenmoney-export/commit/d03bba19462c12f42de98b3dfe36b3458ea9fe8b))
* **postgres:** reject budget deletion objects ([f9a4293](https://github.com/nemirlev/zenmoney-export/commit/f9a42932973d94ad100cd8368f32964acef1bbb4))
* **postgres:** save sync responses atomically ([b14e4eb](https://github.com/nemirlev/zenmoney-export/commit/b14e4eb4c21f0578a2e0a05eea4b46eb66340ab7))
* **postgres:** upsert budgets by natural key ([ff5e562](https://github.com/nemirlev/zenmoney-export/commit/ff5e562dbea1722a473e4b2489c8397d1f8416a8))
* **sync:** handle daemon lifecycle gracefully ([78e2bd8](https://github.com/nemirlev/zenmoney-export/commit/78e2bd889741c8e0098fba4097a2dba21b3c45e6))
* **sync:** honor entity selection ([c61dc7c](https://github.com/nemirlev/zenmoney-export/commit/c61dc7c3e0959b36e9299808a209b84cc9259059))
* **sync:** isolate advisory lock connection ([254cf5f](https://github.com/nemirlev/zenmoney-export/commit/254cf5fdd1b0e7ef8df1979fcbd1320868837755))
* **sync:** make API response limit configurable ([9b032ac](https://github.com/nemirlev/zenmoney-export/commit/9b032acf0dfbb4099886b0702d3b702862aff252))
* **sync:** report dry-run changes ([8e61a22](https://github.com/nemirlev/zenmoney-export/commit/8e61a223bd488901d0834bde0d01b638f0be025d))
* **sync:** resume only from completed runs ([7421e8f](https://github.com/nemirlev/zenmoney-export/commit/7421e8f5fe3243c06ea9aea2d38765d7079bdc84))


### 🚜 Refactor

* adopt modern Go helpers ([4a37ebe](https://github.com/nemirlev/zenmoney-export/commit/4a37ebede6417d79e3cef3d2bebb3bb59f5cf724))


### 📚 Documentation

* document sdk v3 migration ([5896534](https://github.com/nemirlev/zenmoney-export/commit/5896534b7456a0ec86cc0d16f9099db90e6d9852))
* replace go report card badge ([3ac2597](https://github.com/nemirlev/zenmoney-export/commit/3ac2597513b91d5604e7526a2c0a273ab8a88659))
* require PostgreSQL 16 or newer ([42800e0](https://github.com/nemirlev/zenmoney-export/commit/42800e0b89987b8c3266cd1ced3c293ca4dbeb09))


### 📦 Build System

* **docker:** harden local postgres stack ([66e9f07](https://github.com/nemirlev/zenmoney-export/commit/66e9f077ff65c96ee0504adeb89f0d56feb37a45))
* upgrade to Go 1.27 ([3ca560d](https://github.com/nemirlev/zenmoney-export/commit/3ca560dded5d3a2600c4c8df23864a3b018d9d21))


### 👷 Continuous Integration

* configure manual CodeQL build ([c76aea1](https://github.com/nemirlev/zenmoney-export/commit/c76aea19f3f070d6cbff8cc533fa955271506d51))
* improve release changelog formatting ([1dc95bd](https://github.com/nemirlev/zenmoney-export/commit/1dc95bda52e9bada1e5dc6833368074e6986d354))
* migrate releases to release please ([f438a4d](https://github.com/nemirlev/zenmoney-export/commit/f438a4d2372ae4a54dc8de0d8bd1f04c7340b846))
* pin release actions to commit SHAs ([a6d7d89](https://github.com/nemirlev/zenmoney-export/commit/a6d7d899fc28577e79d67e4c93ec147b10254162))
* restrict workflow token permissions ([4c63c49](https://github.com/nemirlev/zenmoney-export/commit/4c63c4908a6f16ce5430b428bd076c2cf1c67d25))
* support golangci-lint 2.13 ([48376f6](https://github.com/nemirlev/zenmoney-export/commit/48376f692c8b90731d72f31d0795a139a4f175ab))
* update GitHub Actions ([6b1a603](https://github.com/nemirlev/zenmoney-export/commit/6b1a60373554daf7489a574a5b76c90d208c4678))
* upgrade release please action to v5 ([4524127](https://github.com/nemirlev/zenmoney-export/commit/452412773ebd4cf0c519cb78c8da1481a7308a1e))


### ⚙️ Miscellaneous Tasks

* **deps:** bump github.com/jackc/pgx/v5 from 5.8.0 to 5.9.2 ([#24](https://github.com/nemirlev/zenmoney-export/issues/24)) ([1f81572](https://github.com/nemirlev/zenmoney-export/commit/1f815725e33f18531e275e9cd2703f41868dd700))
* **deps:** update Go modules ([6b7391a](https://github.com/nemirlev/zenmoney-export/commit/6b7391a0cc5eef054b70fb6bd0d3216cc8c15061))

## [2.0.2] - 2026-03-07

### 🐛 Bug Fixes

- Update Docker image badge link in README
- *(ci)* Exclude mocks from test coverage

### 📚 Documentation

- Update API token source in Quick Start section (#19)
## [2.0.1] - 2025-02-27

### 🚀 Features

- Update config and docker setup
## [2.0.0] - 2025-02-27

### 🚀 Features

- Добавлены тесты для логгера
- Добавлены моки
- Добавлены тесты для функций create, uodate и delete в БД
- Update ClickHouse connection handling
- Add new structure and base CLI
- Refactor command structure and add config support
- Add commands for check, config, export, sync
- Add PostgreSQL setup and initial migrations
- Add usage info to root command
- *(database)* Enhance schema with new fields
- *(migrations)* Add 'force' to sync_type enum
- Add storage interface and factory function
- Add PostgreSQL storage implementation
- Update init scripts for new tables
- Use postgres package for storage creation
- Add PostgreSQL storage and CRUD operations
- Update .gitignore to include build directory
- *(config)* Update DBConfig comment for clarity
- *(sync)* Enhance sync process and database handling
- Remove unused command files
- Update default sync entities option
- Update to version 2 structure
- Remove date flags from sync options
- Remove date options from sync command
- Add mocks
- Add interface for pgxpool.Pool

### 🐛 Bug Fixes

- Improve sync condition checks
- Update container names for clarity
- Move GetReminder function to a new file
- Update Docker platforms for release workflow

### 💼 Other

- Добавлена зависимость github.com/stretchr/objx v0.5.2

### 🚜 Refactor

- Delete all structure
- Rename config file constant
- Move factory comment up to function
- Rename package and update struct names
- Separate postgresql methods
- Sync status tracking in Save method
- Command structure and sync logic
- Rename Postgres compose file

### 🧪 Testing

- Add unit tests for storage creation
- Add account management tests
- Add batch tests for database save functions
- Add budget management tests
- Add comprehensive database tests

### ⚙️ Miscellaneous Tasks

- Update dependencies in go.mod and go.sum
- Update dependencies to latest versions
- Update README for ZenMoney Export
- Update Go version and dependencies
- Add changelog and code of conduct
- Full update ci/cd for working proposal
- Update release workflow and changelog generation
- Clean up extra files in release workflow
- Update release workflow cleanup step
## [1.4.2] - 2024-05-13

### 🐛 Bug Fixes

- После рефакторинга не проходило сохранение, исправил ошибку

### 💼 Other

- Добавил описание методов в пакете БД и clickhouse

### 🚜 Refactor

- Упростил код методов `saveX` и убрал дублирование
## [1.4.1] - 2024-05-13

### 🚀 Features

- Добавил логирование Debug
- *(log)* Добавил логирование в метод `executeBatch` clickhouse
- Добавил логирование для функции `runSyncAndSave`

### 🚜 Refactor

- Изменил `log.fatal` в сохранение на ошибки и добавил свой лог
- Убрал передачу переменных в методы БД - перенес в структуры
- Логи статуса импорта в БД поменял на сообщения в консоль
- В `Clickhouse.connect` заменил вывод в консоль на лог
- Перенес БД драйвер из параметров функции в `func receivers`
## [1.4.0] - 2024-05-12

### 🚀 Features

- Добавил подробный вывод в консоли статуса экспорта в БД

### 💼 Other

- Обновил версии пакетов

### 🚜 Refactor

- Переместил реализацию БД в `internal`, переписал интерфейс
- Вынес логику пакетной вставки в отдельную функцию
- Сделал разделение статуса в выводе консоли на zenmoney и БД

### ⚙️ Miscellaneous Tasks

- Обновил условия запуска тестов
## [1.3.0] - 2024-05-11

### 💼 Other

- Миграции для postgresql и docker-compose для тестирования (#9)
- Добавил пакет для удобного логирования (#12)

### 🚜 Refactor

- Переместил категорию с миграциями clickhouse в отдельную директорию (#10)
- Перенес конфигурирование переменных в отдельный пакет (#11)

### ⚙️ Miscellaneous Tasks

- Добавил возможность генерировать changelog
- Изменил тригер для создания артефактов релиза
## [1.2.1] - 2024-04-29

### 🚀 Features

- Add buildx for multistage build

### 🐛 Bug Fixes

- Docker build platform
- Build multiimage
- Return build without matrix
- Remove darwin
## [1.2.0] - 2024-04-29

### 🚀 Features

- Create ci for push feature (lint, test, build) (#4)

### 🐛 Bug Fixes

- Brache name on .github actions
- Get version name on github actions
- Удалил linux/riscv64 так как не поддерживается alpine
- Исправил название образа
- Исправил токен на персональный
- Repo name
- Add get version to workflow

### 💼 Other

- Github actions for test, lint code and build multiplatform images
- Remove pre-build release
## [1.1.0] - 2023-12-16

### 🚀 Features

- Добавлены Docker-метрики и ссылки на Docker Hub

### 🐛 Bug Fixes

- Изменить тип столбца color в таблице tag
- Обновлены настройки подключения к ClickHouse
- Обновлен go.sum
## [1.0.0] - 2023-12-09
