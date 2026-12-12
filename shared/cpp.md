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
- Logging: spdlog.
- JSON: nlohmann_json.
- Command-line arguments: argparse.

## Errors

- An operation that can fail returns `std::expected<T, std::error_code>`. When the error carries more than its code, such as a position or a name, it returns `std::expected` of a struct that holds the `std::error_code` and those details, as `std::filesystem::filesystem_error` holds its paths.
- The project's error codes are an `enum class`, made `std::error_code` values by the project's own `std::error_category`, as in Boost.

## Code Quality

- Fuzzing and the sanitizers are a first-class investment, to reduce the bugs and the vulnerabilities of the C++ code.
- Static analysis: clang-tidy.

## Code Style

- **Formatting**: `.clang-format`, based on the LLVM preset: an indent of 4 spaces, a line width of 120, `*` and `&` next to the type, opening braces on the same line, access specifiers at the indent of their class, and attributes on the line of what they apply to. A continuation line is indented 4 spaces more than the line it continues, and a trailing comment follows its code after one space. A requires clause takes a line of its own, at the indent of its `template`. `.editorconfig` holds the editor settings of every file, and is the only formatting of the files that are not C++.
- **Includes**: grouped, and sorted within each group: the file's own header, then the project's headers, the third-party headers, and the standard library headers. The project's headers are included with quotes, and all other headers with angle brackets. Headers use `#pragma once`.
- **Comments**: in the Doxygen style, written with `///`, and with `///<` when they trail code, so that they belong to the code on their line.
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

## Project Skeleton

A project in C++ starts from the skeleton in `shared/cpp-skeleton/`. Its files go to the project's root as they are, except:

- `PROJECT` is the project's name: the name of the project's directory, unless the user names another. `YEAR` is the current year, and `DESCRIPTION` one sentence on what the product does.
- `LICENSE` and `NOTICE` are for the license the user chooses, Apache 2.0 with the LLVM exception recommended. For another license, `LICENSE` holds its official text, and `NOTICE` stays only when that license uses one; for none, both are left out.
- Where the technology the user chooses differs from the skeleton, the skeleton follows the choice.

The skeleton is created as soon as the project is known to be in C++, so that it is the project's first commit: with the settings, when the request says so (`req/guide.md`), otherwise once the user chooses C++ (`arch/guide.md`). The license is asked with the questions of that moment. Once it is created, check that `xmake f -y` configures it, and give at once its own suggested commit message.
