{ ... }:
{
  imports = [
    ./zsh.nix
    ./git.nix
    ./editors.nix
    ./agents.nix
  ];

  # Only add packages that this repository explicitly owns. Native package
  # managers remain responsible for general developer tooling.
  home.packages = [ ];
}
