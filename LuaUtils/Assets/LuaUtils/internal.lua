-- These functions are made specifically for this library for things like error handling
-- You technically can use these functions for your own cutscenes, but there's no real need to

local vector2 = require("#microsoft.xna.framework.vector2")
local engine = require("#monocle.engine")
local celeste = require("#celeste")
local lua_helper = require("#Celeste.Mod.LuaCutscenes.LuaHelper")
local celesteMod = celeste.mod

local internal = {}

function internal.error(message, levelOffset)
    if not message then return end
    levelOffset = levelOffset or 0
    local namespace = "Lua Cutscenes Helper"
    local info = debug.getinfo(2 + levelOffset, "lS")
    local output = "ERROR IN LUA CUTSCENE\n" ..
        message .. "\n" ..
        "in file " .. info.short_src ..
        ":" .. tostring(info.currentline)
    celesteMod.logger.log(celesteMod.LogLevel.Error, namespace, output)
    helpers.say("BUDC_LUAUTILS_ERRORMESSAGE")
end

return internal