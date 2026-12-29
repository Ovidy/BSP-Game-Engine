-- Export Compile Commands module for clangd support
require "build/ecc/ecc"

newoption
{
    trigger = "graphics",
    value = "OPENGL_VERSION",
    description = "version of OpenGL to build raylib against",
    allowed = {
        { "opengl11", "OpenGL 1.1"},
        { "opengl21", "OpenGL 2.1"},
        { "opengl33", "OpenGL 3.3"},
        { "opengl43", "OpenGL 4.3"},
        { "openges2", "OpenGL ES2"},
        { "openges3", "OpenGL ES3"},
        { "software", "OpenGL 1.1 Software Render"}
    },
    default = "opengl33"
}

newoption
{
    trigger = "backend",
    value = "BACKEND_TYPE",
    description = "Backend Platform to use",
    allowed = {
        { "glfw", "GLFW"},
        { "rgfw", "RGFW"},
        { "win32", "WIN32"},
    },
    default = "glfw"
}

newoption
{
    trigger = "wayland",
    value = "WAYLAND",
    description = "build for wayland",
    allowed = {
        { "off", "Off"},
        { "on", "On"}
    },
    default = "off"
}

function download_progress(total, current)
    local ratio = current / total;
    ratio = math.min(math.max(ratio, 0), 1);
    local percent = math.floor(ratio * 100);
    print("Download progress (" .. percent .. "%/100%)")
end

function check_raylib()
    os.chdir("external")
    if(os.isdir("raylib-master") == false) then
        if(not os.isfile("raylib-master.zip")) then
            print("Raylib not found, downloading from github")
            local result_str, response_code = http.download("https://github.com/raysan5/raylib/archive/refs/heads/master.zip", "raylib-master.zip", {
                progress = download_progress,
                headers = { "From: Premake", "Referer: Premake" }
            })
        end
        print("Unzipping to " ..  os.getcwd())
        zip.extract("raylib-master.zip", os.getcwd())
        os.remove("raylib-master.zip")
    end
    os.chdir("../")
end

function check_glm()
    os.chdir("external")
    -- GLM is usually in a folder named 'glm' or 'glm-master'
    if(os.isdir("glm") == false) then
        if(not os.isfile("glm.zip")) then
            print("GLM not found, downloading from github...")
            -- Using a direct link to the 1.0.1 release (or use master)
            local result_str, response_code = http.download("https://github.com/g-truc/glm/archive/refs/heads/master.zip", "glm.zip", {
                progress = download_progress,
                headers = { "From: Premake", "Referer: Premake" }
            })
        end
        print("Unzipping GLM...")
        zip.extract("glm.zip", os.getcwd())
        
        -- Clean up: Rename folder to just 'glm' for easier pathing
        -- Note: check the exact folder name in the zip, usually 'glm-master'
        if (os.isdir("glm-master")) then
            os.rename("glm-master", "glm")
        end
        
        os.remove("glm.zip")
    end
    os.chdir("../")
end

function check_earcut()
    os.chdir("external")
    if(os.isdir("earcut") == false) then
        if(not os.isfile("earcut.zip")) then
            print("Earcut not found, downloading from github...")
            local result_str, response_code = http.download("https://github.com/mapbox/earcut.hpp/archive/refs/heads/master.zip", "earcut.zip", {
                progress = download_progress,
                headers = { "From: Premake", "Referer: Premake" }
            })
        end
        print("Unzipping Earcut...")
        zip.extract("earcut.zip", os.getcwd())
        
        -- The github zip extracts to a folder named 'earcut.hpp-master'
        if (os.isdir("earcut.hpp-master")) then
            os.rename("earcut.hpp-master", "earcut")
        end
        
        os.remove("earcut.zip")
    end
    os.chdir("../")
end

function check_entt()
    os.chdir("external")
    if(os.isdir("entt") == false) then
        if(not os.isfile("entt.zip")) then
            print("EnTT not found, downloading from github...")
            local result_str, response_code = http.download("https://github.com/skypjack/entt/archive/refs/heads/master.zip", "entt.zip", {
                progress = download_progress,
                headers = { "From: Premake", "Referer: Premake" }
            })
        end
        print("Unzipping EnTT...")
        zip.extract("entt.zip", os.getcwd())
        
        -- The github zip extracts to a folder named 'entt-master'
        if (os.isdir("entt-main")) then
            os.rename("entt-main", "entt")
        end
        
        os.remove("entt.zip")
    end
    os.chdir("../")
end

function build_externals()
     print("calling externals")
     check_raylib()
     check_glm()
     check_earcut()
     check_entt()
end

