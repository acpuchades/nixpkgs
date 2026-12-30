{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  poetry-core,
  cryptography,
  pytest-mock,
  pytestCheckHook,
}:

buildPythonPackage (finalAttrs: {
  pname = "presidio-anonymizer";
  version = "2.2.366";
  pyproject = true;
  __structuredAttrs = true;

  src = fetchFromGitHub {
    owner = "data-privacy-stack";
    repo = "presidio";
    tag = finalAttrs.version;
    hash = "sha256-k0Pjgvrah3WDSaLZc/anQG6c37k+eJ9q34nhLkes/LY=";
  };

  sourceRoot = "${finalAttrs.src.name}/presidio-anonymizer";

  build-system = [ poetry-core ];

  dependencies = [ cryptography ];

  nativeCheckInputs = [
    pytest-mock
    pytestCheckHook
  ];

  disabledTestPaths = [
    # Needs the optional Azure Health Data Services dependencies
    "tests/test_ahds_surrogate.py"
  ];

  pythonImportsCheck = [ "presidio_anonymizer" ];

  meta = {
    description = "Replace, mask, hash or encrypt PII found in text";
    homepage = "https://github.com/data-privacy-stack/presidio";
    changelog = "https://github.com/data-privacy-stack/presidio/blob/${finalAttrs.src.tag}/CHANGELOG.md";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ acpuchades ];
  };
})
