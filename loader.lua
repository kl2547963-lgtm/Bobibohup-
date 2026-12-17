local OWNER_IDS = { 5306689098 }
local VALID_KEYS = {
	["abobibo6383682728"] = true,
	["abobibo62826828"]   = true,
	["abobibo6282626"]    = true,
}
local MAIN_SCRIPT_URL = "https://raw.githubusercontent.com/kl2547963-lgtm/Bobibohup-/main/main.lua"
local GET_KEY_URL     = "https://loot-link.com/XXXXX"
local IMAGE_URL       = "https://raw.githubusercontent.com/kl2547963-lgtm/Bobibohup-/main/bg.png"
local KEY_FILE        = "bobibohub_key.txt"

local C = {
	hat   = Color3.fromRGB(232, 162, 43),
	navy  = Color3.fromRGB(15, 42, 92),
	teal  = Color3.fromRGB(31, 163, 168),
	grass = Color3.fromRGB(90, 170, 80),
}

local Players = game:GetService("Players")
local lp = Players.LocalPlayer

local function runMain()
	loadstring(game:HttpGet(MAIN_SCRIPT_URL))()
end

if table.find(OWNER_IDS, lp.UserId) then
	runMain()
	return
end

local function isValid(k)
	k = tostring(k or ""):gsub("%s+", "")
	return VALID_KEYS[k] == true, k
end

if isfile and isfile(KEY_FILE) then
	if isValid(readfile(KEY_FILE)) then
		runMain()
		return
	end
end

local gui = Instance.new("ScreenGui")
gui.Name = "BobiboHubKey"
gui.ResetOnSpawn = false
gui.Parent = (gethui and gethui()) or game:GetService("CoreGui")

local frame = Instance.new("Frame", gui)
frame.Size =
