{ ... }:
{
  # Homebrew remains the installer. This is intentionally an empty, safe
  # declaration until a machine's captured inventory has been reviewed.
  homebrew = {
    enable = true;
    onActivation = {
      autoUpdate = false;
      upgrade = false;
      cleanup = "none";
    };
    taps = [ ];
    brews = [ ];
    casks = [ ];
  };
}
