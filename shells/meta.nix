{ lib, ... }:

{
  systems = [
    "x86_64-linux"
    "aarch64-linux"
  ];

  specialArgs = {
    inherit lib;
  };
}
