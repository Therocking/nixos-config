{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    # Cloud
    k9s
    awscli
    kubectl
    vagrant
    postman

    # Dev
    vscode
    dotnet-ef
    dotnet-runtime_9
    yarn
    pnpm
  ];
}
