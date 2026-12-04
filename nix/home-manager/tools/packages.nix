# CLI tools that need no configuration, aliases or environment variables.
# Give a tool its own file under tools/ once it needs any of them.
{ pkgs, ... }:
let
  # Expose a single GNU command without shadowing the BSD userland.
  only =
    name: pkg: bin:
    pkgs.runCommand name { } ''
      mkdir -p $out/bin
      ln -s ${pkg}/bin/${bin} $out/bin/${name}
    '';
in
{
  home.packages = with pkgs; [
    argocd
    ast-grep
    awscli2
    bat
    cloudflared
    cmake
    curl
    deno
    duckdb
    elan
    exiftool
    fd
    gnupg
    hexyl
    htop
    hyperfine
    imagemagick
    jq
    just
    k9s
    kubectl
    kubernetes-helm
    kustomize
    nodejs_26
    pinentry_mac
    pnpm
    procs
    scc
    shellcheck
    tfenv
    tflint
    shfmt
    tmux
    tokei
    yq-go
    yubikey-manager
    (only "gsed" gnused "sed")
    (only "timeout" coreutils "timeout")
  ];
}
