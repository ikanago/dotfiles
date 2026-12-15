# OpenAI Codex CLI, work only.
{
  host,
  lib,
  pkgs,
  ...
}:
lib.mkIf (host.profile == "work") {
  # The codex binary itself comes from the Homebrew cask in nix/hosts/work.nix.

  home.activation.codexApprovals =
    let
      python = pkgs.python3.withPackages (ps: [ ps.tomlkit ]);
    in
    lib.hm.dag.entryAfter [ "writeBoundary" ] ''
      run ${python}/bin/python - "$HOME/.codex/config.toml" <<'PY'
      import sys
      from pathlib import Path
      from tempfile import NamedTemporaryFile

      import tomlkit

      # Codex writes its own settings here, so update only the approval keys.
      path = Path(sys.argv[1]).resolve()
      original = path.read_bytes().decode("utf-8") if path.exists() else ""
      settings = tomlkit.parse(original)
      settings["approval_policy"] = "on-request"
      settings["approvals_reviewer"] = "auto_review"
      updated = tomlkit.dumps(settings)

      if updated != original:
          path.parent.mkdir(parents=True, exist_ok=True)
          with NamedTemporaryFile(dir=path.parent, delete=False) as temp:
              replacement = Path(temp.name)
              try:
                  temp.write(updated.encode("utf-8"))
                  temp.close()
                  replacement.replace(path)
              finally:
                  replacement.unlink(missing_ok=True)
      PY
    '';

  my.human.aliases.cx = "codex";
}
