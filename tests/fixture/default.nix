{ pkgs }:
{
  src = ./.;
  version = "0.0.0";
  vendorHash = "sha256-NKiytioaNKpaNqZoUtm93MAb+PueJOCwXcSO0izTuls=";
  postInstall = ''
    install -Dm444 ${pkgs.writeText "greeting" "hello\n"} $out/share/goda-fixture/greeting
  '';
}
