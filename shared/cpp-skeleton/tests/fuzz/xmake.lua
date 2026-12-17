-- Each `<name>_fuzz.cpp` here, or in a subdirectory, is a fuzz target. libFuzzer comes with Clang and MSVC, but not
-- with GCC or the Clang of Xcode: with those, the target is linked with main.cpp instead, which runs it on the inputs
-- it is given.
rule("fuzz_target")
    on_config(function (target)
        if target:has_tool("cxx", "clang", "clangxx", "clang_cl", "cl") and not target:toolchain("xcode") then
            target:add("cxxflags", "-fsanitize=fuzzer")
            if target:has_tool("ld", "clang", "clangxx") then
                target:add("ldflags", "-fsanitize=fuzzer")
            elseif target:has_tool("ld", "link") then
                -- The thunks of incremental linking make libFuzzer take the functions it looks for as missing.
                target:add("ldflags", "/INCREMENTAL:NO")
            end
        else
            target:add("files", path.join(os.scriptdir(), "main.cpp"))
        end
    end)
rule_end()

-- A target is named after the path of its file, with `.` for `/`: `<dir>/<name>_fuzz.cpp` is `<dir>.<name>_fuzz`.
-- `xmake test` runs it on its seeds, in corpus/<dir>/<name>/. `xmake run <dir>.<name>_fuzz` fuzzes it from its seeds
-- and from the corpus that fuzzing grows, in build/fuzz/<dir>/<name>/corpus/, where it adds the inputs it finds; it
-- writes the inputs of its crashes to build/fuzz/<dir>/<name>/.
for _, file in ipairs(os.files("**_fuzz.cpp")) do
    local subject = path.unix(path.relative(file, os.scriptdir())):match("^(.*)_fuzz%.cpp$")
    local seeds = path.join(os.scriptdir(), "corpus", subject)
    local outdir = path.join("build", "fuzz", subject)
    local runargs = {path.join(outdir, "corpus"), "-artifact_prefix=" .. outdir .. "/"}
    target(subject:gsub("/", ".") .. "_fuzz")
        set_kind("binary")
        add_files(file)
        add_rules("fuzz_target")
        if os.isdir(seeds) then
            table.insert(runargs, path.relative(seeds, os.projectdir()))
            add_tests("corpus", {runargs = {"-runs=0", seeds}})
        end
        set_rundir("$(projectdir)")
        set_runargs(runargs)
        before_run(function (target)
            os.mkdir(path.join(os.projectdir(), outdir, "corpus"))
        end)
end
