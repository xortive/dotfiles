{ inputs, pkgs, ... }:
let
  marketplace = inputs.nix-vscode-extensions.extensions.${pkgs.stdenv.hostPlatform.system}.vscode-marketplace;
in
{
  # VS Code itself stays Homebrew/apt-owned. Home Manager 24.11 requires a
  # package value when its VS Code module is enabled, so this inert, uniquely
  # named compatibility executable satisfies that API without installing or
  # replacing the native VS Code application.
  programs.vscode = {
    enable = true;
    package = (pkgs.writeShellScriptBin "vscode-native-placeholder" ''
      echo "Use the Homebrew/apt-installed VS Code application." >&2
      exit 1
    '').overrideAttrs (_: {
      # The Home Manager 24.11 module reads these derivation attributes to
      # select VS Code's normal settings and extensions locations.
      pname = "vscode";
      version = "native";
    });
      extensions = with marketplace; [
        vscodevim.vim
        esbenp.prettier-vscode
        dbaeumer.vscode-eslint
        redhat.vscode-yaml
        golang.go
        # nix-vscode-extensions' current Terraform package has an upstream
        # patch mismatch; retain the reviewed Nixpkgs package until resolved.
        pkgs.vscode-extensions.hashicorp.terraform
        rust-lang.rust-analyzer
      ];

      userSettings = {
        "editor.minimap.enabled" = false;
        "editor.rulers" = [ 100 ];
        "editor.fontSize" = 12;
        "editor.suggestSelection" = "first";
        "editor.codeActionsOnSave" = { "source.fixAll.eslint" = "explicit"; };
        "editor.inlineSuggest.enabled" = true;
        "editor.largeFileOptimizations" = false;
        "editor.find.cursorMoveOnType" = false;
        "editor.hover.delay" = 100;
        "editor.multiCursorModifier" = "ctrlCmd";
        "files.trimTrailingWhitespace" = true;
        "workbench.editor.enablePreviewFromQuickOpen" = false;
        "workbench.editor.labelFormat" = "short";
        "search.useIgnoreFiles" = false;
        "git.mergeEditor" = true;
        "git.openRepositoryInParentFolders" = "always";
        "update.showReleaseNotes" = false;
        "terminal.integrated.scrollback" = 100000;
        "terminal.integrated.suggest.enabled" = false;
        "terminal.integrated.shellIntegration.decorationsEnabled" = "never";
        "diffEditor.ignoreTrimWhitespace" = true;
        "diffEditor.renderSideBySide" = true;
        "diffEditor.maxComputationTime" = 0;
        "[typescript]".editor.defaultFormatter = "esbenp.prettier-vscode";
        "[javascript]".editor.defaultFormatter = "esbenp.prettier-vscode";
        "[json]".editor.defaultFormatter = "esbenp.prettier-vscode";
        "[jsonc]".editor.defaultFormatter = "esbenp.prettier-vscode";
        "[markdown]".editor.defaultFormatter = "esbenp.prettier-vscode";
        "[yaml]".editor.defaultFormatter = "redhat.vscode-yaml";
        "[go]" = {
          editor.formatOnSave = true;
          editor.codeActionsOnSave = { "source.organizeImports" = "explicit"; };
          editor.snippetSuggestions = "none";
        };
        "[go.mod]" = {
          editor.formatOnSave = true;
          editor.codeActionsOnSave = { "source.organizeImports" = "explicit"; };
        };
        "[rust]".editor.defaultFormatter = "rust-lang.rust-analyzer";
        "[terraform]" = {
          editor.defaultFormatter = "hashicorp.terraform";
          editor.formatOnSave = true;
          editor.formatOnSaveMode = "file";
        };
        "[terraform-vars]" = {
          editor.defaultFormatter = "hashicorp.terraform";
          editor.formatOnSave = true;
          editor.formatOnSaveMode = "file";
        };
        "vim.easymotion" = true;
        "vim.surround" = true;
        "vim.autoindent" = true;
        "vim.incsearch" = true;
        "vim.useSystemClipboard" = true;
        "vim.useCtrlKeys" = true;
        "vim.hlsearch" = true;
        "vim.leader" = "<space>";
        "vim.handleKeys" = { "<C-a>" = false; "<C-f>" = false; };
        "vim.normalModeKeyBindingsNonRecursive" = [
          { before = [ "<leader>" "w" ]; commands = [ ":w" ]; }
          { before = [ "<C-n>" ]; commands = [ ":nohl" ]; }
          { before = [ "<leader>" "f" ]; after = [ "<leader>" "<leader>" "s" ]; }
        ];
      };

      keybindings = [
        {
          key = "shift+enter";
          command = "workbench.action.terminal.sendSequence";
          args.text = "\u001b[27;5;13~";
          when = "terminalFocus";
        }
      ];
  };

  # Preserve the existing low-risk Vim fragment independently of VS Code.
  xdg.configFile."dotfiles/editor/vimrc".source = ../files/editor/vimrc;
}
