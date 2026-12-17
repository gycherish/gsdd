-- Each source file here is a fuzz target. libFuzzer comes with Clang and MSVC, but not with GCC or the Clang of
-- Xcode: with those, the target is linked with replay/main.cpp instead, which runs it on the inputs it is given.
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
            target:add("files", path.join(os.scriptdir(), "replay", "main.cpp"))
        end
    end)
rule_end()

-- `xmake test` runs each target on its seeds, in corpus/<name>/. `xmake run fuzz_<name>` fuzzes it from its seeds
-- and from the corpus that fuzzing grows, in build/fuzz/<name>/corpus/, where it adds the inputs it finds; it writes
-- the inputs of its crashes to build/fuzz/<name>/.
for _, file in ipairs(os.files("*.cpp")) do
    local name = path.basename(file)
    local seeds = path.join(os.scriptdir(), "corpus", name)
    local outdir = path.join("build", "fuzz", name)
    local runargs = {path.join(outdir, "corpus"), "-artifact_prefix=" .. outdir .. "/"}
    target("fuzz_" .. name)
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
