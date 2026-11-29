{ username, pkgs, ... }:
{
  home.packages = with pkgs; [
    jujutsu
    # helper tools
    jjui
    difftastic
    mergiraf
  ];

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
