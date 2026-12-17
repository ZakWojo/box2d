project "Box2D"
    kind "StaticLib"
    language "C"
    cdialect "C11" -- Box2D 3+ is written in modern C
    staticruntime "off"
	warnings "off"

    targetdir ("bin/" .. "%{cfg.buildcfg}")
    objdir ("bin-int/" .. "%{cfg.buildcfg}")

    -- Include the public API directories and internal src files
    includedirs {
        "include",
        "src"
    }

    -- Include all C source files natively from Box2D 3.2's flat src folder
    files {
        "include/box2d/*.h",
        "src/*.c",
        "src/*.h"
    }

    -- Export the public include directory to any project linking against Box2D
    externalincludedirs {
        "include"
    }

    filter "system:windows"
        systemversion "latest"
        defines {
            "_CRT_SECURE_NO_WARNINGS",
            "BOX2D_DISABLE_SIMD"
        }

	filter "configurations:Debug"
		runtime "Debug"
		symbols "on"

	filter { "system:windows", "configurations:Debug-AS" }	
		runtime "Debug"
		symbols "on"

	filter "configurations:Release"
		runtime "Release"
		optimize "on"