# herdr-app itself is a Homebrew cask (see nix/darwin/homebrew.nix).
# settings.json is not linked: the app rewrites it and its generated files.
{ link, ... }:
{
  xdg.configFile."herdr-app/keys.json".source = link "herdr-app/keys.json";
  xdg.configFile."herdr-app/themes/catppuccin-macchiato.json".source =
    link "herdr-app/themes/catppuccin-macchiato.json";
}
