{ pkgs, ... }:
{
  services.k3s = {
    enable = true;
    role = "server";
    #autoDeployCharts.kusion = {
    #  name = "kusion";
    #  repo = "https://kusionstack.github.io/charts";
    #  version = "0.14.1";
    #  hash = "sha256-JELiZg22uP+TucmzKJNLSZUIsK0qcN6LxxBwEGfapRU=";
    #};
  };

  environment.systemPackages = with pkgs; [
    kubectl
    kubernetes-helm
  ];
}
