{ systemVersion, ... }:
{
  imports = [
    ./modules
    ./users
    ./groups.nix
    ./paths.nix
  ];

  # Allow unfree packages globally (NVIDIA, etc.)
  nixpkgs.config = {
    allowUnfree = true;
    permittedInsecurePackages = [
      "clion-2026.2.4.1"
      "rider-2026.2.4"
    ];
  };

  # System version - inherited from flake.nix
  system.stateVersion = systemVersion;
}
