{ pkgs }:
{
  src = ./.;
  version = "0.0.0";
  vendorHash = "sha256-qlSUJEmFRO94YoZq/sviBjj2vWc5Khg5X/oHYRo+rAU=";
  postInstall = ''
    install -Dm444 ${pkgs.writeText "greeting" "hello\n"} $out/share/goda-fixture/greeting
  '';
}
