-- vim: foldmethod=marker

-- ============================================================
--    __ __              __             __
--   / // /_ _____  ____/ /__ ____  ___/ /
--  / _  / // / _ \/ __/ / _ `/ _ \/ _  / _   _   _
-- /_//_/\_, / .__/_/ /_/\_,_/_//_/\_,_/ (_) (_) (_)
--      /___/_/
-- ============================================================

-- Common Config Sourcing
-- require("lua/startup")
-- require("lua/keys")
-- require("lua/anims")
-- require("lua/decor")
-- require("lua/rules")
-- require("lua/input")
-- require("lua/layouts")
-- require("lua/misc")
-- require("lua/permissions")

local config_dir = os.getenv("HOME") .. "/.config/hypr/"

local files = {
    "lua/startup",
    "lua/keys",
    "lua/anims",
    "lua/decor",
    "lua/rules",
    "lua/input",
    "lua/layouts",
    "lua/misc",
    "lua/permissions",
}

for _, module in ipairs(files) do
    local file_path = config_dir .. module .. ".lua"

    local f = io.open(file_path, "r")
    if f ~= nil then
        io.close(f)
        require(module)
    end
end

-- Device Overrides and ENVs
local function load_host_config()
    local f = io.open("/etc/hostname", "r")
    local hostname = f:read("*l")

    if f then
        f:close()
    end

    if hostname == "jan-latty-linux" then
        -- hl.exec_cmd("notify-send 'LAPTOP - ORIDE'")
        require("lua/ORIDE_laptop")
    elseif hostname == "jan-mylly-linux" then
        -- hl.exec_cmd("notify-send 'Desktop - ORIDE'")
        require("lua/ORIDE_desktop")
    end
end
load_host_config()

--
--
--                     x@@@@@@      @@@@      @@@@@@@@@
--               @                    @@@   @@@@@@@@@@@@
--            @@@@                          @@@@@@@@@@@@@
--           @@           @@@@@@@@@         @@@@@@@@@@@@@
--                   @@@@@@@@@@@@@@@@@@@    @@@@@@@@@@@@
--                @@@@@@@@@@@@@@@@@@@@@@@@@   @@@@@@@@@
--     @@#      @@@@@@@@@@@@@@@@@@@@@@@@@@@@@
--    @@      @@@@@@@@@@@@@@@@@@@       @@@@@@@       @
--           @@@@@@@@@@@@@@@@@@           @@@@@@      @@
--          @@@@@@@@@@@@@@@@@@@           @@@@@@@     @@@
--         @@@@@@@@@@@@@@@@@@@@           @@@@@@@@
-- @@@    @@@@@@@@@@@@@@@@@@@@@           @@@@@@@@-
-- @@     @@@@@@@@@@@@@@@@@@@@@@@$     @@@@@@@@@@@@     @@
-- @@     @@@@@@@   @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@     @@
--        @@@@@@@   @@@@@@  @@@@  @@       @@@@@@@@     @@
--        @@@@@@@   @@@@@@  @@@@  @@@@@@@   @@@@@@
--         @@@@@@   @@@@@@  @@@@  @@        @@@@@@
--  @@@     @@@@@   @@@@@@  @@@   @@  @@@   @@@@@
--   @@      @@@@       @@=       @@        @@@@      @@
--    @@      @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@      @@
--              @@@@@@@@@@@@@@@@@@@@@@@@@@@@@      =@@
--                @@@@@@@@@@@@@@@@@@@@@@@@@
--         @@        @@@@@@@@@@@@@@@@@@@
--         &@@@           -@@@@@@@            @@@
--            @                            @@@@
--                   @@
--                   @@@@@      @@@@@@@
--
