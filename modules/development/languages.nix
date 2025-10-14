{ pkgs, ... }:
{
   environment.systemPackages = with pkgs; [
     nodejs_24
     go
     dotnet-sdk_9
   ];
}
