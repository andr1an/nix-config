{
  lib,
  buildPythonPackage,
  fetchPypi,
  setuptools,
  setuptools-scm,
  wheel,
  bidict,
  construct,
  numpy,
  packaging,
  psutil,
  sqlalchemy,
  sqlcipher3-wheels,
  python-dateutil,
}:
buildPythonPackage rec {
  pname = "pyrekordbox";
  version = "0.4.4";
  pyproject = true;

  src = fetchPypi {
    inherit pname version;
    hash = "sha256-i9tZ98RcdDvSAhYTpyYEt2BwktOG4l8gzOeK3+ML+aQ=";
  };

  build-system = [
    setuptools
    setuptools-scm
    wheel
  ];

  # setuptools_scm_git_archive is an unmaintained plugin not packaged in
  # nixpkgs; its functionality has been subsumed by setuptools-scm itself.
  postPatch = ''
    sed -i '/setuptools_scm_git_archive/d' pyproject.toml
  '';

  dependencies = [
    bidict
    construct
    numpy
    packaging
    psutil
    sqlalchemy
    sqlcipher3-wheels
    python-dateutil
  ];

  pythonImportsCheck = ["pyrekordbox"];

  meta = {
    description = "Inofficial Python package for interacting with the library of Pioneer's Rekordbox DJ software";
    homepage = "https://github.com/dylanljones/pyrekordbox";
    license = lib.licenses.mit;
  };
}
