/// @file
/// The main function of a fuzz target built without libFuzzer: it runs the target once on each file it is given, and
/// on each file under each directory it is given. The options of libFuzzer, which start with `-`, are ignored.

#include <cstddef>
#include <cstdint>
#include <filesystem>
#include <fstream>
#include <iterator>
#include <span>
#include <string_view>
#include <vector>

extern "C" int LLVMFuzzerTestOneInput(const std::uint8_t* data, std::size_t size);

namespace {

/// Runs the fuzz target on the contents of `file`.
void run_file(const std::filesystem::path& file) {
    std::ifstream in{file, std::ios::binary};
    const std::vector<char> bytes{std::istreambuf_iterator<char>{in}, std::istreambuf_iterator<char>{}};
    LLVMFuzzerTestOneInput(reinterpret_cast<const std::uint8_t*>(bytes.data()), bytes.size());
}

} // namespace

int main(int argc, char** argv) {
    for (const std::string_view arg : std::span{argv, static_cast<std::size_t>(argc)}.subspan(1)) {
        if (arg.starts_with('-')) {
            continue;
        }
        const std::filesystem::path path{arg};
        if (std::filesystem::is_directory(path)) {
            for (const auto& entry : std::filesystem::recursive_directory_iterator{path}) {
                if (entry.is_regular_file()) {
                    run_file(entry.path());
                }
            }
        } else {
            run_file(path);
        }
    }
    return 0;
}
