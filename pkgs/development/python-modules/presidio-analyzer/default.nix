{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  poetry-core,
  click,
  numpy,
  phonenumbers,
  preshed,
  pydantic,
  pyyaml,
  regex,
  spacy,
  tldextract,
  flask,
  presidio-anonymizer,
  pytest-mock,
  pytestCheckHook,
  spacy-models,
}:

buildPythonPackage (finalAttrs: {
  pname = "presidio-analyzer";
  version = "2.2.366";
  pyproject = true;
  __structuredAttrs = true;

  src = fetchFromGitHub {
    owner = "data-privacy-stack";
    repo = "presidio";
    tag = finalAttrs.version;
    hash = "sha256-k0Pjgvrah3WDSaLZc/anQG6c37k+eJ9q34nhLkes/LY=";
  };

  sourceRoot = "${finalAttrs.src.name}/presidio-analyzer";

  build-system = [ poetry-core ];

  dependencies = [
    click
    numpy
    phonenumbers
    preshed
    pydantic
    pyyaml
    regex
    spacy
    tldextract
  ];

  pythonRelaxDeps = [
    "numpy"
    "preshed"
  ];

  nativeCheckInputs = [
    flask
    presidio-anonymizer
    pytest-mock
    pytestCheckHook
    spacy-models.en_core_web_sm
  ];

  disabledTestPaths = [
    # Need the optional Azure, LangExtract or transformers dependencies
    "tests/test_ahds_recognizer.py"
    "tests/test_azure_ai_language_recognizer.py"
    "tests/test_azure_auth_helper.py"
    "tests/test_basic_langextract_recognizer.py"
    "tests/test_examples_loader.py"
    "tests/test_recognizer_registry_provider.py"
    # Need the en_core_web_lg spaCy model
    "tests/test_analyzer_engine.py"
    "tests/test_analyzer_engine_provider.py"
    "tests/test_context_support.py"
    "tests/test_lemma_context_aware_enhancer.py"
    "tests/test_nlp_engine_provider.py"
    "tests/test_phone_recognizer.py"
    "tests/test_recognizer_registry.py"
    "tests/test_spacy_nlp_engine.py"
    "tests/test_spacy_recognizer.py"
    "tests/test_us_health_insurance_member_id_recognizer.py"
    "tests/test_us_healthcare_admin_recognizers.py"
  ];

  pythonImportsCheck = [ "presidio_analyzer" ];

  meta = {
    description = "Detect PII in text with NER, regular expressions, checksums and context";
    homepage = "https://github.com/data-privacy-stack/presidio";
    changelog = "https://github.com/data-privacy-stack/presidio/blob/${finalAttrs.src.tag}/CHANGELOG.md";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ acpuchades ];
  };
})
