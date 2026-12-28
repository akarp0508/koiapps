{ appimageTools, fetchurl }:
# Wraps the release AppImage, so nothing compiles (building from source means npm, Rust and koi-core's
# generated Tauri project). To update: bump the version and the hash of the new release's AppImage.
let
  pname = "koifolio";
  version = "0.2.0";
  src = fetchurl {
    url = "https://github.com/akarp0508/koifolio/releases/download/v${version}/Koifolio_${version}_amd64.AppImage";
    hash = "sha256-yK6EbFcgjztKGfUUTuwV0u8IlF2+nGow7W5N/veCldE=";
  };
  extracted = appimageTools.extract { inherit pname version src; };
in
appimageTools.wrapType2 {
  inherit pname version src;
  # wrapType2 only installs the binary; copy the launcher entry and icons from the AppImage.
  extraInstallCommands = ''
    mkdir -p $out/share
    cp -r --no-preserve=mode ${extracted}/usr/share/{applications,icons} $out/share/
  '';
  meta = {
    description = "A portfolio tracker that runs fully locally";
    homepage = "https://github.com/akarp0508/koifolio";
    platforms = [ "x86_64-linux" ];
    mainProgram = "koifolio";
  };
}
