### A Pluto.jl notebook ###
# v0.20.21

using Markdown
using InteractiveUtils

# This Pluto notebook uses @bind for interactivity. When running this notebook outside of Pluto, the following 'mock version' of @bind gives bound variables a default value (instead of an error).
macro bind(def, element)
    #! format: off
    return quote
        local iv = try Base.loaded_modules[Base.PkgId(Base.UUID("6e696c72-6542-2067-7265-42206c756150"), "AbstractPlutoDingetjes")].Bonds.initial_value catch; b -> missing; end
        local el = $(esc(element))
        global $(esc(def)) = Core.applicable(Base.get, el) ? Base.get(el) : iv(el)
        el
    end
    #! format: on
end

# ╔═╡ af757cc3-24d3-4772-901d-e80ca6df96f5
begin
	import Pkg
	Pkg.activate(Base.current_project(@__DIR__))
	Pkg.instantiate()
end

# ╔═╡ 1d507942-f454-11f0-bd71-633347fa185b
begin
	Pkg.develop(path="../../PlutoUI.jl") 
	using PlutoUI
end

# ╔═╡ 549e7342-7c49-4332-ad71-8d5fe0e376f6
using Revise

# ╔═╡ a2f30af0-894c-4384-a7a1-af2411843949
using Plots

# ╔═╡ 625d7636-6406-4dae-b919-17af0661b051
md"""
# Test Knob
"""

# ╔═╡ aa1a0237-39f8-479a-8e3d-496a3c7b43c8
@bind knob_test Knob(0:5:360, default=0)

# ╔═╡ 711c8fb8-50aa-47be-b0b8-cac020ce56c1
md"""
# Combine: Make Custom Widget for Wave
"""

# ╔═╡ e8895bb0-07c6-47b4-a0d5-8bdcb89dc30f
round(0.2π, digits = 3)

# ╔═╡ 3bb3ce8e-490b-40b2-83a9-2c3553961cf6
function sin_wave()
PlutoUI.combine() do Child
	md"""
	$(
		Child("angle", Knob(0:round(0.2π, digits = 3):2π, default=0))  
	)
	A $(Child("A", Slider(1:10)))
	
	ω $(Child("ω", Slider(0:round(0.2π, digits = 3):2π)))
	"""
end
end

# ╔═╡ bfcad9ef-5593-4c5d-99ef-123d3d44ce06
function plot_3d(xs, f; kwargs...)
    x_vals = xs
    tuple_vals = f.(x_vals)
    y_vals = getindex.(tuple_vals, 1) 
    z_vals = getindex.(tuple_vals, 2)
    
    p = plot(x_vals, y_vals, z_vals; 
        label = :none, 
        legend = :none,
        xlabel = "x", ylabel = "y", zlabel = "z",
        lw = 2,            
        camera = (45, 30),
        xlim = (0, 20), ylim = (-10, 10), zlim=(-10, 10),
        kwargs...
    )

    plot!(p, [0, 20], [0, 0], [0, 0], 
        label = "Axis",
        linecolor = :black,
        linestyle = :dash,
        lw = 1
    )
    
    return p
end

# ╔═╡ c0c5d0e1-a1ac-49d8-97d1-144e763b5807
function func(x, wave) 
	(wave.A*sin(x + wave.ω) * cos(wave.angle), wave.A*sin(x + wave.ω) * sin(wave.angle))
end

# ╔═╡ 151727b8-8c25-4cdc-ad23-f3765ce4f238
begin
	bond1 = @bind wave1 sin_wave()
	x_vals = 0:0.1:20
end

# ╔═╡ 1cc85e57-e9e6-4660-b7dd-2fd1715cf205
begin
	bond2 = @bind wave2 sin_wave()
	"bond2"
end

# ╔═╡ 32e9ee29-9b28-4749-94e7-5bcf0b3ec59c
PlutoUI.ExperimentalLayout.grid([
    bond1 bond2
    plot_3d(x_vals, x->func(x, wave1).+func(x, wave2), size=(800, 800)) Text("")
])

# ╔═╡ Cell order:
# ╠═af757cc3-24d3-4772-901d-e80ca6df96f5
# ╠═549e7342-7c49-4332-ad71-8d5fe0e376f6
# ╠═a2f30af0-894c-4384-a7a1-af2411843949
# ╠═1d507942-f454-11f0-bd71-633347fa185b
# ╟─625d7636-6406-4dae-b919-17af0661b051
# ╠═aa1a0237-39f8-479a-8e3d-496a3c7b43c8
# ╟─711c8fb8-50aa-47be-b0b8-cac020ce56c1
# ╠═e8895bb0-07c6-47b4-a0d5-8bdcb89dc30f
# ╠═3bb3ce8e-490b-40b2-83a9-2c3553961cf6
# ╠═bfcad9ef-5593-4c5d-99ef-123d3d44ce06
# ╠═c0c5d0e1-a1ac-49d8-97d1-144e763b5807
# ╠═151727b8-8c25-4cdc-ad23-f3765ce4f238
# ╟─1cc85e57-e9e6-4660-b7dd-2fd1715cf205
# ╠═32e9ee29-9b28-4749-94e7-5bcf0b3ec59c
