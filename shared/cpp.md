# C++ Preferences

The technology the user prefers for a project in C++: the starting point of the recommendation, weighed with what the research finds (`shared/technology.md`).

## Language

C++26, its language and standard library used freely. Compilers are the user's: whether the compilers and their standard libraries implement C++26, and whether third-party libraries build with them in C++26, is never researched, checked, or worked around, since the user provides toolchains that do.

## Build and Packages

- Build system: xmake.
- Packages: xrepo, the package manager of xmake. Each third-party package comes from the official xrepo repository; a package it does not have comes from a self-hosted xrepo repository.
- Language server: `compile_commands.json` in `build/`, generated with `xmake project -k compile_commands build` when it is missing or out of date.

## Libraries

- Concurrency and asynchronous I/O, for a product that needs them: stdexec and Asio as the core libraries underneath, bridged by `exec::asio::use_sender`, which turns an Asio asynchronous operation into a stdexec sender.
- Unit tests: GoogleTest.
- Benchmarks: Google Benchmark.
- Logging: spdlog.
- JSON: nlohmann_json.
- Command-line arguments: argparse.

## Errors

- An operation that can fail returns `std::expected<T, std::error_code>`. When the error carries more than its code, such as a position or a name, it returns `std::expected` of a struct that holds the `std::error_code` and those details, as `std::filesystem::filesystem_error` holds its paths.
- The project's error codes are an `enum class`, made `std::error_code` values by the project's own `std::error_category`, as in Boost.

## Code Quality

- Fuzzing and the sanitizers are a first-class investment, to reduce the bugs and the vulnerabilities of the C++ code.
- Fuzzing engine: libFuzzer, which comes with Clang and MSVC.
- Static analysis: clang-tidy.

## Code Style

- **Formatting**: `.clang-format`, based on the LLVM preset: an indent of 4 spaces, a line width of 120, `*` and `&` next to the type, opening braces on the same line, access specifiers at the indent of their class, and attributes on the line of what they apply to. A continuation line is indented 4 spaces more than the line it continues, and a trailing comment follows its code after one space. A requires clause takes a line of its own, at the indent of its `template`. `.editorconfig` holds the editor settings of every file, and is the only formatting of the files that are not C++.
- **Includes**: grouped, and sorted within each group: the file's own header, then the project's headers, the third-party headers, and the standard library headers. The project's headers are included with quotes, and all other headers with angle brackets. Headers use `#pragma once`.
- **Comments**: Doxygen's special comment blocks in the C++ style: `///` before a class, a function, or a member variable, and `///<` after a member variable on its line. Only a file whose role its name and code do not tell has a comment of its own, which starts with `/// @file` on a line of its own. No other special commands of Doxygen are used, such as `@brief`, `@param`, or `@copydoc`. Other comments are written with `//`.
- **Naming**: in the style of the standard library: types, functions, variables, and concepts in snake_case. Private and protected member variables take the prefix `m_`; public member variables, the fields of aggregates and plain data structures, take no prefix or suffix. Template parameters are in PascalCase. File names are in snake_case, with the extensions `.hpp` and `.cpp`, and `.ipp` in the `impl/` of a library (Library Projects).
- **Initialization**: every non-static data member, of any type, whose initial value does not depend on the arguments of a constructor has a default member initializer in braces: `{}`, or its initial value inside the braces.
- **Conditions**: a pointer in a condition is tested by itself: `if (ptr)`, `if (!ptr)`.

## Library Projects

A project whose product is a C++ library is preferably header-only, laid out in the Boost style:

- `include/<name>.hpp` includes the public headers.
- `include/<name>/` holds the public headers, which declare the interface, and the directories `impl/` and `detail/`. A public header is named after the main type or function it declares.
- `impl/` holds the definitions of what the public headers declare: templates and inline functions in `.hpp` files, and the other functions, also declared `inline` since the library is header-only, in `.ipp` files; each is included at the end of the header of the same name in the directory above.
- `detail/` holds what is not part of the interface, with its own `impl/` the same way.
- A library large enough to split into sub-libraries, as Boost.Beast does with `http` and `websocket`, lays out each the same way within `include/<name>/`: `<sub-library>.hpp` and `<sub-library>/`.

