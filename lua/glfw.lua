local glfwPath, glfwErr = kiso.searchKaf("glfw", kiso.cpath)
if not glfwPath then
    error(glfwErr)
end

local glfwLibPath = kiso.getLibRealPath(glfwPath)
if not glfwLibPath then
    error("Unable to extract GLFW native library '" .. glfwPath .. "'")
end

return glfwLibPath