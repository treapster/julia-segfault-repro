
using PackageCompiler

const cpu_target = "generic;sandybridge,-xsaveopt,clone_all;haswell,-rdrnd,base(1)"
tmpsys_path = joinpath(@__DIR__, "sysimg-tmp.so")
sysimg_path = "sys.so"

PackageCompiler.create_sysimage(
    ["dummy"],
    sysimage_path=tmpsys_path,
    cpu_target=cpu_target,
    precompile_execution_file=joinpath(@__DIR__, "sysimage_script.jl"),
    include_transitive_dependencies=false,
    sysimage_build_args = `-g2 -O1` # default opt level also produces error
)

mv(tmpsys_path, sysimg_path, force=true)
