# Vendored mc-rs worldgen

Source: mc-rs commit `b3430d827639224ccd60210ac14d4be694fa0568`,
crate `crates/worldgen` (`https://github.com/haunterdev/mc-rs`).
License: GPL-3.0-or-later (verbatim `LICENSE` in `native/vendor/mc-rs/LICENSE`).

Only `src/` is copied. The crate manifest had its workspace-inherited `edition`
and `version` replaced with literals so it builds as a path dependency of the
MegaCraft native crate. Upstream tests and fixtures are not vendored.
