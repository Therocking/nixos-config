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
    terraform
    cloudflared

    # Dev
    vscode
    dotnet-ef
    dotnet-runtime_9
    yarn
    pnpm
    python3
    jdk
    jenkins
    maven
    cargo
    clang
    zig

    # GNU
    ttyd
    gnumake
  ];
}
