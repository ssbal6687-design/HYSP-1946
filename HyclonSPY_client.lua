-- Hyclon SPY: logs outgoing FireServer/InvokeServer and incoming OnClientEvent.
-- Needs: hookmetamethod, hookfunction, getnamecallmethod, checkcaller, newcclosure.
-- RightShift shows/hides the window.

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local PromptService = game:GetService("ProximityPromptService")

local MAX_ROWS, MAX_DEPTH, MAX_ITEMS = 200, 4, 50
local SETTINGS_FILE = "HyclonSPY_settings.json"
local LOGO = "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"

local env = getgenv and getgenv() or _G
if env.HyclonSpyUnload then env.HyclonSpyUnload() end

local alive, paused = true, false
local ignored, blocked = {}, setmetatable({}, { __mode = "k" })
local recordState, session = "off", 0
local tab, dirMode, selected, lastRow, filter = "Traffic", "All", nil, nil, ""
local rows, events, connections = {}, {}, {}
local watched = setmetatable({}, { __mode = "k" })
local typeMap = {}
local order = 0

local options = {
	["Log outgoing calls"] = true, ["Log incoming calls"] = true, ["Group repeated calls"] = true,
	["Warn on type changes"] = true, ["Show caller script"] = true, ["Show stack trace"] = false,
	["Compact rows"] = false, ["Confirm before Replay"] = false, ["Save ignored remotes"] = true,
	["Save search filter"] = true, ["Save window position"] = true,
}
local saved = { x = 20, y = 40, filter = "" }
if isfile and readfile and isfile(SETTINGS_FILE) then
	local ok, data = pcall(function() return HttpService:JSONDecode(readfile(SETTINGS_FILE)) end)
	if ok and type(data) == "table" then
		if type(data.options) == "table" then
			for k, v in data.options do
				if options[k] ~= nil and type(v) == "boolean" then options[k] = v end
			end
		end
		if type(data.ignored) == "table" then
			for _, p in data.ignored do
				if type(p) == "string" then ignored[p] = true end
			end
		end
		if type(data.filter) == "string" then saved.filter = data.filter end
		if type(data.x) == "number" and type(data.y) == "number" then saved.x, saved.y = data.x, data.y end
	end
end

local OUTGOING = { RemoteEvent = "FireServer", UnreliableRemoteEvent = "FireServer", RemoteFunction = "InvokeServer" }

local function pathOf(inst)
	if inst == game then return "game" end
	local parent = inst.Parent
	if not parent then return string.format("nil --[[unparented %q]]", inst.Name) end
	if parent == game then return string.format("game:GetService(%q)", inst.ClassName) end
	return string.format("%s:WaitForChild(%q)", pathOf(parent), inst.Name)
end

local function serialize(value, depth, seen)
	local kind = typeof(value)
	if kind == "string" then
		return string.format("%q", value)
	elseif kind == "number" then
		if value ~= value then return "0/0" end
		if value == math.huge then return "math.huge" end
		if value == -math.huge then return "-math.huge" end
		return tostring(value)
	elseif kind == "boolean" or kind == "nil" or kind == "EnumItem" then
		return tostring(value)
	elseif kind == "Instance" then
		return pathOf(value)
	elseif kind == "Vector3" or kind == "Vector2" or kind == "CFrame" or kind == "UDim2" then
		return kind .. ".new(" .. tostring(value):gsub("[{}]", "") .. ")"
	elseif kind == "Color3" then
		return string.format("Color3.new(%s, %s, %s)", value.R, value.G, value.B)
	elseif kind == "table" then
		if seen[value] then return "nil --[[cycle]]" end
		if depth >= MAX_DEPTH then return "{ --[[max depth]] }" end
		seen[value] = true
		local parts, count = {}, 0
		for k, v in next, value do
			count += 1
			if count > MAX_ITEMS then
				table.insert(parts, "--[[truncated]]")
				break
			end
			table.insert(parts, "[" .. serialize(k, depth + 1, seen) .. "] = " .. serialize(v, depth + 1, seen))
		end
		seen[value] = nil
		return "{" .. table.concat(parts, ", ") .. "}"
	end
	return "nil --[[" .. kind .. "]]"
end

---------------------------------------------------------------- UI kit
local function rgb(hex) return Color3.fromHex(hex) end
local WHITE, DIM, MUTED = rgb("ffffff"), rgb("b4b7bf"), rgb("8b909c")
local FONT, BOLD, MONO = Enum.Font.BuilderSans, Enum.Font.BuilderSansBold, Enum.Font.Code

local function new(class, props, parent)
	local o = Instance.new(class)
	for k, v in props do o[k] = v end
	o.Parent = parent
	return o
