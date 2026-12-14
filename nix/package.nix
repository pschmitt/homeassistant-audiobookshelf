{
  lib,
  buildHomeAssistantComponent,
}:
let
  manifest = lib.importJSON ../custom_components/audiobookshelf/manifest.json;
in
buildHomeAssistantComponent {
  owner = "pschmitt";
  domain = "audiobookshelf";
  inherit (manifest) version;

  src = lib.fileset.toSource {
    root = ../.;
    fileset = ../custom_components;
  };

  meta = {
    description = "Home Assistant custom component: Audiobookshelf";
    homepage = "https://github.com/pschmitt/homeassistant-audiobookshelf";
    changelog = "https://github.com/pschmitt/homeassistant-audiobookshelf/releases";
    license = lib.licenses.gpl3Only;
    platforms = lib.platforms.linux;
  };
}
