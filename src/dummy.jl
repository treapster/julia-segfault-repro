module dummy
abstract type AbstractBase{Parent} end

mutable struct Foo <: AbstractBase{Nothing}
    function Foo(;
    )
        new(
        )
    end
end

mutable struct Bar <: AbstractBase{Foo}
    _parent::Foo
    Name::String
    A::Int
    B::Int
    const Vals::Vector{Float64}
    FileName::String

    function Bar(;
        Name,
        A,
        B,
        Vals,
        FileName
    )
        _Vals = Vals isa Number ? Int[Vals] : Vals
        return new(
            Foo(),
            Name,
            A,
            B,
            _Vals,
            FileName,
        )
    end #function
end

function Base.setproperty!(
    self::T,
    f::Symbol,
    x;
    caller = T,
) where {Parent,T<:AbstractBase{Parent}}
    if f in fieldnames(T)
        if !isconst(T, f)
            return setfield!(self, f, x)
        else
            error("setfield!: const field .$(f) of type $(caller) cannot be changed")
        end
    elseif !isnothing(getfield(self, :_parent))
        return setproperty!(getfield(self, :_parent), f, x, caller = caller)
    else
        error("type $(caller) has no field $(f)")
    end
end

function Base.setproperty!(value::Bar, name::Symbol, x)
    if name == :Name
        setfield!(value, name, x)
        value.FileName = ""
    else
        @invoke Base.setproperty!(value::AbstractBase, name::Symbol, x, caller="bar")
    end
end

function reproduce_bug()
        bar = Bar(
            Name = "",
            A = 3,
            B = 3,
            Vals = [],
            FileName = "",
        )
        bar.Name = "x"
        return bar
end

end # module dummy
