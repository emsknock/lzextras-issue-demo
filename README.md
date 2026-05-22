Steps to reproduce:
1. `nix develop` to get a minimal Rust toolchain.
2. `nix run` to run neovim.
3. `:e src/main.rs` to edit `main.rs`.
    - You will see the messages `Loaded rustaceanvim` and `Loaded rust-analyzer` as defined in [./init.lua:36].
    - Note that you do not see `Global handler called` from [./init.lua:25] nor is the `:Hello` function available as defined in [./init.lua:26].
4. Uncomment [./init.lua:50..55] and run neovim again.
    - You will now see `Global handler called` when editing `main.rs` and `:Hello` is defined.
