{ pkgs }:
{
  src = ./.;
  version = "0.0.0";
  vendorHash = "sha256-rO2W/kxDklYpqLRqwF102hkXiu+15aQrtJSZS9qOAdU=";
  postInstall = ''
    install -Dm444 ${pkgs.writeText "greeting" "hello\n"} $out/share/goda-fixture/greeting
  '';
}
