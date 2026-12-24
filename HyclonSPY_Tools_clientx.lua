-- Hyclon SPY Tools: explorer, scripts, watches, scanner and event log.
-- Run HyclonSPY.client.lua first if you want Diff, Timeline and Export.
local Players = game:GetService("Players")
local env = getgenv and getgenv() or _G
if env.HyclonToolsUnload then env.HyclonToolsUnload() end

local UserInputService = game:GetService("UserInputService")
local LOGO = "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"
local order = 0
local connections, events, tracking, alive = {}, {}, false, true

local function connect(signal, fn)
	local c = signal:Connect(fn)
	table.insert(connections, c)
	return c
end

local function event(text)
	table.insert(events, string.format("%.2f %s", os.clock(), text))
	if #events > 300 then table.remove(events, 1) end
end

local function path(inst)
	local ok, name = pcall(inst.GetFullName, inst)
	return ok and name or "?"
end

local function brief(value)
	if type(value) == "table" then
		local parts = {}
		for k, v in value do
			if #parts >= 15 then break end
			table.insert(parts, tostring(k) .. "=" .. tostring(v))
		end
		return "{" .. table.concat(parts, ", ") .. "}"
	end
	return typeof(value) == "Instance" and path(value) or tostring(value)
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
	Scripts = { lines = { {8,7,3,12}, {3,12,8,17}, {16,7,21,12}, {21,12,16,17} } },
	Scan = { circles = { {11,11,7} }, lines = { {16,16,21,21} } },
	Remotes = { lines = { {13,2,5,14}, {5,14,11,14}, {11,14,10,22}, {10,22,19,9}, {19,9,13,9}, {13,9,13,2} } },
	Diff = { lines = { {7,4,7,19}, {3,8,7,4}, {7,4,11,8}, {17,20,17,5}, {13,16,17,20}, {17,20,21,16} } },
	Timeline = { circles = { {12,12,9} }, lines = { {12,7,12,12}, {12,12,15,15} } },
	Export = { lines = { {12,3,12,15}, {7,10,12,15}, {12,15,17,10}, {5,21,19,21} } },
	track = { circles = { {12,12,3}, {12,12,8} }, lines = { {12,1,12,5}, {12,19,12,23}, {1,12,5,12}, {19,12,23,12} } },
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
			writefile("HyclonSPY_logo_v2.png", decode(LOGO))
			return getcustomasset("HyclonSPY_logo_v2.png")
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
local gui = new("ScreenGui", { Name = "HyclonTools", ResetOnSpawn = false, DisplayOrder = 999998,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling }, gethui and gethui() or Players.LocalPlayer:WaitForChild("PlayerGui"))
local viewport = workspace.CurrentCamera.ViewportSize
local fit = math.min(1, (viewport.X - 16) / 960, (viewport.Y - 60) / 420)
local app = corner(new("Frame", { Size = UDim2.fromOffset(960, 420), BackgroundColor3 = rgb("090b10"), Active = true,
	ClipsDescendants = true, Visible = false, Position = UDim2.fromOffset(math.max(0, (viewport.X - 960 * fit) / 2),
		math.max(0, (viewport.Y - 420 * fit) / 2 - 20)) }, gui), 12)
stroke(app, WHITE, 0.8)
local scale = new("UIScale", { Scale = fit }, app)

local titlebar = new("Frame", { Size = UDim2.new(1, 0, 0, 48), BackgroundColor3 = rgb("06070a"), BorderSizePixel = 0,
	Active = true }, app)
new("Frame", { Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 1, -1), BackgroundTransparency = 0.88,
	BorderSizePixel = 0 }, titlebar)
local function dot(x, color, onClick)
	local d = corner(new("TextButton", { Text = "", Size = UDim2.fromOffset(12, 12), Position = UDim2.fromOffset(x, 18),
		BackgroundColor3 = rgb(color), BorderSizePixel = 0 }, titlebar), 6)
	d.Activated:Connect(onClick)
end
local function toggleWindow() app.Visible = not app.Visible end
local unload
local maximized, restorePos = false, nil
dot(14, "ff5f57", function() unload() end)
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
		app.Size, app.Position = UDim2.fromOffset(960, 420), restorePos
	end
end)

