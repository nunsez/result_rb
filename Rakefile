# frozen_string_literal: true

require "bundler/gem_tasks"
require "fileutils"
require "minitest/test_task"

Minitest::TestTask.create

require "rubocop/rake_task"

RuboCop::RakeTask.new

task default: [:test, :rubocop]

namespace :gem do
  desc "Build the gem into the pkg directory"
  task :build do
    Rake::Task[:build].invoke
  end
end

namespace :spin do
  desc "Compile the library with Spinel"
  task :build do
    FileUtils.mkdir_p("build")
    sh ENV.fetch("SPINEL", "spinel"),
       "--strict-require", "--strict-rbs", "--rbs", "sig", "-I", ".",
       "result.rb", "-o", "build/result"
  end
end

desc "Run benchmarks with CRuby and Spinel"
task :bench, [:n] do |_task, args|
  n = (args[:n] || ENV.fetch("BENCH_N", "1000000")).to_s
  FileUtils.mkdir_p("build")
  puts "== CRuby =="
  sh "ruby", "benchmark/result_bench.rb", n
  puts "== Spinel =="
  sh ENV.fetch("SPINEL", "spinel"),
     "--strict-require", "--strict-rbs", "--rbs", "sig", "-I", ".",
     "benchmark/result_bench.rb", "-o", "build/result_bench"
  sh "build/result_bench", n
end

desc "Validate RBS signatures"
task :sig do
  sh ENV.fetch("RBS", "rbs"), "-I", "sig", "validate"
end
