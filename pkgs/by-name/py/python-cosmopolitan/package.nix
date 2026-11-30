{
  lib,
  stdenv,
  cosmopolitan,
  unzip,
  bintools-unwrapped,
}:

stdenv.mkDerivation {
  pname = "python-cosmopolitan";
  version = "3.6.14";

  src = cosmopolitan.dist;

  nativeBuildInputs = [
    bintools-unwrapped
    unzip
  ];

  # slashes are significant because upstream uses o/$(MODE)/foo.o
  buildFlags = [ "o//third_party/python" ];
  checkTarget = "o//third_party/python/test";
  enableParallelBuilding = true;

  doCheck = true;
  dontConfigure = true;
  dontFixup = true;

  installPhase = ''
    runHook preInstall
    for program in pystone freeze pycomp pyobj hello repl; do
      install -Dm755 "o//third_party/python/$program" "$out/bin/$program.com"
    done
    install -Dm755 o//third_party/python/python3 "$out/bin/python.com"
    runHook postInstall
  '';

  meta = {
    homepage = "https://justine.lol/cosmopolitan/";
    description = "Actually Portable Python using Cosmopolitan";
    platforms = lib.platforms.x86_64;
    badPlatforms = lib.platforms.darwin;
    license = lib.licenses.isc;
    teams = [ lib.teams.cosmopolitan ];
    mainProgram = "python.com";
  };
}
