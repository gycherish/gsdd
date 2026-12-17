-- Each source file here is a compile-time test, run by `xmake test`: it passes when it builds,
-- or, when its name ends in `_fail`, when it does not.
target("compile_tests")
    set_kind("object")
    set_default(false)
    -- The tests are never run: AddressSanitizer would only make MSVC warn that they lack debug information.
    set_policy("build.sanitizer.address", false)
    for _, file in ipairs(os.files("*.cpp")) do
        local name = path.basename(file)
        local should_fail = name:endswith("_fail")
        add_tests(name, {files = file, build_should_fail = should_fail, build_should_pass = not should_fail})
    end
