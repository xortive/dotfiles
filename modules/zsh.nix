{ ... }:
{
  # These are inactive source fragments. Do not make Home Manager own .zshrc
  # until a target-specific cutover has been approved.
  xdg.configFile."dotfiles/zsh/personal.zsh".source = ../files/zsh/personal.zsh;
  xdg.configFile."dotfiles/zsh/jj-guard.zsh".source = ../files/zsh/jj-guard.zsh;
  xdg.configFile."dotfiles/zsh/p10k.zsh".source = ../files/zsh/p10k.zsh;
}