local nav = corner(new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
	Size = UDim2.fromOffset(0, 34), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 0.94 }, titlebar), 9)
pad(nav, 3, 3)
hlist(nav, 2)
local trackButton = new("TextButton", { Text = "", Size = UDim2.fromOffset(28, 28), Position = UDim2.new(1, -40, 0, 10),
	BackgroundTransparency = 1 }, titlebar)
local function paintTrack()
	clear(trackButton)
	icon(trackButton, "track", 16, tracking and rgb("4ade80") or WHITE).Position = UDim2.fromOffset(6, 6)
end

local footer = new("Frame", { Size = UDim2.new(1, 0, 0, 30), Position = UDim2.new(0, 0, 1, -30),
	BackgroundColor3 = rgb("06070a"), BorderSizePixel = 0 }, app)
logo(footer, 16).Position = UDim2.fromOffset(14, 7)
text(footer, "Hyclon SPY Tools", 13, rgb("b8bcc6"), BOLD, { Position = UDim2.fromOffset(36, 7), Size = UDim2.fromOffset(160, 16) })
local statusLabel = text(footer, "No remote stays hidden.", 12, MUTED, FONT, { Position = UDim2.new(1, -414, 0, 7),
	Size = UDim2.fromOffset(400, 16), TextXAlignment = Enum.TextXAlignment.Right })
local function status(str)
	statusLabel.Text = str
	task.delay(2.5, function()
		if alive and statusLabel.Text == str then statusLabel.Text = "No remote stays hidden." end
	end)
end

local function section()
	local s = corner(new("Frame", { BackgroundColor3 = rgb("0f1218"), BorderSizePixel = 0 }, app), 10)
	return stroke(s, WHITE, 0.9)
end
local left, right = section(), section()
local search = corner(new("TextBox", { Size = UDim2.new(1, -20, 0, 32), Position = UDim2.fromOffset(10, 10), Text = "",
	PlaceholderText = "Search text or remote name", TextSize = 13, Font = FONT, TextColor3 = WHITE, PlaceholderColor3 = DIM,
	BackgroundColor3 = rgb("000000"), BackgroundTransparency = 0.8, ClearTextOnFocus = false,
	TextXAlignment = Enum.TextXAlignment.Left }, left))
stroke(search, WHITE, 0.85)
pad(search, 12, 0)
local list = scroller(left, { Position = UDim2.fromOffset(10, 50), Size = UDim2.new(1, -20, 1, -60) })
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



---------------------------------------------------------------- shared views
local tab, pick, picked = "Explorer", nil, game:GetService("Workspace")
local opened = setmetatable({}, { __mode = "k" })
local watching = setmetatable({}, { __mode = "k" })
local draw
local function term() return string.lower(search.Text) end
local function has(str) return string.find(string.lower(str), term(), 1, true) ~= nil end
local function redraw()
	local a, b = list.CanvasPosition, detail.CanvasPosition
	draw()
	list.CanvasPosition, detail.CanvasPosition = a, b
end
local function copyButton(bar, label, style, value)
	button(bar, label, style, function(b)
		if not setclipboard then status("setclipboard is not supported") return end
		setclipboard(type(value) == "function" and value() or value)
		b.Text = "Copied"
	end)
end

local PROPS = { "Value", "Enabled", "Visible", "Text", "Position", "Size", "CFrame", "Transparency", "Anchored",
	"CanCollide", "Health", "MaxHealth", "WalkSpeed", "JumpPower", "SoundId", "AnimationId", "ActionText",
	"HoldDuration", "MaxActivationDistance", "Gravity", "DisplayName" }

local function showObject(inst)
	if not inst then heading("Nothing selected", "Pick an item on the left.") return end
	heading(inst.Name, (path(inst):gsub("%.", "  \u{203A}  ")))
	local bar = actionBar()
	button(bar, watching[inst] and "Watching" or "Watch changes", "primary", function(b)
		if watching[inst] then return end
		watching[inst] = true
		connect(inst.Changed, function(what)
			local ok, value = pcall(function() return inst[what] end)
			event("watch " .. path(inst) .. " " .. tostring(what) .. " = " .. brief(ok and value or "?"))
		end)
		connect(inst.AttributeChanged, function(what)
			event("watch " .. path(inst) .. " @" .. what .. " = " .. brief(inst:GetAttribute(what)))
		end)
		b.Text = "Watching"
	end)
	copyButton(bar, "Copy path", nil, function() return path(inst) end)
	arg("ClassName", inst.ClassName)
	for _, name in PROPS do
		local ok, value = pcall(function() return inst[name] end)
		if ok and value ~= nil and typeof(value) ~= "Instance" then arg(name, tostring(value)) end
	end
	for name, value in inst:GetAttributes() do arg("@" .. name, tostring(value)) end
