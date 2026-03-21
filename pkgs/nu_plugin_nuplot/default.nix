{
  lib,
  buildGoModule,
  fetchFromGitHub,
}:

buildGoModule rec {
  pname = "nu_plugin_nuplot";
  version = "0.2.4";

  src = fetchFromGitHub {
    owner = "gtnebel";
    repo = "nu_plugin_nuplot";
    rev = "v${version}";
    sha256 = "sha256-Rs40wH+QMmXjJ48nEK4/SOLKHsTudvBaH8z/CahhoHM=";
  };

  vendorHash = "sha256-QPbhg3rm89CQ6xr/t+xhAYwEwpRQtj5lA1VzrSLZFDQ=";

  subPackages = [ "." ];

  meta = with lib; {
    description = "A Nushell plugin for plotting interactive charts in the browser";
    homepage = "https://github.com/gtnebel/nu_plugin_nuplot";
    license = licenses.bsd2;
    maintainers = with maintainers; [ ];
    platforms = platforms.all;
    mainProgram = "nu_plugin_nuplot";
  };
}
