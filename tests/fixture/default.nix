{ pkgs }:
{
  src = ./.;
  version = "0.0.0";
  vendorHash = "sha256-7k5q/xu6p8FR3m6V79fgdw96yUwnGID9KqzKYtEqhlI=";
  postInstall = ''
    install -Dm444 ${pkgs.writeText "greeting" "hello\n"} $out/share/goda-fixture/greeting
  '';
}