end

local function classRow(inst, depth, on, expandable, expanded, onClick)
	local b, t = row(list, inst.Name, "", on, onClick, true)
	local x = 10 + depth * 16
	if expandable then icon(b, expanded and "chevDown" or "chevRight", 12, DIM).Position = UDim2.fromOffset(x, 9) end
	local kind = inst.ClassName
	if inst:IsA("BasePart") then kind = "Part" elseif inst:IsA("ValueBase") then kind = "IntValue"
	elseif inst:IsA("BaseRemoteEvent") or inst:IsA("RemoteFunction") then kind = "RemoteEvent" end
	if not (ICONS[kind] and ICONS[kind].color) then kind = "Folder" end
	icon(b, kind, 16, rgb(ICONS[kind].color)).Position = UDim2.fromOffset(x + 16, 7)
	t.Position, t.Size = UDim2.fromOffset(x + 38, 7), UDim2.new(1, -x - 170, 0, 17)
	text(b, inst.ClassName, 12, MUTED, FONT, { Position = UDim2.new(1, -122, 0, 7), Size = UDim2.fromOffset(112, 17),
		TextXAlignment = Enum.TextXAlignment.Right, TextTruncate = Enum.TextTruncate.AtEnd })
end

local function fileRow(name, sub, value, on, onClick)
	local b, t = row(list, name, sub, on, onClick)
	if value then
		t.Size = UDim2.new(0.5, -12, 0, 17)
		text(b, value, 12, rgb("86efac"), MONO, { Position = UDim2.new(0.5, 0, 0, 15), Size = UDim2.new(0.5, -12, 0, 17),
			TextXAlignment = Enum.TextXAlignment.Right, TextWrapped = false, TextTruncate = Enum.TextTruncate.AtEnd })
	end
	return b
end

local ROOTS = { "Workspace", "Players", "Lighting", "ReplicatedFirst", "ReplicatedStorage", "StarterGui",
	"StarterPack", "Teams", "SoundService" }
local views = {}

function views.Explorer()
	local marked
	if term() ~= "" then
		marked = {}
		local found = 0
		for _, inst in game:GetDescendants() do
			local ok, hit = pcall(function() return not inst:IsDescendantOf(gui) and has(inst.Name) end)
			if ok and hit then
				found += 1
				local p = inst
				while p and p ~= game do marked[p] = true p = p.Parent end
				if found >= 100 then break end
			end
		end
	end
	local shown = 0
	local function walk(inst, depth)
		if shown >= 300 or inst == gui or (marked and not marked[inst]) then return end
		shown += 1
		local children = inst:GetChildren()
		local expanded = marked ~= nil or opened[inst]
		classRow(inst, depth, picked == inst, #children > 0, expanded, function()
			picked = inst
			opened[inst] = not opened[inst] or nil
			redraw()
		end)
		if expanded then for _, c in children do walk(c, depth + 1) end end
	end
	for _, name in ROOTS do walk(game:GetService(name), 0) end
	if shown == 0 then empty(list, "Nothing matches. Clear the search.") end
	showObject(picked)
end

local function matching(predicate)
	local out = {}
	for _, inst in game:GetDescendants() do
		local ok, hit = pcall(predicate, inst)
		if ok and hit then
			table.insert(out, inst)
			if #out >= 250 then break end
		end
	end
	return out
end

function views.Remotes()
	local found = matching(function(i)
		return (i:IsA("RemoteEvent") or i:IsA("RemoteFunction") or i:IsA("UnreliableRemoteEvent")) and has(path(i))
	end)
	if not table.find(found, pick) then pick = found[1] end
	for _, inst in found do
		fileRow(inst.Name, inst.ClassName, nil, pick == inst, function() pick = inst redraw() end)
	end
	if #found == 0 then empty(list, "Nothing found.") end
	showObject(pick)
