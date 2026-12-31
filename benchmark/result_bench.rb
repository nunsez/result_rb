# frozen_string_literal: true

require_relative "../lib/result"

N = (ARGV[0] || "1000000").to_i

def measure(name, count)
  t0 = Process.clock_gettime(Process::CLOCK_MONOTONIC)
  acc = yield
  elapsed = Process.clock_gettime(Process::CLOCK_MONOTONIC) - t0
  ms = (elapsed * 1000).round(2)
  ops = (count / elapsed).round
  puts "#{name}: #{ms} ms, #{ops} ops/s (acc=#{acc})"
end

measure("ok_chain (map+and+unwrap)", N) do
  acc = 0
  i = 0
  while i < N
    acc += Result::Ok.new(i).map { |v| v + 1 }.and { |v| Result::Ok.new(v * 2) }.unwrap
    i += 1
  end
  acc
end

measure("err_chain (map+map_err+unwrap_err)", N) do
  acc = 0
  i = 0
  while i < N
    acc += Result::Err.new(i).map { |v| v + 1 }.map_err { |e| e + 1 }.unwrap_err
    i += 1
  end
  acc
end

measure("map_or (ok + err)", N) do
  acc = 0
  i = 0
  while i < N
    acc += Result::Ok.new(i).map_or(0) { |v| v + 1 }
    acc += Result::Err.new(i).map_or(0) { |e| e + 1 }
    i += 1
  end
  acc
end

measure("unwrap_or (ok + err)", N) do
  acc = 0
  i = 0
  while i < N
    acc += Result::Ok.new(i).unwrap_or { 0 }
    acc += Result::Err.new(i).unwrap_or { |e| e + 1 }
    i += 1
  end
  acc
end

measure("predicates (ok?+err?+and?)", N) do
  acc = 0
  i = 0
  while i < N
    r = Result::Ok.new(i)
    acc += 1 if r.ok?
    acc += 1 if !r.err?
    acc += 1 if r.ok_and? { |v| v.positive? }
    i += 1
  end
  acc
end

measure("pattern_match (deconstruct)", N) do
  acc = 0
  i = 0
  while i < N
    case Result::Ok.new(i)
    in Result::Ok[v]
      acc += v
    end
    i += 1
  end
  acc
end