end
local function corner(o, r) new("UICorner", { CornerRadius = UDim.new(0, r or 8) }, o) return o end
local function stroke(o, color, transparency)
	new("UIStroke", { Color = color or WHITE, Transparency = transparency or 0.88,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, o)
	return o
end
local function pad(o, x, y)
	new("UIPadding", { PaddingLeft = UDim.new(0, x), PaddingRight = UDim.new(0, x),
		PaddingTop = UDim.new(0, y), PaddingBottom = UDim.new(0, y) }, o)
end
local function vlist(o, gap)
	return new("UIListLayout", { Padding = UDim.new(0, gap or 0), SortOrder = Enum.SortOrder.LayoutOrder }, o)
end
local function hlist(o, gap)
	return new("UIListLayout", { Padding = UDim.new(0, gap), FillDirection = Enum.FillDirection.Horizontal,
		VerticalAlignment = Enum.VerticalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder }, o)
end
local function nextOrder() order += 1 return order end

local function text(parent, str, size, color, font, props)
	local l = new("TextLabel", { BackgroundTransparency = 1, Text = str, TextSize = size or 14,
		TextColor3 = color or WHITE, Font = font or FONT, TextXAlignment = Enum.TextXAlignment.Left,
		Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true,
		LayoutOrder = nextOrder() }, parent)
	for k, v in props or {} do l[k] = v end
	return l
end

local function button(parent, str, style, onClick)
	local bg, tr = WHITE, 0.92
	if style == "primary" then bg, tr = rgb("2563eb"), 0
	elseif style == "ghost" then tr = 1
	elseif style == "danger" then bg, tr = rgb("ef4444"), 0.88 end
	local b = new("TextButton", { Text = str, TextSize = 13, Font = BOLD, AutoButtonColor = true,
		TextColor3 = style == "danger" and rgb("fecaca") or WHITE, BackgroundColor3 = bg,
		BackgroundTransparency = tr, BorderSizePixel = 0, Size = UDim2.fromOffset(0, 32),
		AutomaticSize = Enum.AutomaticSize.X, LayoutOrder = nextOrder() }, parent)
	corner(b)
	pad(b, 12, 0)
	if style ~= "ghost" then stroke(b) end
	if onClick then b.Activated:Connect(function() onClick(b) end) end
	return b
end

local function scroller(parent, props, gap)
	local s = new("ScrollingFrame", { BackgroundTransparency = 1, BorderSizePixel = 0, CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollingDirection = Enum.ScrollingDirection.Y,
		ScrollBarThickness = 4 }, parent)
	for k, v in props do s[k] = v end
	vlist(s, gap or 2)
	return s
end

local function clear(o)
	for _, c in o:GetChildren() do
		if c:IsA("GuiObject") then c:Destroy() end
	end
end

-- Line icons drawn with frames, in the HTML's 24x24 space.
local ICONS = {
	Traffic = { lines = { {7,4,7,19}, {3,8,7,4}, {7,4,11,8}, {17,20,17,5}, {13,16,17,20}, {17,20,21,16} } },
	Explorer = { lines = { {3,6,9,6}, {9,6,11,8}, {11,8,21,8}, {21,8,21,19}, {21,19,3,19}, {3,19,3,6} } },
	Reports = { lines = { {5,20,5,11}, {12,20,12,4}, {19,20,19,14} } },
	Events = { lines = { {6,16,6,9}, {6,9,9,5}, {9,5,15,5}, {15,5,18,9}, {18,9,18,16}, {18,16,20,18}, {20,18,4,18}, {4,18,6,16}, {10,21,14,21} } },
	Settings = { lines = { {4,7,14,7}, {18,7,20,7}, {4,17,6,17}, {10,17,20,17} }, circles = { {16,7,2}, {8,17,2} } },
	record = { circles = { {12,12,10}, {12,12,5,true} } },
	stop = { circles = { {12,12,10} }, rects = { {8,8,8,8} } },
	review = { lines = { {8,6,20,6}, {8,12,20,12}, {8,18,20,18}, {4,6,5,6}, {4,12,5,12}, {4,18,5,18} } },
	chevRight = { lines = { {9,6,15,12}, {15,12,9,18} } },
	chevDown = { lines = { {6,9,12,15}, {12,15,18,9} } },
	Workspace = { color = "34d399", circles = { {12,12,9} }, lines = { {3,12,21,12}, {12,3,8,8}, {8,8,8,16}, {8,16,12,21}, {12,3,16,8}, {16,8,16,16}, {16,16,12,21} } },
	Players = { color = "60a5fa", circles = { {9,8,3}, {17,9,2} }, lines = { {3,20,4,15}, {4,15,9,13}, {9,13,14,15}, {14,15,15,20}, {18,14,21,20} } },
	Player = { color = "60a5fa", circles = { {12,8,4} }, lines = { {5,21,7,15}, {7,15,12,13}, {12,13,17,15}, {17,15,19,21} } },
	ReplicatedStorage = { color = "f87171", lines = { {12,3,21,8}, {21,8,21,16}, {21,16,12,21}, {12,21,3,16}, {3,16,3,8}, {3,8,12,3}, {3,8,12,13}, {12,13,21,8}, {12,13,12,21} } },
	Folder = { color = "fbbf24", lines = { {3,6,9,6}, {9,6,11,8}, {11,8,21,8}, {21,8,21,19}, {21,19,3,19}, {3,19,3,6} } },
	RemoteEvent = { color = "facc15", lines = { {13,2,5,14}, {5,14,11,14}, {11,14,10,22}, {10,22,19,9}, {19,9,13,9}, {13,9,13,2} } },
	Model = { color = "c084fc", lines = { {4,4,11,4}, {11,4,11,11}, {11,11,4,11}, {4,11,4,4}, {13,13,20,13}, {20,13,20,20}, {20,20,13,20}, {13,20,13,13}, {13,4,20,4}, {20,4,20,11}, {20,11,13,11}, {13,11,13,4}, {4,13,11,13}, {11,13,11,20}, {11,20,4,20}, {4,20,4,13} } },
	Part = { color = "cbd5e1", lines = { {12,3,20,8}, {20,8,20,16}, {20,16,12,21}, {12,21,4,16}, {4,16,4,8}, {4,8,12,3}, {4,8,12,12}, {12,12,20,8}, {12,12,12,21} } },
	ProximityPrompt = { color = "22d3ee", circles = { {12,12,3}, {12,12,9} } },
	IntValue = { color = "4ade80", lines = { {9,4,7,20}, {17,4,15,20}, {4,9,20,9}, {3,15,19,15} } },
	arrows = { lines = { {7,4,7,19}, {3,8,7,4}, {7,4,11,8}, {17,20,17,5}, {13,16,17,20}, {17,20,21,16} } },
	text = { lines = { {4,7,20,7}, {4,12,20,12}, {4,17,14,17} } },
	warning = { lines = { {12,3,22,21}, {22,21,2,21}, {2,21,12,3}, {12,10,12,15}, {12,18,13,18} } },
	check = { lines = { {5,12,10,17}, {10,17,19,7} } },
	ban = { circles = { {12,12,9} }, lines = { {6,6,18,18} } },
	lens = { circles = { {11,11,7} }, lines = { {16,16,21,21} } },
	window = { lines = { {4,5,20,5}, {20,5,20,19}, {20,19,4,19}, {4,19,4,5}, {4,9,20,9} } },
	keyboard = { lines = { {3,7,21,7}, {21,7,21,17}, {21,17,3,17}, {3,17,3,7}, {7,11,8,11}, {11,11,12,11}, {15,11,16,11}, {7,14,17,14} } },
	pause = { rects = { {6,4,4,16}, {14,4,4,16} } },
	play = { lines = { {7,5,20,12}, {20,12,7,19}, {7,19,7,5} } },
}
local function icon(parent, name, size, color)
	local holder = new("CanvasGroup", { Size = UDim2.fromOffset(size, size), BackgroundTransparency = 1, BorderSizePixel = 0 }, parent)
	local k, def = size / 24, ICONS[name]
	local function part(cx, cy, w, h, rotation)
		return new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(cx * k, cy * k),
			Size = UDim2.fromOffset(w, h), Rotation = rotation or 0, BackgroundColor3 = color, BorderSizePixel = 0 }, holder)
	end
	for _, l in def.lines or {} do
		local dx, dy = l[3] - l[1], l[4] - l[2]
		corner(part((l[1] + l[3]) / 2, (l[2] + l[4]) / 2, math.sqrt(dx * dx + dy * dy) * k + 1.5, 1.6,
			math.deg(math.atan2(dy, dx))), 2)
	end
	for _, r in def.rects or {} do
		corner(part(r[1] + r[3] / 2, r[2] + r[4] / 2, r[3] * k, r[4] * k), 2)
	end
	for _, c in def.circles or {} do
		local o = corner(part(c[1], c[2], c[3] * 2 * k, c[3] * 2 * k), size)
		if not c[4] then
			o.BackgroundTransparency = 1
			new("UIStroke", { Color = color, Thickness = 1.5 }, o)
		end
	end
	return holder
end

local logoAsset
do
	local decode = (crypt and (crypt.base64decode or (crypt.base64 and crypt.base64.decode)))
		or base64_decode or (base64 and base64.decode)
	decode = decode or function(data)
		local chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
		local out, bits, count = {}, 0, 0
		for c in string.gmatch(data, "[%w+/]") do
			bits = bits * 64 + string.find(chars, c, 1, true) - 1
			count += 6
			if count >= 8 then
				count -= 8
				table.insert(out, string.char(math.floor(bits / 2 ^ count)))
				bits %= 2 ^ count
			end
		end
		return table.concat(out)
	end
	if writefile and getcustomasset then
		local ok, asset = pcall(function()
			writefile("HyclonSPY_logo.png", decode(LOGO))
			return getcustomasset("HyclonSPY_logo.png")
		end)
		if ok then logoAsset = asset end
	end
