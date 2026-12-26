{ pkgs, ... }:
{
  packages = with pkgs; [
    wayland
    libxkbcommon
    libdecor
    libglvnd
  ];
  env.SDL_VIDEODRIVER = "wayland";

  languages.python = {
    enable = true;
    version = "3.13";
    manylinux.enable = true;
    venv.enable = true;
    uv = {
      enable = true;
      sync.enable = true;
    };
  };
}
