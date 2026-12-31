# frozen_string_literal: true

require_relative "lib/result/version"

Gem::Specification.new do |spec|
  spec.name = "result"
  spec.version = Result::VERSION
  spec.authors = ["Alexander Mandrikov"]
  spec.email = ["mandrikov@pm.me"]

  spec.summary = "A small, dependency-free Result type for Ruby."
  spec.description = "Result::Ok and Result::Err variants with combinators, inspired by Rust's Result."
  spec.homepage = "https://github.com/nunsez/result_rb"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.2.0"
  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = spec.homepage

  # Specify which files should be added to the gem when it is released.
  # The `git ls-files -z` loads the files in the RubyGem that have been added into git.
  gemspec = File.basename(__FILE__)
  spec.files = IO.popen(["git", "ls-files", "-z"], chdir: __dir__, err: IO::NULL) do |ls|
    ls.readlines("\x0", chomp: true).reject do |f|
      (f == gemspec) ||
        f.start_with?("bin/", "Gemfile", ".gitignore", "test/", ".github/", ".rubocop.yml")
    end
  end
  spec.bindir = "exe"
  spec.executables = spec.files.filter_map { |f| File.basename(f) if f.start_with?("exe/") }
  spec.require_paths = ["lib"]

  # Uncomment to register a new dependency of your gem
  # spec.add_dependency "example-gem", "~> 1.0"

  # For more information and examples about making a new gem, check out our
  # guide at: https://guides.rubygems.org/make-your-own-gem/
end
