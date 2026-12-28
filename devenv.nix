{
  pkgs,
  ...
}:

let
  pico_sdk = pkgs.pico-sdk.override { withSubmodules = true; };
in
{
  packages = with pkgs; [
    git
    picotool
    tio

    cmake
    python3
    gcc-arm-embedded
  ];

  env = {
    PICO_SDK_PATH = "${pico_sdk}/lib/pico-sdk";
  };

  files."firmware/pico_sdk_import.cmake".source =
    "${pico_sdk}/lib/pico-sdk/external/pico_sdk_import.cmake";

}
