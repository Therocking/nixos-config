{ pkgs, ... }:
{
  enviroment.systemPackages = with pkgs; [
    # Cloud
    k9s
    awscli2
    kubectl
    vagrant
    postman

    # Dev
    vscode
  ]
}
