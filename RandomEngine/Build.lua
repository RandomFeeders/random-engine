project "RandomEngine"
   kind "StaticLib"
   language "C++"
   cppdialect "C++latest"
   targetdir "Build/Binaries/%{cfg.buildcfg}"
   staticruntime "off"

   files
   {
       "Source/**.h",
       "Source/**.cpp",

       "Platform/GUI/**.h",
       "Platform/GUI/**.cpp",
   }

   includedirs
   {
      "Source",
      "Platform/GUI",

      "../Vendor/imgui",
      "../Vendor/glfw/include",
      "../Vendor/stb_image",

      "%{IncludeDir.VulkanSDK}",
      "%{IncludeDir.glm}",
      "%{IncludeDir.spdlog}",
   }

   links
   {
       "ImGui",
       "GLFW",
       "%{Library.Vulkan}",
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
      defines { "RE_DIST" }
      runtime "Release"
      optimize "On"
      symbols "Off"