function platform_defines()
     filter {"options:backend=glfw"}
        defines{"PLATFORM_DESKTOP"}

    filter {"options:backend=rgfw"}
        defines{"PLATFORM_DESKTOP_RGFW"}

    filter {"options:backend=win32"}
        defines{"PLATFORM_DESKTOP_WIN32"}

    filter {"options:graphics=opengl43"}
        defines{"GRAPHICS_API_OPENGL_43"}

    filter {"options:graphics=opengl33"}
        defines{"GRAPHICS_API_OPENGL_33"}

    filter {"options:graphics=opengl21"}
        defines{"GRAPHICS_API_OPENGL_21"}

    filter {"options:graphics=opengl11"}
        defines{"GRAPHICS_API_OPENGL_11"}

    filter {"options:graphics=openges3"}
        defines{"GRAPHICS_API_OPENGL_ES3"}

    filter {"options:graphics=openges2"}
        defines{"GRAPHICS_API_OPENGL_ES2"}

    filter {"options:graphics=software"}
        defines{"GRAPHICS_API_OPENGL_SOFTWARE"}

    filter {"system:macosx"}
        disablewarnings {"deprecated-declarations"}

    filter {"system:linux", "options:wayland=off"}
        defines {"_GLFW_X11"}

    filter {"system:linux", "options:wayland=on"}
        defines {"_GLFW_WAYLAND"}

    filter {}
end

-- if you don't want to download raylib, then set this to false, and set the raylib dir to where you want raylib to be pulled from, must be full sources.
downloadRaylib = true
raylib_dir = "external/raylib-master"

workspaceName = "Game"

if (os.isdir('build_files') == false) then
    os.mkdir('build_files')
end

if (os.isdir('external') == false) then
    os.mkdir('external')
end

workspace (workspaceName)
    location "."
    configurations { "Debug", "Release"}
    platforms { "x64", "x86", "ARM64"}

    defaultplatform ("x64")

    filter "configurations:Debug"
        defines { "DEBUG" }
        symbols "On"

    filter "configurations:Release"
        defines { "NDEBUG" }
        optimize "On"

    filter {"configurations:Release", "action:vs*"}
       linktimeoptimization "On"

    filter { "platforms:x64" }
        architecture "x86_64"

    filter { "platforms:ARM64" }
        architecture "ARM64"

    filter {}

    targetdir "bin/%{cfg.buildcfg}/"