end
local function logo(parent, size)
	if logoAsset then
		return new("ImageLabel", { Image = logoAsset, BackgroundTransparency = 1, Size = UDim2.fromOffset(size, size) }, parent)
	end
	return icon(parent, "ReplicatedStorage", size, rgb("3b82f6"))
end

---------------------------------------------------------------- window
local gui = new("ScreenGui", { Name = "HyclonSPY", ResetOnSpawn = false, DisplayOrder = 999999,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling }, gethui and gethui() or Players.LocalPlayer:WaitForChild("PlayerGui"))

local viewport = workspace.CurrentCamera.ViewportSize
local fit = math.min(1, (viewport.X - 16) / 836, (viewport.Y - 60) / 420)
local app = corner(new("Frame", { Size = UDim2.fromOffset(836, 420), BackgroundColor3 = rgb("090b10"),
	ClipsDescendants = true, Active = true,
	Position = UDim2.fromOffset(math.clamp(saved.x, 0, math.max(0, viewport.X - 120)),
		math.clamp(saved.y, 0, math.max(0, viewport.Y - 120))) }, gui), 12)
stroke(app, WHITE, 0.8)
local scale = new("UIScale", { Scale = fit }, app)

local titlebar = new("Frame", { Size = UDim2.new(1, 0, 0, 48), BackgroundColor3 = rgb("06070a"),
	BorderSizePixel = 0, Active = true }, app)
new("Frame", { Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 1, -1), BackgroundTransparency = 0.88,
	BorderSizePixel = 0 }, titlebar)
local function dot(x, color, onClick)
	local d = corner(new("TextButton", { Text = "", Size = UDim2.fromOffset(12, 12), Position = UDim2.fromOffset(x, 18),
		BackgroundColor3 = rgb(color), BorderSizePixel = 0 }, titlebar), 6)
	d.Activated:Connect(onClick)
end
local function toggleWindow() app.Visible = not app.Visible end
local maximized, restorePos = false, nil
dot(14, "ff5f57", toggleWindow)
dot(34, "febc2e", toggleWindow)
dot(54, "28c840", function()
	maximized = not maximized
	if maximized then
		restorePos = app.Position
		local v = workspace.CurrentCamera.ViewportSize
		scale.Scale = 1
		app.Size, app.Position = UDim2.fromOffset(v.X - 20, v.Y - 70), UDim2.fromOffset(10, 5)
	else
		scale.Scale = fit
		app.Size, app.Position = UDim2.fromOffset(836, 420), restorePos
	end
end)

local nav = corner(new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0),
	Size = UDim2.fromOffset(0, 34), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 0.94 }, titlebar), 9)
pad(nav, 3, 3)
hlist(nav, 2)

local controls = new("Frame", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -14, 0.5, 0),
	Size = UDim2.fromOffset(62, 32), BackgroundTransparency = 1 }, titlebar)
hlist(controls, 10)
local function iconButton()
	return new("TextButton", { Text = "", Size = UDim2.fromOffset(26, 32), BackgroundTransparency = 1,
		LayoutOrder = nextOrder() }, controls)
end
local recordButton, pauseButton = iconButton(), iconButton()
local function paint(b, name, color)
	clear(b)
	local i = icon(b, name, 22, color)
	i.AnchorPoint, i.Position = Vector2.new(0.5, 0.5), UDim2.fromScale(0.5, 0.5)
end
paint(recordButton, "record", rgb("ff453a"))
paint(pauseButton, "pause", rgb("d7dae0"))

local footer = new("Frame", { Size = UDim2.new(1, 0, 0, 30), Position = UDim2.new(0, 0, 1, -30),
	BackgroundColor3 = rgb("06070a"), BorderSizePixel = 0 }, app)
local brandLogo = logo(footer, 16)
brandLogo.Position = UDim2.fromOffset(14, 7)
text(footer, "Hyclon SPY", 13, rgb("b8bcc6"), BOLD, { Position = UDim2.fromOffset(36, 7), Size = UDim2.fromOffset(120, 16) })
text(footer, "No remote stays hidden.", 12, MUTED, FONT, { Position = UDim2.new(1, -214, 0, 7),
	Size = UDim2.fromOffset(200, 16), TextXAlignment = Enum.TextXAlignment.Right })

local function section(x, xo, w, wo)
	local s = corner(new("Frame", { Position = UDim2.new(x, xo, 0, 56), Size = UDim2.new(w, wo, 1, -94),
		BackgroundColor3 = rgb("0f1218"), BorderSizePixel = 0 }, app), 10)
	return stroke(s, WHITE, 0.9)
end
local left = section(0, 8, 1 / 2.1, -13)
local right = section(1 / 2.1, 5, 1.1 / 2.1, -13)

local tools = new("Frame", { Size = UDim2.new(1, -20, 0, 32), Position = UDim2.fromOffset(10, 10),
	BackgroundTransparency = 1 }, left)
local search = corner(new("TextBox", { Size = UDim2.fromScale(1, 1), Text = saved.filter, TextSize = 13, Font = FONT,
	TextColor3 = WHITE, PlaceholderColor3 = DIM, BackgroundColor3 = rgb("000000"), BackgroundTransparency = 0.8,
	ClearTextOnFocus = false, TextXAlignment = Enum.TextXAlignment.Left }, tools))
stroke(search, WHITE, 0.85)
pad(search, 12, 0)
filter = string.lower(saved.filter)
local dirButton = button(tools, "All")
dirButton.AutomaticSize, dirButton.Size = Enum.AutomaticSize.None, UDim2.fromOffset(78, 32)
dirButton.Position = UDim2.new(1, -144, 0, 0)
local clearButton = button(tools, "Clear")
clearButton.AutomaticSize, clearButton.Size = Enum.AutomaticSize.None, UDim2.fromOffset(60, 32)
clearButton.Position = UDim2.new(1, -60, 0, 0)

local lists = {}
for _, name in { "Traffic", "Explorer", "Reports", "Events", "Settings" } do
	lists[name] = scroller(left, { Position = UDim2.fromOffset(10, 50), Size = UDim2.new(1, -20, 1, -60), Visible = false })
end
local detail = scroller(right, { Position = UDim2.fromOffset(16, 14), Size = UDim2.new(1, -28, 1, -26) }, 6)

local function empty(parent, str) text(parent, str, 14, DIM) end

local function row(parent, title, sub, on, onClick, compact)
	local b = corner(new("TextButton", { Text = "", Size = UDim2.new(1, -6, 0, compact and 30 or 48),
		BackgroundColor3 = WHITE, BackgroundTransparency = on and 0.91 or 1, BorderSizePixel = 0,
		LayoutOrder = nextOrder() }, parent))
	local function line(str, y, size, color, font)
		return text(b, str, size, color, font, { Position = UDim2.fromOffset(12, y), Size = UDim2.new(1, -24, 0, 17),
			AutomaticSize = Enum.AutomaticSize.None, TextWrapped = false, TextTruncate = Enum.TextTruncate.AtEnd })
	end
	local t = line(title, 7, 14, WHITE, BOLD)
	local s = line(sub, 25, 13, DIM, FONT)
	s.Visible = not compact
	if onClick then b.Activated:Connect(onClick) end
	return b, t, s
end

