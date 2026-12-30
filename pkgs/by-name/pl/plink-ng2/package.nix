{
  lib,
  stdenv,
  fetchFromGitHub,
  blas,
  lapack,
  zlib,
  zstd,
  versionCheckHook,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "plink-ng2";
  version = "2.0.0-b.1.6";

  src = fetchFromGitHub {
    owner = "chrchang";
    repo = "plink-ng";
    tag = "v${finalAttrs.version}";
    hash = "sha256-LRrMKyIaKDfjjRTzdoyYxrz7cc8NeE7gTH3NDxSRVHM=";
  };

  sourceRoot = "${finalAttrs.src.name}/2.0/build_dynamic";

  __structuredAttrs = true;
  strictDeps = true;
  enableParallelBuilding = true;

  buildInputs = [
    zlib
    zstd
  ]
  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
    blas
    lapack
  ];

  makeFlags = [
    "CC=${stdenv.cc.targetPrefix}cc"
    "CXX=${stdenv.cc.targetPrefix}c++"
    "STATIC_ZSTD="
  ]
  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ "CBLAS_LAPACKE=1" ];

  installPhase = ''
    runHook preInstall

    install -Dm755 -t $out/bin plink2 pgen_compress

    runHook postInstall
  '';

  doInstallCheck = true;
  nativeInstallCheckInputs = [ versionCheckHook ];
  versionCheckProgram = "${placeholder "out"}/bin/plink2";

  meta = {
    description = "Whole genome association analysis toolset";
    homepage = "https://www.cog-genomics.org/plink/2.0/";
    license =
      with lib.licenses;
      AND [
        gpl3Plus
        lgpl3Plus
      ];
    mainProgram = "plink2";
    maintainers = with lib.maintainers; [ acpuchades ];
    platforms = lib.platforms.linux ++ lib.platforms.darwin;
  };
})
