{
  description = "A devShell example";

  inputs = {
    nixpkgs.url      = "github:NixOS/nixpkgs/nixos-unstable";
    rust-overlay.url = "github:oxalica/rust-overlay";
    flake-utils.url  = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, rust-overlay, flake-utils, ... }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        overlays = [ (import rust-overlay) ];
        pkgs = import nixpkgs {
          inherit system overlays;
          config.allowUnfree = true;
          config.permittedInsecurePackages = [
            "python3.14-ecdsa-0.19.2"
          ];
        };
      in
      {
        devShells.default = with pkgs; mkShell rec {
          buildInputs = [
            (rust-bin.beta.latest.default.override {
              targets = [ "thumbv7em-none-eabihf" ];
            })
          ];

          nativeBuildInputs = with pkgs; [
          ];

          packages = with pkgs; [
            rust-analyzer
            tio 
            adafruit-nrfutil
            pkgs.pkgsCross.arm-embedded.buildPackages.binutils
            gdb
          ];

          shellHook = ''
          '';
        };
      }
    );
}
