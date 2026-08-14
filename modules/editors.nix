{ ... }:
{
  # Keep editor defaults inert until a target-specific cutover. The live VS
  # Code settings target remains mixed state until Phase 3 validates it.
  xdg.configFile."dotfiles/editor/vimrc".source = ../files/editor/vimrc;
}
