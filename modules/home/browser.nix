{
  inputs,
  pkgs,
  config,
  username,
  ...
}:
{
  imports = [ inputs.zen-browser.homeModules.beta ];

  programs.zen-browser = {
    enable = true;
    profiles.default = {
      id = 0;
      isDefault = true;
      extensions.packages = with inputs.firefox-addons.packages.${pkgs.stdenv.hostPlatform.system}; [
        ublock-origin
        violentmonkey
        darkreader
        bitwarden
        sponsorblock
        zhongwen
        addy_io
        floccus
      ];
      mods = [
        "a6335949-4465-4b71-926c-4a52d34bc9c0" # better find bar
        "72f8f48d-86b9-4487-acea-eb4977b18f21" # better ctrltab panel
        "664c54f9-d97d-410b-a479-23dd8a08a628" # better tab indicators
        "906c6915-5677-48ff-9bfc-096a02a72379" # floating status bar
        "253a3a74-0cc4-47b7-8b82-996a64f030d5" # floating history
        "22c9ec3b-7c62-46ae-991f-c8fff5046829" # tab numbers
      ];
      search = {
        force = true;
        default = "kagi";
        engines = {
          kagi = {
            name = "Kagi Search";
            urls = [
              {
                template = "http://localhost:3000/search?q={searchTerms}"; # see section about proxy at end of file
                params = [
                  {
                    name = "q";
                    value = "searchTerms";
                  }
                ];
              }
            ];
            definedAliases = [ "@kagi" ];
          };
        };
      };
    };
    policies = {
      AutofillAddressEnabled = true;
      AutofillCreditCardEnabled = false;
      DisableAppUpdate = true;
      DisableFeedbackCommands = true;
      DisableFirefoxAccounts = true;
      DisableFirefoxScreenshots = true;
      DisableFirefoxStudies = true;
      DisableFormHistory = true;
      DisableMasterPasswordCreation = true;
      DisablePocket = true;
      DisableTelemetry = true;
      DisplayBookmarksToolbar = "always";
      DontCheckDefaultBrowser = true;
      EnableTrackingProtection = {
        Value = true;
        Locked = true;
        Cryptomining = true;
        Fingerprinting = true;
        EmailTracking = true;
        SuspectedFingerprinting = true;
        Category = "strict";
      };
      ExtensionSettings = {
        # find id with "about:debugging#/runtime/this-firefox"
        "uBlock0@raymondhill.net" = {
          default_area = "navbar";
          private_browsing = true;
        };
        "addon@darkreader.org" = {
          default_area = "navbar";
          private_browsing = true;
        };
        "{446900e4-71c2-419f-a6a7-df9c091e268b}" = {
          # bitwarden
          default_area = "navbar";
          private_browsing = true;
        };
        "{dedb3663-6f13-4c6c-bf0f-5bd111cb2c79}" = {
          # zhongwen
          default_area = "navbar";
          private_browsing = true;
        };
        "browser-extension@anonaddy" = {
          default_area = "navbar";
          private_browsing = true;
        };
        "{aecec67f-0d10-4fa7-b7c7-609a2db280cf}" = {
          # violentmonkey
          default_area = "navbar";
          private_browsing = true;
        };
        "floccus@handmadeideas.org" = {
          default_area = "navbar";
          private_browsing = true;
        };
        "sponsorBlocker@ajay.app" = {
          default_area = "navbar";
          private_browsing = true;
        };
      };
      NoDefaultBookmarks = true;
      OfferToSaveLogins = false;
      OfferToSaveLoginsDefault = false;
      PasswordManagerEnabled = false;
      PrintingEnabled = true;
      SanitizeOnShutdown = {
        Cache = true;
        Cookies = true;
        Downloads = true;
        FormData = true;
        History = true;
        Locked = true;
        OfflineApps = true;
        Sessions = true;
        SiteSettings = true;

        Exceptions = [
          "https://kagi.com"
          "https://assistant.kagi.com/"
        ];
      };
      SearchSuggestEnabled = true;
      SkipTermsOfUse = true;
      TranslateEnabled = false;
    };
  };

  xdg.mimeApps =
    let
      value =
        let
          system = pkgs.stdenv.hostPlatform.system;
          zen-browser = inputs.zen-browser.packages.${system}.beta;
        in
        zen-browser.meta.desktopFileName;

      associations = builtins.listToAttrs (
        map (name: { inherit name value; }) [
          "application/x-extension-shtml"
          "application/x-extension-xhtml"
          "application/x-extension-html"
          "application/x-extension-xht"
          "application/x-extension-htm"
          "x-scheme-handler/unknown"
          "x-scheme-handler/mailto"
          "x-scheme-handler/chrome"
          "x-scheme-handler/about"
          "x-scheme-handler/https"
          "x-scheme-handler/http"
          "application/xhtml+xml"
          "application/json"
          "text/html"
        ]
      );
    in
    {
      associations.added = associations;
      defaultApplications = associations;
    };

  # Run a proxy for the Kagi search
  # - By using systemd, it is possible to use sops-nix
  # - With environment variables, the search api key is injected in the localhost proxy
  sops.secrets."browser-proxy/env" = {
    path = "${config.sops.defaultSymlinkPath}/browser-proxy/env";
  };

  systemd.user.services.browser-proxy = {
    Unit = {
      Description = "Local search proxy";
      Wants = [ "sops-nix.service" ];
      After = [
        "network.target"
        "sops-nix.service"
      ];
    };

    Service = {
      EnvironmentFile = config.sops.secrets."browser-proxy/env".path;
      ExecStart = "${config.home.homeDirectory}/.config/search_proxy.py";
      Restart = "on-failure";
      RestartSec = 2;
    };

    Install = {
      WantedBy = [ "default.target" ];
    };

  };

  home.file.".config/search_proxy.py" = {
    executable = true;
    text = ''
      #!/usr/bin/env python3
      import http.server, urllib.parse, datetime, os, sys

      KAGI_TOKEN = os.environ.get("KAGI_TOKEN")

      if not KAGI_TOKEN:
          print("❌ KAGI_TOKEN not set in environment")
          sys.exit(1)

      class H(http.server.BaseHTTPRequestHandler):
          def do_GET(s):
              timestamp = datetime.datetime.now().strftime("%H:%M:%S")
              q = urllib.parse.parse_qs(
                  urllib.parse.urlparse(s.path).query
              ).get("q", [""])[0]

              print(f"[{timestamp}] 🔍 Search query performed")

              try:
                  redirect_url = (
                      "https://kagi.com/search?"
                      f"token={urllib.parse.quote(KAGI_TOKEN)}"
                      f"&q={urllib.parse.quote(q)}"
                  )

                  s.send_response(302)
                  s.send_header('Location', redirect_url)
                  s.end_headers()

                  print(f"[{timestamp}] ✅ Redirected to Kagi")

              except BrokenPipeError:
                  print(f"[{timestamp}] ⚠ Client disconnected")
              except Exception as e:
                  print(f"[{timestamp}] ❌ Error: {e}")
                  s.send_response(500)
                  s.end_headers()

          def log_message(s, format, *args):
              pass

      print("🚀 Browser Proxy starting on http://127.0.0.1:3000")
      http.server.HTTPServer(('127.0.0.1', 3000), H).serve_forever()
    '';
  };
}
