project "RandomEngine-Headless"
   kind "StaticLib"
   language "C++"
   cppdialect "C++latest"
   targetdir "Build/Binaries/%{cfg.buildcfg}"
   staticruntime "off"

   files
   {
       "Source/**.h",
       "Source/**.cpp",

       "Platform/Headless/**.h",
       "Platform/Headless/**.cpp",
   }

   includedirs
   {
      "Source",
      "Platform/Headless",

      "%{IncludeDir.glm}",
      "%{IncludeDir.spdlog}",
   }

   links
   {
   }

   defines { "RE_HEADLESS" }

   targetdir ("%{wks.location}/Build/Binaries/" .. outputdir .. "/%{prj.name}")
	objdir ("%{wks.location}/Build/Intermediates/" .. outputdir .. "/%{prj.name}")

   filter "system:windows"
      systemversion "latest"
      defines { "RE_PLATFORM_WINDOWS" }
      buildoptions { "/utf-8" }

   filter "system:linux"
      systemversion "latest"
      defines { "RE_PLATFORM_LINUX" }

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
      defines { "RE_DIST" }
      runtime "Release"
      optimize "On"
      symbols "Off"