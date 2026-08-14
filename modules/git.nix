{ ... }:
{
  # This include is inert until a reviewed .gitconfig cutover chooses to include
  # it. It contains no user identity, work URL, certificate path, or hook.
  xdg.configFile."dotfiles/git/personal.gitconfig".source = ../files/git/personal.gitconfig;
}
