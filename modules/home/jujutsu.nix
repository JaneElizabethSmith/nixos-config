{ username, pkgs, inputs, ... }:
let
  # Upstream oyui flake is missing the oniguruma dependency required by syntect.
  oyui = inputs.oyui.packages.${pkgs.stdenv.hostPlatform.system}.oyui.overrideAttrs (old: {
    buildInputs = (old.buildInputs or [ ]) ++ [ pkgs.oniguruma ];
  });
in
{
  home.packages = with pkgs; [
    jujutsu
    # helper tools
    jjui
    difftastic
    mergiraf
    oyui
  ];

  home.file.".config/oyui/gruvbox-material-hard.tmTheme".text = ''
    <?xml version="1.0" encoding="UTF-8"?>
    <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
    <plist version="1.0">
    <dict>
      <key>name</key>
      <string>Gruvbox Material Hard Dark</string>
      <key>author</key>
      <string>Gruvbox Material palette</string>
      <key>colorSpaceName</key>
      <string>sRGB</string>
      <key>settings</key>
      <array>
        <dict>
          <key>settings</key>
          <dict>
            <key>background</key><string>#1D2021</string>
            <key>foreground</key><string>#D4BE98</string>
            <key>caret</key><string>#D4BE98</string>
            <key>invisibles</key><string>#7C6F64</string>
            <key>lineHighlight</key><string>#32302F</string>
            <key>selection</key><string>#32302F</string>
            <key>selectionForeground</key><string>#DDC7A1</string>
            <key>gutterForeground</key><string>#7C6F64</string>
            <key>guide</key><string>#3C3836</string>
            <key>activeGuide</key><string>#504945</string>
            <key>findHighlight</key><string>#D8A657</string>
            <key>findHighlightForeground</key><string>#1D2021</string>
          </dict>
        </dict>

        <dict>
          <key>name</key><string>Comments</string>
          <key>scope</key><string>comment, punctuation.definition.comment</string>
          <key>settings</key>
          <dict>
            <key>foreground</key><string>#928374</string>
            <key>fontStyle</key><string>italic</string>
          </dict>
        </dict>

        <dict>
          <key>name</key><string>Keywords</string>
          <key>scope</key><string>keyword, storage.type, storage.modifier, keyword.control, keyword.other</string>
          <key>settings</key>
          <dict>
            <key>foreground</key><string>#EA6962</string>
          </dict>
        </dict>

        <dict>
          <key>name</key><string>Operators</string>
          <key>scope</key><string>keyword.operator, punctuation.operator</string>
          <key>settings</key>
          <dict>
            <key>foreground</key><string>#E78A4E</string>
          </dict>
        </dict>

        <dict>
          <key>name</key><string>Strings</string>
          <key>scope</key><string>string, punctuation.definition.string</string>
          <key>settings</key>
          <dict>
            <key>foreground</key><string>#A9B665</string>
          </dict>
        </dict>

        <dict>
          <key>name</key><string>Escapes</string>
          <key>scope</key><string>constant.character.escape, constant.character.escaped</string>
          <key>settings</key>
          <dict>
            <key>foreground</key><string>#E78A4E</string>
          </dict>
        </dict>

        <dict>
          <key>name</key><string>Constants and Numbers</string>
          <key>scope</key><string>constant.numeric, constant.language, constant.character, constant.other, support.constant</string>
          <key>settings</key>
          <dict>
            <key>foreground</key><string>#D3869B</string>
          </dict>
        </dict>

        <dict>
          <key>name</key><string>Functions</string>
          <key>scope</key><string>entity.name.function, support.function, variable.function, meta.function-call</string>
          <key>settings</key>
          <dict>
            <key>foreground</key><string>#89B482</string>
          </dict>
        </dict>

        <dict>
          <key>name</key><string>Types</string>
          <key>scope</key><string>entity.name.type, entity.name.class, entity.other.inherited-class, support.type, support.class</string>
          <key>settings</key>
          <dict>
            <key>foreground</key><string>#D8A657</string>
          </dict>
        </dict>

        <dict>
          <key>name</key><string>Variables and Parameters</string>
          <key>scope</key><string>variable, variable.parameter, support.variable</string>
          <key>settings</key>
          <dict>
            <key>foreground</key><string>#7DAEA3</string>
          </dict>
        </dict>

        <dict>
          <key>name</key><string>Tags</string>
          <key>scope</key><string>entity.name.tag, punctuation.definition.tag</string>
          <key>settings</key>
          <dict>
            <key>foreground</key><string>#EA6962</string>
          </dict>
        </dict>

        <dict>
          <key>name</key><string>Attributes and Properties</string>
          <key>scope</key><string>entity.other.attribute-name, support.type.property-name, meta.property-name, meta.object-literal.key</string>
          <key>settings</key>
          <dict>
            <key>foreground</key><string>#A9B665</string>
          </dict>
        </dict>

        <dict>
          <key>name</key><string>Namespaces and Modules</string>
          <key>scope</key><string>entity.name.module, entity.name.namespace</string>
          <key>settings</key>
          <dict>
            <key>foreground</key><string>#E78A4E</string>
          </dict>
        </dict>

        <dict>
          <key>name</key><string>Punctuation</string>
          <key>scope</key><string>punctuation, meta.brace, meta.delimiter, meta.separator</string>
          <key>settings</key>
          <dict>
            <key>foreground</key><string>#A89984</string>
          </dict>
        </dict>

        <dict>
          <key>name</key><string>Headings</string>
          <key>scope</key><string>markup.heading, entity.name.section</string>
          <key>settings</key>
          <dict>
            <key>foreground</key><string>#A9B665</string>
            <key>fontStyle</key><string>bold</string>
          </dict>
        </dict>

        <dict>
          <key>name</key><string>Bold</string>
          <key>scope</key><string>markup.bold</string>
          <key>settings</key>
          <dict>
            <key>foreground</key><string>#E78A4E</string>
            <key>fontStyle</key><string>bold</string>
          </dict>
        </dict>

        <dict>
          <key>name</key><string>Italic</string>
          <key>scope</key><string>markup.italic</string>
          <key>settings</key>
          <dict>
            <key>foreground</key><string>#EA6962</string>
            <key>fontStyle</key><string>italic</string>
          </dict>
        </dict>

        <dict>
          <key>name</key><string>Inline Code</string>
          <key>scope</key><string>markup.raw, markup.raw.inline</string>
          <key>settings</key>
          <dict>
            <key>foreground</key><string>#D8A657</string>
          </dict>
        </dict>

        <dict>
          <key>name</key><string>Quotes</string>
          <key>scope</key><string>markup.quote</string>
          <key>settings</key>
          <dict>
            <key>foreground</key><string>#D3869B</string>
          </dict>
        </dict>

        <dict>
          <key>name</key><string>Lists</string>
          <key>scope</key><string>markup.list</string>
          <key>settings</key>
          <dict>
            <key>foreground</key><string>#7DAEA3</string>
          </dict>
        </dict>

        <dict>
          <key>name</key><string>Links</string>
          <key>scope</key><string>string.other.link, constant.other.reference.link</string>
          <key>settings</key>
          <dict>
            <key>foreground</key><string>#89B482</string>
            <key>fontStyle</key><string>underline</string>
          </dict>
        </dict>

        <dict>
          <key>name</key><string>Invalid</string>
          <key>scope</key><string>invalid, invalid.illegal</string>
          <key>settings</key>
          <dict>
            <key>foreground</key><string>#1D2021</string>
            <key>background</key><string>#EA6962</string>
          </dict>
        </dict>

        <dict>
          <key>name</key><string>Diff Added</string>
          <key>scope</key><string>markup.inserted, punctuation.definition.inserted</string>
          <key>settings</key>
          <dict>
            <key>foreground</key><string>#A9B665</string>
          </dict>
        </dict>

        <dict>
          <key>name</key><string>Diff Deleted</string>
          <key>scope</key><string>markup.deleted, punctuation.definition.deleted</string>
          <key>settings</key>
          <dict>
            <key>foreground</key><string>#EA6962</string>
          </dict>
        </dict>

        <dict>
          <key>name</key><string>Diff Changed</string>
          <key>scope</key><string>markup.changed, punctuation.definition.changed</string>
          <key>settings</key>
          <dict>
            <key>foreground</key><string>#D8A657</string>
          </dict>
        </dict>
      </array>
    </dict>
    </plist>
  '';

  home.file.".config/oyui/config.rn".text = ''
    pub fn config() {
      theme::set("path:/home/${username}/.config/oyui/gruvbox-material-hard.tmTheme");

      theme::bg::set("#1D2021");
      theme::fg::set("#D4BE98");
      theme::cursor_bg::set("#32302F");

      theme::dim::set("#928374");
      theme::unstaged::set("#A89984");
      theme::staged::set("#A9B665");
      theme::partial::set("#D8A657");
      theme::dir::set("#7DAEA3");
      theme::cmd::set("#D3869B");

      theme::add_fg::set("#A9B665");
      theme::del_fg::set("#EA6962");
      theme::add_bg::set("#32361A");
      theme::del_bg::set("#3C1F1E");

      theme::char_trailing_space_fg::set("#7C6F64");
      theme::char_tab_fg::set("#7C6F64");
      theme::char_scroll_fg::set("#7C6F64");
      theme::char_hunk_split_color::set("#928374");
      theme::char_line_split_color::set("#7C6F64");

      theme::file_change_highlight::set(LineHighlightMode::Solid);
      theme::file_change_highlight_opacity::set(1.0);
      theme::file_staged_highlight::set(LineHighlightMode::Gradient(0.05));
      theme::file_staged_highlight_opacity::set(0.10);
      theme::tree_progressive_change_dim::set(false);
    }
  '';

  programs.jujutsu.enable = true;
  programs.jjui.enable = true;

  programs.jujutsu.settings = {
    # ===========================================
    # === BASIC SETTINGS
    # ===========================================
    user = {
      name = "JohnJamesSmith";
      email = "codeberg@nihv.addy.io";
    };

    ui = {
      color = "always";
      graph.style = "curved";
      bookmark-list-sort-keys = [ "name" ];

      default-command = [ "log" ];
      log-word-wrap = true;
      log-synthetic-elided-nodes = true;
      should-sign-off = true;
      revsets-use-glob-by-default = true;

      editor = "hx";
      diff-editor = "oyui";
      diff-instructions = false;
      diff-formatter = "difft";
      merge-editor = "mergiraf";
    };

    merge-tools = {
      difft = {
        program = "difft";
        diff-args = [
          "--color=always"
          "$left"
          "$right"
        ];
      };

      mergiraf = {
        program = "mergiraf";
        merge-args = [
          "merge"
          "$base"
          "$left"
          "$right"
          "-o"
          "$output"
          "--fast"
        ];
        merge-conflict-exit-codes = [ 1 ];
        conflict-marker-style = "git";
      };

      oyui = {
        program = "oyui";
        edit-args = [
          "diff"
          "$left"
          "$right"
        ];
      };
    };

    signing = {
      behavior = "own";
      backend = "ssh";
      key = "/home/${username}/.ssh/id_ed25519.pub";
    };

    git = {
      auto-local-bookmark = false;
      track-default-bookmark-on-clone = true;
      abandon-unreachable-commits = true;
      private-commits = "filtered()";
      colocate = true;
      subprocess = true;
      write-change-id-header = true;
    };

    snapshot = {
      max-new-file-size = 0;
      auto-update-stale = true;
    };

    gerrit = {
      enabled = false;
      url = "http://example.com";
    };

    # ===========================================
    # === SCOPE
    # ===========================================
    "--scope" = [
      {
        "--when".repositories = [ "~/work" ];
        user = {
          name = "N.IHV";
          email = "name@company.com";
        };
      }
    ];

    # ===========================================
    # === REVSETS & FILESETS
    # ===========================================
    revsets = {
      git-sign-on-push = "~signed() & mine()";
      log = "stack(mine() | @) | trunk() | @";
      log-graph-prioritize = "coalesce(megamerge(), trunk())";
    };

    revset-aliases = {
      at = "@";
      "user(x)" = "author(x) | committer(x)";
      "mine()" = ''
        user("codeberg@nihv.addy.io") | user("name@company.com")
      '';
      "immutable_heads()" = "present(trunk()) | untracked_remote_bookmarks() | tags()";
      "gh_pages()" = ''ancestors(remote_bookmarks(exact:"gh-pages"))'';
      "wip()" = ''description(glob:"wip:*")'';
      "private()" = ''description(glob:"private:*")'';
      "filtered()" = "wip() | private()";
      "stack()" = "stack(@)";
      "stack(x)" = "stack(x, 2)";
      "stack(x, n)" = "ancestors(reachable(x, mutable()), n)";
      "pending()" = "stack(mine() | @, 1)";
      "ready()" = "pending() ~ descendants(filtered())";
      "megamerge()" = "coalesce(present(megamerge), reachable(stack(), merges()))";
    };

    # ===========================================
    # === UX & UI CONFIGURATION
    # ===========================================
    aliases = {
      credit = [
        "file"
        "annotate"
      ];
      streamline = [ "simplify-parents" ];
      tug = [
        "bookmark"
        "move"
        "--from"
        "heads(::@- & bookmarks())"
        "--to"
        "@-"
      ];
      pending = [
        "log"
        "-r"
        "pending()"
      ];
      retrunk = [
        "rebase"
        "-d"
        "trunk()"
      ];
      restack = [
        "rebase"
        "-d"
        "trunk()"
        "-s"
        "all:roots(trunk()..stack(@))"
      ];
      sandwich = [
        "rebase"
        "-B"
        "megamerge()"
        "-A"
        "trunk()"
        "-r"
      ];
      insert = [
        "squash"
        "--into"
        "@"
        "--from"
      ];
      extract = [
        "squash"
        "--from"
        "@"
        "--into"
      ];
      examine = [
        "log"
        "-T"
        "builtin_log_detailed"
        "-p"
        "-r"
      ];
    };

    colors = {
      "normal change_id" = {
        bold = true;
        fg = "magenta";
      };
      "immutable change_id" = {
        bold = false;
        fg = "bright cyan";
      };
      node = {
        bold = true;
      };
      "node elided" = {
        fg = "bright black";
      };
      "node working_copy" = {
        fg = "green";
      };
      "node conflict" = {
        fg = "red";
      };
      "node immutable" = {
        fg = "bright cyan";
      };
      "node wip" = {
        fg = "yellow";
      };
      "node normal" = {
        bold = false;
      };
      "text link" = {
        bold = true;
        fg = "magenta";
      };
      "text warning" = {
        bold = true;
        fg = "red";
      };
    };

    template-aliases = {
      "hyperlink(url, text)" = ''
        concat(
          raw_escape_sequence("\e]8;;" ++ url ++ "\e\\"),
          label("text link", text),
          raw_escape_sequence("\e]8;;\e\\"),
        )
      '';

      "format_short_signature(signature)" =
        ''"<" ++ if(signature.email(), signature.email(), label("text warning", "NO EMAIL")) ++ ">"'';

      "format_timestamp(ts)" = ''"[" ++ ts.ago() ++ "]" '';

      "render_bookmarks(commit)" = ''
        commit.bookmarks().map(|b|
          if(b.remote(),
            b,
            hyperlink(gh_pr_base() ++ "/tree/" ++ b.name(), b),
          )
        )
      '';

      "format_short_commit_header(commit)" = ''
        separate(" ",
          format_short_change_id_with_change_offset(commit),
          format_short_signature(commit.author()),
          format_timestamp(commit_timestamp(commit)),
          render_bookmarks(commit),
          commit.tags(),
          commit.working_copies(),
          format_short_commit_id(commit.commit_id()),
          if(has_ghpr_url(commit.description()),
            "[" ++
            hyperlink(
              get_ghpr_url(commit.description()),
              "GH: #1234"
            ) ++ "]"
          ),
          if(commit.contained_in('first_parent(@)'), label("git_head", "git_head()")),
          if(commit.conflict(), label("conflict", "conflict")),
        )
      '';

      "has_ghpr_url(s)" = ''s.contains("GH-PR: ")'';

      "get_ghpr_url(s)" = ''
        s.lines()
          .filter(|l| l.starts_with("GH-PR: "))
          .map(|l| l.remove_prefix("GH-PR: "))
          .join("")
      '';

      "gh_pr_base()" = ''"undefined"'';
    };

    templates = {
      op_log_node = ''if(current_operation, "@", "◉")'';

      log_node = ''
        label("node",
          coalesce(
            if(!self, label("elided", "⇋")),
            if(current_working_copy, label("working_copy", "◉")),
            if(conflict, label("conflict", "x")),
            if(immutable, label("immutable", "◆")),
            if(description.starts_with("wip: "), label("wip", "!")),
            label("normal", "○")
          )
        )
      '';

      draft_commit_description = ''
        concat(
          description,
          "\n",
          if(
            config("ui.should-sign-off").as_boolean()
              && !description.contains("Signed-off-by: " ++ author.name()),
            "\nSigned-off-by: " ++ author.name()
              ++ " <" ++ author.email() ++ ">",
          ),
          "\n",
          surround(
            "\nJJ: This commit contains the following changes:\n",
            "",
            indent("JJ:     ", diff.summary()),
          ),
        )
      '';

      # default_commit_description
      # duplicate_description
      # commit_trailers

    };

  };
}
