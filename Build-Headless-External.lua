-- RandomEngineExternal-Headless.lua

IncludeDir = {}
IncludeDir["glm"] = "../Vendor/glm"
IncludeDir["spdlog"] = "../Vendor/spdlog/include"

group "Dependencies"
   include "Vendor/yaml-cpp"
group ""

group "Core"
    include "RandomEngine/Build-Headless.lua"
group ""