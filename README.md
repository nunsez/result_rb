# Result

A small, dependency-free Result type for Ruby, modelled after Rust's `Result`.

`Result` represents either a successful outcome (`Result::Ok`, wrapping a value)
or a failed one (`Result::Err`, wrapping an error). It lets you chain operations
explicitly, without raising exceptions for control flow.

## Installation

This gem is not published to RubyGems.org. Install it directly from git by adding
the following line to your application's Gemfile:

```ruby
gem "result", github: "nunsez/result_rb"
```

If bundler is not being used to manage dependencies, install the gem from git by executing:

```bash
gem install result --source https://github.com/nunsez/result_rb
```

Then `require "result"` in your code.

### With Spinel (`spin`)

If your project is built with [Spinel](https://github.com/matz/spinel) and its
`spin` tool, add the package from git:

```sh
spin add result --git https://github.com/nunsez/result_rb
```

For a local checkout, use a path dependency instead:

```sh
spin add result --path ../result_rb
```

`spin add` updates `spin.toml` and `spin.lock`; `require "result"` then resolves
in code built with `spin run`, `spin build`, or `spin test`.

## Usage

Build a result with either of the two variants:

```ruby
require "result"

ok = Result::Ok.new(42)
err = Result::Err.new("something went wrong")
```

Including `Result::Mixin` gives you the value constructors for a more concise
style — both the success value and the error carry meaning:

```ruby
class Calculator
  include Result::Mixin

  def divide(a, b)
    b.zero? ? Err(:division_by_zero) : Ok(a / b)
  end
end

result = Calculator.new.divide(10, 0)
result.ok?    # => false
result.err    # => :division_by_zero
```

Combine and transform results with the standard combinator methods:

```ruby
ok.map { |v| v * 2 }        # => Result::Ok(84)
err.map_err { |e| e.upcase } # => Result::Err(SOMETHING WENT WRONG)

ok.and { Ok(t) }            # short-circuits on Err
err.or { Ok(:recovery) }    # short-circuits on Ok
```

Extract the value, or handle the failure, with the terminating operations:

```ruby
result.ok?                    # => true / false
result.err?                   # => true / false

result.unwrap                 # returns the value, raises on Err
result.expect("the value")    # returns the value, raises with a message on Err
result.unwrap_or { fallback } # returns value or the block result
result.ok                     # value or nil
result.err                    # error or nil
```

The recovery methods differ in what they ignore and what they return:

- `unwrap_or` extracts the value from `Ok` and ignores its block; on `Err` it
  calls the block with the error and returns the block result.
- `map_or(default)` calls its block on `Ok` and ignores `default`; on `Err` it
  returns `default` and ignores the block.
- `or` returns `Ok` unchanged; on `Err` it calls the block with the error to
  produce a replacement `Result`.

The predicate combinators `ok_and?` and `err_and?` always return a strict
boolean (`true` or `false`), coercing a truthy/falsy block result with `!!`.

## Development

After checking out the repo, run `bin/setup` to install dependencies. Then, run
`rake test` to run the tests. You can also run `bin/console` for an interactive
prompt that will allow you to experiment.

To install this gem onto your local machine, run `bundle exec rake install`.

## Contributing

Bug reports and pull requests are welcome on GitHub at https://github.com/nunsez/result_rb.