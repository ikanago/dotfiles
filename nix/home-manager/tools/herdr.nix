{ pkgs, link, ... }:
{
  home.packages = [ pkgs.herdr ];

  xdg.configFile."herdr/config.toml".source = link "herdr/config.toml";
}
