{ pkgs, lib }:

let
  pname = "maestro-studio";
  version = "0.9.10";

  src = pkgs.fetchurl {
    url = "https://github.com/mobile-dev-inc/maestro-studio/releases/download/v${version}/linux-Maestro-Studio-x86_64.AppImage";
    hash = "sha256-GAI9tj79mKGTnI7p9ImY/2bOcx1KuFsoIACq2AZx/qk=";
  };

  appimageContents = pkgs.appimageTools.extract {
    inherit pname version src;
  };
in
pkgs.appimageTools.wrapType2 {
  inherit pname version src;

  extraInstallCommands = ''
    desktop="$(find ${appimageContents} -maxdepth 2 -name '*.desktop' | head -n1)"
    install -m 444 -D "$desktop" "$out/share/applications/${pname}.desktop"
    substituteInPlace "$out/share/applications/${pname}.desktop" \
      --replace-quiet 'Exec=AppRun' 'Exec=${pname}'

    icon="$(find ${appimageContents}/usr/share/icons -name '*.png' | sort -V | tail -n1)"
    [ -n "$icon" ] && install -m 444 -D "$icon" \
      "$out/share/icons/hicolor/512x512/apps/${pname}.png"
  '';

  meta = with lib; {
    description = "No-code desktop IDE for mobile and web test automation with Maestro";
    homepage = "https://maestro.dev/";
    license = licenses.unfree;
    maintainers = [ ];
    platforms = [ "x86_64-linux" ];
    mainProgram = pname;
  };
}