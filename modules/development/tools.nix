{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    # Cloud
    k9s
    awscli
    kubectl
    minikube
    kind
    vagrant
    postman

    # Dev
    vscode
    dotnet-ef
    dotnet-runtime_9
    yarn
    pnpm
    python3
    cargo

    # GNU
    gnumake
  ];
}
