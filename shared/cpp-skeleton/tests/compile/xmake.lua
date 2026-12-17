-- Each `<name>_compile_pass.cpp` here, or in a subdirectory, is a compile-time test that passes when it builds, and
-- each `<name>_compile_fail.cpp` one that passes when it does not. `xmake test` runs them; a plain build skips them.
-- A test is named after the path of its file, with `.` for `/`: `<dir>/<name>_compile_pass.cpp` is
-- `<dir>.<name>_compile_pass`.
local function test_name(file)
    return (path.unix(path.relative(file, os.scriptdir())):gsub("%.cpp$", ""):gsub("/", "."))
end

target("compile_tests")
    set_kind("object")
    set_default(false)
    -- The tests are never run: AddressSanitizer would only make MSVC warn that they lack debug information.
    set_policy("build.sanitizer.address", false)
    for _, file in ipairs(os.files("**_compile_pass.cpp")) do
        add_tests(test_name(file), {files = file, build_should_pass = true})
    end
    for _, file in ipairs(os.files("**_compile_fail.cpp")) do
        add_tests(test_name(file), {files = file, build_should_fail = true})
    end
