{
  lib,
  buildPythonPackage,
  fetchPypi,
  hatchling,
  pyrekordbox,
  ffmpeg-python,
  click,
  platformdirs,
  rich,
  pydantic,
  mutagen,
  filelock,
}:
buildPythonPackage rec {
  pname = "rekordbox-edit";
  version = "0.13.3";
  pyproject = true;

  src = fetchPypi {
    pname = "rekordbox_edit";
    inherit version;
    hash = "sha256-nTTkcftECxZIaos4Lz3d8dwG5vpb2WjcGdTpppgqRMA=";
  };

  build-system = [hatchling];

  # nixpkgs' mutagen and rich are slightly older than upstream's pins;
  # relax them since there's no functional incompatibility.
  pythonRelaxDeps = [
    "mutagen"
    "rich"
  ];

  dependencies = [
    pyrekordbox
    ffmpeg-python
    click
    platformdirs
    rich
    pydantic
    mutagen
    filelock
  ];

  # No pythonImportsCheck: rekordbox_edit.locking creates its platformdirs
  # app-data directory as an import-time side effect, which fails in the
  # sandboxed build environment.

  meta = {
    description = "Tools for managing and modifying a RekordBox library en-masse";
    homepage = "https://github.com/jviall/rekordbox-edit";
    license = lib.licenses.mit;
    mainProgram = "rekordbox-edit";
  };
}
