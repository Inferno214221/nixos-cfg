{}: let
  makeSeq = (shortcut: input: output: {
    "${shortcut} ${input}" = output;
    "${shortcut} ctrl-${input}" = output;
  });
  makeShiftSeq = (shortcut: input: output: {
    "${shortcut} ${input}" = output;
    "${shortcut} ctrl-${input}" = output;
    "${shortcut} shift-${input}" = output;
    "${shortcut} ctrl-shift-${input}" = output;
  });
in [
  # General
  {
    bindings = {
      escape = "menu::Cancel";
      f11 = "zed::ToggleFullScreen";
      "ctrl-=" = ["zed::IncreaseBufferFontSize" { persist = false; }];
      "ctrl-+" = ["zed::IncreaseBufferFontSize" { persist = false; }];
      "ctrl--" = ["zed::DecreaseBufferFontSize" { persist = false; }];
      ctrl-0 = ["zed::ResetBufferFontSize" { persist = false; }];
    };
  }

  {
    context = "menu";
    bindings = {
      up = "menu::SelectPrevious";
      down = "menu::SelectNext";
      tab = "menu::SelectNext";
      shift-tab = "menu::SelectPrevious";
    };
  }

  {
    context = "Workspace";
    bindings = {
      ctrl-s = "workspace::Save";
      ctrl-shift-s = "workspace::SaveAs";
      ctrl-n = "workspace::NewFile";
      ctrl-o = "workspace::Open";
      ctrl-shift-e = "tab_switcher::Toggle";
      ctrl-t = "workspace::NewFile";
      ctrl-shift-t = "pane::ReopenClosedItem";

      ctrl-shift-f = "text_finder::Toggle";
      ctrl-shift-h = ["pane::DeploySearch" { replace_enabled = true; }];

      alt-up = "workspace::ActivatePaneUp";
      alt-down = "workspace::ActivatePaneDown";
      alt-right = "workspace::ActivatePaneRight";
      alt-left = "workspace::ActivatePaneLeft";

      "ctrl-$" = "zed::OpenSettingsFile";
      ctrl-shift-n = "workspace::NewWindow";
      ctrl-shift-o = ["projects::OpenRecent" { create_new_window = false; }];
      ctrl-shift-w = "workspace::CloseProject";
      ctrl-space = "file_finder::Toggle";
      ctrl-shift-space = "command_palette::Toggle";
      ctrl-shift-u = "project_symbols::Toggle";

      ctrl-l = "workspace::ToggleLeftDock";
      "ctrl-;" = "workspace::ToggleRightDock";
      "ctrl-'" = "workspace::MoveFocusedPanelToPrevPosition";
      "ctrl-\"" = "workspace::MoveFocusedPanelToNextPosition";

      ctrl-e = "editor::ToggleFocus";
      ctrl-p = "project_panel::ToggleFocus";
      "ctrl-#" = "agent::ToggleFocus";
      "ctrl-`" = "terminal_panel::ToggleFocus";
      "ctrl-~" = "workspace::NewTerminal";
      "ctrl-shift-`" = "workspace::NewTerminal";
      ctrl-u = "outline_panel::ToggleFocus";
      ctrl-shift-g = "git_panel::ToggleFocus";
      ctrl-d = "debug_panel::ToggleFocus";
    };
  }

  {
    context = "Pane";
    bindings = {
      ctrl-tab = "pane::ActivateNextItem";
      ctrl-shift-tab = "pane::ActivatePreviousItem";

      ctrl-1 = ["pane::ActivateItem" 0];
      ctrl-2 = ["pane::ActivateItem" 1];
      ctrl-3 = ["pane::ActivateItem" 2];
      ctrl-4 = ["pane::ActivateItem" 3];
      ctrl-5 = ["pane::ActivateItem" 4];
      ctrl-6 = ["pane::ActivateItem" 5];
      ctrl-7 = ["pane::ActivateItem" 6];
      ctrl-8 = ["pane::ActivateItem" 7];
      ctrl-9 = ["pane::ActivateItem" 8];

      "ctrl-\\" = "pane::SplitRight";
      "ctrl-&" = "pane::SplitRight";

      "ctrl-|" = "pane::SplitDown";

      ctrl-w = ["pane::CloseActiveItem" { close_pinned = false; }];

      alt-c = "search::ToggleCaseSensitive";
      alt-w = "search::ToggleWholeWord";
      alt-r = "search::ToggleRegex";
    };
  }

  {
    context = "Editor";
    bindings = {
      escape = "editor::Cancel";
      enter = "editor::Newline";
      shift-enter = "editor::Newline";
      ctrl-enter = "menu::Confirm";

      up = "editor::MoveUp";
      down = "editor::MoveDown";
      left = "editor::MoveLeft";
      right = "editor::MoveRight";
      ctrl-left = "editor::MoveToPreviousWordStart";
      ctrl-right = "editor::MoveToNextWordEnd";
      ctrl-up = ["editor::MoveUpByLines" { lines = 5; }];
      ctrl-down = ["editor::MoveDownByLines" { lines = 5; }];
      home = ["editor::MoveToBeginningOfLine" {
        stop_at_soft_wraps = true;
        stop_at_indent = true;
      }];
      end = ["editor::MoveToEndOfLine" { stop_at_soft_wraps = true; }];
      ctrl-home = "editor::MoveToStartOfExcerpt";
      ctrl-end = "editor::MoveToEndOfExcerpt";
      pageup = "editor::ScrollCursorBottom";
      pagedown = "editor::ScrollCursorTop";

      # ctrl-up = "editor::ExpandExcerptsUp";
      # ctrl-down = "editor::ExpandExcerptsDown";
      ctrl-alt-enter = "editor::OpenExcerpts";

      shift-up = "editor::SelectUp";
      shift-down = "editor::SelectDown";
      shift-left = "editor::SelectLeft";
      shift-right = "editor::SelectRight";
      ctrl-shift-left = "editor::SelectToPreviousWordStart";
      ctrl-shift-right = "editor::SelectToNextWordEnd";
      ctrl-shift-up = ["editor::SelectUpByLines" { lines = 5; }];
      ctrl-shift-down = ["editor::SelectDownByLines" { lines = 5; }];
      shift-home = ["editor::SelectToBeginningOfLine" {
        stop_at_soft_wraps = true;
        stop_at_indent = true;
      }];
      shift-end = ["editor::SelectToEndOfLine" { stop_at_soft_wraps = true; }];
      ctrl-shift-home = "editor::SelectToStartOfExcerpt";
      ctrl-shift-end = "editor::SelectToEndOfExcerpt";

      backspace = "editor::Backspace";
      delete = "editor::Delete";
      ctrl-backspace = ["editor::DeleteToPreviousWordStart" {
        ignore_newlines = false;
        ignore_brackets = false;
      }];
      ctrl-delete = ["editor::DeleteToNextWordEnd" {
        ignore_newlines = false;
        ignore_brackets = false;
      }];
      alt-backspace = "editor::DeleteToPreviousSubwordStart";
      alt-delete = "editor::DeleteToNextSubwordEnd";

      ctrl-x = "editor::Cut";
      ctrl-c = "editor::Copy";
      ctrl-v = "editor::Paste";
      ctrl-z = "editor::Undo";
      ctrl-y = "editor::Redo";
      ctrl-shift-z = "editor::Redo";

      ctrl-a = "editor::SelectAll";
      ctrl-shift-a = "editor::SelectAllMatches";

      tab = "editor::Tab";
      shift-tab = "editor::Backtab";

      ctrl-b = "editor::ToggleBookmark";
      ctrl-shift-b = "editor::ViewBookmarks";
    };
  }

  {
    # Full Editor (Proper Code Input)
    context = "Editor && mode == full";
    bindings = {
      # Insert newline below without moving cursor.
      ctrl-enter = ["workspace::SendKeystrokes" "enter up end"];

      ctrl-f = "buffer_search::Deploy";
      ctrl-h = "buffer_search::DeployReplace";

      "ctrl-/" = "editor::ToggleComments";
      ctrl-shift-m = "editor::Format";
      ctrl-m = "editor::FormatSelections";
      ctrl-shift-a = "editor::SelectLine";
      ctrl-shift-delete = "editor::DeleteToEndOfLine";
      ctrl-shift-backspace = ["editor::DeleteToBeginningOfLine" { stop_at_indent = true; }];
      alt-q = "editor::Rewrap";
      alt-w = "editor::ToggleSoftWrap";
      alt-shift-up = "editor::SelectLargerSyntaxNode";
      alt-shift-down = "editor::SelectSmallerSyntaxNode";
      ctrl-shift-i = "editor::SortLinesCaseSensitive";
      ctrl-shift-j = "agent::AddSelectionToThread";
      ctrl-escape = "pane::GoBack";

      f2 = "editor::Rename";
      ctrl-r = "editor::FindAllReferences";
      "ctrl-." = "editor::ToggleCodeActions";
      ctrl-i = "editor::OrganizeImports";
      ctrl-shift-r = "editor::RestartLanguageServer";
      ctrl-shift-l = "language_selector::Toggle";
    };
  }

  {
    # Single-Line Editor (Prompts)
    context = "Editor && mode == single_line";
    bindings = {
      enter = "menu::Confirm";
    };
  }

  {
    context = "Picker > Editor";
    bindings = {
      up = "menu::SelectPrevious";
      down = "menu::SelectNext";
      tab = "picker::ConfirmCompletion";
    };
  }

  # Find/Replace
  {
    context = "BufferSearchBar";
    bindings = {
      escape = "buffer_search::Dismiss";
      ctrl-h = "search::ToggleReplace";
    };
  }

  {
    context = "BufferSearchBar && !in_replace > Editor";
    bindings = {
      tab = "search::SelectNextMatch";
      shift-tab = "search::SelectPreviousMatch";
      enter = "search::SelectNextMatch";
    };
  }

  {
    context = "BufferSearchBar && in_replace > Editor";
    bindings = {
      tab = "search::SelectNextMatch";
      shift-tab = "search::SelectPreviousMatch";
      ctrl-enter = "search::ReplaceNext";
      ctrl-shift-enter = "search::ReplaceAll";
    };
  }

  {
    context = "TextFinder";
    bindings = {
      ctrl-f = "text_finder::ToProjectSearch";
      ctrl-shift-f = "text_finder::ToProjectSearch";
    };
  }

  {
    context = "ProjectSearchBar";
    bindings = {
      escape = "project_search::ToggleFocus";
      ctrl-shift-enter = "project_search::ToggleAllSearchResults";
      ctrl-shift-f = "search::FocusSearch";
      ctrl-shift-h = "search::ToggleReplace";
    };
  }

  {
    context = "ProjectSearchBar && in_replace > Editor";
    bindings = {
      ctrl-enter = "search::ReplaceNext";
      ctrl-shift-enter = "search::ReplaceAll";
    };
  }

  # Panels
  {
    context = "ProjectPanel";
    bindings = {
      left = "project_panel::CollapseSelectedEntry";
      right = "project_panel::ExpandSelectedEntry";
      home = "menu::SelectFirst";
      end = "menu::SelectLast";

      f2 = "project_panel::Rename";
      ctrl-enter = "workspace::OpenWithSystem";

      ctrl-c = "project_panel::Copy";
      ctrl-x = "project_panel::Cut";
      ctrl-v = "project_panel::Paste";

      delete = ["project_panel::Trash" { skip_prompt = false; }];

      escape = "menu::Cancel";

      ctrl-n = "project_panel::NewFile";
      ctrl-shift-n = "project_panel::NewDirectory";
      "ctrl-`" = "workspace::OpenInTerminal";
      ctrl-w = "project_panel::RemoveFromProject";
    };
  }

  {
    context = "ProjectPanel && not_editing";
    bindings = {
      enter = "project_panel::Open";
      space = "project_panel::Open";
    };
  }

  {
    context = "Terminal";
    bindings = {
      ctrl-shift-c = "terminal::Copy";
      ctrl-shift-v = "terminal::Paste";
      ctrl-d = ["terminal::SendKeystroke" "ctrl-d"];
    };
  }

  {
    context = "AgentPanel";
    bindings = {
      ctrl-n = ["agent::NewExternalAgentThread" { agent = "claude_code"; }];
      # alt-h = "agents_sidebar::ToggleThreadSwitcher";
      "alt-/" = "agent::AllowOnce";
      "alt-\\" = "agent::AllowAlways";
      "alt-?" = "agent::AllowAlways";
      "alt-." = "agent::RejectOnce";
    };
  }

  {
    context = "AgentPanel > Markdown";
    bindings = {
      ctrl-c = "markdown::CopyAsMarkdown";
    };
  }

  {
    context = "AcpThread > Editor";
    bindings = {
      ctrl-enter = "agent::Chat";
      shift-enter = "editor::Newline";
      # paste without markdown formatting
      ctrl-shift-v = "agent::PasteRaw";
      ctrl-shift-enter = "agent::SendImmediately";
    };
  }

  {
    context = "GitPanel";
    bindings = {
      ctrl-a = "git::Amend";
      ctrl-f = "git::Fetch";
      ctrl-i = "git::Init";
      ctrl-m = "git::Commit";
      ctrl-s = "git::StageFile";
      ctrl-u = "git::UnstageFile";
      ctrl-l = "git::ViewStash";
      ctrl-shift-s = "git::StageAll";
      ctrl-shift-p = "git::Push";
      ctrl-shift-m = "git::ViewCommit";
      enter = "git::OpenFileDiff";
    };
  }

  {
    context = "GitGraph";
    bindings = {
      up = "menu::SelectPrevious";
      down = "menu::SelectNext";
      tab = "menu::SelectNext";
      shift-tab = "menu::SelectPrevious";
      enter = "git_graph::OpenCommitView";

      ctrl-c = "git_graph::CopyCommitSha";
      ctrl-f = "git_graph::FocusSearch";
    };
  }

  # Git Combos
  {
    context = "Workspace";
    bindings = let
      gitSeq = makeSeq "ctrl-g";
    in gitSeq "k" ["action::Sequence" [
      "git_panel::ToggleFocus"
      "git_graph::Open"
    ]]
    // gitSeq "g" "git_graph::Open"
    // gitSeq "a" "git::Amend"
    // gitSeq "b" "git::Branch"
    // gitSeq "d" "git::OpenFileDiff"
    // gitSeq "f" "git::Fetch"
    // gitSeq "i" "git::Init"
    // gitSeq "m" "git::Commit"
    // gitSeq "r" "git::Diff"
    // gitSeq "s" "git::ToggleStaged"
    // gitSeq "l" "git::ViewStash";
    # // gitSeq "shift-p" "git::Push"
    # // gitSeq "shift-s" "git::StageFile"
    # // gitSeq "shift-u" "git::UnstageFile";
  }

  # Jump Combos
  {
    context = "Editor";
    bindings = let
      jumpNextSeq = makeSeq "ctrl-j";
      jumpPrevSeq = makeShiftSeq "ctrl-shift-j";
    in jumpNextSeq "c" "editor::GoToHunk"
    // jumpNextSeq "b" "editor::GoToNextBookmark"
    // jumpNextSeq "d" "editor::GoToDefinition"
    // jumpNextSeq "h" "editor::GoToHunk"
    // jumpNextSeq "i" "editor::GoToImplementation"
    // jumpNextSeq "l" "go_to_line::Toggle"
    // jumpNextSeq "p" "editor::GoToDiagnostic"
    // jumpNextSeq "r" "editor::GoToNextReference"
    // jumpPrevSeq "shift-b" "editor::GoToPreviousBookmark"
    // jumpPrevSeq "shift-c" "editor::GoToPreviousHunk"
    // jumpPrevSeq "shift-d" "editor::GoToTypeDefinition"
    // jumpPrevSeq "shift-h" "editor::GoToPreviousHunk"
    // jumpPrevSeq "shift-p" "editor::GoToPreviousDiagnostic"
    // jumpPrevSeq "shift-r" "editor::GoToPreviousReference";
  }

  # "Kase" Combos
  {
    context = "Editor";
    bindings = let
      caseSeq = makeSeq "ctrl-k";
    in caseSeq "u" "editor::ConvertToUpperCase"
    // caseSeq "l" "editor::ConvertToLowerCase"
    // caseSeq "t" "editor::ConvertToTitleCase"
    // caseSeq "s" "editor::ConvertToSentenceCase"
    // caseSeq "c" "editor::ConvertToSnakeCase"
    // caseSeq "k" "editor::ConvertToKebabCase";
  }

  # Editor Actions
  {
    context = "Editor && (showing_code_actions || showing_completions)";
    bindings = {
      up = "editor::ContextMenuPrevious";
      down = "editor::ContextMenuNext";
    };
  }

  {
    context = "Editor && showing_completions";
    bindings = {
      tab = "editor::ComposeCompletion";
      enter = "editor::ConfirmCompletionReplace";
    };
  }

  {
    context = "Editor && showing_code_actions";
    bindings = {
      enter = "editor::ConfirmCodeAction";
      tab = "editor::ContextMenuNext";
      shift-tab = "editor::ContextMenuPrevious";
    };
  }

  {
    context = "Editor && renaming";
    bindings = {
      enter = "editor::ConfirmRename";
    };
  }

  {
    context = "Editor && in_snippet && has_next_tabstop && !showing_completions";
    bindings = {
      tab = "editor::NextSnippetTabstop";
    };
  }

  {
    context = "Editor && in_snippet && has_previous_tabstop && !showing_completions";
    bindings = {
      shift-tab = "editor::PreviousSnippetTabstop";
    };
  }

  {
    context = "Editor && extension == md";
    bindings = {
      ctrl-shift-p = "markdown::OpenPreviewToTheSide";
    };
  }

  {
    context = "Editor && extension == svg";
    bindings = {
      ctrl-shift-p = "svg::OpenPreviewToTheSide";
    };
  }
]