# frozen_string_literal: true

D = Steep::Diagnostic

target :lib do
  signature "sig"
  ignore_signature "sig/test"

  check "lib"

  configure_code_diagnostics(D::Ruby.all_error) do |hash|
    hash[D::Ruby::UnsupportedSyntax] = nil
  end
end

target :test do
  unreferenced! # Skip type checking the `lib` code when types in `test` target is changed
  signature "sig/test"

  check "test", inline: true

  library "minitest"

  configure_code_diagnostics(D::Ruby.all_error) do |hash|
    hash[D::Ruby::UnsupportedSyntax] = nil
  end
end
