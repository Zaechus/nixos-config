{ username, ... }: { pkgs, ... }:

{
  users.users.${username} = {
    files.".config/doomrl/config.lua".source = ./config.lua;
    files.".config/doomrl/keybindings.lua".source = ./keybindings.lua;

    programs.nushell.extraConfig = builtins.readFile ./doomrl.nu;
  };

  programs.steam.extraPackages = with pkgs; [
    SDL
    SDL_image
    SDL_mixer
  ];
}
