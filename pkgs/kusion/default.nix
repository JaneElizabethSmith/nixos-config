{
  lib,
  buildGoModule,
  fetchFromGitHub,
}:

buildGoModule rec {
  pname = "kusion";
  version = "0.15.0";

  src = fetchFromGitHub {
    owner = "KusionStack";
    repo = "kusion";
    rev = "v${version}";
    sha256 = "sha256-U6AR3GIxbPRkhWrhhFWem1uPM1oi+mv0DXV7fwEs97Y=";
  };

  vendorHash = "sha256-7uNpk/U5RuthAOONs0R6yLNUYi6jKfXWXJwFzTAwzss=";

  doCheck = false; # solves error "invalid reference to runtime.sysAllocOS"

  meta = with lib; {
    description = "Intent-driven platform orchestrator";
    homepage = "https://github.com/KusionStack/kusion";
    license = licenses.asl20;
    maintainers = with maintainers; [ ];
    platforms = platforms.all;
    mainProgram = "kusion";
  };
}
