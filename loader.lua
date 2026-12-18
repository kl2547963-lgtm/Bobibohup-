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
frame.Size = UDim2.fromOffset(300, 420)
frame.Position = UDim2.new(0.5, -150, 0.5, -210)
frame.BackgroundColor3 = C.navy
frame.ClipsDescendants = true
frame.Active = true
frame.Draggable = true
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 14)
local fs = Instance.new("UIStroke", frame)
fs.Color = C.hat
fs.Thickness = 3

if IMAGE_URL ~= "" and writefile and getcustomasset then
	local ok, data = pcall(function() return game:HttpGet(IMAGE_URL) end)
	if ok then
		writefile("bobibohub_bg.png", data)
		local bg = Instance.new("ImageLabel", frame)
		bg.Size = UDim2.fromScale(1, 1)
		bg.BackgroundTransparency = 1
		bg.ScaleType = Enum.ScaleType.Crop
		bg.ZIndex = 1
		bg.Image = getcustomasset("bobibohub_bg.png")
	end
end

local panel = Instance.new("Frame", frame)
panel.Size = UDim2.new(1, 0, 0, 185)
panel.Position = UDim2.new(0, 0, 1, -185)
panel.BackgroundColor3 = C.navy
panel.BackgroundTransparency = 0.35
panel.BorderSizePixel = 0
panel.ZIndex = 2

local close = Instance.new("TextButton", frame)
close.Size = UDim2.fromOffset(28, 28)
close.Position = UDim2.new(1, -36, 0, 8)
close.Text = "X"
close.Font = Enum.Font.GothamBold
close.TextColor3 = Color3.new(1, 1, 1)
close.BackgroundColor3 = C.navy
close.ZIndex = 3
Instance.new("UICorner", close)
close.MouseButton1Click:Connect(function() gui:Destroy() end)

local box = Instance.new("TextBox", frame)
box.Size = UDim2.new(1, -40, 0, 38)
box.Position = UDim2.fromOffset(20, 250)
box.PlaceholderText = "Nhập key..."
box.Text = ""
box.Font = Enum.Font.Gotham
box.TextSize = 15
box.TextColor3 = Color3.new(1, 1, 1)
box.PlaceholderColor3 = Color3.fromRGB(190, 200, 220)
box.BackgroundColor3 = C.navy
box.ClearTextOnFocus = false
box.ZIndex = 3
Instance.new("UICorner", box)
local bs = Instance.new("UIStroke", box)
bs.Color = C.teal
bs.Thickness = 2

local status = Instance.new("TextLabel", frame)
status.Size = UDim2.new(1, -40, 0, 20)
status.Position = UDim2.fromOffset(20, 292)
status.BackgroundTransparency = 1
status.Text = ""
status.Font = Enum.Font.Gotham
status.TextSize = 13
status.TextColor3 = Color3.fromRGB(255, 120, 120)
status.ZIndex = 3

local function makeBtn(text, y, color)
	local b = Instance.new("TextButton", frame)
	b.Size = UDim2.new(1, -40, 0, 34)
	b.Position = UDim2.fromOffset(20, y)
	b.Text = text
	b.Font = Enum.Font.GothamBold
	b.TextSize = 14
	b.TextColor3 = Color3.new(1, 1, 1)
	b.BackgroundColor3 = color
	b.ZIndex = 3
	Instance.new("UICorner", b)
	return b
end

local checkBtn = makeBtn("Xác nhận key", 318, C.grass)
local getBtn   = makeBtn("Lấy key (copy link)", 362, C.teal)

checkBtn.MouseButton1Click:Connect(function()
	local ok, k = isValid(box.Text)
	if ok then
		if writefile then writefile(KEY_FILE, k) end
		gui:Destroy()
		runMain()
	else
		status.TextColor3 = Color3.fromRGB(255, 120, 120)
		status.Text = "Key sai!"
	end
end)

getBtn.MouseButton1Click:Connect(function()
	status.TextColor3 = Color3.new(1, 1, 1)
	if setclipboard then
		setclipboard(GET_KEY_URL)
		status.Text = "Đã copy link, dán vào trình duyệt."
	else
		status.Text = GET_KEY_URL
	end
end)