local function arg(k, v)
	local f = corner(new("Frame", { Size = UDim2.new(1, -6, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 0.92, LayoutOrder = nextOrder() }, detail))
	pad(f, 14, 9)
	text(f, k, 13, DIM, FONT, { Size = UDim2.fromOffset(100, 0), TextTruncate = Enum.TextTruncate.AtEnd })
	text(f, string.sub(v, 1, 1500), 13, WHITE, FONT, { Position = UDim2.fromOffset(110, 0), Size = UDim2.new(1, -110, 0, 0) })
end

local function heading(title, sub)
	clear(detail)
	detail.CanvasPosition = Vector2.zero
	text(detail, title, 22, WHITE, BOLD)
	text(detail, sub, 13, DIM)
end

local function codeBlock(str)
	local c = corner(text(detail, string.sub(str, 1, 15000), 12, WHITE, MONO,
		{ Size = UDim2.new(1, -6, 0, 0), BackgroundColor3 = rgb("06070a"), BackgroundTransparency = 0 }))
	pad(c, 12, 10)
end

local function actionBar()
	local f = new("Frame", { Size = UDim2.new(1, -6, 0, 34), BackgroundTransparency = 1, LayoutOrder = nextOrder() }, detail)
	hlist(f, 6)
	return f
end

local function copy(str)
	if setclipboard then setclipboard(str) end
	print(str)
end

local function save()
	if not writefile then return end
	local data = { options = options, ignored = {} }
	if options["Save ignored remotes"] then
		for p in ignored do table.insert(data.ignored, p) end
	end
	if options["Save search filter"] then data.filter = search.Text end
	if options["Save window position"] then
		local p = maximized and restorePos or app.Position
		data.x, data.y = p.X.Offset, p.Y.Offset
	end
	local ok, err = pcall(function() writefile(SETTINGS_FILE, HttpService:JSONEncode(data)) end)
	if not ok then warn("Hyclon SPY could not save:", err) end
end

---------------------------------------------------------------- traffic
local drawDetail

local function matches(entry)
	if recordState ~= "off" and entry.session ~= session then return false end
	if dirMode == "Sent" and entry.direction ~= "OUT" then return false end
	if dirMode == "Received" and entry.direction ~= "IN" then return false end
	for term in string.gmatch(filter, "%S+") do
		if not string.find(entry.haystack, term, 1, true) then return false end
	end
	return true
end

local function label(entry)
	local tags = {}
	if ignored[entry.path] then table.insert(tags, "Ignored") end
	if blocked[entry.remote] then table.insert(tags, "Blocked") end
	table.insert(tags, (entry.direction == "OUT" and "Sent" or "Received") .. (entry.count > 1 and " x" .. entry.count or ""))
	entry.tag.Text = table.concat(tags, ", ")
	entry.row.BackgroundTransparency = entry == selected and 0.91 or 1
end

local function select(entry)
	local previous = selected
	selected = entry
	if previous and previous.row.Parent then label(previous) end
	label(entry)
	drawDetail()
end

local function recordTypes(direction, path, args)
	local key = direction .. " " .. path
	local known = typeMap[key]
	local first = known == nil
	if first then
		known = {}
		typeMap[key] = known
	end
	local unusual = {}
	for i = 1, args.n do
		local kind = typeof(args[i])
		if not known[i] then
			known[i] = {}
			if not first then table.insert(unusual, "#" .. i .. " new " .. kind) end
		elseif not known[i][kind] then
			table.insert(unusual, "#" .. i .. " now " .. kind)
		end
		known[i][kind] = true
	end
	return table.concat(unusual, ", ")
end

local function log(direction, remote, method, args, caller, trace)
	if not alive or paused or recordState == "review" then return end
	if not options[direction == "OUT" and "Log outgoing calls" or "Log incoming calls"] then return end
	local path = pathOf(remote)
	if ignored[path] then return end
	local parts = {}
	for i = 1, args.n do parts[i] = serialize(args[i], 0, {}) end
	local joined = table.concat(parts, ", ")
	local code
	if direction == "OUT" then
		code = string.format("%s:%s(%s)", path, method, joined)
	else
		code = string.format("-- incoming %s.%s\n-- args: %s", path, method, (joined:gsub("\n", "\n-- ")))
	end
	if caller and options["Show caller script"] then code = "-- caller: " .. pathOf(caller) .. "\n" .. code end
	if options["Show stack trace"] and trace and trace ~= "" then code = trace .. "\n" .. code end
	local unusual = recordTypes(direction, path, args)

	if options["Group repeated calls"] and lastRow and lastRow.code == code and lastRow.row.Parent then
		lastRow.count += 1
		label(lastRow)
		return
	end

	local entry = { direction = direction, remote = remote, path = path, method = method, args = args,
		parts = parts, code = code, count = 1, time = os.clock(), preview = string.sub((joined:gsub("\n", " ")), 1, 600),
		unusual = options["Warn on type changes"] and unusual or "",
		session = recordState == "recording" and session or 0 }
	entry.haystack = string.lower(string.format("dir:%s %s %s %s", direction, remote.Name, joined,
		caller and pathOf(caller) or ""))
	local title
	entry.row, title = row(lists.Traffic, remote.Name, entry.preview, false, function() select(entry) end,
		options["Compact rows"])
	title.Size = UDim2.new(1, -170, 0, 17)
	entry.tag = text(entry.row, "", 12, rgb(direction == "OUT" and "ffbe64" or "78c8ff"), BOLD, {
		Position = UDim2.new(1, -160, 0, 7), Size = UDim2.fromOffset(148, 17), TextXAlignment = Enum.TextXAlignment.Right })
	entry.row.Visible = matches(entry)
	label(entry)
	lastRow = entry
	table.insert(rows, entry)
	if #rows > MAX_ROWS then table.remove(rows, 1).row:Destroy() end
	if not selected then select(entry) end
end

local function drawCall()
	local e = selected
	if not e then
		heading("No call selected", "Calls appear on the left as they happen.")
		return
	end
	heading(e.remote.Name, e.path)
	for i, v in e.parts do arg("Value " .. i, v) end
	if e.unusual ~= "" then text(detail, "Type changed: " .. e.unusual, 13, rgb("febc2e")) end
	codeBlock(e.code)
	local bar = actionBar()
	button(bar, "Copy", "primary", function(b)
		copy(e.code)
		b.Text = "Copied"
	end)
	if e.direction == "OUT" then
		local armed = false
		button(bar, "Replay", nil, function(b)
			if options["Confirm before Replay"] and not armed then
				armed, b.Text = true, "Confirm?"
				return
			end
			armed, b.Text = false, "Replayed"
			-- Executor calls pass checkcaller(), so replays are neither logged nor blocked.
			task.spawn(function()
				local result = table.pack(pcall(function()
					return e.remote[e.method](e.remote, table.unpack(e.args, 1, e.args.n))
				end))
				print("Hyclon SPY replay:", table.unpack(result, 1, result.n))
			end)
		end)
	end
	button(bar, ignored[e.path] and "Unignore" or "Ignore", "ghost", function()
		ignored[e.path] = not ignored[e.path] or nil
		save()
		label(e)
		drawDetail()
	end)
	button(bar, blocked[e.remote] and "Unblock" or "Block", "danger", function()
		blocked[e.remote] = not blocked[e.remote] or nil
		label(e)
		drawDetail()
	end)
end

---------------------------------------------------------------- explorer
local open = setmetatable({}, { __mode = "k" })
local picked
local ROOTS = { "Workspace", "Players", "Lighting", "ReplicatedFirst", "ReplicatedStorage", "StarterGui",
	"StarterPack", "Teams", "SoundService" }
local PROPS = { "Value", "Anchored", "Position", "Size", "CanCollide", "Transparency", "PrimaryPart", "Gravity",
	"ActionText", "ObjectText", "HoldDuration", "MaxActivationDistance", "Enabled", "Visible", "Text",
	"DisplayName", "UserId", "Health", "MaxHealth", "WalkSpeed", "JumpPower", "SoundId", "Volume", "AnimationId" }
local drawExplorer

local function drawObject()
	local inst = picked
	if not inst then
		heading("Explorer", "Browse the game tree and tap an item to see its properties.")
		return
	end
	heading(inst.Name, (inst:GetFullName():gsub("%.", "  ›  ")))
	arg("ClassName", inst.ClassName)
	for _, name in PROPS do
		local ok, value = pcall(function() return inst[name] end)
		if ok and value ~= nil and typeof(value) ~= "function" and not (typeof(value) == "Instance" and value.Parent == inst and value.Name == name) then
			arg(name, serialize(value, 2, {}))
		end
	end
	for name, value in inst:GetAttributes() do arg("@" .. name, serialize(value, 2, {})) end
	button(actionBar(), "Copy path", "primary", function(b)
		copy(pathOf(inst))
		b.Text = "Copied"
	end)
end

function drawExplorer()
	local list = lists.Explorer
	local scroll = list.CanvasPosition
	clear(list)
	local marked
	if filter ~= "" then
		marked = {}
		local found = 0
		for _, rootName in ROOTS do
			for _, d in game:GetService(rootName):GetDescendants() do
				if found >= 100 then break end
				if string.find(string.lower(d.Name), filter, 1, true) then
					found += 1
					local p = d
					while p and p ~= game do
						marked[p] = true
						p = p.Parent
					end
				end
			end
		end
	end
	local shown = 0
	local function walk(inst, depth)
		if shown >= 300 or inst == gui or (marked and not marked[inst]) then return end
		shown += 1
		local children = inst:GetChildren()
		local expanded = marked ~= nil or open[inst]
				local b, t = row(list, inst.Name, "", picked == inst, function()
			picked = inst
			open[inst] = not open[inst] or nil
			drawExplorer()
			drawObject()
		end, true)
		local x = 10 + depth * 16
		if #children > 0 then
			icon(b, expanded and "chevDown" or "chevRight", 12, DIM).Position = UDim2.fromOffset(x, 9)
		end
		local kind = inst.ClassName
		if inst:IsA("BasePart") then kind = "Part" elseif inst:IsA("ValueBase") then kind = "IntValue"
		elseif inst:IsA("BaseRemoteEvent") or inst:IsA("RemoteFunction") then kind = "RemoteEvent" end
		local def = ICONS[kind] or ICONS.Folder
		icon(b, ICONS[kind] and kind or "Folder", 16, rgb(def.color)).Position = UDim2.fromOffset(x + 16, 7)
		t.Position = UDim2.fromOffset(x + 38, 7)
		t.Size = UDim2.new(1, -x - 168, 0, 17)
		text(b, inst.ClassName, 12, MUTED, FONT, { Position = UDim2.new(1, -120, 0, 7), Size = UDim2.fromOffset(110, 17),
			TextXAlignment = Enum.TextXAlignment.Right, TextTruncate = Enum.TextTruncate.AtEnd })
		if expanded then
			for _, c in children do walk(c, depth + 1) end
		end
	end
	for _, rootName in ROOTS do walk(game:GetService(rootName), 0) end
	if shown == 0 then empty(list, "Nothing matches. Clear the search to see the whole tree.") end
	if shown >= 300 then empty(list, "Showing the first 300 items. Collapse or search to narrow.") end
	list.CanvasPosition = scroll
end

---------------------------------------------------------------- reports
local snapshot, changes = nil, {}
local report = "Changes"
local inspecting, inspectLines = false, {}

-- ValueBase objects and attributes only; values held in script memory are not visible here.
local function takeSnapshot()
	local values = {}
	for _, inst in game:GetDescendants() do
		pcall(function()
			if inst:IsDescendantOf(gui) then return end
			local entry = inst:GetAttributes()
			if inst:IsA("ValueBase") then entry[".Value"] = inst.Value end
			if next(entry) ~= nil then values[inst] = entry end
		end)
	end
	return values
end

local function diffSnapshots(before, after)
	local out = {}
	for inst, new_ in after do
		local old = before[inst] or {}
		for name, value in new_ do
			if old[name] ~= value then
				table.insert(out, { inst:GetFullName() .. " [" .. name .. "]", tostring(old[name]) .. "  >  " .. tostring(value) })
				if #out >= 100 then return out end
			end
		end
	end
	return out
end

local readUpvalues = debug.getupvalues or getupvalues
local readConstants = debug.getconstants or getconstants

local function dumpValues(out, kind, reader, fn)
	if not reader then
		table.insert(out, { kind, "not supported by this executor" })
		return
	end
	local ok, values = pcall(reader, fn)
	if not ok then
		table.insert(out, { kind, tostring(values) })
		return
	end
	local count = 0
	for index, value in values do
		count += 1
		if count > 30 then break end
		table.insert(out, { kind .. " " .. tostring(index), string.sub(serialize(value, 2, {}), 1, 200) })
	end
end

local function describeSignal(out, name, signal)
	if not getconnections then
		table.insert(out, { name, "getconnections is not supported by this executor" })
		return
	end
	local ok, found = pcall(getconnections, signal)
	if not ok then return end
	for i, connection in found do
		if i > 10 then break end
		local fn = connection.Function
		if type(fn) == "function" then
			local source, line, fnName = debug.info(fn, "sln")
			table.insert(out, { name .. " #" .. i, string.format("%s:%d %s", source, line, fnName or "") })
			dumpValues(out, "upvalue", readUpvalues, fn)
			dumpValues(out, "constant", readConstants, fn)
		else
			table.insert(out, { name .. " #" .. i, "function not readable" })
		end
	end
end

local REPORTS = {
	{ "Changes", "Values and attributes changed between Record and Stop" },
	{ "Types", "Argument types seen for each remote" },
	{ "Listeners", "Functions connected to the selected remote" },
	{ "Modules", "Filter to one module to view its values" },
}

local function reportRows()
	local out = {}
	if report == "Changes" then
		out = changes
	elseif report == "Types" then
		for key, positions in typeMap do
			local parts = {}
			for i, kinds in positions do
				local names = {}
				for kind in kinds do table.insert(names, kind) end
				table.insert(parts, i .. ": " .. table.concat(names, "|"))
			end
			local short = key:match('%("([^"]*)"%)$') or key
			table.insert(out, { key:match("^%u+") .. " " .. short, table.concat(parts, ", ") })
		end
		table.sort(out, function(a, b) return a[1] < b[1] end)
	elseif report == "Listeners" then
		if #inspectLines > 0 then
			out = inspectLines
		elseif not selected then
			out = { { "Note", "Select a remote in Traffic, or press Pick a target." } }
		elseif selected.remote:IsA("RemoteFunction") then
			out = { { "Note", "OnClientInvoke listeners cannot be listed with getconnections." } }
		else
			describeSignal(out, "OnClientEvent", selected.remote.OnClientEvent)
			table.insert(out, { "Note", "One of these may be Hyclon SPY's own logger." })
		end
	elseif report == "Modules" then
		if not getloadedmodules then return { { "Note", "getloadedmodules is not supported by this executor" } } end
		local found = {}
		for _, module in getloadedmodules() do
			if string.find(string.lower(module.Name), filter, 1, true) then table.insert(found, module) end
		end
		if #found == 1 then
			local ok, result = pcall(require, found[1])
			out = { { found[1].Name, ok and serialize(result, 1, {}) or ("require failed: " .. tostring(result)) } }
		else
			out = { { "Modules", #found .. " found. Narrow the search to one to view it." } }
			for i, module in found do
				if i > 100 then break end
				table.insert(out, { module.Name, module:GetFullName() })
			end
		end
	end
	return out
end

local drawReports
local function drawReport()
	for _, r in REPORTS do
		if r[1] == report then heading(r[1], r[2]) end
	end
	local data = reportRows()
	for i, pair in data do
		if i > 200 then break end
		arg(pair[1], pair[2])
	end
	if #data == 0 then
		empty(detail, report == "Changes" and "Press Record, do one action, then press Stop." or "Nothing to show yet.")
	end
	local bar = actionBar()
	if report == "Listeners" then
		button(bar, inspecting and "Tap target..." or "Pick a target", "primary", function(b)
			inspecting = true
			b.Text = "Tap target..."
		end)
	end
	button(bar, "Copy", nil, function(b)
		local out = {}
		for _, pair in data do table.insert(out, pair[1] .. ": " .. pair[2]) end
		copy(table.concat(out, "\n"))
		b.Text = "Copied"
	end)
end

function drawReports()
	local list = lists.Reports
	clear(list)
	for _, r in REPORTS do
		-- Modules uses the search box as the module name, so it never hides list items.
		row(list, r[1], r[2], report == r[1], function()
			report, inspectLines = r[1], {}
			drawReports()
			drawReport()
		end)
	end
end

table.insert(connections, UserInputService.InputBegan:Connect(function(input)
	local t = input.UserInputType
	if not inspecting or (t ~= Enum.UserInputType.Touch and t ~= Enum.UserInputType.MouseButton1) then return end
	local x, y = input.Position.X, input.Position.Y
	local p, s = app.AbsolutePosition, app.AbsoluteSize
	if app.Visible and x >= p.X and x <= p.X + s.X and y >= p.Y and y <= p.Y + s.Y then return end
	inspecting, inspectLines = false, {}
	for _, object in Players.LocalPlayer:WaitForChild("PlayerGui"):GetGuiObjectsAtPosition(x, y) do
		if not object:IsDescendantOf(gui) then
			table.insert(inspectLines, { object.ClassName, object:GetFullName() })
			if object:IsA("GuiButton") then
				describeSignal(inspectLines, "Activated", object.Activated)
				describeSignal(inspectLines, "MouseButton1Click", object.MouseButton1Click)
				describeSignal(inspectLines, "MouseButton1Down", object.MouseButton1Down)
			end
		end
		if #inspectLines > 150 then break end
	end
	if #inspectLines == 0 then
		inspectLines = { { "Result", "No GUI object there (world buttons and CoreGui are not covered)." } }
	end
	if tab == "Reports" then drawReport() end
end))

---------------------------------------------------------------- events
local pickedEvent
local function drawEvent()
	local e = pickedEvent
	if not e then
		heading("Events", "Prompts, sounds and animations appear here as they happen.")
		return
	end
	heading(e.name, e.kind)
	for _, pair in e.rows do arg(pair[1], pair[2]) end
end

local function addEvent(kind, inst, extraRows)
	if not alive or paused or inst:IsDescendantOf(gui) then return end
	local data = { { "Path", inst:GetFullName() } }
	for _, pair in extraRows do table.insert(data, pair) end
	local e = { name = inst.Name, kind = kind, rows = data, haystack = string.lower(inst.Name .. " " .. kind) }
	e.row = row(lists.Events, e.name, kind, false, function()
		if pickedEvent and pickedEvent.row.Parent then pickedEvent.row.BackgroundTransparency = 1 end
		pickedEvent = e
		e.row.BackgroundTransparency = 0.91
		drawEvent()
	end)
	e.row.Visible = string.find(e.haystack, filter, 1, true) ~= nil
	table.insert(events, e)
	if #events > 100 then table.remove(events, 1).row:Destroy() end
end

---------------------------------------------------------------- settings
local SETTINGS = {
	{ "Capture", { "Log outgoing calls", "FireServer and InvokeServer" }, { "Log incoming calls", "OnClientEvent" },
		{ "Group repeated calls", "Show repeats as one row with a count" }, { "Warn on type changes", "Flag arguments with a new type" } },
	{ "Display", { "Show caller script", "Which script made the call" }, { "Show stack trace", "Line numbers above the call code" },
		{ "Compact rows", "Fit more calls in the list" } },
	{ "Safety", { "Confirm before Replay", "Ask before sending a call again" } },
	{ "Saved between sessions", { "Save ignored remotes", "Keep your ignore list next session" },
		{ "Save search filter", "Reopen with the last search" }, { "Save window position", "Window returns where you left it" } },
}
local unload, drawSettingsPanel

local META = {
	["Log outgoing calls"] = { "arrows", "fbbf24" }, ["Log incoming calls"] = { "arrows", "38bdf8" },
	["Group repeated calls"] = { "text", "4ade80" }, ["Warn on type changes"] = { "warning", "febc2e" },
	["Show caller script"] = { "text", "c084fc" }, ["Show stack trace"] = { "text", "f472b6" },
	["Compact rows"] = { "text", "94a3b8" }, ["Confirm before Replay"] = { "check", "f87171" },
	["Save ignored remotes"] = { "ban", "f87171" }, ["Save search filter"] = { "lens", "60a5fa" },
	["Save window position"] = { "window", "c084fc" },
}

local function card(parent)
	local c = corner(new("Frame", { Size = UDim2.new(1, -6, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 0.96, BorderSizePixel = 0, LayoutOrder = nextOrder() }, parent), 10)
	stroke(c, WHITE, 0.92)
	vlist(c, 0)
	return c
end

local function chip(parent, name, color, x, y)
	local c = corner(new("Frame", { Size = UDim2.fromOffset(32, 32), Position = UDim2.fromOffset(x, y),
		BackgroundColor3 = rgb(color), BackgroundTransparency = 0.82, BorderSizePixel = 0 }, parent))
	icon(c, name, 16, rgb(color)).Position = UDim2.fromOffset(8, 8)
end

local function drawSettings()
	local list = lists.Settings
	local scroll = list.CanvasPosition
	clear(list)
	local any = false
	for _, group in SETTINGS do
		local box
		for i = 2, #group do
			local name, hint = group[i][1], group[i][2]
			if string.find(string.lower(name .. hint), filter, 1, true) then
				if not box then
					any = true
					text(list, group[1], 12, MUTED, BOLD)
					box = card(list)
				else
					new("Frame", { Size = UDim2.new(1, 0, 0, 1), BackgroundTransparency = 0.93, BorderSizePixel = 0,
						LayoutOrder = nextOrder() }, box)
				end
				local b = new("TextButton", { Text = "", Size = UDim2.new(1, 0, 0, 56), BackgroundTransparency = 1,
					LayoutOrder = nextOrder() }, box)
				chip(b, META[name][1], META[name][2], 12, 12)
				text(b, name, 14, WHITE, BOLD, { Position = UDim2.fromOffset(56, 11), Size = UDim2.new(1, -112, 0, 17) })
				text(b, hint, 12, MUTED, FONT, { Position = UDim2.fromOffset(56, 30), Size = UDim2.new(1, -112, 0, 15),
					TextWrapped = false, TextTruncate = Enum.TextTruncate.AtEnd })
				local sw = corner(new("Frame", { Size = UDim2.fromOffset(36, 20), Position = UDim2.new(1, -48, 0.5, -10),
					BackgroundColor3 = rgb(options[name] and "2563eb" or "3a3f4b"), BorderSizePixel = 0 }, b), 10)
				corner(new("Frame", { Size = UDim2.fromOffset(16, 16), Position = UDim2.fromOffset(options[name] and 18 or 2, 2),
					BackgroundColor3 = WHITE, BorderSizePixel = 0 }, sw), 8)
				b.Activated:Connect(function()
					options[name] = not options[name]
					if name == "Compact rows" then
						for _, e in rows do
							e.row.Size = UDim2.new(1, -6, 0, options[name] and 30 or 48)
							for _, c in e.row:GetChildren() do
								if c:IsA("TextLabel") and c.Position.Y.Offset > 7 then c.Visible = not options[name] end
							end
						end
					end
					save()
					drawSettings()
				end)
			end
		end
	end
	if not any then empty(list, "No setting matches. Clear the search.") end
	list.CanvasPosition = scroll
end

local function panelHead(name, color, title, sub)
	local f = new("Frame", { Size = UDim2.new(1, -6, 0, 34), BackgroundTransparency = 1, LayoutOrder = nextOrder() }, detail)
	chip(f, name, color, 0, 1)
	text(f, title, 14, WHITE, BOLD, { Position = UDim2.fromOffset(44, 1), Size = UDim2.new(1, -44, 0, 17) })
	text(f, sub, 12, MUTED, FONT, { Position = UDim2.fromOffset(44, 19), Size = UDim2.new(1, -44, 0, 15) })
end

local function cardItem(box, str, height)
	local f = new("Frame", { Size = UDim2.new(1, 0, 0, height), BackgroundTransparency = 1, LayoutOrder = nextOrder() }, box)
	text(f, str, 13, WHITE, FONT, { Position = UDim2.fromOffset(12, 0), Size = UDim2.new(1, -120, 1, 0),
		AutomaticSize = Enum.AutomaticSize.None, TextTruncate = Enum.TextTruncate.AtEnd })
	return f
end

function drawSettingsPanel()
	clear(detail)
	local paths = {}
	for p in ignored do table.insert(paths, p) end
	table.sort(paths)
	panelHead("ban", "94a3b8", "Ignored remotes", #paths .. " hidden from Traffic")
	local box = card(detail)
	if #paths == 0 then cardItem(box, "Nothing ignored. Use Ignore on a call in Traffic.", 52) end
	for index, p in paths do
		if index > 1 then
			new("Frame", { Size = UDim2.new(1, 0, 0, 1), BackgroundTransparency = 0.93, BorderSizePixel = 0,
				LayoutOrder = nextOrder() }, box)
		end
		local f = new("Frame", { Size = UDim2.new(1, 0, 0, 52), BackgroundTransparency = 1, LayoutOrder = nextOrder() }, box)
		local function line(str, y, size, color, font)
			text(f, str, size, color, font, { Position = UDim2.fromOffset(12, y), Size = UDim2.new(1, -116, 0, 17),
				AutomaticSize = Enum.AutomaticSize.None, TextWrapped = false, TextTruncate = Enum.TextTruncate.AtEnd })
		end
		line(p:match('%("([^"]*)"%)$') or p, 9, 13, WHITE, BOLD)
		line((p:gsub('game:GetService%("([^"]*)"%)', "%1"):gsub(':WaitForChild%("([^"]*)"%)', ".%1")), 27, 11, MUTED, FONT)
		local b = button(f, "Restore", nil, function()
			ignored[p] = nil
			save()
			for _, e in rows do label(e) end
			drawSettingsPanel()
		end)
		b.AutomaticSize, b.Size = Enum.AutomaticSize.None, UDim2.fromOffset(84, 30)
		b.AnchorPoint, b.Position = Vector2.new(1, 0.5), UDim2.new(1, -10, 0.5, 0)
	end
	panelHead("keyboard", "60a5fa", "Shortcut", "Works even while the window is hidden")
	local key = cardItem(card(detail), "Show or hide window", 44)
	local kbd = corner(text(key, "Right Shift", 12, WHITE, MONO, { Position = UDim2.new(1, -102, 0.5, -12),
		Size = UDim2.fromOffset(90, 24), AutomaticSize = Enum.AutomaticSize.None, BackgroundTransparency = 0,
		BackgroundColor3 = rgb("1f232c"), TextXAlignment = Enum.TextXAlignment.Center }), 6)
	stroke(kbd, WHITE, 0.85)
	local zone = card(detail)
	zone.BackgroundColor3, zone.BackgroundTransparency = rgb("ef4444"), 0.93
	zone:FindFirstChildOfClass("UIStroke").Color = rgb("7f1d1d")
	zone:FindFirstChildOfClass("UIStroke").Transparency = 0.4
	zone:FindFirstChildOfClass("UIListLayout").Padding = UDim.new(0, 8)
	pad(zone, 14, 14)
	text(zone, "Danger zone", 14, rgb("fca5a5"), BOLD)
	text(zone, "Removes Hyclon SPY from this session. You will need to reinject to bring it back.", 12, MUTED)
	local u = button(zone, "Unload Hyclon SPY", "danger", function() unload() end)
	u.AutomaticSize, u.Size = Enum.AutomaticSize.None, UDim2.new(1, 0, 0, 36)
end

---------------------------------------------------------------- tabs
function drawDetail()
	if tab == "Traffic" then drawCall()
	elseif tab == "Explorer" then drawObject()
	elseif tab == "Reports" then drawReport()
	elseif tab == "Events" then drawEvent()
	else drawSettingsPanel() end
end

local function refresh()
	for _, e in rows do e.row.Visible = matches(e) end
	for _, e in events do e.row.Visible = string.find(e.haystack, filter, 1, true) ~= nil end
end

local navButtons = {}
local function setTab(name)
	tab = name
	for n, l in lists do l.Visible = n == name end
	for n, b in navButtons do b.BackgroundTransparency = n == name and 0.85 or 1 end
	dirButton.Visible, clearButton.Visible = name == "Traffic", name == "Traffic"
	search.Size = name == "Traffic" and UDim2.new(1, -150, 1, 0) or UDim2.fromScale(1, 1)
	search.PlaceholderText = name == "Traffic" and "e.g. dir:out buy" or "Search"
	if name == "Explorer" then drawExplorer()
	elseif name == "Reports" then drawReports()
	elseif name == "Settings" then drawSettings() end
	drawDetail()
end

for _, name in { "Traffic", "Explorer", "Reports", "Events", "Settings" } do
	local b = corner(new("TextButton", { Text = "", Size = UDim2.fromOffset(0, 28), AutomaticSize = Enum.AutomaticSize.X,
		BackgroundColor3 = WHITE, BackgroundTransparency = 1, BorderSizePixel = 0, LayoutOrder = nextOrder() }, nav), 7)
	pad(b, 9, 0)
	hlist(b, 6)
	icon(b, name, 14, rgb("60a5fa")).LayoutOrder = 1
	text(b, name, 13, WHITE, FONT, { Size = UDim2.fromOffset(0, 28), AutomaticSize = Enum.AutomaticSize.X,
		TextWrapped = false, LayoutOrder = 2 })
	b.Activated:Connect(function() setTab(name) end)
	navButtons[name] = b
end

search:GetPropertyChangedSignal("Text"):Connect(function()
	filter = string.lower(search.Text)
	refresh()
	if tab == "Explorer" then drawExplorer()
	elseif tab == "Settings" then drawSettings() end
end)
search.FocusLost:Connect(function()
	save()
	if tab == "Reports" and report == "Modules" then drawReport() end
end)
dirButton.Activated:Connect(function()
	dirMode = ({ All = "Sent", Sent = "Received", Received = "All" })[dirMode]
	dirButton.Text = dirMode
	refresh()
end)
clearButton.Activated:Connect(function()
	for _, e in rows do e.row:Destroy() end
	table.clear(rows)
	selected, lastRow = nil, nil
	drawDetail()
end)
pauseButton.Activated:Connect(function()
	paused = not paused
	paint(pauseButton, paused and "play" or "pause", rgb("d7dae0"))
end)
recordButton.Activated:Connect(function()
	if recordState == "off" then
		recordState, lastRow = "recording", nil
		session += 1
		snapshot = takeSnapshot()
		paint(recordButton, "stop", rgb("ff453a"))
	elseif recordState == "recording" then
		recordState = "review"
		changes = diffSnapshots(snapshot, takeSnapshot())
		snapshot = nil
		paint(recordButton, "review", rgb("ff453a"))
		report = "Changes"
		setTab("Reports")
	else
		recordState, lastRow = "off", nil
		paint(recordButton, "record", rgb("ff453a"))
	end
	refresh()
end)

---------------------------------------------------------------- floating button and dragging
local fab = corner(new("TextButton", { Text = "", Size = UDim2.fromOffset(48, 48), Position = UDim2.new(1, -68, 0.3, 0),
	BackgroundColor3 = rgb("0f1218"), BorderSizePixel = 0, AutoButtonColor = false }, gui), 12)
new("UIStroke", { Color = rgb("3b82f6"), Thickness = 2, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, fab)
logo(fab, 30).Position = UDim2.fromOffset(9, 9)

-- Touch and mouse dragging; onTap runs when the press did not move.
local function draggable(handle, target, onTap, onDrop)
	local active, origin, start, moved = nil, nil, nil, false
	handle.InputBegan:Connect(function(input)
		local t = input.UserInputType
		if not active and (t == Enum.UserInputType.Touch or t == Enum.UserInputType.MouseButton1) then
			active, origin, start, moved = input, input.Position, target.Position, false
		end
	end)
	table.insert(connections, UserInputService.InputChanged:Connect(function(input)
		if not active then return end
		if input == active or (active.UserInputType == Enum.UserInputType.MouseButton1
			and input.UserInputType == Enum.UserInputType.MouseMovement) then
			local delta = input.Position - origin
			if delta.Magnitude > 8 then moved = true end
			if moved then
				target.Position = UDim2.new(start.X.Scale, start.X.Offset + delta.X, start.Y.Scale, start.Y.Offset + delta.Y)
			end
		end
	end))
	table.insert(connections, UserInputService.InputEnded:Connect(function(input)
		if input ~= active then return end
		active = nil
		if not moved then
			if onTap then onTap() end
		elseif onDrop then
			onDrop()
		end
	end))
end
draggable(titlebar, app, nil, save)
draggable(fab, fab, toggleWindow)
table.insert(connections, UserInputService.InputBegan:Connect(function(input, processed)
	if not processed and input.KeyCode == Enum.KeyCode.RightShift then toggleWindow() end
end))

---------------------------------------------------------------- hooks
local function callStack()
	local frames = {}
	for level = 2, 14 do
		local ok, source, line, name = pcall(debug.info, level, "sln")
		if not ok or not source then break end
		if source ~= "[C]" then table.insert(frames, string.format("-- at %s:%d %s", source, line, name or "")) end
	end
	return table.concat(frames, "\n")
end

local function capture(self, method, ...)
	if checkcaller() or typeof(self) ~= "Instance" then return false end
	if OUTGOING[self.ClassName] ~= method then return false end
	if not paused and not ignored[pathOf(self)] then
		local caller = getcallingscript and getcallingscript() or nil
		task.defer(log, "OUT", self, method, table.pack(...), caller, callStack())
	end
	return blocked[self] == true
end

local oldNamecall
oldNamecall = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
	if alive and capture(self, getnamecallmethod(), ...) then return nil end
	return oldNamecall(self, ...)
end))

-- Covers the remote.FireServer(remote, ...) form, which skips __namecall.
local restores = {}
for className, method in OUTGOING do
	local ok, sample = pcall(Instance.new, className)
	if ok then
		local target = sample[method]
		local original
		original = hookfunction(target, newcclosure(function(self, ...)
			if alive and capture(self, method, ...) then return nil end
			return original(self, ...)
		end))
		-- RemoteEvent classes may share one function; restore in reverse order.
		table.insert(restores, 1, { target, original })
		sample:Destroy()
	end
end

local function watch(inst)
	if watched[inst] or inst:IsDescendantOf(gui) then return end
	local signal, handler
	if inst:IsA("RemoteEvent") or inst:IsA("UnreliableRemoteEvent") then
		signal = inst.OnClientEvent
		handler = function(...) log("IN", inst, "OnClientEvent", table.pack(...)) end
	elseif inst:IsA("Sound") then
		signal = inst.Played
		handler = function()
			addEvent("Sound", inst, { { "SoundId", inst.SoundId }, { "Volume", tostring(inst.Volume) },
				{ "Length", tostring(inst.TimeLength) .. " s" } })
		end
	elseif inst:IsA("Animator") then
		signal = inst.AnimationPlayed
		handler = function(track)
			addEvent("Animation", inst, { { "AnimationId", track.Animation and track.Animation.AnimationId or "?" },
				{ "Speed", tostring(track.Speed) }, { "Length", tostring(track.Length) .. " s" } })
		end
	else
		return
	end
	watched[inst] = true
	table.insert(connections, signal:Connect(handler))
end

table.insert(connections, PromptService.PromptTriggered:Connect(function(prompt)
	addEvent("Prompt", prompt, { { "ActionText", prompt.ActionText }, { "HoldDuration", prompt.HoldDuration .. " s" } })
end))
table.insert(connections, game.DescendantAdded:Connect(function(inst) pcall(watch, inst) end))
for _, inst in game:GetDescendants() do pcall(watch, inst) end

env.HyclonSpyRows = rows -- read by HyclonSPY_Tools

function unload()
	save()
	env.HyclonSpyRows = nil
	alive = false
	for _, pair in restores do
		if restorefunction then restorefunction(pair[1]) else hookfunction(pair[1], pair[2]) end
	end
	hookmetamethod(game, "__namecall", oldNamecall)
	for _, c in connections do c:Disconnect() end
	gui:Destroy()
	env.HyclonSpyUnload = nil
end
env.HyclonSpyUnload = unload

setTab("Traffic")
