
julia --project -e "using Pkg; Pkg.instantiate()"
julia --project build.jl
julia --project  -J sys.so -e 'import dummy; dummy.reproduce_bug()'