if (downloadRaylib) then
    build_externals()
    end

    startproject(workspaceName)

    -- Define where all the generated Makefiles/Project files should go
    location "."

    -- ========================================================
    -- PROJECT 1: THE ENGINE (Static Library)
    -- ========================================================
    project "BSPEngine"
        kind "StaticLib"
        language "C++"
        targetdir "bin/%{cfg.buildcfg}"
        objdir "obj/%{cfg.buildcfg}/Engine"

        vpaths 
        {
            ["Header Files/*"] = { "Engine/include/**.h", "Engine/include/**.hpp" },
            ["Source Files/*"] = { "Engine/src/**.c", "Engine/src/**.cpp" }
        }
        
        -- Grab all source code ONLY from the Engine folder
        files {
            "Engine/src/**.c", 
            "Engine/src/**.cpp", 
            "Engine/include/**.h", 
            "Engine/include/**.hpp"
        }

        includedirs { 
            "Engine/include", 
            "Engine/src",
            "external/glm", 
            "external/earcut/include",
            "external/entt/single_include",
            raylib_dir .. "/src" 
        }

        cdialect "C17"
        cppdialect "C++20"
        --flags { "ShadowedVariables"}
        platform_defines()

        filter "action:vs*"
            defines{"_WINSOCK_DEPRECATED_NO_WARNINGS", "_CRT_SECURE_NO_WARNINGS"}
            characterset ("Unicode")
            buildoptions { "/Zc:__cplusplus" }
        filter {}


    -- ========================================================
    -- PROJECT 2: RAYLIB (Static Library)
    -- ========================================================
    project "raylib"
        kind "StaticLib"
        platform_defines()
        language "C"
        
        targetdir "bin/%{cfg.buildcfg}"
        objdir "obj/%{cfg.buildcfg}/raylib"

        filter {"options:wayland=on"}
            defines {"GLFW_LINUX_ENABLE_WAYLAND=TRUE" }

        filter {"options:wayland=on", "system:linux"}
            prebuildcommands {
                "@echo Generating Wayland protocols...",
                "@wayland-scanner client-header " .. raylib_dir .. "/src/external/glfw/deps/wayland/wayland.xml " .. raylib_dir .. "/src/wayland-client-protocol.h",
                "@wayland-scanner client-header " .. raylib_dir .. "/src/external/glfw/deps/wayland/xdg-shell.xml " .. raylib_dir .. "/src/xdg-shell-client-protocol.h",
                "@wayland-scanner client-header " .. raylib_dir .. "/src/external/glfw/deps/wayland/xdg-decoration-unstable-v1.xml " .. raylib_dir .. "/src/xdg-decoration-unstable-v1-client-protocol.h",
                "@wayland-scanner client-header " .. raylib_dir .. "/src/external/glfw/deps/wayland/viewporter.xml " .. raylib_dir .. "/src/viewporter-client-protocol.h",
                "@wayland-scanner client-header " .. raylib_dir .. "/src/external/glfw/deps/wayland/relative-pointer-unstable-v1.xml " .. raylib_dir .. "/src/relative-pointer-unstable-v1-client-protocol.h",
                "@wayland-scanner client-header " .. raylib_dir .. "/src/external/glfw/deps/wayland/pointer-constraints-unstable-v1.xml " .. raylib_dir .. "/src/pointer-constraints-unstable-v1-client-protocol.h",
                "@wayland-scanner client-header " .. raylib_dir .. "/src/external/glfw/deps/wayland/fractional-scale-v1.xml " .. raylib_dir .. "/src/fractional-scale-v1-client-protocol.h",
                "@wayland-scanner client-header " .. raylib_dir .. "/src/external/glfw/deps/wayland/xdg-activation-v1.xml " .. raylib_dir .. "/src/xdg-activation-v1-client-protocol.h",
                "@wayland-scanner client-header " .. raylib_dir .. "/src/external/glfw/deps/wayland/idle-inhibit-unstable-v1.xml " .. raylib_dir .. "/src/idle-inhibit-unstable-v1-client-protocol.h",
            }
        filter {}

        filter "action:vs*"
            defines{"_WINSOCK_DEPRECATED_NO_WARNINGS", "_CRT_SECURE_NO_WARNINGS"}
            characterset ("Unicode")
            buildoptions { "/Zc:__cplusplus" }
        filter{}

        includedirs {raylib_dir .. "/src", raylib_dir .. "/src/external/glfw/include" }
        
        vpaths
        {
            ["Header Files"] = { raylib_dir .. "/src/**.h"},
            ["Source Files/*"] = { raylib_dir .. "/src/**.c"},
        }
        
        files {raylib_dir .. "/src/*.h", raylib_dir .. "/src/*.c"}

        removefiles {raylib_dir .. "/src/rcore_*.c"}

        filter { "system:macosx", "files:" .. raylib_dir .. "/src/rglfw.c" }
            compileas "Objective-C"

        filter{}


    -- ========================================================
    -- PROJECT 3: THE GAME (Executable)
    -- ========================================================
    project (workspaceName)
        kind "ConsoleApp"
        language "C++"
        targetdir "bin/%{cfg.buildcfg}"
        objdir "obj/%{cfg.buildcfg}/Game"

        filter {"system:windows", "configurations:Release", "action:gmake*"}
            kind "WindowedApp"
            buildoptions { "-Wl,--subsystem,windows" }

        filter {"system:windows", "configurations:Release", "action:vs*"}
            kind "WindowedApp"
            entrypoint "mainCRTStartup"

        filter "action:vs*"
            debugdir "$(SolutionDir)"
        filter {}
        
        vpaths 
        {
            ["Header Files/*"] = { "Game/include/**.h", "Game/include/**.hpp" },
            ["Source Files/*"] = { "Game/src/**.c", "Game/src/**.cpp" },
            ["Game Resource Files/*"] = { "Game/resources/**" }
        }

        -- Grab source code ONLY from the Game folder
        files {
            "Game/src/**.c",
            "Game/src/**.cpp",
            "Game/include/**.h", 
            "Game/include/**.hpp"
        }
        
        filter {"system:windows", "action:vs*"}
            files {"Game/resources/**"}
        filter{}
        
        -- The Game needs to see the Engine's headers!
        includedirs { 
            "Engine/include",
            "Game/include",
            "external/glm", 
            "external/entt/single_include",
            raylib_dir .. "/src" 
        }

        -- LINKING: The Game links to the Engine AND Raylib
        links {"BSPEngine", "raylib"}

        cdialect "C17"
        cppdialect "C++20"
        platform_defines()

        filter "action:vs*"
            defines{"_WINSOCK_DEPRECATED_NO_WARNINGS", "_CRT_SECURE_NO_WARNINGS"}
            characterset ("Unicode")
            buildoptions { "/Zc:__cplusplus" }

        -- OS SPECIFIC SYSTEM LINKS
        filter "system:windows"
            defines{"_WIN32"}
            links {"winmm", "gdi32", "opengl32"}
            libdirs {"bin/%{cfg.buildcfg}"}

        filter "system:linux"
            links {"stdc++", "pthread", "m", "dl", "rt"}

        filter {"system:linux", "options:wayland=off"}
            links {"X11"}

        filter {"system:linux", "options:wayland=on"}
            links {"wayland-client", "wayland-cursor", "wayland-egl", "xkbcommon"}

        filter "system:macosx"
            buildoptions { "-stdlib=libc++" }
            links {"c++", "OpenGL.framework", "Cocoa.framework", "IOKit.framework", "CoreFoundation.framework", "CoreAudio.framework", "CoreVideo.framework", "AudioToolbox.framework"}
        filter{}
