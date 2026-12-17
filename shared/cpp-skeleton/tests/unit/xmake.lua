add_requires("gtest")

target("unit_test")
    set_kind("binary")
    add_files("**.cpp")
    add_packages("gtest")
    add_tests("default")
