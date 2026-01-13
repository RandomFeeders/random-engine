project "Sandbox"
   kind "ConsoleApp"
   language "C++"
   cppdialect "C++latest"
   targetdir "Build/Binaries/%{cfg.buildcfg}"
   staticruntime "off"

   files { "src/**.h", "src/**.cpp" }

   includedirs
   {
      "../Vendor/imgui",
      "../Vendor/glfw/include",

      "../RandomEngine/Source",
      "../RandomEngine/Platform/GUI",

      "%{IncludeDir.VulkanSDK}",
      "%{IncludeDir.glm}",
   }

    links
    {
        "RandomEngine"
    }

   targetdir ("%{wks.location}/Build/Binaries/" .. outputdir .. "/%{prj.name}")
	objdir ("%{wks.location}/Build/Intermediates/" .. outputdir .. "/%{prj.name}")

   filter "system:windows"
      systemversion "latest"
      defines { "RE_PLATFORM_WINDOWS" }
      buildoptions { "/utf-8" }

   filter "configurations:Debug"
      defines { "RE_DEBUG" }
      runtime "Debug"
      symbols "On"

   filter "configurations:Release"
      defines { "RE_RELEASE" }
      runtime "Release"
      optimize "On"
      symbols "On"

   filter "configurations:Dist"
      kind "WindowedApp"
      defines { "RE_DIST" }
      runtime "Release"
      optimize "On"
      symbols "Off"