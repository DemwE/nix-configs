{ pkgs, config, ... }:
let
  toolchains = {
    # Toolchains
    cpp     = pkgs.custom.toolchain-cpp;
    rust    = pkgs.custom.toolchain-rust;
    python  = pkgs.custom.toolchain-python;
    dotnet  = pkgs.custom.toolchain-dotnet;
    nodejs  = pkgs.custom.toolchain-nodejs;
    bun     = pkgs.custom.toolchain-bun;
    # haskell = pkgs.custom.toolchain-haskell;
    nasm    = pkgs.custom.toolchain-nasm;
    esp     = pkgs.custom.toolchain-esp;
    php     = pkgs.custom.toolchain-php;
    r       = pkgs.custom.toolchain-r;
  };
in
{
  # ~/.toolchains/<name> → nix store derivation
  home.file = builtins.listToAttrs (builtins.map (name: {
    name = ".toolchains/${name}";
    value = { source = toolchains.${name}; };
  }) (builtins.attrNames toolchains));

  home.sessionPath = [
    "${config.home.homeDirectory}/.cargo/bin" # Rust
    "${config.home.homeDirectory}/.cabal/bin" # Haskell
  ] ++ (builtins.map (name: "${config.home.homeDirectory}/.toolchains/${name}/bin") (builtins.attrNames toolchains));
}