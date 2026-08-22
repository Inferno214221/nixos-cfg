{}: {
  kali-dark = {
    "$schema" = "https://zed.dev/schema/themes/v0.2.0.json";
    name = "Kali Dark";
    author = "Inferno214221";
    themes = [
      {
        name = "Kali Dark";
        appearance = "dark";
        style = {
          "border" = "#16171EFF";
          "border.variant" = "#16171EFF";
          "border.focused" = "#2777FFFF";
          "border.selected" = "#2777FFFF";
          "border.transparent" = "#00000000";
          "border.disabled" = "#1A1C23FF";
          "elevated_surface.background" = "#1A1C23FF";
          "surface.background" = "#1A1C23FF";
          "background" = "#16171EFF";
          "element.background" = "#323643FF";
          "element.hover" = "#23252EFF";
          "element.active" = "#2777FFFF";
          "element.selected" = "#23252EFF";
          "element.disabled" = "#2e343eff";
          "drop_target.background" = "#83899480";
          "ghost_element.background" = "#00000000";
          "ghost_element.hover" = "#23252EDD";
          "ghost_element.active" = "#2777FFFF";
          "ghost_element.selected" = "#23252EFF";
          "ghost_element.disabled" = "#23252EDD";
          "text" = "#EEEEECFF";
          "text.muted" = "#BBBBBDFF";
          "text.placeholder" = "#878A98FF";
          "text.disabled" = "#888A8DFF";
          "text.accent" = "#6AA1FCFF";
          "icon" = "#EEEEECFF";
          "icon.muted" = "#BBBBBDFF";
          "icon.disabled" = "#888A8DFF";
          "icon.placeholder" = "#a9afbcff";
          "icon.accent" = "#6AA1FCFF";
          "status_bar.background" = "#16171EFF";
          "title_bar.background" = "#16171EFF";
          "title_bar.inactive_background" = "#16171EFF";
          "toolbar.background" = "#272A34FF";
          "tab_bar.background" = "#1A1C23FF";
          "tab.inactive_background" = "#1A1C23FF";
          "tab.active_background" = "#272A34FF";
          "search.match_background" = "#74ade866";
          "search.active_match_background" = "#e8af7466";
          "panel.background" = "#1A1C23FF";
          "panel.focused_border" = "#2777FFFF";
          "pane.focused_border" = "#2777FFFF";
          "scrollbar.thumb.background" = "#C1D9FF14";
          "scrollbar.thumb.hover_background" = "#C1D9FF28";
          "scrollbar.thumb.border" = "#363c46ff";
          "scrollbar.track.background" = "#00000000";
          "scrollbar.track.border" = "#C1D9FF14";
          "editor.foreground" = "#ABB2BFFF";
          "editor.background" = "#272A34FF";
          "editor.gutter.background" = "#272A34FF";
          "editor.subheader.background" = "#1A1C23FF";
          "editor.active_line.background" = "#16171EBF";
          "editor.highlighted_line.background" = "#1A1C23FF";
          "editor.line_number" = "#636D83FF";
          "editor.active_line_number" = "#FFCC00FF";
          "editor.hover_line_number" = "#888A8DFF";
          "editor.invisible" = "#878a98ff";
          "editor.wrap_guide" = "#c8ccd40d";
          "editor.active_wrap_guide" = "#c8ccd41a";
          "editor.document_highlight.read_background" = "#74ade81a";
          "editor.document_highlight.write_background" = "#555a6366";
          "terminal.background" = "#272A34FF";
          "terminal.foreground" = "#EEEEECFF";
          "terminal.bright_foreground" = "#FFFFFFFF";
          "terminal.dim_foreground" = "#BBBBBDFF";
          "terminal.ansi.black" = "#171421FF";
          "terminal.ansi.bright_black" = "#5E5C64FF";
          "terminal.ansi.dim_black" = "#3b3f4aff";
          "terminal.ansi.red" = "#C01C28FF";
          "terminal.ansi.bright_red" = "#F66151FF";
          "terminal.ansi.dim_red" = "#a7545aff";
          "terminal.ansi.green" = "#26A269FF";
          "terminal.ansi.bright_green" = "#33DA7AFF";
          "terminal.ansi.dim_green" = "#6d8f59ff";
          "terminal.ansi.yellow" = "#A2734CFF";
          "terminal.ansi.bright_yellow" = "#E9AD0CFF";
          "terminal.ansi.dim_yellow" = "#b8985bff";
          "terminal.ansi.blue" = "#12488BFF";
          "terminal.ansi.bright_blue" = "#2A7BDEFF";
          "terminal.ansi.dim_blue" = "#203C57FF";
          "terminal.ansi.magenta" = "#A347BAFF";
          "terminal.ansi.bright_magenta" = "#C061CBFF";
          "terminal.ansi.dim_magenta" = "#8d54a0ff";
          "terminal.ansi.cyan" = "#2AA1B3FF";
          "terminal.ansi.bright_cyan" = "#6ED5DEFF";
          "terminal.ansi.dim_cyan" = "#3c818aff";
          "terminal.ansi.white" = "#D0CFCCFF";
          "terminal.ansi.bright_white" = "#FFFFFFFF";
          "terminal.ansi.dim_white" = "#8f969bff";
          "link_text.hover" = "#6AA1FCFF";
          "version_control.added" = "#37BD58FF";
          "version_control.modified" = "#199FFDFF";
          "version_control.word_added" = "#2EA04859";
          "version_control.word_deleted" = "#78081BCC";
          "version_control.deleted" = "#734C41FF";
          "version_control.conflict_marker.ours" = "#a1c1811a";
          "version_control.conflict_marker.theirs" = "#74ade81a";
          "conflict" = "#dec184ff";
          "conflict.background" = "#dec1841a";
          "conflict.border" = "#5d4c2fff";
          "created" = "#a1c181ff";
          "created.background" = "#a1c1811a";
          "created.border" = "#38482fff";
          "deleted" = "#d07277ff";
          "deleted.background" = "#d072771a";
          "deleted.border" = "#4c2b2cff";
          "error" = "#d07277ff";
          "error.background" = "#d072771a";
          "error.border" = "#4c2b2cff";
          "hidden" = "#878a98ff";
          "hidden.background" = "#696b771a";
          "hidden.border" = "#414754ff";
          "hint" = "#788ca6ff";
          "hint.background" = "#5a6f891a";
          "hint.border" = "#293b5bff";
          "ignored" = "#878a98ff";
          "ignored.background" = "#696b771a";
          "ignored.border" = "#464b57ff";
          "info" = "#74ade8ff";
          "info.background" = "#74ade81a";
          "info.border" = "#293b5bff";
          "modified" = "#199FFDFF";
          "modified.background" = "#199FFD1A";
          "modified.border" = "#0B4063FF";
          "predictive" = "#5a6a87ff";
          "predictive.background" = "#5a6a871a";
          "predictive.border" = "#38482fff";
          "renamed" = "#74ade8ff";
          "renamed.background" = "#74ade81a";
          "renamed.border" = "#293b5bff";
          "success" = "#a1c181ff";
          "success.background" = "#a1c1811a";
          "success.border" = "#38482fff";
          "unreachable" = "#a9afbcff";
          "unreachable.background" = "#8389941a";
          "unreachable.border" = "#464b57ff";
          "warning" = "#dec184ff";
          "warning.background" = "#dec1841a";
          "warning.border" = "#5d4c2fff";
          "scrollbar.thumb.active_background" = "#C1D9FF35";
          "panel.overlay_background" = "#1A1C23FF";
          "panel.overlay_hover" = "#16171EFF";
          "minimap.thumb.background" = "#C1D9FF14";
          "minimap.thumb.hover_background" = "#C1D9FF28";
          "minimap.thumb.active_background" = "#C1D9FF35";
          "minimap.thumb.border" = "#363c46ff";
          "version_control.renamed" = "#74ade8ff";
          "version_control.conflict" = "#dec184ff";
          "version_control.ignored" = "#878a98ff";
          players = [
            {
              "cursor" = "#74ade8ff";
              background = "#74ade8ff";
              selection = "#74ade83d";
            }
            {
              cursor = "#be5046ff";
              background = "#be5046ff";
              selection = "#be50463d";
            }
            {
              cursor = "#bf956aff";
              background = "#bf956aff";
              selection = "#bf956a3d";
            }
            {
              cursor = "#b477cfff";
              background = "#b477cfff";
              selection = "#b477cf3d";
            }
            {
              cursor = "#6eb4bfff";
              background = "#6eb4bfff";
              selection = "#6eb4bf3d";
            }
            {
              cursor = "#d07277ff";
              background = "#d07277ff";
              selection = "#d072773d";
            }
            {
              cursor = "#dec184ff";
              background = "#dec184ff";
              selection = "#dec1843d";
            }
            {
              cursor = "#a1c181ff";
              background = "#a1c181ff";
              selection = "#a1c1813d";
            }
          ];
          syntax = {
            attribute = {
              color = "#CE9887FF";
              font_style = null;
              font_weight = null;
            };
            boolean = {
              color = "#10B1FEFF";
              font_style = null;
              font_weight = null;
            };
            comment = {
              color = "#636D83FF";
              font_style = null;
              font_weight = null;
            };
            comment.doc = {
              color = "#7C8495FF";
              font_style = null;
              font_weight = null;
            };
            constant = {
              color = "#9F7EFEFF";
              font_style = null;
              font_weight = null;
            };
            constructor = {
              color = "#3FC56BFF";
              font_style = null;
              font_weight = null;
            };
            embedded = {
              color = "#dce0e5ff";
              font_style = null;
              font_weight = null;
            };
            emphasis = {
              color = "#74ade8ff";
              font_style = null;
              font_weight = null;
            };
            "emphasis.strong" = {
              color = "#bf956aff";
              font_style = null;
              font_weight = 700;
            };
            enum = {
              color = "#FF6480FF";
              font_style = null;
              font_weight = null;
            };
            function = {
              color = "#3FC56BFF";
              font_style = null;
              font_weight = null;
            };
            hint = {
              color = "#788ca6ff";
              font_style = null;
              font_weight = null;
            };
            keyword = {
              color = "#10B1FEFF";
              font_style = null;
              font_weight = null;
            };
            label = {
              color = "#CE9887FF";
              font_style = null;
              font_weight = null;
            };
            lifetime = {
              color = "#10B1FEFF";
              font_style = null;
              font_weight = null;
            };
            link_text = {
              color = "#73ADE9FF";
              font_style = "normal";
              font_weight = null;
            };
            link_uri = {
              color = "#6eb4bfff";
              font_style = null;
              font_weight = null;
            };
            namespace = {
              color = "#ABB2BFFF";
              font_style = null;
              font_weight = null;
            };
            number = {
              color = "#FF78F8FF";
              font_style = null;
              font_weight = null;
            };
            operator = {
              color = "#7A82DAFF";
              font_style = null;
              font_weight = null;
            };
            predictive = {
              color = "#5a6a87ff";
              font_style = "italic";
              font_weight = null;
            };
            preproc = {
              color = "#10B1FEFF";
              font_style = null;
              font_weight = null;
            };
            primary = {
              color = "#acb2beff";
              font_style = null;
              font_weight = null;
            };
            property = {
              color = "#CE9887FF";
              font_style = null;
              font_weight = null;
            };
            punctuation = {
              color = "#7A82DAFF";
              font_style = null;
              font_weight = null;
            };
            "punctuation.bracket" = {
              color = "#28E4EBFF";
              font_style = null;
              font_weight = null;
            };
            "punctuation.delimiter" = {
              color = "#7A82DAFF";
              font_style = null;
              font_weight = null;
            };
            "punctuation.list_marker" = {
              color = "#d07277ff";
              font_style = null;
              font_weight = null;
            };
            "punctuation.markup" = {
              color = "#d07277ff";
              font_style = null;
              font_weight = null;
            };
            "punctuation.special" = {
              color = "#7A82DAFF";
              font_style = null;
              font_weight = null;
            };
            selector = {
              color = "#dfc184ff";
              font_style = null;
              font_weight = null;
            };
            "selector.pseudo" = {
              color = "#74ade8ff";
              font_style = null;
              font_weight = null;
            };
            string = {
              color = "#F9C859FF";
              font_style = null;
              font_weight = null;
            };
            "string.escape" = {
              color = "#FF936AFF";
              font_style = null;
              font_weight = null;
            };
            "string.regex" = {
              color = "#bf956aff";
              font_style = null;
              font_weight = null;
            };
            "string.special" = {
              color = "#bf956aff";
              font_style = null;
              font_weight = null;
            };
            "string.special.symbol" = {
              color = "#bf956aff";
              font_style = null;
              font_weight = null;
            };
            tag = {
              color = "#10B1FEFF";
              font_style = null;
              font_weight = null;
            };
            "text.literal" = {
              color = "#F9C859FF";
              font_style = null;
              font_weight = null;
            };
            title = {
              color = "#d07277ff";
              font_style = null;
              font_weight = 400;
            };
            type = {
              color = "#FF6480FF";
              font_style = null;
              font_weight = null;
            };
            variable = {
              color = "#ABB2BFFF";
              font_style = null;
              font_weight = null;
            };
            "variable.mutable" = {
              color = null; # TODO
              font_style = null;
              font_weight = null;
            };
            "variable.special" = {
              color = "#10B1FEFF";
              font_style = null;
              font_weight = null;
            };
            variant = {
              color = "#9F7EFEFF";
              font_style = null;
              font_weight = null;
            };
          };
          accents = [
            "#58B6FF"
            "#EA9D6E"
            "#D59FC1"
            "#BDEE63"
            "#BDA7D0"
            "#FFC53D"
            "#FFFFFF"
            "#DAA499"
            "#00BEE9"
          ];
        };
      }
    ];
    isUserGenerated = true;
    description = "Kali Dark";
  };
}