## Tests

`tests/` holds the tests, a directory for each kind. Every project has unit tests and fuzz targets; the other kinds, only a product that needs them:

- `unit/`: the unit tests, `<name>_test.cpp`, with GoogleTest. All the files of `unit/`, those of its subdirectories and the `main` function among them, build into one target, `unit_test`.
- `fuzz/`: the fuzz targets. Each `<name>_fuzz.cpp` defines `LLVMFuzzerTestOneInput`, the entry point of libFuzzer, and becomes an executable of its own, `<name>_fuzz`: with libFuzzer, under a compiler that has it, Clang, except that of Xcode, and MSVC; otherwise with `fuzz/main.cpp`, which runs the target on the inputs it is given. `fuzz/corpus/<name>/` holds the seeds of a target and the inputs of its crashes once fixed, and `xmake test` runs the target on each of them. `xmake run <name>_fuzz` fuzzes it from these and from the corpus that fuzzing grows, in `build/fuzz/<name>/corpus/`, out of the repository: it adds to that corpus the inputs it finds, and writes the inputs of its crashes to `build/fuzz/<name>/`.
- `compile/`: the compile-time tests, for an interface whose contracts the compiler checks, such as the constraints of templates. `xmake test` runs them, and a plain build skips them. Each `<name>_compile_pass.cpp` is a test that passes when it builds, and each `<name>_compile_fail.cpp` one that passes when it does not. What must not compile is checked, where a `requires` expression can tell it, by a `static_assert` in a test that must build: a test that must fail passes on whatever error stops it, a typo included.
- `benchmark/`: the benchmarks, created once the requirements have a performance measure.
- `integration/`: the tests that run the product's own processes or its command line, created once the product has them.

The fuzz targets and the compile-time tests may also be split into subdirectories. Each is then named after the path of its file, with `.` for `/`, and the seeds and the output of a fuzz target follow that path: `fuzz/<dir>/<name>_fuzz.cpp` is the target `<dir>.<name>_fuzz`, with its seeds in `fuzz/corpus/<dir>/<name>/` and its output in `build/fuzz/<dir>/<name>/`.

The files of the tests end in these suffixes whatever the naming style of the project: the build files find the fuzz targets and the compile-time tests by them, and the suffix of the unit tests tells them from the code they use. The skeleton's `xmake.lua` in `unit/`, `fuzz/`, and `compile/` build these tests this way, and `tests/xmake.lua` includes that of each kind the project has. The code that several kinds share is in `tests/` itself, and depends on no test framework; what one kind alone uses stays in its directory, and in a subdirectory of it when the tests of that subdirectory alone use it.

The sanitizers are turned on for the whole project, so that the code under test is built with them too: `xmake f --policies=build.sanitizer.address,build.sanitizer.undefined`, without `undefined` under MSVC, which lacks it. The unit and integration tests, and fuzzing, run in that build. Code that runs concurrently is also tested in another build with `build.sanitizer.thread` alone, since it cannot be combined with `address`.

## Project Skeleton

A project in C++ starts from the skeleton in `shared/cpp-skeleton/`. Its files go to the project's root as they are, except:

- `PROJECT` is the project's name: the name of the project's directory, unless the user names another. `YEAR` is the current year, and `DESCRIPTION` one sentence on what the product does.
- `LICENSE` and `NOTICE` are for the license the user chooses, Apache 2.0 with the LLVM exception recommended. For another license, `LICENSE` holds its official text, and `NOTICE` stays only when that license uses one; for none, both are left out.
- Where the technology the user chooses differs from the skeleton, the skeleton follows the choice.

The skeleton is created as soon as the project is known to be in C++, so that it is the project's first commit: with the settings, when the request says so (`req/guide.md`), otherwise once the user chooses C++ (`arch/guide.md`). The license is asked with the questions of that moment. Once it is created, check that `xmake f -y` configures it, and give at once its own suggested commit message.
