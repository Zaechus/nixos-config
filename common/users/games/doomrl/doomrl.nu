def doomrl [] {
  if not ('~/Games/doomrl-linux-x64-0997' | path exists) {
    if not ('~/Games/doomrl-linux-x64-0997.tar.gz' | path exists) {
      http get https://drl.chaosforge.org/file_download/32/doomrl-linux-x64-0997.tar.gz& | save -p ~/Games/doomrl-linux-x64-0997.tar.gz
    }
    tar -xf ~/Games/doomrl-linux-x64-0997.tar.gz -C ~/Games
    if ([~/.config/doomrl/config.lua, ~/.config/doomrl/keybindings.lua] | path exists | all {}) {
      open -r ~/.config/doomrl/config.lua | save -f ~/Games/doomrl-linux-x64-0997/config.lua
      open -r ~/.config/doomrl/keybindings.lua | save -f ~/Games/doomrl-linux-x64-0997/keybindings.lua
    }
  }
  cd ~/Games/doomrl-linux-x64-0997
  TERM=xterm steam-run ./doomrl -console
}
