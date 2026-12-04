# macOS settings (`defaults write`).
{
  system.defaults = {
    dock = {
      autohide = true;
      orientation = "left";
      tilesize = 46;
      magnification = false;
      largesize = 16;
      show-recents = false;
      # Bottom-right hot corner: Mission Control
      wvous-br-corner = 2;
    };

    NSGlobalDomain = {
      KeyRepeat = 2;
      InitialKeyRepeat = 15;
      # Repeat keys instead of showing the accent picker
      ApplePressAndHoldEnabled = false;
    };
  };

  system.keyboard = {
    enableKeyMapping = true;
    remapCapsLockToControl = true;
  };
}