end

local sources = setmetatable({}, { __mode = "k" })
-- Roblox has no creation time, so "newest" means added since Tools started.
local addedAt, addedCount = setmetatable({}, { __mode = "k" }), 0
connect(game.DescendantAdded, function(i)
	pcall(function()
		if i:IsA("LocalScript") or i:IsA("ModuleScript") then
			addedCount += 1
			addedAt[i] = addedCount
		end
	end)
end)
local sortMode = "Newest"
function views.Scripts()
	local coreGui = game:GetService("CoreGui")
	local corePackages = game:FindService("CorePackages")
	local found = {}
	for _, i in game:GetDescendants() do
		pcall(function()
			-- Roblox and executor scripts are not part of the game.
			if i:IsDescendantOf(coreGui) or (corePackages and i:IsDescendantOf(corePackages)) then return end
			if (i:IsA("LocalScript") or i:IsA("ModuleScript")) and has(path(i)) then table.insert(found, i) end
		end)
	end
	table.sort(found, function(a, b)
		if sortMode == "Newest" then
			local x, y = addedAt[a] or 0, addedAt[b] or 0
			if x ~= y then return x > y end
		elseif sortMode == "Name" then
			local x, y = string.lower(a.Name), string.lower(b.Name)
			if x ~= y then return x < y end
		end
		return path(a) < path(b)
	end)
	while #found > 250 do table.remove(found) end
	button(list, "Sort: " .. sortMode, nil, function()
		sortMode = ({ Newest = "Name", Name = "Path", Path = "Newest" })[sortMode]
		list.CanvasPosition = Vector2.zero
		redraw()
	end)
	if not table.find(found, pick) then pick = found[1] end
	local folder
	for _, inst in found do
		local dir = inst.Parent and path(inst.Parent) or "nil"
		if sortMode == "Path" and dir ~= folder then
			folder = dir
			text(list, dir, 12, MUTED, BOLD)
		end
		local sub = inst.ClassName
		if addedAt[inst] then sub ..= ", new" end
		if sortMode ~= "Path" then sub ..= "  -  " .. dir end
		fileRow(inst.Name, sub, nil, pick == inst, function() pick = inst redraw() end)
	end
	if not pick then
		empty(list, "Nothing found.")
		heading("Scripts", "No script selected.")
		return
	end
	heading(pick.Name, path(pick))
	local source = sources[pick]
	if not source then
		if decompile then
			local ok, result = pcall(decompile, pick)
			source = ok and tostring(result) or ("-- decompile failed: " .. tostring(result))
		else
			source = "-- decompile is not supported by this executor"
		end
		if string.find(source, "failed to get script bytecode", 1, true) then
			source = "-- No bytecode for this script, so it cannot be decompiled.\n-- It may be empty, not loaded yet or protected. Try another script."
		end
		sources[pick] = source
	end
	local lines = {}
	for line in string.gmatch(source .. "\n", "(.-)\n") do
		table.insert(lines, string.format("%3d  %s", #lines + 1, line))
		if #lines >= 300 then break end
	end
	codeBlock(table.concat(lines, "\n"))
	local bar, script = actionBar(), pick
	copyButton(bar, "Copy source", "primary", source)
	copyButton(bar, "Copy path", nil, function() return path(script) end)
end

function views.Scan()
	if term() == "" then
		empty(list, "Type a value in the search box.")
		heading("Scan", "Finds attributes, Value and Text that contain your search.")
		return
	end
	local hits = {}
	for _, inst in game:GetDescendants() do
		pcall(function()
			if inst:IsDescendantOf(gui) then return end
			for name, value in inst:GetAttributes() do
				if has(tostring(value)) then table.insert(hits, { inst = inst, key = "@" .. name, value = tostring(value) }) end
			end
			for _, name in { "Value", "Text" } do
				local ok, value = pcall(function() return inst[name] end)
				if ok and has(tostring(value)) then table.insert(hits, { inst = inst, key = name, value = tostring(value) }) end
			end
		end)
		if #hits >= 200 then break end
	end
	if #hits == 0 then
		empty(list, "No value matches.")
		heading("Scan", "No result.")
		return
	end
	local index = (type(pick) == "number" and hits[pick]) and pick or 1
	local folder
	for i, h in hits do
		local dir = h.inst.Parent and path(h.inst.Parent) or "nil"
		if dir ~= folder then
			folder = dir
			text(list, dir, 12, MUTED, BOLD)
		end
		fileRow(h.inst.Name, h.key, h.value, i == index, function() pick = i redraw() end)
	end
	local h = hits[index]
	heading(h.inst.Name, (path(h.inst):gsub("%.", "  \u{203A}  ")))
	arg(h.key, h.value)
	arg("ClassName", h.inst.ClassName)
	local bar = actionBar()
	button(bar, "Open in Explorer", "primary", function()
		local p = h.inst.Parent
		while p and p ~= game do opened[p] = true p = p.Parent end
		picked, tab = h.inst, "Explorer"
		search.Text = ""
		draw()
	end)
	copyButton(bar, "Copy", nil, path(h.inst) .. " " .. h.key .. " = " .. h.value)
end

---------------------------------------------------------------- views fed by the main spy
local function spyRows()
	local rows = env.HyclonSpyRows
	if not rows then
		empty(list, "Run HyclonSPY_client.lua first.")
		heading(tab, "The main spy is not running.")
	end
	return rows
end

local function pairsOfCalls(rows)
	local newest, done, out = {}, {}, {}
	for i = #rows, 1, -1 do
		local e = rows[i]
		local key = e.direction .. path(e.remote)
		if not newest[key] then
			newest[key] = e
		elseif not done[key] and newest[key].code ~= e.code and has(e.remote.Name) then
			done[key] = true
			local d = { key = key, name = e.remote.Name, newer = newest[key], args = {}, changed = 0 }
			for n = 1, math.max(e.args.n, d.newer.args.n) do
				local a, b = brief(e.args[n]), brief(d.newer.args[n])
				table.insert(d.args, { a, b })
				if a ~= b then d.changed += 1 end
			end
			table.insert(out, d)
		end
	end
	return out
end

local function diffLine(str, color)
	local l = text(detail, str, 13, rgb(color), MONO, { Size = UDim2.new(1, -6, 0, 0),
		BackgroundColor3 = rgb(color), BackgroundTransparency = 0.9 })
	corner(l, 6)
	pad(l, 12, 6)
end

function views.Diff()
	local rows = spyRows()
	if not rows then return end
	local found = pairsOfCalls(rows)
	local current = found[1]
	for _, d in found do if d.key == pick then current = d end end
	if not current then
		empty(list, "Need two different calls of one remote.")
		heading("Diff", "Previous call compared with the newest")
		return
	end
	for _, d in found do
		fileRow(d.name, d.changed .. " of " .. #d.args .. " changed", nil, d == current, function() pick = d.key redraw() end)
	end
	heading(current.name, "Previous call compared with the newest")
	for i, a in current.args do
		local same = a[1] == a[2]
		text(detail, "Value " .. i .. (same and ", unchanged" or ", changed"), 12, MUTED, BOLD)
		if same then
			diffLine(a[1], "8b909c")
		else
			diffLine("- " .. a[1], "fca5a5")
			diffLine("+ " .. a[2], "86efac")
		end
	end
	copyButton(actionBar(), "Copy newest call", "primary", current.newer.code)
end

local function totals(rows)
	local by, out, now = {}, {}, os.clock()
	for _, e in rows do
		if now - e.time <= 60 and has(e.remote.Name) then
			local key = e.direction .. e.remote.Name
			local t = by[key]
			if not t then
				t = { key = key, name = e.remote.Name, dir = e.direction == "OUT" and "Sent" or "Received", count = 0, last = 0 }
				by[key] = t
				table.insert(out, t)
			end
			t.count += e.count
			t.last = math.max(t.last, e.time)
		end
	end
	table.sort(out, function(a, b) return a.last > b.last end)
	return out
end

function views.Timeline()
	local rows = spyRows()
	if not rows then return end
	local found = totals(rows)
	local current, max = found[1], 1
	for _, t in found do
		if t.key == pick then current = t end
		max = math.max(max, t.count)
	end
	text(list, "Last 60 seconds", 12, MUTED, BOLD)
	if not current then
		empty(list, "Nothing found.")
		heading("Timeline", "No calls in the last 60 seconds.")
		return
	end
	local now = os.clock()
	for _, t in found do
		local b = row(list, t.name, "", t == current, function() pick = t.key redraw() end)
		b.Size = UDim2.new(1, -6, 0, 58)
		text(b, string.format("%.1fs ago", now - t.last), 12, MUTED, FONT, { Position = UDim2.new(1, -112, 0, 7),
			Size = UDim2.fromOffset(100, 16), TextXAlignment = Enum.TextXAlignment.Right })
		local track = corner(new("Frame", { Position = UDim2.fromOffset(12, 30), Size = UDim2.new(1, -24, 0, 4),
			BackgroundTransparency = 0.92, BorderSizePixel = 0 }, b), 4)
		corner(new("Frame", { Size = UDim2.fromScale(t.count / max, 1), BorderSizePixel = 0,
			BackgroundColor3 = rgb(t.dir == "Sent" and "ffbe64" or "78c8ff") }, track), 4)
		text(b, t.dir, 12, MUTED, FONT, { Position = UDim2.fromOffset(12, 38), Size = UDim2.fromOffset(100, 16) })
		text(b, "x" .. t.count, 12, MUTED, FONT, { Position = UDim2.new(1, -112, 0, 38), Size = UDim2.fromOffset(100, 16),
			TextXAlignment = Enum.TextXAlignment.Right })
	end
	heading(current.name, current.dir .. string.format(", last seen %.1fs ago", now - current.last))
	local stats = new("Frame", { Size = UDim2.new(1, -6, 0, 68), BackgroundTransparency = 1, LayoutOrder = nextOrder() }, detail)
	for i, s in { { "Calls", tostring(current.count) }, { "Per second", string.format("%.2f", current.count / 60) } } do
		local c = corner(new("Frame", { Size = UDim2.new(0.5, -4, 1, 0), Position = UDim2.new((i - 1) * 0.5, (i - 1) * 4, 0, 0),
			BackgroundTransparency = 0.96, BorderSizePixel = 0 }, stats))
		stroke(c, WHITE, 0.92)
		text(c, s[1], 12, MUTED, FONT, { Position = UDim2.fromOffset(12, 10), Size = UDim2.new(1, -24, 0, 16) })
		text(c, s[2], 22, WHITE, BOLD, { Position = UDim2.fromOffset(12, 30), Size = UDim2.new(1, -24, 0, 26) })
	end
end

local function writeLog(prefix, body)
	if not writefile then status("writefile is not supported by this executor") return end
	local file = prefix .. os.time() .. ".lua"
	local ok, err = pcall(writefile, file, body)
	status(ok and "Saved " .. file or "Export failed: " .. tostring(err))
end

function views.Export()
	local rows = spyRows()
	if not rows then return end
	local out, total = {}, 0
	text(list, "Included in the log", 12, MUTED, BOLD)
	for _, e in rows do
		table.insert(out, string.format("-- %s x%d\n%s", e.direction, e.count, e.code))
		total += e.count
		if has(e.remote.Name) then fileRow(e.remote.Name, e.direction .. ", x" .. e.count) end
	end
	local log = table.concat(out, "\n\n")
	heading("Export log", "HyclonSPY_log_<time>.lua")
	codeBlock(log == "" and "-- no calls yet" or log)
	local bar = actionBar()
	button(bar, "Export all", "primary", function()
		local parts = { "-- Calls", log, "-- Events (commented)" }
		for _, e in events do table.insert(parts, "-- " .. (e:gsub("\n", " "))) end
		table.insert(parts, "-- Diff")
		for _, d in pairsOfCalls(rows) do
			local values = {}
			for _, a in d.args do table.insert(values, a[1] .. " -> " .. a[2]) end
			table.insert(parts, "-- " .. (d.name .. " " .. table.concat(values, ", ")):gsub("\n", " "))
		end
		writeLog("HyclonSPY_all_", table.concat(parts, "\n"))
	end)
	button(bar, "Export " .. total .. " calls", nil, function() writeLog("HyclonSPY_log_", log) end)
	copyButton(bar, "Copy", nil, log)
end

local KINDS = { sound = "c4b5fd", click = "fcd34d", watch = "86efac" }
function views.Events()
	local shown = {}
	for i = #events, 1, -1 do
		if has(events[i]) then table.insert(shown, events[i]) end
	end
	local bar = new("Frame", { Size = UDim2.new(1, -6, 0, 32), BackgroundTransparency = 1, LayoutOrder = nextOrder() }, list)
	text(bar, #shown .. " events, newest first", 12, MUTED, FONT, { Position = UDim2.fromOffset(4, 8), Size = UDim2.fromOffset(240, 16) })
	local all = button(bar, "Copy all", nil, function()
		if setclipboard then setclipboard(table.concat(shown, "\n")) status("Events copied") end
	end)
	all.AnchorPoint, all.Position = Vector2.new(1, 0), UDim2.fromScale(1, 0)
	local function line(parent, time, kind, detailText, color, font)
		local function cell(str, x, w, c)
			return text(parent, str, 12, c, font, { Position = UDim2.fromOffset(x, 7), Size = w })
		end
		cell(time, 8, UDim2.fromOffset(64, 16), MUTED)
		cell(kind, 82, UDim2.fromOffset(80, 16), rgb(color))
		cell(detailText, 172, UDim2.new(1, -180, 0, 16), WHITE)
	end
	local head = corner(new("Frame", { Size = UDim2.new(1, -6, 0, 30), BackgroundColor3 = rgb("1a1e27"),
		LayoutOrder = nextOrder() }, list), 6)
	line(head, "Time", "Type", "Details", "b8bcc6", BOLD)
	for i, e in shown do
		if i > 120 then break end
		local time, kind, rest = e:match("^(%S+) (%S+) (.*)$")
		local b = new("TextButton", { Text = "", Size = UDim2.new(1, -6, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1, LayoutOrder = nextOrder() }, list)
		new("UIPadding", { PaddingBottom = UDim.new(0, 7) }, b)
		line(b, time or "", kind or "", string.sub(rest or e, 1, 400), KINDS[kind] or "93c5fd", MONO)
		b.Activated:Connect(function()
			if setclipboard then setclipboard(e) status("Line copied") end
		end)
	end
	if #shown == 0 then empty(list, "No events yet.") end
end

---------------------------------------------------------------- tabs
local TABS = { "Explorer", "Scripts", "Scan", "Remotes", "Diff", "Timeline", "Export", "Events" }
local navButtons = {}
local lastTab
function draw()
	if tab ~= lastTab then lastTab = tab list.CanvasPosition = Vector2.zero end
	local wide = tab == "Events"
	left.Position, left.Size = UDim2.fromOffset(8, 56), wide and UDim2.new(1, -16, 1, -94) or UDim2.new(1 / 2.1, -13, 1, -94)
	right.Position, right.Size = UDim2.new(1 / 2.1, 5, 0, 56), UDim2.new(1.1 / 2.1, -13, 1, -94)
	right.Visible = not wide
	for n, b in navButtons do b.BackgroundTransparency = n == tab and 0.85 or 1 end
	clear(list)
	clear(detail)
	local ok, err = pcall(views[tab])
	if not ok then
		heading("Error", tostring(err))
		warn("Hyclon Tools:", err)
	end
end

for _, name in TABS do
	local b = corner(new("TextButton", { Text = "", Size = UDim2.fromOffset(0, 28), AutomaticSize = Enum.AutomaticSize.X,
		BackgroundColor3 = WHITE, BackgroundTransparency = 1, BorderSizePixel = 0, LayoutOrder = nextOrder() }, nav), 7)
	pad(b, 7, 0)
	hlist(b, 5)
	icon(b, name, 13, WHITE).LayoutOrder = 1
	text(b, name, 12, WHITE, FONT, { Size = UDim2.fromOffset(0, 28), AutomaticSize = Enum.AutomaticSize.X,
		TextWrapped = false, LayoutOrder = 2 })
	b.Activated:Connect(function() tab, pick = name, nil draw() end)
	navButtons[name] = b
end
search.FocusLost:Connect(function() pick = nil draw() end)
trackButton.Activated:Connect(function()
	tracking = not tracking
	paintTrack()
	status(tracking and "Track: on" or "Track: off")
end)
paintTrack()

---------------------------------------------------------------- floating toggle and dragging
local fab = corner(new("TextButton", { Text = "", Size = UDim2.fromOffset(48, 48), Position = UDim2.new(1, -68, 0.3, 58),
	BackgroundColor3 = rgb("0f1218"), BorderSizePixel = 0, AutoButtonColor = false }, gui), 12)
new("UIStroke", { Color = rgb("22d3ee"), Thickness = 2, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, fab)
logo(fab, 32).Position = UDim2.fromOffset(8, 8)

local function draggable(handle, target, onTap)
	local active, origin, start, moved = nil, nil, nil, false
	connect(handle.InputBegan, function(input)
		local t = input.UserInputType
		if not active and (t == Enum.UserInputType.Touch or t == Enum.UserInputType.MouseButton1) then
			active, origin, start, moved = input, input.Position, target.Position, false
		end
	end)
	connect(UserInputService.InputChanged, function(input)
		if not active then return end
		if input == active or (active.UserInputType == Enum.UserInputType.MouseButton1
			and input.UserInputType == Enum.UserInputType.MouseMovement) then
			local delta = input.Position - origin
			if delta.Magnitude > 8 then moved = true end
			if moved then
				target.Position = UDim2.new(start.X.Scale, start.X.Offset + delta.X, start.Y.Scale, start.Y.Offset + delta.Y)
			end
		end
	end)
	connect(UserInputService.InputEnded, function(input)
		if input ~= active then return end
		active = nil
		if not moved and onTap then onTap() end
	end)
end
draggable(titlebar, app)
draggable(fab, fab, function()
	toggleWindow()
	if app.Visible then redraw() end
end)

-- Event sources
local watched = setmetatable({}, { __mode = "k" })
local function watch(i)
	if watched[i] then return end
	watched[i] = true
	if i:IsA("BindableEvent") then
		connect(i.Event, function(...) event("bindable " .. path(i) .. " " .. brief({ ... })) end)
	elseif i:IsA("ClickDetector") then
		connect(i.MouseClick, function(player) event("click " .. path(i) .. " " .. brief(player)) end)
	elseif i:IsA("Sound") then
		connect(i.Played, function() event("sound " .. path(i) .. " " .. i.SoundId) end)
	elseif i:IsA("Animator") then
		connect(i.AnimationPlayed, function(track)
			event("animation " .. path(i) .. " " .. (track.Animation and track.Animation.AnimationId or "?"))
		end)
	end
end

connect(game.DescendantAdded, function(i)
	pcall(watch, i)
	if tracking then pcall(function() event("added " .. path(i)) end) end
end)
connect(game.DescendantRemoving, function(i)
	if tracking then pcall(function() event("removing " .. path(i)) end) end
end)
for _, i in game:GetDescendants() do pcall(watch, i) end

connect(game:GetService("ProximityPromptService").PromptTriggered, function(prompt)
	event("prompt " .. path(prompt) .. " " .. prompt.ActionText)
end)
connect(Players.LocalPlayer.OnTeleport, function(state, placeId)
	event("teleport " .. tostring(state) .. " place " .. tostring(placeId))
end)

-- BindableFunction:Invoke and TeleportService calls. The hook is left installed after
-- unload as a pass-through, so it cannot undo the main spy's hook out of order.
env.HyclonToolsSink = function(self, method, ...)
	if not alive then return end
	if (method == "Invoke" and self.ClassName == "BindableFunction")
		or (self.ClassName == "TeleportService" and string.find(method, "^Teleport")) then
		task.defer(event, method .. " " .. path(self) .. " " .. brief({ ... }))
	end
end
if not env.HyclonToolsHooked and hookmetamethod then
	local old
	old = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
		local method = getnamecallmethod()
		local sink = env.HyclonToolsSink
		if sink and not checkcaller() and typeof(self) == "Instance" then
			sink(self, method, ...)
			if setnamecallmethod then setnamecallmethod(method) end
		end
		return old(self, ...)
	end))
	env.HyclonToolsHooked = true
end



function unload()
	alive = false
	env.HyclonToolsSink = nil
	for _, c in connections do c:Disconnect() end
	gui:Destroy()
	env.HyclonToolsUnload = nil
end
env.HyclonToolsUnload = unload

task.spawn(function()
	local seen = events[#events]
	while alive do
		task.wait(1)
		if alive and app.Visible and tab == "Events" and events[#events] ~= seen then
			seen = events[#events]
			redraw()
		end
	end
end)
draw()
