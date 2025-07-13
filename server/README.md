# Hurry Curry! Server (and others)

## Building

- Requires a rust toolchain with the version specified `/rust-toolchain`
- Run `cargo build`

The server needs the [game data](../data/README.md) to function. Release builds
only check typical system installation paths or the windows registry. Debug
builds (without `--release`) will also check for a `data` folder in the working
directory.
