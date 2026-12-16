{ pkgs, ... }: {
  programs.vscode = {
    enable = true;

    profiles.default.userSettings = {
      # rust-analyzer needs the standard library sources for completion and
      # go-to-definition on `std`/`core`/`alloc`. NixOS's `rustc` doesn't ship
      # the `rust-src` component, so pass the source path directly to the
      # rust-analyzer server process (the extension's bundled binary reads
      # `RUST_SRC_PATH`).
      "rust-analyzer.server.extraEnv" = {
        RUST_SRC_PATH = "${pkgs.rustPlatform.rustLibSrc}";
      };

      "workbench.secondarySideBar.defaultVisibility" = "hidden";
      "workbench.iconTheme" = "vscode-icons";
      "workbench.colorTheme" = "Flexoki Dark Blue";

      # JetBrains Mono Nerd Font (nerd-fonts.jetbrains-mono), editor + terminal.
      "editor.fontFamily" = "JetBrainsMono Nerd Font";
      "terminal.integrated.fontFamily" = "JetBrainsMono Nerd Font";

      "editor.formatOnSave" = true;
      "editor.acceptSuggestionOnCommitCharacter" = false;
      "editor.inlineSuggest.enabled" = false;

      # Pylance type-checking: "standard" enables the standard set of type
      # checking rules (as opposed to "off" or "strict").
      "python.analysis.typeCheckingMode" = "standard";
    };

    # Remap every default keybinding that differs between Windows and Linux to
    # the Windows binding. For each command: add the Windows key, remove the
    # Linux key (a leading `-` on the command removes a binding).
    profiles.default.keybindings = [
      # --- Basic editing ---------------------------------------------------
      # Copy Line Down: Windows Shift+Alt+Down (Linux Ctrl+Shift+Alt+Down)
      {
        key = "shift+alt+down";
        command = "editor.action.copyLinesDownAction";
        when = "editorTextFocus && !editorReadonly";
      }
      {
        key = "ctrl+shift+alt+down";
        command = "-editor.action.copyLinesDownAction";
      }

      # Copy Line Up: Windows Shift+Alt+Up (Linux Ctrl+Shift+Alt+Up)
      {
        key = "shift+alt+up";
        command = "editor.action.copyLinesUpAction";
        when = "editorTextFocus && !editorReadonly";
      }
      {
        key = "ctrl+shift+alt+up";
        command = "-editor.action.copyLinesUpAction";
      }

      # Insert Cursor Below: Windows Ctrl+Alt+Down (Linux Shift+Alt+Down)
      {
        key = "ctrl+alt+down";
        command = "editor.action.insertCursorBelow";
        when = "editorTextFocus && !editorReadonly";
      }
      {
        key = "shift+alt+down";
        command = "-editor.action.insertCursorBelow";
      }

      # Insert Cursor Above: Windows Ctrl+Alt+Up (Linux Shift+Alt+Up)
      {
        key = "ctrl+alt+up";
        command = "editor.action.insertCursorAbove";
        when = "editorTextFocus && !editorReadonly";
      }
      {
        key = "shift+alt+up";
        command = "-editor.action.insertCursorAbove";
      }

      # Toggle Block Comment: Windows Shift+Alt+A (Linux Ctrl+Shift+A)
      {
        key = "shift+alt+a";
        command = "editor.action.blockComment";
        when = "editorTextFocus && !editorReadonly";
      }
      {
        key = "ctrl+shift+a";
        command = "-editor.action.blockComment";
      }

      # --- Rich languages --------------------------------------------------
      # Format Document: Windows Shift+Alt+F (Linux Ctrl+Shift+I)
      {
        key = "shift+alt+f";
        command = "editor.action.formatDocument";
        when = "editorTextFocus && !editorReadonly";
      }
      {
        key = "ctrl+shift+i";
        command = "-editor.action.formatDocument";
      }

      # Peek Definition: Windows Alt+F12 (Linux Ctrl+Shift+F10)
      {
        key = "alt+f12";
        command = "editor.action.peekDefinition";
        when = "editorTextFocus";
      }
      {
        key = "ctrl+shift+f10";
        command = "-editor.action.peekDefinition";
      }

      # --- Navigation ------------------------------------------------------
      # Go Back: Windows Alt+Left (Linux Ctrl+Alt+-)
      {
        key = "alt+left";
        command = "workbench.action.navigateBack";
        when = "!inQuickOpen";
      }
      {
        key = "ctrl+alt+-";
        command = "-workbench.action.navigateBack";
      }

      # Go back in Quick Input: Windows Alt+Left (Linux Ctrl+Alt+-)
      {
        key = "alt+left";
        command = "workbench.action.quickInputBack";
        when = "inQuickOpen";
      }
      {
        key = "ctrl+alt+-";
        command = "-workbench.action.quickInputBack";
      }

      # Go Forward: Windows Alt+Right (Linux Ctrl+Shift+-)
      {
        key = "alt+right";
        command = "workbench.action.navigateForward";
      }
      {
        key = "ctrl+shift+-";
        command = "-workbench.action.navigateForward";
      }

      # --- Editor/window management ----------------------------------------
      # Close Editor: Ctrl+W closes the current tab (Ctrl+F4 also works, as on Windows)
      {
        key = "ctrl+w";
        command = "workbench.action.closeActiveEditor";
      }
      {
        key = "ctrl+f4";
        command = "workbench.action.closeActiveEditor";
      }

      # --- File management --------------------------------------------------
      # Save All: Windows Ctrl+K S (Linux unbound)
      {
        key = "ctrl+k s";
        command = "saveAll";
      }

      # --- Display ----------------------------------------------------------
      # Show Output: Windows Ctrl+Shift+U (Linux Ctrl+K Ctrl+H)
      {
        key = "ctrl+shift+u";
        command = "workbench.action.output.toggleOutput";
      }
      {
        key = "ctrl+k ctrl+h";
        command = "-workbench.action.output.toggleOutput";
      }

      # Quick Open View: Windows Ctrl+Q (Linux unbound)
      {
        key = "ctrl+q";
        command = "workbench.action.quickOpenView";
      }

      # --- Chat -------------------------------------------------------------
      # Open chat in agent mode: Windows Ctrl+Shift+I (Linux Ctrl+Shift+Alt+I)
      {
        key = "ctrl+shift+i";
        command = "workbench.action.chat.openagent";
      }
      {
        key = "ctrl+shift+alt+i";
        command = "-workbench.action.chat.openagent";
      }
    ];
  };
}
