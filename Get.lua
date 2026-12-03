--[[
	Lurima  -  Murder Mystery 2
	UI: NeverloseUI. Tabs: Combat | ESP | Play | Target | Visual | Animations | Emotions
	Toggle menu: Insert (or the purple "L" button on mobile)
]]
if getgenv().LurimaUnload then pcall(getgenv().LurimaUnload) end

local NeverloseUI = (function()
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local GuiService = game:GetService("GuiService")
local HttpService = game:GetService("HttpService")

local LocalPlayer = Players.LocalPlayer

local UI = {
	Flags = {},
	Configs = {},
	Settings = {
		Language = "English",
		MenuScale = "Auto",
		ESPScale = "100%",
		WindowsScale = "Auto",
		Units = "Auto",
		SafeMode = "Automatic",
		Sync = true,
	},
}

local T = {
	Window    = Color3.fromRGB(19, 20, 23),
	Panel     = Color3.fromRGB(23, 24, 27),
	Group     = Color3.fromRGB(28, 29, 33),
	Popup     = Color3.fromRGB(26, 27, 31),
	Field     = Color3.fromRGB(34, 35, 40),
	FieldHi   = Color3.fromRGB(41, 42, 48),
	Nav       = Color3.fromRGB(37, 38, 43),
	Stroke    = Color3.fromRGB(39, 40, 46),
	Divider   = Color3.fromRGB(36, 37, 42),
	Text      = Color3.fromRGB(232, 232, 236),
	SubText   = Color3.fromRGB(141, 143, 152),
	Caps      = Color3.fromRGB(100, 102, 110),
	Accent    = Color3.fromRGB(84, 112, 240),
	Danger    = Color3.fromRGB(240, 82, 82),
	Success   = Color3.fromRGB(72, 205, 120),
	Warning   = Color3.fromRGB(245, 180, 70),
	SwitchOff = Color3.fromRGB(45, 46, 52),
	KnobOff   = Color3.fromRGB(148, 149, 156),
	Pill      = Color3.fromRGB(22, 23, 26),
	PillLine  = Color3.fromRGB(46, 47, 53),
}
UI.Theme = T

local ACCENT_PRESETS = {
	{ "Blue", Color3.fromRGB(84, 112, 240) },
	{ "Purple", Color3.fromRGB(150, 95, 255) },
	{ "Pink", Color3.fromRGB(240, 90, 170) },
	{ "Red", Color3.fromRGB(240, 82, 82) },
	{ "Orange", Color3.fromRGB(245, 145, 60) },
	{ "Green", Color3.fromRGB(72, 205, 120) },
	{ "Cyan", Color3.fromRGB(50, 200, 230) },
	{ "White", Color3.fromRGB(230, 230, 235) },
}

local FONT = "rbxasset://fonts/families/BuilderSans.json"
local MONO = "rbxasset://fonts/families/RobotoMono.json"
local F = {
	Regular = Font.new(FONT, Enum.FontWeight.Regular),
	Medium  = Font.new(FONT, Enum.FontWeight.Medium),
	Bold    = Font.new(FONT, Enum.FontWeight.Bold),
	Heavy   = Font.new(FONT, Enum.FontWeight.ExtraBold),
	Mono    = Font.new(MONO, Enum.FontWeight.Regular),
	MonoB   = Font.new(MONO, Enum.FontWeight.Bold),
	Logo    = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Heavy),
}

local ICONS = {
	crosshair = { 16898613044, 453, 869 },
	mouse = { 16898613613, 563, 918 },
	image = { 16898613509, 306, 918 },
	layers = { 16898613509, 98, 967 },
	["layout-list"] = { 16898613509, 869, 453 },
	list = { 16898613509, 869, 808 },
	eye = { 16898613353, 771, 563 },
	["eye-off"] = { 16898613353, 820, 514 },
	clock = { 16898613044, 771, 661 },
	user = { 16898613869, 661, 869 },
	users = { 16898613869, 967, 98 },
	folder = { 16898613353, 404, 967 },
	["folder-open"] = { 16898613353, 820, 759 },
	save = { 16898613699, 918, 453 },
	search = { 16898613699, 918, 857 },
	ellipsis = { 16898613353, 771, 49 },
	["chevron-down"] = { 16898612819, 196, 918 },
	["chevron-right"] = { 16898612819, 869, 759 },
	["chevron-left"] = { 16898612819, 404, 967 },
	settings = { 16898613777, 771, 257 },
	["settings-2"] = { 16898613777, 0, 771 },
	keyboard = { 16898613509, 453, 820 },
	sliders = { 16898613777, 820, 355 },
	target = { 16898613869, 514, 771 },
	palette = { 16898613613, 453, 918 },
	sun = { 16898613777, 967, 453 },
	moon = { 16898613613, 306, 918 },
	globe = { 16898613509, 771, 563 },
	monitor = { 16898613613, 404, 820 },
	sparkles = { 16898613777, 918, 49 },
	star = { 16898613777, 967, 147 },
	plus = { 16898613699, 257, 918 },
	minus = { 16898613613, 771, 196 },
	trash = { 16898613869, 257, 918 },
	check = { 16898612819, 710, 869 },
	x = { 16898613869, 869, 906 },
	["rotate-ccw"] = { 16898613699, 967, 355 },
	["refresh-cw"] = { 16898613699, 404, 869 },
	link = { 16898613509, 918, 453 },
	["toggle-left"] = { 16898613869, 869, 49 },
	["toggle-right"] = { 16898613869, 820, 98 },
	info = { 16898613509, 612, 869 },
	bell = { 16898612819, 820, 257 },
	lock = { 16898613509, 918, 857 },
	copy = { 16898613044, 918, 612 },
	download = { 16898613044, 820, 906 },
	upload = { 16898613869, 612, 869 },
	shield = { 16898613777, 869, 0 },
	crown = { 16898613044, 404, 918 },
	hash = { 16898613509, 147, 771 },
	type = { 16898613869, 967, 257 },
	pipette = { 16898613699, 869, 49 },
	move = { 16898613613, 453, 820 },
	zap = { 16898613869, 918, 906 },
	gauge = { 16898613353, 771, 955 },
	ruler = { 16898613777, 869, 710 },
	terminal = { 16898613869, 820, 257 },
	skull = { 16898613777, 49, 869 },
	sword = { 16898613777, 710, 967 },
	focus = { 16898613353, 771, 759 },
	radar = { 16898613699, 820, 404 },
	message = { 16898613044, 355, 869 },
	languages = { 16898613509, 771, 563 },
	scale = { 16898613353, 771, 955 },
	ghost = { 16898613353, 869, 906 },
	flame = { 16898613353, 967, 306 },
}
UI.Icons = ICONS

local function Create(class, props, children)
	local inst = Instance.new(class)
	local parent
	for k, v in pairs(props or {}) do
		if k == "Parent" then
			parent = v
		else
			inst[k] = v
		end
	end
	for _, c in ipairs(children or {}) do
		c.Parent = inst
	end
	if parent then
		inst.Parent = parent
	end
	return inst
end

local function Tween(obj, props, t, style, dir)
	local tw = TweenService:Create(
		obj,
		TweenInfo.new(t or 0.2, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out),
		props
	)
	tw:Play()
	return tw
end

local function Corner(r)
	return Create("UICorner", { CornerRadius = UDim.new(0, r or 8) })
end

local function Round()
	return Create("UICorner", { CornerRadius = UDim.new(1, 0) })
end

local function Stroke(color, thickness, transparency)
	return Create("UIStroke", {
		Color = color or T.Stroke,
		Thickness = thickness or 1,
		Transparency = transparency or 0,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
	})
end

local function Pad(t, r, b, l)
	return Create("UIPadding", {
		PaddingTop = UDim.new(0, t or 0),
		PaddingRight = UDim.new(0, r or 0),
		PaddingBottom = UDim.new(0, b or 0),
		PaddingLeft = UDim.new(0, l or 0),
	})
end

local function List(padding, direction, hAlign, vAlign)
	return Create("UIListLayout", {
		Padding = UDim.new(0, padding or 0),
		SortOrder = Enum.SortOrder.LayoutOrder,
		FillDirection = direction or Enum.FillDirection.Vertical,
		HorizontalAlignment = hAlign or Enum.HorizontalAlignment.Left,
		VerticalAlignment = vAlign or Enum.VerticalAlignment.Top,
	})
end

local function Label(props)
	local base = {
		BackgroundTransparency = 1,
		FontFace = F.Medium,
		TextSize = 14,
		TextColor3 = T.Text,
		TextXAlignment = Enum.TextXAlignment.Left,
		Text = "",
	}
	for k, v in pairs(props) do
		base[k] = v
	end
	return Create("TextLabel", base)
end

local function Icon(name, parent, size, color, props)
	local img = Create("ImageLabel", {
		Size = UDim2.fromOffset(size or 16, size or 16),
		BackgroundTransparency = 1,
		ImageColor3 = color or T.SubText,
		ScaleType = Enum.ScaleType.Fit,
		Parent = parent,
	})
	local d = ICONS[name] or ICONS.star
	img.Image = "rbxassetid://" .. d[1]
	img.ImageRectOffset = Vector2.new(d[2], d[3])
	img.ImageRectSize = Vector2.new(48, 48)
	for k, v in pairs(props or {}) do
		img[k] = v
	end
	return img
end

local function SafeCall(fn, ...)
	if type(fn) ~= "function" then
		return
	end
	local ok, err = pcall(fn, ...)
	if not ok then
		warn("[Neverlose] " .. tostring(err))
	end
end

local orderCounter = 0
local function NextOrder()
	orderCounter += 1
	return orderCounter
end

local function KeyName(k)
	if not k then
		return "None"
	end
	local n = k.Name
	local map = {
		MouseButton1 = "M1", MouseButton2 = "M2", MouseButton3 = "M3",
		LeftShift = "LShift", RightShift = "RShift",
		LeftControl = "LCtrl", RightControl = "RCtrl",
		LeftAlt = "LAlt", RightAlt = "RAlt",
		Insert = "Ins", Delete = "Del", Backspace = "Back",
		CapsLock = "Caps", Return = "Enter", Space = "Space",
		Semicolon = ";", Quote = "'", Comma = ",", Period = ".", Slash = "/",
		BackSlash = "\\", LeftBracket = "[", RightBracket = "]", Minus = "-",
		Equals = "=", Backquote = "`", Tilde = "~", PageUp = "PgUp", PageDown = "PgDn",
		KeypadZero = "Num0", KeypadOne = "Num1", KeypadTwo = "Num2", KeypadThree = "Num3",
		KeypadFour = "Num4", KeypadFive = "Num5", KeypadSix = "Num6", KeypadSeven = "Num7",
		KeypadEight = "Num8", KeypadNine = "Num9",
		One = "1", Two = "2", Three = "3", Four = "4", Five = "5",
		Six = "6", Seven = "7", Eight = "8", Nine = "9", Zero = "0",
	}
	return map[n] or n
end

local function Mouse()
	return UserInputService:GetMouseLocation() - GuiService:GetGuiInset()
end

local function Inside(gui, m, pad)
	if not gui or not gui.Visible then
		return false
	end
	pad = pad or 0
	local p, s = gui.AbsolutePosition, gui.AbsoluteSize
	return m.X >= p.X - pad and m.X <= p.X + s.X + pad and m.Y >= p.Y - pad and m.Y <= p.Y + s.Y + pad
end

local function ValueEquals(a, b)
	if type(a) == "table" and type(b) == "table" then
		if #a ~= #b then
			return false
		end
		for i = 1, #a do
			if a[i] ~= b[i] then
				return false
			end
		end
		return true
	end
	return a == b
end

local function CopyValue(v)
	if type(v) == "table" then
		return table.clone(v)
	end
	return v
end

local function FollowShadow(target, root, radius, layers, strength, z, step)
	step = step or 3
	radius = radius or 12
	layers = layers or 6
	strength = strength or 0.12
	local margin = layers * 3 + 4
	local isGroup = target:IsA("CanvasGroup")
	local holder = Create("Frame", {
		Name = "Shadow",
		BackgroundTransparency = 1,
		Active = false,
		ZIndex = z or math.max(target.ZIndex - 1, 0),
		Parent = root,
	})
	local corners = {}
	local frames = {}
	for i = 1, layers do
		local grow = i * step
		local c = Create("UICorner", { CornerRadius = UDim.new(0, radius + grow) })
		table.insert(corners, { Corner = c, Grow = grow })
		local base = 1 - strength * (1 - (i - 1) / layers)
		local f = Create("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, 0, 0.5, 0),
			Size = UDim2.new(1, grow * 2 - margin * 2, 1, grow * 2 - margin * 2),
			BackgroundColor3 = Color3.new(0, 0, 0),
			BackgroundTransparency = base,
			Active = false,
			ZIndex = holder.ZIndex,
			Parent = holder,
		}, { c })
		table.insert(frames, { Frame = f, Base = base })
	end
	local function Visible()
		local g = target
		while g and g:IsA("GuiObject") do
			if not g.Visible then
				return false
			end
			g = g.Parent
		end
		return target.Parent ~= nil
	end
	local function Sync()
		if not target.Parent then
			holder:Destroy()
			return
		end
		local p, s = target.AbsolutePosition, target.AbsoluteSize
		local rp = root.AbsolutePosition
		holder.Position = UDim2.fromOffset(p.X - rp.X - margin, p.Y - rp.Y - margin)
		holder.Size = UDim2.fromOffset(s.X + margin * 2, s.Y + margin * 2)
		holder.Visible = Visible()
	end
	target:GetPropertyChangedSignal("AbsolutePosition"):Connect(Sync)
	target:GetPropertyChangedSignal("AbsoluteSize"):Connect(Sync)
	target:GetPropertyChangedSignal("Visible"):Connect(Sync)
	target.AncestryChanged:Connect(Sync)
	if isGroup then
		local function Fade()
			local gt = target.GroupTransparency
			for _, l in ipairs(frames) do
				l.Frame.BackgroundTransparency = l.Base + (1 - l.Base) * gt
			end
		end
		target:GetPropertyChangedSignal("GroupTransparency"):Connect(Fade)
		Fade()
	end
	task.defer(Sync)
	return holder, Sync, corners
end

local AccentHooks = {}
local function OnAccent(fn)
	table.insert(AccentHooks, fn)
	fn(T.Accent)
end

function UI:SetAccent(color)
	T.Accent = color
	for _, fn in ipairs(AccentHooks) do
		SafeCall(fn, color)
	end
end

local MAX_LEVEL = 5

local FadeTokens = setmetatable({}, { __mode = "k" })

local function HideFrame(frame)
	local tok = (FadeTokens[frame] or 0) + 1
	FadeTokens[frame] = tok
	if frame:IsA("CanvasGroup") then
		Tween(frame, { GroupTransparency = 1 }, 0.2, Enum.EasingStyle.Quint).Completed:Connect(function()
			if FadeTokens[frame] == tok then
				frame.Visible = false
			end
		end)
	else
		frame.Visible = false
	end
end

local function CloseFrom(win, level, keep)
	for l = MAX_LEVEL, level, -1 do
		local e = win._layers[l]
		if e then
			win._layers[l] = nil
			win._closedAt[e.Frame] = os.clock()
			if e.Frame ~= keep then
				HideFrame(e.Frame)
			end
			SafeCall(e.OnClose)
		end
	end
end

local function OpenLayer(win, level, frame, onClose)
	CloseFrom(win, level, frame)
	win._layers[level] = { Frame = frame, OnClose = onClose }
	FadeTokens[frame] = (FadeTokens[frame] or 0) + 1
	frame.Visible = true
end

local function IsOpen(win, frame)
	if not frame then
		return false
	end
	for l = 1, MAX_LEVEL do
		local e = win._layers[l]
		if e and e.Frame == frame then
			return true
		end
	end
	return false
end

local function JustClosed(win, frame)
	return os.clock() - (win._closedAt[frame] or 0) < 0.3
end

local function InsideLayers(win, m)
	for l = 1, MAX_LEVEL do
		local e = win._layers[l]
		if e and Inside(e.Frame, m, 2) then
			return true
		end
	end
	return false
end

local function AnimateIn(frame, x, y)
	frame.Position = UDim2.fromOffset(x, y - 8)
	Tween(frame, { Position = UDim2.fromOffset(x, y) }, 0.38, Enum.EasingStyle.Quint)
	if frame:IsA("CanvasGroup") then
		Tween(frame, { GroupTransparency = 0 }, 0.3, Enum.EasingStyle.Quint)
	end
end

local function PlaceNear(win, frame, anchor, width, mode)
	local p, s = anchor.AbsolutePosition, anchor.AbsoluteSize
	local scr = win.Gui.AbsoluteSize
	local x, y
	if mode == "right" then
		x, y = p.X + s.X + 8, p.Y - 6
	elseif mode == "below-left" then
		x, y = p.X, p.Y + s.Y + 6
	else
		x, y = p.X + s.X - width, p.Y + s.Y + 6
	end
	x = math.clamp(x, 6, math.max(scr.X - width - 6, 6))
	frame.Position = UDim2.fromOffset(x, y)
	task.defer(function()
		local h = frame.AbsoluteSize.Y
		if y + h > scr.Y - 8 then
			y = math.max(scr.Y - h - 8, 6)
		end
		AnimateIn(frame, x, y)
	end)
end

local function PopupFrame(win, width, title, zbase)
	zbase = zbase or 100
	local frame = Create("CanvasGroup", {
		Size = UDim2.fromOffset(width, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		GroupTransparency = 1,
		Visible = false,
		ZIndex = zbase,
		Parent = win.Overlay,
	}, { Pad(1, 1, 1, 1) })
	local card = Create("Frame", {
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundColor3 = T.Popup,
		ZIndex = zbase,
		Parent = frame,
	}, { Corner(12), Stroke(T.Stroke) })
	FollowShadow(frame, win.Overlay, 12, 6, 0.16, zbase - 1)
	local items = Create("Frame", {
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		ZIndex = zbase + 1,
		Parent = card,
	}, { List(0, nil, Enum.HorizontalAlignment.Center), Pad(6, 0, 6, 0) })
	if title then
		local cap = Label({
			Text = title:upper(),
			FontFace = F.Medium,
			TextSize = 11,
			TextColor3 = T.Caps,
			Size = UDim2.new(1, 0, 0, 26),
			LayoutOrder = -100,
			ZIndex = zbase + 2,
			Parent = items,
		})
		Create("UIPadding", { PaddingLeft = UDim.new(0, 16), Parent = cap })
	end
	return frame, items
end

local function MenuRow(parent, o)
	local z = o.Z or 102
	local row = Create("TextButton", {
		Size = UDim2.new(1, -12, 0, o.Height or 34),
		BackgroundColor3 = T.Nav,
		BackgroundTransparency = o.Selected and 0 or 1,
		AutoButtonColor = false,
		Text = "",
		LayoutOrder = o.Order or NextOrder(),
		ZIndex = z,
		Parent = parent,
	}, { Corner(8) })
	local color = o.Color or T.Text
	local x = 12
	local ic
	if o.Icon then
		ic = Icon(o.Icon, row, 16, o.IconColor or (o.Color or T.SubText), {
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 12, 0.5, 0),
			ZIndex = z + 1,
		})
		x = 38
	end
	local lbl = Label({
		Text = o.Text or "",
		TextSize = 13,
		TextColor3 = color,
		Position = UDim2.fromOffset(x, 0),
		Size = UDim2.new(1, -x - 90, 1, 0),
		TextTruncate = Enum.TextTruncate.AtEnd,
		ZIndex = z + 1,
		Parent = row,
	})
	local rightLbl
	if o.Right then
		rightLbl = Label({
			Text = o.Right,
			TextSize = 13,
			TextColor3 = T.SubText,
			TextXAlignment = Enum.TextXAlignment.Right,
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, o.Chevron and -30 or -12, 0.5, 0),
			Size = UDim2.fromOffset(100, 20),
			TextTruncate = Enum.TextTruncate.AtEnd,
			ZIndex = z + 1,
			Parent = row,
		})
	end
	local chev
	if o.Chevron then
		chev = Icon("chevron-right", row, 14, T.SubText, {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -10, 0.5, 0),
			ZIndex = z + 1,
		})
	end
	row.MouseEnter:Connect(function()
		if not o.Selected then
			Tween(row, { BackgroundTransparency = 0.4 }, 0.22)
		end
	end)
	row.MouseLeave:Connect(function()
		if not o.Selected then
			Tween(row, { BackgroundTransparency = 1 }, 0.22)
		end
	end)
	if o.Callback then
		row.Activated:Connect(function()
			o.Callback(row)
		end)
	end
	return row, lbl, rightLbl, ic, chev
end

local function MenuDivider(parent, z)
	local d = Create("Frame", {
		Size = UDim2.new(1, 0, 0, 9),
		BackgroundTransparency = 1,
		LayoutOrder = NextOrder(),
		ZIndex = z or 102,
		Parent = parent,
	})
	Create("Frame", {
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 12, 0.5, 0),
		Size = UDim2.new(1, -24, 0, 1),
		BackgroundColor3 = T.Divider,
		BorderSizePixel = 0,
		ZIndex = (z or 102) + 1,
		Parent = d,
	})
	return d
end

local function Switch(parent, z, small)
	local w, h, k = small and 34 or 42, small and 20 or 24, small and 14 or 18
	local sw = Create("Frame", {
		Size = UDim2.fromOffset(w, h),
		BackgroundColor3 = T.SwitchOff,
		ZIndex = z,
		Parent = parent,
	}, { Round() })
	local knob = Create("Frame", {
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 3, 0.5, 0),
		Size = UDim2.fromOffset(k, k),
		BackgroundColor3 = T.KnobOff,
		ZIndex = z + 1,
		Parent = sw,
	}, { Round() })
	local state = false
	local function Paint(on, animate)
		state = on
		local t = animate and 0.34 or 0
		Tween(sw, { BackgroundColor3 = on and T.Accent or T.SwitchOff }, t)
		Tween(knob, {
			Position = on and UDim2.new(1, -(k + 3), 0.5, 0) or UDim2.new(0, 3, 0.5, 0),
			BackgroundColor3 = on and Color3.new(1, 1, 1) or T.KnobOff,
		}, t)
	end
	OnAccent(function()
		if state then
			sw.BackgroundColor3 = T.Accent
		end
	end)
	return sw, Paint
end

local Hotkey = {}
Hotkey.__index = Hotkey

function Hotkey.new(win, elem)
	local hk = setmetatable({
		Window = win,
		Elem = elem,
		Key = nil,
		Mode = "Toggle",
		Value = elem:_DefaultHotkeyValue(),
		Visible = true,
		Active = false,
		ActivatedAt = 0,
	}, Hotkey)
	table.insert(elem.Hotkeys, hk)
	table.insert(win._hotkeys, hk)
	win:_RefreshHotkeys()
	return hk
end

function Hotkey:SetActive(active)
	active = active and true or false
	if active == self.Active then
		return
	end
	self.Active = active
	if active then
		self.ActivatedAt = os.clock()
	end
	self.Elem:_Recompute()
	self.Window:_RefreshHotkeys()
end

function Hotkey:SetMode(mode)
	self.Mode = mode
	if mode == "Always" then
		self:SetActive(true)
	else
		self:SetActive(false)
	end
	self.Window:_RefreshHotkeys()
end

function Hotkey:SetKey(key)
	self.Key = key
	self.Window:_RefreshHotkeys()
end

function Hotkey:SetValue(v)
	self.Value = CopyValue(v)
	if self.Active then
		self.Elem:_Recompute()
	end
end

function Hotkey:Destroy()
	self:SetActive(false)
	local list = self.Elem.Hotkeys
	local i = table.find(list, self)
	if i then
		table.remove(list, i)
	end
	local all = self.Window._hotkeys
	local j = table.find(all, self)
	if j then
		table.remove(all, j)
	end
	self.Window:_RefreshHotkeys()
end

function Hotkey:Describe()
	local v = self.Value
	if type(v) == "boolean" then
		return v and "On" or "Off"
	elseif type(v) == "table" then
		return #v == 0 and "None" or table.concat(v, ", ")
	elseif type(v) == "number" and self.Elem._Fmt then
		return self.Elem._Fmt(v)
	end
	return tostring(v)
end

local function MakeBindable(elem)
	elem.Hotkeys = {}
	elem.Base = CopyValue(elem.Value)

	function elem:_Recompute(silent)
		local v, best = self.Base, -math.huge
		for _, hk in ipairs(self.Hotkeys) do
			if hk.Active and hk.ActivatedAt > best then
				best = hk.ActivatedAt
				v = hk.Value
			end
		end
		self:_Apply(CopyValue(v), silent)
	end

	function elem:Set(v, silent)
		self.Base = CopyValue(v)
		local changedHotkeys = false
		for _, hk in ipairs(self.Hotkeys) do
			if hk.Mode == "Toggle" and hk.Active then
				hk.Active = false
				changedHotkeys = true
			end
		end
		self:_Recompute(silent)
		if changedHotkeys and self.Window then
			self.Window:_RefreshHotkeys()
		end
	end

	function elem:Get()
		return self.Value
	end

	function elem:Reset()
		self:Set(CopyValue(self.Default))
	end

	function elem:_PaintHint() end

	return elem
end

local function PrevValue(o)
	local f = o.Flag and UI.Flags[o.Flag]
	if f and f.Base ~= nil then
		return CopyValue(f.Base)
	end
	return nil
end

local Container = {}
Container.__index = Container

local function NewContainer(win, items, z, opts)
	opts = opts or {}
	return setmetatable({
		Window = win,
		Items = items,
		_count = 0,
		_z = z or 1,
		_noRegister = opts.NoRegister,
		_noMenu = opts.NoMenu,
		_level = opts.Level or 1,
		Tab = opts.Tab,
		Frame = opts.Frame,
	}, Container)
end

local function NewRow(self, height)
	local row = Create("Frame", {
		Size = UDim2.new(1, 0, 0, height or 40),
		BackgroundTransparency = 1,
		LayoutOrder = NextOrder(),
		ZIndex = self._z,
		Parent = self.Items,
	})
	if self._count > 0 then
		Create("Frame", {
			Position = UDim2.fromOffset(14, 0),
			Size = UDim2.new(1, -28, 0, 1),
			BackgroundColor3 = T.Divider,
			BorderSizePixel = 0,
			ZIndex = self._z,
			Parent = row,
		})
	end
	self._count += 1
	return row
end

local function RowLabel(self, row, text, rightSpace)
	return Label({
		Text = text,
		Position = UDim2.fromOffset(16, 0),
		Size = UDim2.new(1, -(rightSpace or 120), 1, 0),
		TextTruncate = Enum.TextTruncate.AtEnd,
		ZIndex = self._z,
		Parent = row,
	})
end

local function RightHolder(self, row)
	return Create("Frame", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -14, 0.5, 0),
		Size = UDim2.fromOffset(0, 24),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundTransparency = 1,
		ZIndex = self._z,
		Parent = row,
	}, { List(10, Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Center) })
end

local function Register(self, o, elem, row)
	elem.Name = o.Name
	elem.Window = self.Window
	elem._row = row
	if not self._noRegister then
		if o.Flag then
			UI.Flags[o.Flag] = elem
		end
		if self.Tab then
			table.insert(self.Window._elements, {
				Name = (o.Name or ""):lower(),
				Row = row,
				Container = self,
				Elem = elem,
			})
		end
	end
	return elem
end

local function AddDots(self, holder, elem, o, order)
	local dots = Create("ImageButton", {
		Size = UDim2.fromOffset(20, 20),
		BackgroundTransparency = 1,
		Image = "",
		LayoutOrder = order or 6,
		ZIndex = self._z + 2,
		Parent = holder,
	})
	local icon = Icon("ellipsis", dots, 18, T.SubText, {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		ZIndex = self._z + 3,
	})
	dots.MouseEnter:Connect(function()
		Tween(icon, { ImageColor3 = T.Text }, 0.22)
	end)
	dots.MouseLeave:Connect(function()
		if not elem._menuOpen then
			Tween(icon, { ImageColor3 = T.SubText }, 0.22)
		end
	end)
	dots.Activated:Connect(function()
		self.Window:_OpenElementMenu(elem, dots, o, icon)
	end)
	elem._dots = dots
	elem._dotsIcon = icon
	return dots
end

function Container:AddToggle(o)
	o = o or {}
	local win, z = self.Window, self._z
	local start = PrevValue(o)
	if start == nil then
		start = o.Default and true or false
	end
	local elem = {
		Type = "Toggle",
		Value = start,
		Default = o.Default and true or false,
		Settings = o.Settings,
		Window = win,
	}
	MakeBindable(elem)

	local row = NewRow(self, 40)
	RowLabel(self, row, o.Name or "Toggle", 160)
	local holder = RightHolder(self, row)

	local sw, Paint = Switch(holder, z)
	sw.LayoutOrder = 10


	if o.Color then
		elem.ColorPicker = self:_Swatch(holder, o.Color, o.ColorFlag, o.ColorCallback, 4, o.Name)
	end

	if not self._noMenu and o.Bindable ~= false then
		AddDots(self, holder, elem, o, 6)
	end

	function elem:_Apply(v, silent)
		local changed = v ~= self.Value
		self.Value = v
		Paint(v, true)
		if changed and not silent then
			SafeCall(o.Callback, v)
		end
	end

	function elem:_DefaultHotkeyValue()
		return true
	end

	local hit = Create("TextButton", {
		Size = UDim2.new(1, -150, 1, 0),
		BackgroundTransparency = 1,
		Text = "",
		ZIndex = z,
		Parent = row,
	})
	local swHit = Create("TextButton", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Text = "",
		ZIndex = z + 2,
		Parent = sw,
	})
	hit.Activated:Connect(function()
		elem:Set(not elem.Value)
	end)
	swHit.Activated:Connect(function()
		elem:Set(not elem.Value)
	end)
	if elem._dots then
		hit.MouseButton2Click:Connect(function()
			win:_OpenElementMenu(elem, elem._dots, o, elem._dotsIcon)
		end)
	end

	Paint(elem.Value, false)
	return Register(self, o, elem, row)
end

function Container:AddSlider(o)
	o = o or {}
	local win, z = self.Window, self._z
	local min, max = o.Min or 0, o.Max or 100
	local inc = o.Increment or 1
	local start = PrevValue(o)
	if start == nil then
		start = o.Default or min
	end
	local elem = {
		Type = "Slider",
		Value = start,
		Default = o.Default or min,
		Settings = o.Settings,
		Min = min,
		Max = max,
		Increment = inc,
		Suffix = o.Suffix,
		Window = win,
	}
	MakeBindable(elem)

	local row = NewRow(self, 40)
	RowLabel(self, row, o.Name or "Slider", self._noMenu and 190 or 230)

	local rightOffset = 14
	if not self._noMenu and o.Bindable ~= false then
		local h = RightHolder(self, row)
		AddDots(self, h, elem, o, 1)
		rightOffset = 44
	end

	local box = Create("TextBox", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -rightOffset, 0.5, 0),
		Size = UDim2.fromOffset(48, 26),
		BackgroundColor3 = T.Field,
		Text = "",
		FontFace = F.Medium,
		TextSize = 12,
		TextColor3 = T.SubText,
		ClearTextOnFocus = false,
		ZIndex = z,
		Parent = row,
	}, { Corner(7), Stroke(T.Stroke) })

	local trackW = o.TrackWidth or (self._noMenu and 96 or 120)
	local track = Create("Frame", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -rightOffset - 60, 0.5, 0),
		Size = UDim2.fromOffset(trackW, 4),
		BackgroundColor3 = T.SwitchOff,
		ZIndex = z,
		Parent = row,
	}, { Round() })
	local fill = Create("Frame", {
		Size = UDim2.fromScale(0, 1),
		BackgroundColor3 = T.Accent,
		ZIndex = z + 1,
		Parent = track,
	}, { Round() })
	OnAccent(function(c)
		fill.BackgroundColor3 = c
	end)
	local knob = Create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0, 0.5),
		Size = UDim2.fromOffset(16, 16),
		BackgroundColor3 = Color3.new(1, 1, 1),
		ZIndex = z + 2,
		Parent = track,
	}, { Round() })

	local decimals = 0
	do
		local s = tostring(inc)
		local dot = s:find("%.")
		if dot then
			decimals = #s - dot
		end
	end
	local function Fmt(v)
		return string.format("%." .. decimals .. "f", v) .. (o.Suffix or "")
	end
	local function Snap(v)
		return math.clamp(math.floor((v - min) / inc + 0.5) * inc + min, min, max)
	end
	elem._Fmt = Fmt

	function elem:_Apply(v, silent)
		v = Snap(v)
		local changed = v ~= self.Value
		self.Value = v
		local pct = (v - min) / math.max(max - min, 1e-9)
		Tween(fill, { Size = UDim2.fromScale(pct, 1) }, 0.14)
		Tween(knob, { Position = UDim2.fromScale(pct, 0.5) }, 0.14)
		box.Text = Fmt(v)
		if changed and not silent then
			SafeCall(o.Callback, v)
		end
	end

	function elem:_DefaultHotkeyValue()
		return self.Base
	end

	box.FocusLost:Connect(function()
		local n = tonumber((box.Text:gsub("[^%d%.%-]", "")))
		if n then
			elem:Set(n)
		else
			box.Text = Fmt(elem.Value)
		end
	end)

	local dragging = false
	local hit = Create("TextButton", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -rightOffset - 54, 0.5, 0),
		Size = UDim2.fromOffset(trackW + 12, 26),
		BackgroundTransparency = 1,
		Text = "",
		ZIndex = z + 3,
		Parent = row,
	})
	local function FromMouse()
		local m = Mouse()
		local pct = math.clamp((m.X - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)
		elem:Set(min + (max - min) * pct)
	end
	hit.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			Tween(knob, { Size = UDim2.fromOffset(18, 18) }, 0.1)
			FromMouse()
		end
	end)
	table.insert(win._conns, UserInputService.InputChanged:Connect(function(i)
		if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
			if not row.Parent then
				dragging = false
				return
			end
			FromMouse()
		end
	end))
	table.insert(win._conns, UserInputService.InputEnded:Connect(function(i)
		if dragging and (i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch) then
			dragging = false
			Tween(knob, { Size = UDim2.fromOffset(16, 16) }, 0.1)
		end
	end))

	elem.Value = nil
	elem:_Apply(elem.Base, true)
	return Register(self, o, elem, row)
end

local function DropBox(z, parent, width, rightOffset)
	local box = Create("TextButton", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -(rightOffset or 14), 0.5, 0),
		Size = width or UDim2.new(0.5, -4, 0, 30),
		BackgroundColor3 = T.Field,
		AutoButtonColor = false,
		Text = "",
		ZIndex = z,
		Parent = parent,
	}, { Corner(8), Stroke(T.Stroke) })
	local txt = Label({
		Text = "",
		TextSize = 13,
		Position = UDim2.fromOffset(12, 0),
		Size = UDim2.new(1, -40, 1, 0),
		TextTruncate = Enum.TextTruncate.AtEnd,
		ZIndex = z,
		Parent = box,
	})
	local chev = Icon("chevron-down", box, 14, T.SubText, {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -10, 0.5, 0),
		ZIndex = z,
	})
	box.MouseEnter:Connect(function()
		Tween(box, { BackgroundColor3 = T.FieldHi }, 0.22)
	end)
	box.MouseLeave:Connect(function()
		Tween(box, { BackgroundColor3 = T.Field }, 0.22)
	end)
	return box, txt, chev
end

function Container:AddDropdown(o)
	o = o or {}
	local win, z = self.Window, self._z
	local multi = o.Multi
	local options = o.Options or {}
	local default = multi and table.clone(o.Default or {}) or (o.Default or options[1])
	local start = PrevValue(o)
	if start == nil then
		start = CopyValue(default)
	end
	local elem = {
		Type = "Dropdown",
		Options = options,
		Multi = multi,
		Value = start,
		Default = CopyValue(default),
		Settings = o.Settings,
		Window = win,
	}
	MakeBindable(elem)

	local row = NewRow(self, 40)
	RowLabel(self, row, o.Name or "Dropdown", 230)

	local rightOffset = 14
	if not self._noMenu and o.Bindable ~= false then
		local h = RightHolder(self, row)
		AddDots(self, h, elem, o, 1)
		rightOffset = 44
	end
	local box, txt, chev = DropBox(z, row, UDim2.new(0.5, -(rightOffset - 10), 0, 30), rightOffset)

	local level = self._level + (self._noMenu and 1 or 0)
	local pop = Create("ScrollingFrame", {
		Size = UDim2.fromOffset(200, 0),
		BackgroundColor3 = T.Popup,
		ScrollBarThickness = 2,
		ScrollBarImageColor3 = T.Caps,
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		BorderSizePixel = 0,
		Visible = false,
		ZIndex = 140 + level * 10,
		Parent = win.Overlay,
	}, { Corner(10), Stroke(T.Stroke), List(2), Pad(5, 5, 5, 5) })
	FollowShadow(pop, win.Overlay, 10, 5, 0.16, pop.ZIndex - 1)

	local function IsOn(opt)
		if multi then
			return table.find(elem.Value, opt) ~= nil
		end
		return elem.Value == opt
	end

	local function Display()
		if multi then
			txt.Text = #elem.Value == 0 and "None" or table.concat(elem.Value, ", ")
		else
			txt.Text = tostring(elem.Value or "None")
		end
	end

	local Build
	function Build()
		for _, c in ipairs(pop:GetChildren()) do
			if c:IsA("TextButton") then
				c:Destroy()
			end
		end
		local zz = pop.ZIndex + 1
		for i, opt in ipairs(elem.Options) do
			local on = IsOn(opt)
			local b = Create("TextButton", {
				Size = UDim2.new(1, 0, 0, 30),
				BackgroundColor3 = T.Nav,
				BackgroundTransparency = on and 0 or 1,
				AutoButtonColor = false,
				Text = "",
				LayoutOrder = i,
				ZIndex = zz,
				Parent = pop,
			}, { Corner(7) })
			local t = Label({
				Text = tostring(opt),
				TextSize = 13,
				TextColor3 = on and T.Text or T.SubText,
				Position = UDim2.fromOffset(10, 0),
				Size = UDim2.new(1, -36, 1, 0),
				ZIndex = zz + 1,
				Parent = b,
			})
			if on then
				Icon("check", b, 14, T.Accent, {
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, -8, 0.5, 0),
					ZIndex = zz + 1,
				})
			end
			b.MouseEnter:Connect(function()
				if not IsOn(opt) then
					Tween(b, { BackgroundTransparency = 0.5 }, 0.1)
					Tween(t, { TextColor3 = T.Text }, 0.1)
				end
			end)
			b.MouseLeave:Connect(function()
				if not IsOn(opt) then
					Tween(b, { BackgroundTransparency = 1 }, 0.1)
					Tween(t, { TextColor3 = T.SubText }, 0.1)
				end
			end)
			b.Activated:Connect(function()
				if multi then
					local v = table.clone(elem.Value)
					local idx = table.find(v, opt)
					if idx then
						table.remove(v, idx)
					else
						table.insert(v, opt)
					end
					elem:Set(v)
				else
					elem:Set(opt)
					CloseFrom(win, level)
				end
			end)
		end
		pop.Size = UDim2.fromOffset(box.AbsoluteSize.X, math.min(#elem.Options * 32 + 10, 260))
	end

	function elem:_Apply(v, silent)
		local changed = not ValueEquals(v, self.Value)
		self.Value = v
		Display()
		if pop.Visible then
			Build()
		end
		if changed and not silent then
			SafeCall(o.Callback, CopyValue(v))
		end
	end

	function elem:_DefaultHotkeyValue()
		return CopyValue(self.Base)
	end

	function elem:Refresh(newOptions, keep)
		self.Options = newOptions or {}
		if not keep then
			self:Set(multi and {} or self.Options[1])
		else
			Display()
		end
		if pop.Visible then
			Build()
		end
	end

	box.Activated:Connect(function()
		if IsOpen(win, pop) then
			CloseFrom(win, level)
		elseif not JustClosed(win, pop) then
			Build()
			PlaceNear(win, pop, box, box.AbsoluteSize.X, "below-right")
			Tween(chev, { Rotation = 180 }, 0.15)
			OpenLayer(win, level, pop, function()
				Tween(chev, { Rotation = 0 }, 0.15)
			end)
		end
	end)

	Display()
	return Register(self, o, elem, row)
end

function Container:_Swatch(parent, default, flag, callback, layoutOrder, name)
	local win = self.Window
	local level = self._level + (self._noMenu and 1 or 0)
	local cp = { Type = "ColorPicker", Value = default or Color3.new(1, 1, 1), Name = name }
	local h, s, v = cp.Value:ToHSV()

	local sw = Create("TextButton", {
		Size = UDim2.fromOffset(22, 14),
		BackgroundColor3 = cp.Value,
		AutoButtonColor = false,
		Text = "",
		LayoutOrder = layoutOrder or 1,
		ZIndex = self._z,
		Parent = parent,
	}, { Corner(4), Stroke(Color3.new(0, 0, 0), 1, 0.4) })

	local zb = 160 + level * 10
	local pop = Create("Frame", {
		Size = UDim2.fromOffset(222, 248),
		BackgroundColor3 = T.Popup,
		Visible = false,
		ZIndex = zb,
		Parent = win.Overlay,
	}, { Corner(12), Stroke(T.Stroke) })
	FollowShadow(pop, win.Overlay, 12, 6, 0.16, zb - 1)

	local svBox = Create("ImageButton", {
		Position = UDim2.fromOffset(12, 12),
		Size = UDim2.fromOffset(164, 164),
		BackgroundColor3 = Color3.fromHSV(h, 1, 1),
		AutoButtonColor = false,
		Image = "",
		ZIndex = zb + 1,
		Parent = pop,
	}, { Corner(8) })
	Create("Frame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Color3.new(1, 1, 1),
		Active = false,
		ZIndex = zb + 2,
		Parent = svBox,
	}, { Corner(8), Create("UIGradient", { Transparency = NumberSequence.new(0, 1) }) })
	Create("Frame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Color3.new(0, 0, 0),
		Active = false,
		ZIndex = zb + 3,
		Parent = svBox,
	}, { Corner(8), Create("UIGradient", { Rotation = 90, Transparency = NumberSequence.new(1, 0) }) })
	local svKnob = Create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Size = UDim2.fromOffset(12, 12),
		BackgroundTransparency = 1,
		ZIndex = zb + 4,
		Parent = svBox,
	}, { Round(), Stroke(Color3.new(1, 1, 1), 2) })

	local hue = Create("ImageButton", {
		Position = UDim2.fromOffset(186, 12),
		Size = UDim2.fromOffset(24, 164),
		BackgroundColor3 = Color3.new(1, 1, 1),
		AutoButtonColor = false,
		Image = "",
		ZIndex = zb + 1,
		Parent = pop,
	}, {
		Corner(8),
		Create("UIGradient", {
			Rotation = 90,
			Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromHSV(0, 1, 1)),
				ColorSequenceKeypoint.new(1 / 6, Color3.fromHSV(1 / 6, 1, 1)),
				ColorSequenceKeypoint.new(2 / 6, Color3.fromHSV(2 / 6, 1, 1)),
				ColorSequenceKeypoint.new(3 / 6, Color3.fromHSV(3 / 6, 1, 1)),
				ColorSequenceKeypoint.new(4 / 6, Color3.fromHSV(4 / 6, 1, 1)),
				ColorSequenceKeypoint.new(5 / 6, Color3.fromHSV(5 / 6, 1, 1)),
				ColorSequenceKeypoint.new(1, Color3.fromHSV(1, 1, 1)),
			}),
		}),
	})
	local hueKnob = Create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0),
		Size = UDim2.new(1, 4, 0, 4),
		BackgroundColor3 = Color3.new(1, 1, 1),
		ZIndex = zb + 2,
		Parent = hue,
	}, { Corner(2) })

	local presets = Create("Frame", {
		Position = UDim2.fromOffset(12, 184),
		Size = UDim2.new(1, -24, 0, 18),
		BackgroundTransparency = 1,
		ZIndex = zb + 1,
		Parent = pop,
	}, { List(6, Enum.FillDirection.Horizontal) })

	local hex = Create("TextBox", {
		Position = UDim2.fromOffset(12, 212),
		Size = UDim2.new(1, -24, 0, 26),
		BackgroundColor3 = T.Field,
		Text = "",
		FontFace = F.Medium,
		TextSize = 12,
		TextColor3 = T.Text,
		ClearTextOnFocus = false,
		ZIndex = zb + 1,
		Parent = pop,
	}, { Corner(7), Stroke(T.Stroke) })

	local function Apply(silent)
		cp.Value = Color3.fromHSV(h, s, v)
		sw.BackgroundColor3 = cp.Value
		svBox.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
		svKnob.Position = UDim2.fromScale(s, 1 - v)
		hueKnob.Position = UDim2.fromScale(0.5, h)
		hex.Text = "#" .. cp.Value:ToHex():upper()
		if not silent then
			SafeCall(callback, cp.Value)
		end
	end

	function cp:Set(c, silent)
		h, s, v = c:ToHSV()
		Apply(silent)
	end

	for _, pr in ipairs(ACCENT_PRESETS) do
		local b = Create("TextButton", {
			Size = UDim2.fromOffset(18, 18),
			BackgroundColor3 = pr[2],
			AutoButtonColor = false,
			Text = "",
			ZIndex = zb + 2,
			Parent = presets,
		}, { Round() })
		b.Activated:Connect(function()
			cp:Set(pr[2])
		end)
	end

	local mode
	local function Update()
		local m = Mouse()
		if mode == "sv" then
			s = math.clamp((m.X - svBox.AbsolutePosition.X) / svBox.AbsoluteSize.X, 0, 1)
			v = 1 - math.clamp((m.Y - svBox.AbsolutePosition.Y) / svBox.AbsoluteSize.Y, 0, 1)
		elseif mode == "hue" then
			h = math.clamp((m.Y - hue.AbsolutePosition.Y) / hue.AbsoluteSize.Y, 0, 0.999)
		end
		Apply()
	end
	svBox.MouseButton1Down:Connect(function()
		mode = "sv"
		Update()
	end)
	hue.MouseButton1Down:Connect(function()
		mode = "hue"
		Update()
	end)
	table.insert(win._conns, UserInputService.InputChanged:Connect(function(i)
		if mode and i.UserInputType == Enum.UserInputType.MouseMovement then
			Update()
		end
	end))
	table.insert(win._conns, UserInputService.InputEnded:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 then
			mode = nil
		end
	end))
	hex.FocusLost:Connect(function()
		local str = (hex.Text:gsub("#", ""))
		local ok, c = pcall(Color3.fromHex, str)
		if ok and c then
			cp:Set(c)
		else
			Apply(true)
		end
	end)

	sw.Activated:Connect(function()
		if IsOpen(win, pop) then
			CloseFrom(win, level)
		elseif not JustClosed(win, pop) then
			PlaceNear(win, pop, sw, 222, "below-right")
			OpenLayer(win, level, pop)
		end
	end)

	Apply(true)
	if flag and not self._noRegister then
		UI.Flags[flag] = cp
	end
	return cp
end

function Container:AddColorPicker(o)
	o = o or {}
	local row = NewRow(self, 40)
	RowLabel(self, row, o.Name or "Color", 80)
	local holder = Create("Frame", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -14, 0.5, 0),
		Size = UDim2.fromOffset(22, 14),
		BackgroundTransparency = 1,
		ZIndex = self._z,
		Parent = row,
	})
	local cp = self:_Swatch(holder, o.Default, nil, o.Callback, 1, o.Name)
	return Register(self, o, cp, row)
end

function Container:AddButton(o)
	o = o or {}
	local z = self._z
	local row = NewRow(self, 48)
	local b = Create("TextButton", {
		Position = UDim2.fromOffset(14, 8),
		Size = UDim2.new(1, -28, 1, -15),
		BackgroundColor3 = o.Danger and Color3.fromRGB(52, 30, 32) or T.Field,
		AutoButtonColor = false,
		Text = o.Name or "Button",
		FontFace = F.Medium,
		TextSize = 13,
		TextColor3 = o.Danger and T.Danger or T.Text,
		ZIndex = z,
		Parent = row,
	}, { Corner(8), Stroke(T.Stroke) })
	local base = b.BackgroundColor3
	b.MouseEnter:Connect(function()
		Tween(b, { BackgroundColor3 = o.Danger and Color3.fromRGB(64, 34, 36) or T.FieldHi }, 0.22)
	end)
	b.MouseLeave:Connect(function()
		Tween(b, { BackgroundColor3 = base }, 0.22)
	end)
	b.Activated:Connect(function()
		b.BackgroundColor3 = o.Danger and T.Danger or T.Accent
		Tween(b, { BackgroundColor3 = base }, 0.35)
		SafeCall(o.Callback)
	end)
	return Register(self, o, { Type = "Button" }, row)
end

function Container:AddKeybind(o)
	o = o or {}
	local win, z = self.Window, self._z
	local kb = { Type = "Keybind", Value = o.Default, Listening = false }
	local row = NewRow(self, 40)
	RowLabel(self, row, o.Name or "Keybind", 120)
	local chip = Create("TextButton", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -14, 0.5, 0),
		Size = UDim2.fromOffset(0, 28),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundColor3 = T.Field,
		AutoButtonColor = false,
		Text = "",
		FontFace = F.Medium,
		TextSize = 12,
		TextColor3 = T.SubText,
		ZIndex = z,
		Parent = row,
	}, { Corner(7), Stroke(T.Stroke), Pad(0, 12, 0, 12) })
	local function Paint()
		chip.Text = kb.Listening and "Press a key..." or KeyName(kb.Value)
		chip.TextColor3 = kb.Listening and T.Accent or T.SubText
	end
	function kb:Set(k)
		self.Value = k
		Paint()
		SafeCall(o.Changed, k)
	end
	chip.Activated:Connect(function()
		kb.Listening = true
		win._listeningKeybind = kb
		Paint()
	end)
	table.insert(win._conns, UserInputService.InputBegan:Connect(function(i, gp)
		if kb.Listening then
			if i.UserInputType == Enum.UserInputType.Keyboard then
				kb.Listening = false
				task.defer(function()
					win._listeningKeybind = nil
				end)
				if i.KeyCode == Enum.KeyCode.Escape or i.KeyCode == Enum.KeyCode.Backspace then
					kb:Set(nil)
				else
					kb:Set(i.KeyCode)
				end
			end
			return
		end
		if not gp and kb.Value and i.KeyCode == kb.Value then
			SafeCall(o.Callback)
		end
	end))
	Paint()
	return Register(self, o, kb, row)
end

function Container:AddTextbox(o)
	o = o or {}
	local z = self._z
	local tb = { Type = "Textbox", Value = o.Default or "" }
	local row = NewRow(self, 40)
	RowLabel(self, row, o.Name or "Text", 230)
	local box = Create("TextBox", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -14, 0.5, 0),
		Size = UDim2.new(0.5, -4, 0, 30),
		BackgroundColor3 = T.Field,
		Text = tb.Value,
		PlaceholderText = o.Placeholder or "",
		PlaceholderColor3 = T.Caps,
		FontFace = F.Medium,
		TextSize = 13,
		TextColor3 = T.Text,
		TextXAlignment = Enum.TextXAlignment.Left,
		ClearTextOnFocus = false,
		ZIndex = z,
		Parent = row,
	}, { Corner(8), Stroke(T.Stroke), Pad(0, 12, 0, 12) })
	function tb:Set(t)
		self.Value = t
		box.Text = t
	end
	box.FocusLost:Connect(function(enter)
		tb.Value = box.Text
		SafeCall(o.Callback, box.Text, enter)
	end)
	return Register(self, o, tb, row)
end

function Container:AddLabel(text)
	local row = NewRow(self, 36)
	local l = Label({
		Text = text or "",
		TextSize = 12,
		TextColor3 = T.SubText,
		Position = UDim2.fromOffset(16, 0),
		Size = UDim2.new(1, -32, 1, 0),
		TextWrapped = true,
		ZIndex = self._z,
		Parent = row,
	})
	return {
		Type = "Label",
		Set = function(_, t)
			l.Text = t
		end,
	}
end

function Container:AddParagraph(o)
	o = o or {}
	local row = NewRow(self, 0)
	row.AutomaticSize = Enum.AutomaticSize.Y
	local inner = Create("Frame", {
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		ZIndex = self._z,
		Parent = row,
	}, { List(4), Pad(10, 16, 10, 16) })
	Label({
		Text = o.Title or "",
		FontFace = F.Bold,
		TextSize = 13,
		Size = UDim2.new(1, 0, 0, 16),
		ZIndex = self._z,
		Parent = inner,
	})
	Label({
		Text = o.Text or "",
		TextSize = 12,
		TextColor3 = T.SubText,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		TextWrapped = true,
		ZIndex = self._z,
		Parent = inner,
	})
	return { Type = "Paragraph" }
end

local Window = {}
Window.__index = Window

local SIDEBAR = 186
local BASE_W, BASE_H = 840, 600

function UI:CreateWindow(opts)
	opts = opts or {}
	if opts.Accent then
		T.Accent = opts.Accent
	end

	local win = setmetatable({
		_conns = {},
		_elements = {},
		_hotkeys = {},
		_tabs = {},
		_layers = {},
		_closedAt = {},
		_hudScales = {},
		Brand = opts.Brand or "Neverlose",
		Logo = opts.Logo or "CH",
		Game = opts.Game or "",
		SubText = opts.SubText or "Lifetime",
		Config = "default",
		Visible = true,
		ToggleKey = opts.ToggleKey or Enum.KeyCode.Insert,
	}, Window)

	local old = LocalPlayer:WaitForChild("PlayerGui"):FindFirstChild("NeverloseMenu")
	if old then
		old:Destroy()
	end
	local gui = Create("ScreenGui", {
		Name = "NeverloseMenu",
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		DisplayOrder = 1000,
		AutoLocalize = false,
		Parent = LocalPlayer:WaitForChild("PlayerGui"),
	})
	win.Gui = gui

	local main = Create("CanvasGroup", {
		Name = "Main",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 30),
		Size = UDim2.fromOffset(BASE_W, BASE_H),
		BackgroundColor3 = T.Window,
		GroupTransparency = 0,
		ZIndex = 2,
		Parent = gui,
	}, { Corner(16) })
	Create("Frame", {
		Position = UDim2.fromOffset(1, 1),
		Size = UDim2.new(1, -2, 1, -2),
		BackgroundTransparency = 1,
		ZIndex = 50,
		Parent = main,
	}, { Corner(15), Stroke(Color3.fromRGB(36, 37, 42)) })
	win.Main = main
	win.Scale = Create("UIScale", { Parent = main })
	FollowShadow(main, gui, 16, 3, 0.5, 1, 2)
	win.Overlay = Create("Frame", {
		Name = "Overlay",
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		ZIndex = 90,
		Parent = gui,
	})
	win._modal = Create("TextButton", {
		Size = UDim2.fromOffset(0, 0),
		BackgroundTransparency = 1,
		Text = "",
		Modal = true,
		Parent = main,
	})

	local side = Create("Frame", {
		Size = UDim2.new(0, SIDEBAR, 1, 0),
		BackgroundTransparency = 1,
		ZIndex = 2,
		Parent = main,
	})
	win._side = side

	local head = Create("Frame", {
		Size = UDim2.new(1, 0, 0, 78),
		BackgroundTransparency = 1,
		ZIndex = 2,
		Parent = side,
	})
	win._head = head
	local logo = Create("Frame", {
		Position = UDim2.fromOffset(16, 18),
		Size = UDim2.fromOffset(42, 42),
		BackgroundColor3 = Color3.fromRGB(12, 13, 15),
		ZIndex = 3,
		Parent = head,
	}, { Corner(10), Stroke(Color3.fromRGB(36, 37, 42)) })
	win._logoLbl = Label({
		Text = win.Logo,
		FontFace = F.Logo,
		TextSize = 20,
		TextXAlignment = Enum.TextXAlignment.Center,
		Size = UDim2.fromScale(1, 1),
		ZIndex = 4,
		Parent = logo,
	})
	Create("UIStroke", { Color = Color3.new(0, 0, 0), Thickness = 1.2, Transparency = 0.35, Parent = win._logoLbl })
	win._brandLbl = Label({
		Text = win.Brand,
		FontFace = F.Bold,
		TextSize = 15,
		Position = UDim2.fromOffset(68, 20),
		Size = UDim2.new(1, -76, 0, 18),
		TextTruncate = Enum.TextTruncate.AtEnd,
		ZIndex = 3,
		Parent = head,
	})
	win._gameLbl = Label({
		Text = win.Game,
		TextSize = 12,
		TextColor3 = T.Caps,
		Position = UDim2.fromOffset(68, 40),
		Size = UDim2.new(1, -76, 0, 16),
		TextTruncate = Enum.TextTruncate.AtEnd,
		ZIndex = 3,
		Parent = head,
	})
	if win.Game == "" then
		win._gameLbl.Visible = false
		win._brandLbl.Position = UDim2.fromOffset(68, 30)
	end

	win._nav = Create("ScrollingFrame", {
		Position = UDim2.fromOffset(0, 78),
		Size = UDim2.new(1, 0, 1, -78 - 76),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 0,
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ZIndex = 2,
		Parent = side,
	})
	win._navContent = Create("Frame", {
		Position = UDim2.fromOffset(12, 0),
		Size = UDim2.new(1, -24, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		ZIndex = 3,
		Parent = win._nav,
	}, { List(4) })
	win._navHighlight = Create("Frame", {
		Size = UDim2.new(1, -24, 0, 40),
		BackgroundColor3 = T.Nav,
		Visible = false,
		ZIndex = 2,
		Parent = win._nav,
	}, { Corner(10) })

	local foot = Create("Frame", {
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, 0, 1, 0),
		Size = UDim2.new(1, 0, 0, 76),
		BackgroundTransparency = 1,
		ZIndex = 2,
		Parent = side,
	})
	Create("Frame", {
		Position = UDim2.fromOffset(14, 0),
		Size = UDim2.new(1, -28, 0, 1),
		BackgroundColor3 = T.Divider,
		BorderSizePixel = 0,
		ZIndex = 2,
		Parent = foot,
	})
	local card = Create("TextButton", {
		Position = UDim2.fromOffset(8, 10),
		Size = UDim2.new(1, -16, 0, 56),
		BackgroundColor3 = T.Nav,
		BackgroundTransparency = 1,
		AutoButtonColor = false,
		Text = "",
		ZIndex = 3,
		Parent = foot,
	}, { Corner(10) })
	win._profileCard = card
	local av = Create("ImageLabel", {
		Position = UDim2.fromOffset(8, 9),
		Size = UDim2.fromOffset(38, 38),
		BackgroundColor3 = T.Field,
		ZIndex = 4,
		Parent = card,
	}, { Round() })
	win._avatar = av
	task.spawn(function()
		local ok, img = pcall(function()
			return Players:GetUserThumbnailAsync(LocalPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
		end)
		if ok then
			av.Image = img
			win._avatarImage = img
			if win._profileAvatar then
				win._profileAvatar.Image = img
			end
		end
	end)
	Label({
		Text = LocalPlayer.Name,
		FontFace = F.Medium,
		TextSize = 13,
		Position = UDim2.fromOffset(54, 11),
		Size = UDim2.new(1, -86, 0, 16),
		TextTruncate = Enum.TextTruncate.AtEnd,
		ZIndex = 4,
		Parent = card,
	})
	win._subLbl = Label({
		Text = win.SubText,
		TextSize = 12,
		TextColor3 = T.Caps,
		Position = UDim2.fromOffset(54, 29),
		Size = UDim2.new(1, -86, 0, 15),
		ZIndex = 4,
		Parent = card,
	})
	local cardChev = Icon("chevron-right", card, 14, T.Caps, {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -10, 0.5, 0),
		ZIndex = 4,
	})
	card.MouseEnter:Connect(function()
		Tween(card, { BackgroundTransparency = 0.4 }, 0.22)
		Tween(cardChev, { ImageColor3 = T.Text }, 0.22)
	end)
	card.MouseLeave:Connect(function()
		Tween(card, { BackgroundTransparency = 1 }, 0.22)
		Tween(cardChev, { ImageColor3 = T.Caps }, 0.22)
	end)
	card.Activated:Connect(function()
		win:_ToggleProfileMenu()
	end)

	local panel = Create("Frame", {
		Position = UDim2.fromOffset(SIDEBAR, 8),
		Size = UDim2.new(1, -SIDEBAR - 8, 1, -16),
		BackgroundColor3 = T.Panel,
		ZIndex = 2,
		Parent = main,
	}, { Corner(12), Stroke(Color3.fromRGB(33, 34, 39)) })
	win._panel = panel

	local top = Create("Frame", {
		Size = UDim2.new(1, 0, 0, 62),
		BackgroundTransparency = 1,
		ZIndex = 2,
		Parent = panel,
	})
	win._top = top
	Create("Frame", {
		Position = UDim2.new(0, 14, 1, -1),
		Size = UDim2.new(1, -28, 0, 1),
		BackgroundColor3 = T.Divider,
		BorderSizePixel = 0,
		ZIndex = 2,
		Parent = top,
	})

	local cfgBox = Create("Frame", {
		Position = UDim2.fromOffset(14, 14),
		Size = UDim2.fromOffset(200, 34),
		BackgroundColor3 = T.Group,
		ZIndex = 3,
		Parent = top,
	}, { Corner(9), Stroke(T.Stroke) })
	win._cfgBox = cfgBox
	local saveBtn = Create("ImageButton", {
		Size = UDim2.fromOffset(38, 34),
		BackgroundTransparency = 1,
		Image = "",
		ZIndex = 4,
		Parent = cfgBox,
	})
	local saveIcon = Icon("save", saveBtn, 15, T.SubText, {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		ZIndex = 5,
	})
	Create("Frame", {
		Position = UDim2.fromOffset(38, 8),
		Size = UDim2.fromOffset(1, 18),
		BackgroundColor3 = T.Stroke,
		BorderSizePixel = 0,
		ZIndex = 4,
		Parent = cfgBox,
	})
	local cfgBtn = Create("TextButton", {
		Position = UDim2.fromOffset(39, 0),
		Size = UDim2.new(1, -39, 1, 0),
		BackgroundTransparency = 1,
		Text = "",
		ZIndex = 4,
		Parent = cfgBox,
	})
	win._cfgLbl = Label({
		Text = win.Config,
		TextSize = 13,
		Position = UDim2.fromOffset(12, 0),
		Size = UDim2.new(1, -40, 1, 0),
		TextTruncate = Enum.TextTruncate.AtEnd,
		ZIndex = 5,
		Parent = cfgBtn,
	})
	local cfgChev = Icon("chevron-down", cfgBtn, 14, T.SubText, {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -12, 0.5, 0),
		ZIndex = 5,
	})
	saveBtn.MouseEnter:Connect(function()
		Tween(saveIcon, { ImageColor3 = T.Text }, 0.22)
	end)
	saveBtn.MouseLeave:Connect(function()
		Tween(saveIcon, { ImageColor3 = T.SubText }, 0.22)
	end)
	saveBtn.Activated:Connect(function()
		win:SaveConfig(win.Config)
		win:Notify({ Title = "Config", Text = "Saved \"" .. win.Config .. "\"", Icon = "save" })
	end)

	local cfgPop, cfgItems = PopupFrame(win, 220, "Configs")
	local function FillConfigs()
		for _, c in ipairs(cfgItems:GetChildren()) do
			if c:IsA("TextButton") or c:IsA("Frame") then
				c:Destroy()
			end
		end
		local names = win:ConfigNames()
		if not table.find(names, win.Config) then
			table.insert(names, 1, win.Config)
		end
		for _, n in ipairs(names) do
			local on = n == win.Config
			MenuRow(cfgItems, {
				Text = n,
				Icon = on and "folder-open" or "folder",
				IconColor = on and T.Accent or T.SubText,
				Color = on and T.Text or T.SubText,
				Selected = on,
				Callback = function()
					win:_SetConfig(n)
					win:LoadConfig(n)
					CloseFrom(win, 1)
					win:Notify({ Title = "Config", Text = "Loaded \"" .. n .. "\"", Icon = "folder-open" })
				end,
			})
		end
		MenuDivider(cfgItems)
		MenuRow(cfgItems, {
			Text = "New config",
			Icon = "plus",
			IconColor = T.Accent,
			Callback = function()
				local n = "config " .. (#win:ConfigNames() + 1)
				win:_SetConfig(n)
				win:SaveConfig(n)
				CloseFrom(win, 1)
				win:Notify({ Title = "Config", Text = "Created \"" .. n .. "\"", Icon = "plus" })
			end,
		})
		MenuRow(cfgItems, {
			Text = "Export / Import",
			Icon = "upload",
			Callback = function()
				CloseFrom(win, 1)
				win:_ShowExport(win:SaveConfig(win.Config))
			end,
		})
		MenuRow(cfgItems, {
			Text = "Delete",
			Icon = "trash",
			IconColor = T.Danger,
			Color = T.Danger,
			Callback = function()
				UI.Configs[win.Config] = nil
				CloseFrom(win, 1)
				win:Notify({ Title = "Config", Text = "Deleted \"" .. win.Config .. "\"", Icon = "trash" })
			end,
		})
	end
	cfgBtn.Activated:Connect(function()
		if IsOpen(win, cfgPop) then
			CloseFrom(win, 1)
		elseif not JustClosed(win, cfgPop) then
			FillConfigs()
			PlaceNear(win, cfgPop, cfgBox, 220, "below-left")
			Tween(cfgChev, { Rotation = 180 }, 0.15)
			OpenLayer(win, 1, cfgPop, function()
				Tween(cfgChev, { Rotation = 0 }, 0.15)
			end)
		end
	end)

	local contexts = opts.Contexts or { "Local" }
	win.Context = contexts[1]
	local ctxBox = Create("TextButton", {
		Position = UDim2.fromOffset(226, 14),
		Size = UDim2.fromOffset(124, 34),
		BackgroundColor3 = T.Group,
		AutoButtonColor = false,
		Text = "",
		ZIndex = 3,
		Parent = top,
	}, { Corner(9), Stroke(T.Stroke) })
	win._ctxBox = ctxBox
	local ctxLbl = Label({
		Text = win.Context,
		TextSize = 13,
		Position = UDim2.fromOffset(14, 0),
		Size = UDim2.new(1, -40, 1, 0),
		ZIndex = 4,
		Parent = ctxBox,
	})
	local ctxChev = Icon("chevron-down", ctxBox, 14, T.SubText, {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -12, 0.5, 0),
		ZIndex = 4,
	})
	local ctxPop, ctxItems = PopupFrame(win, 170)
	for _, c in ipairs(contexts) do
		MenuRow(ctxItems, {
			Text = c,
			Callback = function()
				win.Context = c
				ctxLbl.Text = c
				CloseFrom(win, 1)
				SafeCall(opts.ContextChanged, c)
			end,
		})
	end
	ctxBox.Activated:Connect(function()
		if IsOpen(win, ctxPop) then
			CloseFrom(win, 1)
		elseif not JustClosed(win, ctxPop) then
			PlaceNear(win, ctxPop, ctxBox, 170, "below-left")
			Tween(ctxChev, { Rotation = 180 }, 0.15)
			OpenLayer(win, 1, ctxPop, function()
				Tween(ctxChev, { Rotation = 0 }, 0.15)
			end)
		end
	end)

	local searchWrap = Create("Frame", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -14, 0.5, 0),
		Size = UDim2.fromOffset(34, 34),
		BackgroundColor3 = T.Group,
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		ZIndex = 3,
		Parent = top,
	}, { Corner(9) })
	win._searchWrap = searchWrap
	local searchStroke = Stroke(T.Stroke, 1, 1)
	searchStroke.Parent = searchWrap
	local searchBox = Create("TextBox", {
		Position = UDim2.fromOffset(12, 0),
		Size = UDim2.new(1, -46, 1, 0),
		BackgroundTransparency = 1,
		Text = "",
		PlaceholderText = "Search",
		PlaceholderColor3 = T.Caps,
		FontFace = F.Medium,
		TextSize = 13,
		TextColor3 = T.Text,
		TextXAlignment = Enum.TextXAlignment.Left,
		ClearTextOnFocus = false,
		Visible = false,
		ZIndex = 4,
		Parent = searchWrap,
	})
	local searchBtn = Create("ImageButton", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.fromScale(1, 0),
		Size = UDim2.fromOffset(34, 34),
		BackgroundTransparency = 1,
		Image = "",
		ZIndex = 4,
		Parent = searchWrap,
	})
	local searchIcon = Icon("search", searchBtn, 17, T.SubText, {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		ZIndex = 5,
	})
	local searchOpen = false
	searchBtn.Activated:Connect(function()
		searchOpen = not searchOpen
		Tween(searchWrap, {
			Size = UDim2.fromOffset(searchOpen and 220 or 34, 34),
			BackgroundTransparency = searchOpen and 0 or 1,
		}, 0.25)
		Tween(searchStroke, { Transparency = searchOpen and 0 or 1 }, 0.25)
		Tween(searchIcon, { ImageColor3 = searchOpen and T.Text or T.SubText }, 0.2)
		searchBox.Visible = searchOpen
		if searchOpen then
			searchBox:CaptureFocus()
		else
			searchBox.Text = ""
		end
	end)
	searchBox:GetPropertyChangedSignal("Text"):Connect(function()
		win:_Filter(searchBox.Text)
	end)

	win._pages = Create("Frame", {
		Position = UDim2.fromOffset(0, 62),
		Size = UDim2.new(1, 0, 1, -62),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		ZIndex = 2,
		Parent = panel,
	})

	win:_SetupDrag()

	table.insert(win._conns, UserInputService.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.MouseButton2 then
			local m = Mouse()
			task.defer(function()
				local anyOpen = false
				for l = 1, MAX_LEVEL do
					if win._layers[l] then
						anyOpen = true
						break
					end
				end
				if anyOpen and not InsideLayers(win, m) then
					CloseFrom(win, 1)
				end
			end)
		end
	end))

	table.insert(win._conns, UserInputService.InputBegan:Connect(function(i)
		if win._listeningMenuKey then
			if i.UserInputType == Enum.UserInputType.Keyboard then
				local done = win._listeningMenuKey
				if i.KeyCode ~= Enum.KeyCode.Escape and i.KeyCode ~= Enum.KeyCode.Unknown then
					win.ToggleKey = i.KeyCode
				end
				task.defer(function()
					win._listeningMenuKey = nil
				end)
				SafeCall(done)
			end
			return
		end
		if i.KeyCode == win.ToggleKey and not UserInputService:GetFocusedTextBox() and not win._listeningKeybind and not win._listeningHotkey then
			win:SetVisible(not win.Visible)
		end
	end))

	win:_SetupHotkeyInput()

	local hudOk, hudErr = pcall(win._BuildHud, win)
	if not hudOk then
		warn("[Neverlose] " .. tostring(hudErr))
	end

	local cam = workspace.CurrentCamera
	if cam then
		table.insert(win._conns, cam:GetPropertyChangedSignal("ViewportSize"):Connect(function()
			win:_ApplyScale()
		end))
	end
	win:_ApplyScale()
	return win
end

function Window:_SetupDrag()
	local main = self.Main
	local dragging, startMouse, startPos = false, nil, nil

	local function OverControl(m)
		local blockers = { self._cfgBox, self._ctxBox, self._searchWrap, self._profileCard }
		for _, b in ipairs(blockers) do
			if b and Inside(b, m) then
				return true
			end
		end
		for _, t in ipairs(self._tabs) do
			if Inside(t._btn, m) then
				return true
			end
		end
		local tab = self.ActiveTab
		if tab then
			for _, g in ipairs(tab._groups) do
				if g.Frame.Visible and Inside(g.Box, m) then
					return true
				end
			end
		end
		return false
	end

	table.insert(self._conns, UserInputService.InputBegan:Connect(function(i)
		if i.UserInputType ~= Enum.UserInputType.MouseButton1 and i.UserInputType ~= Enum.UserInputType.Touch then
			return
		end
		if not self.Visible or not main.Visible then
			return
		end
		local m = Mouse()
		if not Inside(main, m) or InsideLayers(self, m) then
			return
		end
		if OverControl(m) then
			return
		end
		dragging = true
		startMouse = m
		startPos = main.Position
	end))
	table.insert(self._conns, UserInputService.InputChanged:Connect(function(i)
		if not dragging then
			return
		end
		if i.UserInputType ~= Enum.UserInputType.MouseMovement and i.UserInputType ~= Enum.UserInputType.Touch then
			return
		end
		local d = Mouse() - startMouse
		main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
	end))
	table.insert(self._conns, UserInputService.InputEnded:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			dragging = false
		end
	end))
end

local function ParseScale(s)
	if s == "Auto" or not s then
		return nil
	end
	local n = tonumber((tostring(s):gsub("%%", "")))
	return n and n / 100 or nil
end

function Window:_ApplyScale()
	local cam = workspace.CurrentCamera
	local vs = (cam and cam.ViewportSize) or Vector2.new(1280, 720)
	local auto = math.min(1, (vs.Y - 140) / BASE_H, (vs.X - 40) / BASE_W)
	self._fit = ParseScale(UI.Settings.MenuScale) or auto
	if self.Visible then
		self.Scale.Scale = self._fit
	end
	local hudScale = ParseScale(UI.Settings.WindowsScale) or math.min(1, vs.Y / 720)
	for _, s in ipairs(self._hudScales) do
		s.Scale = hudScale
	end
end

function Window:SetVisible(v)
	self.Visible = v
	CloseFrom(self, 1)
	self._modal.Modal = v
	local ease = Enum.EasingStyle.Quint
	if v then
		if not self.Main.Visible then
			self.Scale.Scale = self._fit * 0.95
			self.Main.GroupTransparency = 1
		end
		self.Main.Visible = true
		Tween(self.Scale, { Scale = self._fit }, 0.45, ease)
		Tween(self.Main, { GroupTransparency = 0 }, 0.35, ease)
	else
		Tween(self.Main, { GroupTransparency = 1 }, 0.28, ease)
		Tween(self.Scale, { Scale = self._fit * 0.95 }, 0.32, ease).Completed:Connect(function()
			if not self.Visible then
				self.Main.Visible = false
			end
		end)
	end
	self:_RefreshHotkeys()
	self:_RefreshSpectators()
	self:_RefreshWidgets()
end

function Window:_MoveNavHighlight(btn)
	task.defer(function()
		local hl, content = self._navHighlight, self._navContent
		local scale = self.Main.AbsoluteSize.X / BASE_W
		if scale <= 0 then
			return
		end
		local y = (btn.AbsolutePosition.Y - content.AbsolutePosition.Y) / scale
		local target = UDim2.fromOffset(12, y)
		if not hl.Visible then
			hl.Position = target
			hl.Visible = true
		else
			Tween(hl, { Position = target }, 0.32)
		end
	end)
end

function Window:SetBrand(name, logo, gameName)
	if name then
		self.Brand = name
		self._brandLbl.Text = name
	end
	if logo then
		self.Logo = logo
		self._logoLbl.Text = logo
		self._wmLogo.Text = logo
	end
	if gameName then
		self.Game = gameName
		self._gameLbl.Text = gameName
	end
end

local Section = {}
Section.__index = Section

function Window:AddCategory(name)
	local cap = Label({
		Text = name:upper(),
		FontFace = F.Medium,
		TextSize = 11,
		TextColor3 = T.Caps,
		Size = UDim2.new(1, 0, 0, #self._tabs == 0 and 24 or 38),
		TextYAlignment = Enum.TextYAlignment.Bottom,
		LayoutOrder = NextOrder(),
		ZIndex = 3,
		Parent = self._navContent,
	})
	Create("UIPadding", { PaddingLeft = UDim.new(0, 4), PaddingBottom = UDim.new(0, 6), Parent = cap })
	return setmetatable({ Window = self, Name = name }, Section)
end

local Tab = {}
Tab.__index = Tab

function Section:AddTab(name, icon)
	local win = self.Window
	local tab = setmetatable({ Window = win, Name = name, Section = self.Name, _groups = {} }, Tab)

	local btn = Create("TextButton", {
		Size = UDim2.new(1, 0, 0, 40),
		BackgroundColor3 = T.Nav,
		BackgroundTransparency = 1,
		AutoButtonColor = false,
		Text = "",
		LayoutOrder = NextOrder(),
		ZIndex = 3,
		Parent = win._navContent,
	}, { Corner(10) })
	local ic = Icon(icon or "star", btn, 18, T.SubText, {
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 12, 0.5, 0),
		ZIndex = 4,
	})
	local lbl = Label({
		Text = name,
		TextSize = 14,
		TextColor3 = T.SubText,
		Position = UDim2.fromOffset(42, 0),
		Size = UDim2.new(1, -48, 1, 0),
		ZIndex = 4,
		Parent = btn,
	})
	tab._btn, tab._icon, tab._lbl = btn, ic, lbl

	local page = Create("ScrollingFrame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 3,
		ScrollBarImageColor3 = T.Caps,
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		Visible = false,
		ZIndex = 2,
		Parent = win._pages,
	}, { Pad(6, 14, 16, 14) })
	local left = Create("Frame", {
		Size = UDim2.new(0.5, -7, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		ZIndex = 2,
		Parent = page,
	}, { List(0) })
	local right = Create("Frame", {
		Position = UDim2.new(0.5, 7, 0, 0),
		Size = UDim2.new(0.5, -7, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		ZIndex = 2,
		Parent = page,
	}, { List(0) })
	tab._page, tab._left, tab._right = page, left, right

	local empty = Create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.4),
		Size = UDim2.fromOffset(260, 90),
		BackgroundTransparency = 1,
		Visible = false,
		ZIndex = 2,
		Parent = win._pages,
	})
	tab._empty = empty

	local function PaintNav(t, on)
		Tween(t._lbl, { TextColor3 = on and T.Text or T.SubText }, 0.18)
		Tween(t._icon, { ImageColor3 = on and T.Accent or T.SubText }, 0.18)
	end
	OnAccent(function()
		if win.ActiveTab == tab then
			tab._icon.ImageColor3 = T.Accent
		end
	end)

	function tab:Select()
		for _, t in ipairs(win._tabs) do
			local on = t == tab
			t._page.Visible = on
			t._empty.Visible = on and #t._groups == 0
			PaintNav(t, on)
		end
		win.ActiveTab = tab
		win:_MoveNavHighlight(btn)
		page.Position = UDim2.fromOffset(0, 14)
		Tween(page, { Position = UDim2.new() }, 0.38)
		CloseFrom(win, 1)
	end

	btn.MouseEnter:Connect(function()
		if win.ActiveTab ~= tab then
			Tween(lbl, { TextColor3 = T.Text }, 0.22)
		end
	end)
	btn.MouseLeave:Connect(function()
		if win.ActiveTab ~= tab then
			Tween(lbl, { TextColor3 = T.SubText }, 0.22)
		end
	end)
	btn.Activated:Connect(function()
		tab:Select()
	end)

	table.insert(win._tabs, tab)
	if #win._tabs == 1 then
		tab:Select()
	end
	return tab
end

function Tab:AddGroup(name, side)
	local col = (side == "Right" or side == 2) and self._right or self._left
	local wrap = Create("Frame", {
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		LayoutOrder = NextOrder(),
		ZIndex = 2,
		Parent = col,
	})
	Label({
		Text = (name or ""):upper(),
		TextSize = 11,
		TextColor3 = T.Caps,
		Position = UDim2.fromOffset(8, 0),
		Size = UDim2.new(1, -8, 0, 34),
		ZIndex = 2,
		Parent = wrap,
	})
	local box = Create("Frame", {
		Position = UDim2.fromOffset(0, 34),
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundColor3 = T.Group,
		ZIndex = 2,
		Parent = wrap,
	}, { Corner(12), Stroke(T.Stroke) })
	local items = Create("Frame", {
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		ZIndex = 2,
		Parent = box,
	}, { List(0), Pad(2, 0, 2, 0) })
	Create("UIPadding", { PaddingBottom = UDim.new(0, 8), Parent = wrap })

	local c = NewContainer(self.Window, items, 3, { Tab = self, Frame = wrap })
	c.Box = box
	table.insert(self._groups, c)
	if self.Window.ActiveTab == self then
		self._empty.Visible = false
	end
	return c
end

function Window:_Filter(q)
	q = (q or ""):lower()
	local tab = self.ActiveTab
	if not tab then
		return
	end
	local any = {}
	for _, e in ipairs(self._elements) do
		if e.Container.Tab == tab and e.Row then
			local show = q == "" or e.Name:find(q, 1, true) ~= nil
			e.Row.Visible = show
			if show then
				any[e.Container] = true
			end
		end
	end
	for _, g in ipairs(tab._groups) do
		g.Frame.Visible = q == "" or any[g] == true
	end
end

local function ClearChildren(holder)
	for _, c in ipairs(holder:GetChildren()) do
		if c:IsA("GuiObject") then
			c:Destroy()
		end
	end
end

local function EditorRow(items, order, icon, text, z)
	local row = Create("Frame", {
		Size = UDim2.new(1, 0, 0, 38),
		BackgroundTransparency = 1,
		LayoutOrder = order,
		ZIndex = z,
		Parent = items,
	})
	Icon(icon, row, 16, T.SubText, {
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 16, 0.5, 0),
		ZIndex = z + 1,
	})
	Label({
		Text = text,
		TextSize = 13,
		Position = UDim2.fromOffset(42, 0),
		Size = UDim2.new(0, 100, 1, 0),
		ZIndex = z + 1,
		Parent = row,
	})
	return row
end

local function DecorateSubRow(elemRow, icon, z)
	local lbl = elemRow:FindFirstChildWhichIsA("TextLabel")
	if lbl then
		lbl.Position = UDim2.fromOffset(42, 0)
		lbl.TextSize = 13
	end
	Icon(icon, elemRow, 16, T.SubText, {
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 16, 0.5, 0),
		ZIndex = z + 1,
	})
end

function Window:_OpenElementMenu(elem, anchor, o, dotsIcon)
	local win = self
	local M = win._elemMenu
	if M and M.Elem == elem then
		if IsOpen(win, M.Frame) then
			CloseFrom(win, 1)
			return
		end
		if JustClosed(win, M.Frame) then
			return
		end
	end

	if not M then
		local left, leftItems = PopupFrame(win, 210, nil, 100)
		local right, rightItems = PopupFrame(win, 280, nil, 120)
		M = { Frame = left, Items = leftItems, Right = right, RightItems = rightItems }
		win._elemMenu = M
	end
	M.Elem = elem
	M.Options = o

	local OpenEditor, OpenAll, OpenSettings, BuildLeft

	function OpenEditor(hk, rowAnchor)
		ClearChildren(M.RightItems)
		local items = M.RightItems
		local z = 122

		local cap = Label({
			Text = ((elem.Name or "Hotkey") .. " · HOTKEY"):upper(),
			TextSize = 11,
			TextColor3 = T.Caps,
			Size = UDim2.new(1, 0, 0, 26),
			LayoutOrder = 0,
			ZIndex = z,
			Parent = items,
		})
		Create("UIPadding", { PaddingLeft = UDim.new(0, 16), Parent = cap })

		do
			local row = EditorRow(items, 1, "keyboard", "Key", z)
			local chip = Create("TextButton", {
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -14, 0.5, 0),
				Size = UDim2.fromOffset(0, 26),
				AutomaticSize = Enum.AutomaticSize.X,
				BackgroundColor3 = T.Field,
				AutoButtonColor = false,
				Text = hk.Key and KeyName(hk.Key) or "-",
				FontFace = F.Medium,
				TextSize = 12,
				TextColor3 = T.SubText,
				ZIndex = z + 1,
				Parent = row,
			}, { Corner(7), Stroke(T.Stroke), Pad(0, 12, 0, 12) })
			chip.Activated:Connect(function()
				chip.Text = "Press a key..."
				chip.TextColor3 = T.Accent
				win._listeningHotkey = {
					Hotkey = hk,
					Done = function()
						if chip.Parent then
							chip.Text = hk.Key and KeyName(hk.Key) or "-"
							chip.TextColor3 = T.SubText
						end
						BuildLeft()
						elem:_PaintHint()
					end,
				}
			end)
		end

		do
			local row = EditorRow(items, 2, "toggle-left", "Mode", z)
			local seg = Create("Frame", {
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -14, 0.5, 0),
				Size = UDim2.fromOffset(168, 26),
				BackgroundColor3 = T.Field,
				ZIndex = z + 1,
				Parent = row,
			}, { Corner(8), Stroke(T.Stroke) })
			local pill = Create("Frame", {
				Size = UDim2.new(1 / 3, -4, 1, -4),
				Position = UDim2.fromOffset(2, 2),
				BackgroundColor3 = T.Accent,
				ZIndex = z + 2,
				Parent = seg,
			}, { Corner(6) })
			local modes = { "Toggle", "Hold", "Always" }
			local btns = {}
			local function PaintSeg(animate)
				local i = table.find(modes, hk.Mode) or 1
				local target = UDim2.new((i - 1) / 3, 2, 0, 2)
				if animate then
					Tween(pill, { Position = target }, 0.22)
				else
					pill.Position = target
				end
				for j, b in ipairs(btns) do
					b.TextColor3 = j == i and Color3.new(1, 1, 1) or T.SubText
				end
			end
			for i, m in ipairs(modes) do
				local b = Create("TextButton", {
					Position = UDim2.fromScale((i - 1) / 3, 0),
					Size = UDim2.fromScale(1 / 3, 1),
					BackgroundTransparency = 1,
					Text = m,
					FontFace = F.Medium,
					TextSize = 12,
					TextColor3 = T.SubText,
					ZIndex = z + 3,
					Parent = seg,
				})
				b.Activated:Connect(function()
					hk:SetMode(m)
					PaintSeg(true)
					BuildLeft()
				end)
				btns[i] = b
			end
			PaintSeg(false)
		end

		do
			local valueHolder = Create("Frame", {
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				BackgroundTransparency = 1,
				LayoutOrder = 3,
				ZIndex = z,
				Parent = items,
			}, { List(0) })
			local sub = NewContainer(win, valueHolder, z, { NoRegister = true, NoMenu = true, Level = 2 })
			local made
			if elem.Type == "Toggle" then
				made = sub:AddToggle({
					Name = "Value",
					Default = hk.Value,
					Bindable = false,
					Callback = function(v)
						hk:SetValue(v)
						BuildLeft()
					end,
				})
			elseif elem.Type == "Slider" then
				made = sub:AddSlider({
					Name = "Value",
					Min = elem.Min,
					Max = elem.Max,
					Increment = elem.Increment,
					Suffix = elem.Suffix,
					Default = hk.Value,
					TrackWidth = 80,
					Bindable = false,
					Callback = function(v)
						hk:SetValue(v)
						BuildLeft()
					end,
				})
			elseif elem.Type == "Dropdown" then
				made = sub:AddDropdown({
					Name = "Value",
					Options = elem.Options,
					Multi = elem.Multi,
					Default = CopyValue(hk.Value),
					Bindable = false,
					Callback = function(v)
						hk:SetValue(v)
						BuildLeft()
					end,
				})
			end
			if made and made._row then
				DecorateSubRow(made._row, "link", z)
			end
		end

		do
			local row = EditorRow(items, 4, "eye", "Visible", z)
			local holder = Create("Frame", {
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -14, 0.5, 0),
				Size = UDim2.fromOffset(34, 20),
				BackgroundTransparency = 1,
				ZIndex = z + 1,
				Parent = row,
			})
			local sw, Paint = Switch(holder, z + 1, true)
			Paint(hk.Visible, false)
			local b = Create("TextButton", {
				Size = UDim2.fromScale(1, 1),
				BackgroundTransparency = 1,
				Text = "",
				ZIndex = z + 4,
				Parent = sw,
			})
			b.Activated:Connect(function()
				hk.Visible = not hk.Visible
				Paint(hk.Visible, true)
				win:_RefreshHotkeys()
			end)
		end

		MenuDivider(items, z).LayoutOrder = 5

		MenuRow(items, {
			Text = "Delete",
			Icon = "trash",
			IconColor = T.Danger,
			Color = T.Danger,
			Z = z,
			Order = 6,
			Callback = function()
				hk:Destroy()
				elem:_PaintHint()
				CloseFrom(win, 2)
				BuildLeft()
			end,
		})

		PlaceNear(win, M.Right, rowAnchor, 280, "right")
		OpenLayer(win, 2, M.Right)
	end

	function OpenAll(rowAnchor)
		ClearChildren(M.RightItems)
		local items = M.RightItems
		local cap = Label({
			Text = "ALL HOTKEYS",
			TextSize = 11,
			TextColor3 = T.Caps,
			Size = UDim2.new(1, 0, 0, 26),
			LayoutOrder = 0,
			ZIndex = 122,
			Parent = items,
		})
		Create("UIPadding", { PaddingLeft = UDim.new(0, 16), Parent = cap })
		if #win._hotkeys == 0 then
			local l = Label({
				Text = "No hotkeys yet",
				TextSize = 13,
				TextColor3 = T.SubText,
				Size = UDim2.new(1, 0, 0, 32),
				LayoutOrder = 1,
				ZIndex = 122,
				Parent = items,
			})
			Create("UIPadding", { PaddingLeft = UDim.new(0, 16), Parent = l })
		end
		for i, hk in ipairs(win._hotkeys) do
			MenuRow(items, {
				Text = (hk.Elem.Name or "?"),
				Right = (hk.Key and KeyName(hk.Key) or "-") .. " · " .. hk.Mode:lower(),
				Icon = hk.Active and "toggle-right" or "toggle-left",
				IconColor = hk.Active and T.Accent or T.SubText,
				Z = 122,
				Order = i,
			})
		end
		PlaceNear(win, M.Right, rowAnchor, 280, "right")
		OpenLayer(win, 2, M.Right)
	end

	function OpenSettings(rowAnchor)
		ClearChildren(M.RightItems)
		local items = M.RightItems
		local cap = Label({
			Text = ((o.Name or "") .. " · SETTINGS"):upper(),
			TextSize = 11,
			TextColor3 = T.Caps,
			Size = UDim2.new(1, 0, 0, 26),
			LayoutOrder = -1,
			ZIndex = 122,
			Parent = items,
		})
		Create("UIPadding", { PaddingLeft = UDim.new(0, 16), Parent = cap })
		local holder = Create("Frame", {
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			LayoutOrder = 1,
			ZIndex = 122,
			Parent = items,
		}, { List(0) })
		local sub = NewContainer(win, holder, 122, { NoMenu = true, Level = 2 })
		SafeCall(elem.Settings, sub)
		PlaceNear(win, M.Right, rowAnchor, 280, "right")
		OpenLayer(win, 2, M.Right)
	end

	function BuildLeft()
		ClearChildren(M.Items)
		local items = M.Items
		local n = 0
		local function Next()
			n += 1
			return n
		end
		if type(elem.Settings) == "function" then
			MenuRow(items, {
				Text = "Settings",
				Icon = "sliders",
				Chevron = true,
				Order = Next(),
				Callback = function(row)
					OpenSettings(row)
				end,
			})
			MenuDivider(items).LayoutOrder = Next()
		end
		if #elem.Hotkeys == 0 then
			MenuRow(items, {
				Text = "Unbound",
				Icon = "keyboard",
				Chevron = true,
				Order = Next(),
				Callback = function(row)
					local hk = Hotkey.new(win, elem)
					BuildLeft()
					OpenEditor(hk, row)
				end,
			})
		end
		for _, hk in ipairs(elem.Hotkeys) do
			MenuRow(items, {
				Text = hk.Key and KeyName(hk.Key) or "Unbound",
				Right = hk:Describe(),
				Icon = "keyboard",
				IconColor = hk.Active and T.Accent or T.SubText,
				Chevron = true,
				Order = Next(),
				Callback = function(row)
					OpenEditor(hk, row)
				end,
			})
		end
		MenuRow(items, {
			Text = "All Hotkeys",
			Icon = "list",
			Chevron = true,
			Order = Next(),
			Callback = function(row)
				OpenAll(row)
			end,
		})
		MenuRow(items, {
			Text = "New Hotkey",
			Icon = "plus",
			Color = T.SubText,
			Order = Next(),
			Callback = function(row)
				local hk = Hotkey.new(win, elem)
				BuildLeft()
				OpenEditor(hk, row)
			end,
		})
		MenuDivider(items).LayoutOrder = Next()
		MenuRow(items, {
			Text = "Reset",
			Icon = "rotate-ccw",
			IconColor = T.Danger,
			Color = T.Danger,
			Order = Next(),
			Callback = function()
				for i = #elem.Hotkeys, 1, -1 do
					elem.Hotkeys[i]:Destroy()
				end
				elem:Reset()
				elem:_PaintHint()
				CloseFrom(win, 1)
				win:Notify({ Title = elem.Name or "Reset", Text = "Value and hotkeys reset", Icon = "rotate-ccw" })
			end,
		})
	end

	BuildLeft()
	PlaceNear(win, M.Frame, anchor, 210, "below-right")
	elem._menuOpen = true
	if dotsIcon then
		dotsIcon.ImageColor3 = T.Text
	end
	OpenLayer(win, 1, M.Frame, function()
		elem._menuOpen = false
		if dotsIcon then
			Tween(dotsIcon, { ImageColor3 = T.SubText }, 0.22)
		end
	end)
end

function Window:_SetupHotkeyInput()
	table.insert(self._conns, UserInputService.InputBegan:Connect(function(i)
		local listen = self._listeningHotkey
		if listen then
			local key
			if i.UserInputType == Enum.UserInputType.Keyboard then
				if i.KeyCode == Enum.KeyCode.Escape or i.KeyCode == Enum.KeyCode.Backspace then
					key = false
				else
					key = i.KeyCode
				end
			elseif i.UserInputType == Enum.UserInputType.MouseButton2 or i.UserInputType == Enum.UserInputType.MouseButton3 then
				key = i.UserInputType
			end
			if key ~= nil then
				listen.Hotkey:SetKey(key or nil)
				task.defer(function()
					self._listeningHotkey = nil
				end)
				SafeCall(listen.Done)
			end
			return
		end
		if UserInputService:GetFocusedTextBox() then
			return
		end
		for _, hk in ipairs(self._hotkeys) do
			if hk.Key and (i.KeyCode == hk.Key or i.UserInputType == hk.Key) then
				if hk.Mode == "Toggle" then
					hk:SetActive(not hk.Active)
				elseif hk.Mode == "Hold" then
					hk:SetActive(true)
				end
			end
		end
	end))
	table.insert(self._conns, UserInputService.InputEnded:Connect(function(i)
		for _, hk in ipairs(self._hotkeys) do
			if hk.Key and hk.Mode == "Hold" and (i.KeyCode == hk.Key or i.UserInputType == hk.Key) then
				hk:SetActive(false)
			end
		end
	end))
end

local SCALE_OPTIONS = { "Auto", "75%", "100%", "125%", "150%", "175%", "200%" }

function Window:_ToggleProfileMenu()
	local win = self
	if win._profile and IsOpen(win, win._profile.Frame) then
		CloseFrom(win, 1)
		return
	end
	if win._profile and JustClosed(win, win._profile.Frame) then
		return
	end

	if not win._profile then
		local frame = Create("CanvasGroup", {
			Size = UDim2.fromOffset(270, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			GroupTransparency = 1,
			Visible = false,
			ZIndex = 100,
			Parent = win.Overlay,
		}, { Pad(1, 1, 1, 1) })
		local card = Create("Frame", {
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundColor3 = T.Popup,
			ZIndex = 100,
			Parent = frame,
		}, { Corner(14), Stroke(T.Stroke) })
		FollowShadow(frame, win.Overlay, 14, 7, 0.16, 99)
		local items = Create("Frame", {
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			ZIndex = 101,
			Parent = card,
		}, { List(0, nil, Enum.HorizontalAlignment.Center), Pad(8, 0, 8, 0) })
		local sub, subItems = PopupFrame(win, 170, nil, 120)
		win._profile = { Frame = frame, Items = items, Sub = sub, SubItems = subItems }
	end
	local P = win._profile

	local Build

	local function OpenChoices(row, options, current, onPick, swatches)
		ClearChildren(P.SubItems)
		for i, opt in ipairs(options) do
			local name = swatches and opt[1] or opt
			local on = name == current
			local r = MenuRow(P.SubItems, {
				Text = name,
				Color = on and T.Text or T.SubText,
				Selected = on,
				Z = 122,
				Order = i,
				Callback = function()
					onPick(opt)
					CloseFrom(win, 2)
					Build()
				end,
			})
			if swatches then
				Create("Frame", {
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, -12, 0.5, 0),
					Size = UDim2.fromOffset(14, 14),
					BackgroundColor3 = opt[2],
					ZIndex = 124,
					Parent = r,
				}, { Corner(4) })
			elseif on then
				Icon("check", r, 14, T.Accent, {
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, -12, 0.5, 0),
					ZIndex = 124,
				})
			end
		end
		PlaceNear(win, P.Sub, row, 170, "right")
		OpenLayer(win, 2, P.Sub)
	end

	function Build()
		ClearChildren(P.Items)
		local items = P.Items

		local head = Create("Frame", {
			Size = UDim2.new(1, 0, 0, 62),
			BackgroundTransparency = 1,
			LayoutOrder = 1,
			ZIndex = 102,
			Parent = items,
		})
		local av = Create("ImageLabel", {
			Position = UDim2.fromOffset(14, 8),
			Size = UDim2.fromOffset(44, 44),
			BackgroundColor3 = T.Field,
			Image = win._avatarImage or "",
			ZIndex = 103,
			Parent = head,
		}, { Round() })
		win._profileAvatar = av
		Label({
			Text = LocalPlayer.Name,
			FontFace = F.Bold,
			TextSize = 14,
			Position = UDim2.fromOffset(68, 8),
			Size = UDim2.new(1, -80, 0, 16),
			TextTruncate = Enum.TextTruncate.AtEnd,
			ZIndex = 103,
			Parent = head,
		})
		Label({
			Text = "Till: " .. win.SubText,
			TextSize = 12,
			TextColor3 = T.SubText,
			Position = UDim2.fromOffset(68, 26),
			Size = UDim2.new(1, -80, 0, 14),
			ZIndex = 103,
			Parent = head,
		})
		local renew = Create("TextButton", {
			Position = UDim2.fromOffset(68, 42),
			Size = UDim2.fromOffset(0, 14),
			AutomaticSize = Enum.AutomaticSize.X,
			BackgroundTransparency = 1,
			Text = "Renew",
			FontFace = F.Medium,
			TextSize = 12,
			TextColor3 = T.Accent,
			ZIndex = 103,
			Parent = head,
		})
		renew.Activated:Connect(function()
			win:Notify({ Title = "Subscription", Text = "Your license: " .. win.SubText, Icon = "crown" })
		end)

		MenuDivider(items).LayoutOrder = 2

		local s = UI.Settings
		local order = 2
		local function Choice(icon, text, value, options, onPick)
			order += 1
			MenuRow(items, {
				Text = text,
				Right = value,
				Icon = icon,
				Chevron = true,
				Order = order,
				Callback = function(row)
					OpenChoices(row, options, value, onPick)
				end,
			})
		end

		Choice("languages", "Language", s.Language, { "English" }, function(v)
			s.Language = v
		end)
		Choice("scale", "Menu Scale", s.MenuScale, SCALE_OPTIONS, function(v)
			s.MenuScale = v
			win:_ApplyScale()
		end)
		Choice("focus", "ESP Scale", s.ESPScale, { "75%", "100%", "125%", "150%", "175%", "200%" }, function(v)
			s.ESPScale = v
			SafeCall(win.OnSetting, "ESPScale", v)
		end)
		Choice("monitor", "Windows Scale", s.WindowsScale, SCALE_OPTIONS, function(v)
			s.WindowsScale = v
			win:_ApplyScale()
		end)
		Choice("ruler", "Units", s.Units, { "Auto", "Studs", "Meters", "Feet" }, function(v)
			s.Units = v
			SafeCall(win.OnSetting, "Units", v)
		end)

		order += 1
		local keyRow, _, keyLbl = MenuRow(items, {
			Text = "Menu Key",
			Right = KeyName(win.ToggleKey),
			Icon = "keyboard",
			Order = order,
		})
		keyRow.Activated:Connect(function()
			keyLbl.Text = "Press a key..."
			Tween(keyLbl, { TextColor3 = T.Accent }, 0.2)
			win._listeningMenuKey = function()
				if keyLbl.Parent then
					keyLbl.Text = KeyName(win.ToggleKey)
					Tween(keyLbl, { TextColor3 = T.SubText }, 0.2)
				end
			end
		end)


		order += 1
		MenuDivider(items).LayoutOrder = order

		Choice("shield", "Safe Mode", s.SafeMode, { "Automatic", "Enabled", "Disabled" }, function(v)
			s.SafeMode = v
		end)

		order += 1
		local syncRow = MenuRow(items, {
			Text = "Synchronization",
			Icon = "refresh-cw",
			Order = order,
		})
		local holder = Create("Frame", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -12, 0.5, 0),
			Size = UDim2.fromOffset(34, 20),
			BackgroundTransparency = 1,
			ZIndex = 104,
			Parent = syncRow,
		})
		local _, PaintSync = Switch(holder, 104, true)
		PaintSync(s.Sync, false)
		syncRow.Activated:Connect(function()
			s.Sync = not s.Sync
			PaintSync(s.Sync, true)
		end)

		order += 1
		MenuDivider(items).LayoutOrder = order

		order += 1
		MenuRow(items, {
			Text = "About",
			Icon = "info",
			Order = order,
			Callback = function()
				win:Notify({ Title = win.Brand, Icon = "info" })
			end,
		})
		order += 1
		MenuRow(items, {
			Text = "Chat",
			Icon = "message",
			Order = order,
			Callback = function()
				win:Notify({ Title = "Chat", Text = "Coming soon", Icon = "message" })
			end,
		})
	end

	Build()
	local cardPos = win._profileCard.AbsolutePosition
	P.Frame.Position = UDim2.fromOffset(cardPos.X, cardPos.Y)
	OpenLayer(win, 1, P.Frame)
	task.defer(function()
		local h = P.Frame.AbsoluteSize.Y
		AnimateIn(P.Frame, cardPos.X, math.max(cardPos.Y - h - 8, 6))
	end)
end

function Window:SaveConfig(name)
	local data = { Flags = {}, Hotkeys = {} }
	for flag, obj in pairs(UI.Flags) do
		local v = obj.Base
		if v == nil then
			v = obj.Value
		end
		if typeof(v) == "Color3" then
			data.Flags[flag] = { C = v:ToHex() }
		elseif typeof(v) == "EnumItem" then
			data.Flags[flag] = { K = v.Name }
		elseif type(v) == "table" then
			data.Flags[flag] = { L = v }
		elseif v ~= nil then
			data.Flags[flag] = v
		end
	end
	for flag, obj in pairs(UI.Flags) do
		if obj.Hotkeys then
			for _, hk in ipairs(obj.Hotkeys) do
				table.insert(data.Hotkeys, {
					Flag = flag,
					Key = hk.Key and hk.Key.Name or nil,
					KeyType = hk.Key and tostring(hk.Key.EnumType) or nil,
					Mode = hk.Mode,
					Value = hk.Value,
					Visible = hk.Visible,
				})
			end
		end
	end
	local raw = HttpService:JSONEncode(data)
	if name then
		UI.Configs[name] = raw
	end
	return raw
end

function Window:LoadConfig(name, raw)
	raw = raw or UI.Configs[name]
	if not raw then
		return false
	end
	local ok, data = pcall(HttpService.JSONDecode, HttpService, raw)
	if not ok or type(data) ~= "table" then
		return false
	end
	for i = #self._hotkeys, 1, -1 do
		self._hotkeys[i]:Destroy()
	end
	for flag, v in pairs(data.Flags or {}) do
		local obj = UI.Flags[flag]
		if obj and obj.Set then
			if type(v) == "table" and v.C then
				pcall(function()
					obj:Set(Color3.fromHex(v.C))
				end)
			elseif type(v) == "table" and v.K then
				pcall(function()
					obj:Set(Enum.KeyCode[v.K])
				end)
			elseif type(v) == "table" and v.L then
				obj:Set(v.L)
			else
				obj:Set(v)
			end
		end
	end
	for _, h in ipairs(data.Hotkeys or {}) do
		local obj = UI.Flags[h.Flag]
		if obj and obj.Hotkeys then
			local hk = Hotkey.new(self, obj)
			if h.Key then
				pcall(function()
					if h.KeyType == "UserInputType" then
						hk.Key = Enum.UserInputType[h.Key]
					else
						hk.Key = Enum.KeyCode[h.Key]
					end
				end)
			end
			hk.Value = h.Value
			hk.Visible = h.Visible ~= false
			hk:SetMode(h.Mode or "Toggle")
			obj:_PaintHint()
		end
	end
	self:_RefreshHotkeys()
	return true
end

function Window:ConfigNames()
	local t = {}
	for n in pairs(UI.Configs) do
		table.insert(t, n)
	end
	table.sort(t)
	return t
end

function Window:_ShowExport(raw)
	if not self._export then
		local f = Create("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(420, 260),
			BackgroundColor3 = T.Popup,
			Visible = false,
			ZIndex = 200,
			Parent = self.Overlay,
		}, { Corner(14), Stroke(T.Stroke) })
		FollowShadow(f, self.Overlay, 14, 7, 0.2, 199)
		Label({
			Text = "EXPORT / IMPORT CONFIG",
			TextSize = 11,
			TextColor3 = T.Caps,
			Position = UDim2.fromOffset(16, 10),
			Size = UDim2.new(1, -60, 0, 20),
			ZIndex = 201,
			Parent = f,
		})
		local close = Create("ImageButton", {
			AnchorPoint = Vector2.new(1, 0),
			Position = UDim2.new(1, -10, 0, 8),
			Size = UDim2.fromOffset(24, 24),
			BackgroundTransparency = 1,
			Image = "",
			ZIndex = 201,
			Parent = f,
		})
		Icon("x", close, 16, T.SubText, {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			ZIndex = 202,
		})
		local box = Create("TextBox", {
			Position = UDim2.fromOffset(14, 38),
			Size = UDim2.new(1, -28, 1, -96),
			BackgroundColor3 = T.Field,
			Text = "",
			FontFace = F.Mono,
			TextSize = 11,
			TextColor3 = T.Text,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Top,
			TextWrapped = true,
			ClearTextOnFocus = false,
			MultiLine = true,
			ZIndex = 201,
			Parent = f,
		}, { Corner(8), Stroke(T.Stroke), Pad(8, 8, 8, 8) })
		local import = Create("TextButton", {
			AnchorPoint = Vector2.new(1, 1),
			Position = UDim2.new(1, -14, 1, -14),
			Size = UDim2.fromOffset(110, 32),
			BackgroundColor3 = T.Accent,
			AutoButtonColor = false,
			Text = "Import",
			FontFace = F.Bold,
			TextSize = 13,
			TextColor3 = Color3.new(1, 1, 1),
			ZIndex = 201,
			Parent = f,
		}, { Corner(8) })
		OnAccent(function(c)
			import.BackgroundColor3 = c
		end)
		close.Activated:Connect(function()
			f.Visible = false
		end)
		import.Activated:Connect(function()
			if self:LoadConfig(nil, box.Text) then
				self:Notify({ Title = "Config", Text = "Imported", Icon = "download" })
				f.Visible = false
			else
				self:Notify({ Title = "Config", Text = "Invalid config text", Icon = "x" })
			end
		end)
		self._export = { Frame = f, Box = box }
	end
	self._export.Box.Text = raw or ""
	self._export.Frame.Visible = true
end

local EASE = Enum.EasingStyle.Quint
local ROW_W = 236
local LOG_W = 360

local function EscText(v)
	local r = tostring(v):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")
	return r
end

function Window:_HudDrag(handle, target, onClick, onDragged)
	local pressing, moved, startMouse, startPos = false, false, nil, nil
	handle.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			pressing = true
			moved = false
			startMouse = Mouse()
			startPos = target.AbsolutePosition
		end
	end)
	table.insert(self._conns, UserInputService.InputChanged:Connect(function(i)
		if not pressing then
			return
		end
		if i.UserInputType ~= Enum.UserInputType.MouseMovement and i.UserInputType ~= Enum.UserInputType.Touch then
			return
		end
		local d = Mouse() - startMouse
		if not moved and d.Magnitude < 4 then
			return
		end
		if not moved then
			moved = true
			SafeCall(onDragged)
		end
		local scr, s = self.Gui.AbsoluteSize, target.AbsoluteSize
		local x = math.clamp(startPos.X + d.X, 0, math.max(scr.X - s.X, 0))
		local y = math.clamp(startPos.Y + d.Y, 0, math.max(scr.Y - s.Y, 0))
		target.Position = UDim2.fromOffset(x, y)
	end))
	table.insert(self._conns, UserInputService.InputEnded:Connect(function(i)
		if pressing and (i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch) then
			pressing = false
			if not moved then
				SafeCall(onClick)
			end
		end
	end))
end

function Window:_Pill(withBody)
	local wrap = Create("CanvasGroup", {
		Size = UDim2.fromOffset(0, 0),
		BackgroundTransparency = 1,
		GroupTransparency = 0,
		ZIndex = 3,
		Parent = self.Gui,
	}, { Pad(1, 1, 1, 1) })
	table.insert(self._hudScales, Create("UIScale", { Parent = wrap }))
	local _, _, shadowCorners = FollowShadow(wrap, self.Gui, 23, 3, 0.5, 1, 2)

	local pill = Create("Frame", {
		Size = UDim2.fromOffset(0, 0),
		AutomaticSize = withBody and Enum.AutomaticSize.Y or Enum.AutomaticSize.XY,
		BackgroundColor3 = T.Pill,
		ClipsDescendants = withBody and true or false,
		ZIndex = 3,
		Parent = wrap,
	}, { Stroke(T.PillLine), List(0) })
	local corner = Create("UICorner", { CornerRadius = UDim.new(0, 22), Parent = pill })
	local wrapScale = wrap:FindFirstChildOfClass("UIScale")
	local function FitWrap()
		local sc = math.max(wrapScale and wrapScale.Scale or 1, 0.01)
		local a = pill.AbsoluteSize
		wrap.Size = UDim2.fromOffset(math.ceil(a.X / sc) + 2, math.ceil(a.Y / sc) + 2)
	end
	pill:GetPropertyChangedSignal("AbsoluteSize"):Connect(FitWrap)
	if wrapScale then
		wrapScale:GetPropertyChangedSignal("Scale"):Connect(FitWrap)
	end
	task.defer(FitWrap)

	local head = Create("TextButton", {
		Size = UDim2.fromOffset(0, 44),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundTransparency = 1,
		AutoButtonColor = false,
		Text = "",
		LayoutOrder = 1,
		ZIndex = 4,
		Parent = pill,
	}, { Pad(0, 18, 0, 18) })
	local inner = Create("Frame", {
		Size = UDim2.fromOffset(0, 44),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundTransparency = 1,
		ZIndex = 4,
		Parent = head,
	}, { List(10, Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center) })

	local body, bodyPad
	if withBody then
		bodyPad = Pad(0, 14, 0, 14)
		body = Create("Frame", {
			Size = UDim2.fromOffset(0, 0),
			AutomaticSize = Enum.AutomaticSize.XY,
			BackgroundTransparency = 1,
			LayoutOrder = 2,
			ZIndex = 4,
			Parent = pill,
		}, { List(0), bodyPad })
	end

	head.MouseEnter:Connect(function()
		Tween(pill, { BackgroundColor3 = Color3.fromRGB(27, 28, 32) }, 0.25, EASE)
	end)
	head.MouseLeave:Connect(function()
		Tween(pill, { BackgroundColor3 = T.Pill }, 0.25, EASE)
	end)
	return {
		Wrap = wrap,
		Pill = pill,
		Inner = inner,
		Head = head,
		Body = body,
		Corner = corner,
		BodyPad = bodyPad,
		ShadowCorners = shadowCorners,
	}
end

local function PillSep(parent, order)
	return Create("Frame", {
		Size = UDim2.fromOffset(1, 18),
		BackgroundColor3 = Color3.fromRGB(54, 55, 62),
		BorderSizePixel = 0,
		LayoutOrder = order,
		ZIndex = 5,
		Parent = parent,
	})
end

local function PillSepNotify(parent, order)
	return Create("Frame", {
		Size = UDim2.fromOffset(1, 16),
		BackgroundColor3 = Color3.fromRGB(54, 55, 62),
		BorderSizePixel = 0,
		LayoutOrder = order,
		ZIndex = 9,
		Parent = parent,
	})
end

local function PillText(parent, text, order, bold)
	return Label({
		Text = text,
		FontFace = bold and F.Bold or F.Medium,
		TextSize = 14,
		Size = UDim2.fromOffset(0, 44),
		AutomaticSize = Enum.AutomaticSize.X,
		LayoutOrder = order,
		ZIndex = 5,
		Parent = parent,
	})
end

local function NewHudRow(body, item, order, rowW)
	local row = Create("CanvasGroup", {
		Size = UDim2.fromOffset(rowW, 0),
		BackgroundTransparency = 1,
		GroupTransparency = 1,
		LayoutOrder = order,
		ZIndex = 6,
		Parent = body,
	})
	local hasRight = item.Right ~= nil
	local left = Label({
		Text = item.Left,
		RichText = true,
		TextSize = 13,
		Position = UDim2.fromOffset(-10, 0),
		Size = UDim2.fromOffset(hasRight and rowW - 110 or rowW, 28),
		TextTruncate = Enum.TextTruncate.AtEnd,
		ZIndex = 7,
		Parent = row,
	})
	local right = Label({
		Text = item.Right or "",
		TextSize = 12,
		TextColor3 = item.RightColor or T.Accent,
		TextXAlignment = Enum.TextXAlignment.Right,
		Position = UDim2.fromOffset(rowW - 100, 0),
		Size = UDim2.fromOffset(110, 28),
		TextTruncate = Enum.TextTruncate.AtEnd,
		Visible = hasRight,
		ZIndex = 7,
		Parent = row,
	})
	Tween(row, { Size = UDim2.fromOffset(rowW, 28), GroupTransparency = 0 }, 0.45, EASE)
	Tween(left, { Position = UDim2.fromOffset(0, 0) }, 0.55, EASE)
	Tween(right, { Position = UDim2.fromOffset(rowW - 110, 0) }, 0.55, EASE)
	return { Frame = row, Left = left, Right = right }
end

function Window:_PillList(w, rowW)
	local win = self
	rowW = rowW or ROW_W
	local pill, body, corner, bodyPad, head, wrap = w.Pill, w.Body, w.Corner, w.BodyPad, w.Head, w.Wrap
	local P = { Rows = {}, Items = {}, Enabled = true, Expanded = false, Shown = true, _token = 0, Wrap = wrap }
	local uiScale = wrap:FindFirstChildOfClass("UIScale")

	local function TargetWidth()
		local sc = uiScale and uiScale.Scale or 1
		local headW = head.AbsoluteSize.X / math.max(sc, 0.01)
		if P.Expanded then
			return math.max(headW, rowW + 28)
		end
		return headW
	end
	local function FitWidth(animate)
		local wd = TargetWidth()
		if animate then
			Tween(pill, { Size = UDim2.fromOffset(wd, 0) }, 0.45, EASE)
		else
			pill.Size = UDim2.fromOffset(wd, 0)
		end
	end
	head:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
		FitWidth(false)
	end)
	task.defer(FitWidth, false)

	local divider = Create("Frame", {
		Size = UDim2.fromOffset(rowW, 0),
		BackgroundTransparency = 1,
		LayoutOrder = 0,
		ZIndex = 5,
		Parent = body,
	})
	local line = Create("Frame", {
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.fromScale(0, 0.5),
		Size = UDim2.new(1, 0, 0, 1),
		BackgroundColor3 = T.PillLine,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = 5,
		Parent = divider,
	})

	local function SetExpanded(on)
		if on == P.Expanded then
			return
		end
		P.Expanded = on
		Tween(corner, { CornerRadius = UDim.new(0, on and 16 or 22) }, 0.4, EASE)
		for _, sc in ipairs(w.ShadowCorners or {}) do
			Tween(sc.Corner, { CornerRadius = UDim.new(0, (on and 17 or 23) + sc.Grow) }, 0.4, EASE)
		end
		Tween(divider, { Size = UDim2.fromOffset(rowW, on and 8 or 0) }, 0.4, EASE)
		Tween(line, { BackgroundTransparency = on and 0 or 1 }, 0.4, EASE)
		Tween(bodyPad, { PaddingBottom = UDim.new(0, on and 10 or 0) }, 0.4, EASE)
		FitWidth(true)
	end

	function P:SetShown(on)
		if on == self.Shown then
			return
		end
		self.Shown = on
		self._token += 1
		local token = self._token
		if on then
			wrap.Visible = true
			Tween(wrap, { GroupTransparency = 0 }, 0.35, EASE)
		else
			Tween(wrap, { GroupTransparency = 1 }, 0.3, EASE).Completed:Connect(function()
				if self._token == token then
					wrap.Visible = false
				end
			end)
		end
	end

	function P:UpdateShown()
		self:SetShown(self.Visible ~= false and (win.Visible or #self.Items > 0))
	end

	local function Render()
		local show = P.Enabled and P.Items or {}
		local seen = {}
		for i, it in ipairs(show) do
			seen[it.Id] = true
			local r = P.Rows[it.Id]
			if not r then
				r = NewHudRow(body, it, i, rowW)
				P.Rows[it.Id] = r
			else
				r.Frame.LayoutOrder = i
				r.Left.Text = it.Left
				r.Right.Text = it.Right or ""
			end
			r.Right.TextColor3 = it.RightColor or T.Accent
		end
		for id, r in pairs(P.Rows) do
			if not seen[id] then
				P.Rows[id] = nil
				Tween(r.Frame, { Size = UDim2.fromOffset(rowW, 0), GroupTransparency = 1 }, 0.35, EASE).Completed:Connect(function()
					r.Frame:Destroy()
				end)
			end
		end
		SetExpanded(#show > 0)
		P:UpdateShown()
	end

	function P:Sync(items)
		self.Items = items
		Render()
	end

	function P:Toggle()
		self.Enabled = not self.Enabled
		Render()
	end

	return P
end

function Window:_BuildHud()
	local gui = self.Gui

	local hkW = self:_Pill(true)
	Icon("list", hkW.Inner, 16, T.SubText, { LayoutOrder = 1, ZIndex = 5 })
	PillSep(hkW.Inner, 2)
	PillText(hkW.Inner, "Hotkeys", 3, true)

	local wmW = self:_Pill(false)
	self._wmLogo = PillText(wmW.Inner, self.Logo, 1, true)
	self._wmLogo.FontFace = F.Logo
	self._wmLogo.TextSize = 18
	Create("UIStroke", { Color = Color3.new(0, 0, 0), Thickness = 1, Transparency = 0.4, Parent = self._wmLogo })
	local clockI = Icon("clock", wmW.Inner, 16, T.Accent, { LayoutOrder = 2, ZIndex = 5 })
	local timeL = PillText(wmW.Inner, os.date("%H:%M"), 3)
	local userI = Icon("user", wmW.Inner, 16, T.Accent, { LayoutOrder = 4, ZIndex = 5 })
	PillText(wmW.Inner, LocalPlayer.Name, 5)
	local folderI = Icon("folder", wmW.Inner, 16, T.Accent, { LayoutOrder = 6, ZIndex = 5 })
	self._wmCfg = PillText(wmW.Inner, self.Config, 7)

	local spW = self:_Pill(true)
	local eyeI = Icon("eye", spW.Inner, 16, T.Accent, { LayoutOrder = 1, ZIndex = 5 })
	PillText(spW.Inner, "Spectators", 2, true)

	local kW = self:_Pill(false)
	local skullI = Icon("skull", kW.Inner, 16, T.Accent, { LayoutOrder = 1, ZIndex = 5 })
	PillSep(kW.Inner, 2)
	PillText(kW.Inner, "Kill List", 3, true)

	local mW = self:_Pill(false)
	Icon("x", mW.Inner, 16, T.Warning, { LayoutOrder = 1, ZIndex = 5 })
	PillSep(mW.Inner, 2)
	PillText(mW.Inner, "Miss List", 3, true)

	OnAccent(function(c)
		clockI.ImageColor3 = c
		userI.ImageColor3 = c
		folderI.ImageColor3 = c
		eyeI.ImageColor3 = c
		skullI.ImageColor3 = c
	end)

	task.spawn(function()
		while gui.Parent do
			timeL.Text = os.date("%H:%M")
			task.wait(1)
		end
	end)

	self._hkList = self:_PillList(hkW, ROW_W)
	self._spList = self:_PillList(spW, ROW_W)
	self._killList = self:_LogAnchor(kW)
	self._missList = self:_LogAnchor(mW)
	self._wmWidget = wmW
	self._widgets = {
		Hotkeys = { W = hkW, List = self._hkList },
		Watermark = { W = wmW },
		Spectators = { W = spW, List = self._spList },
		Kills = { W = kW, List = self._killList },
		Misses = { W = mW, List = self._missList },
	}

	local dragged = {}
	local function Layout()
		local x = 24
		for _, w in ipairs({ hkW, wmW, spW }) do
			if not dragged[w] then
				w.Wrap.Position = UDim2.fromOffset(x, 20)
			end
			x += math.max(w.Head.AbsoluteSize.X, 1) + 14
		end
		local y = math.floor(gui.AbsoluteSize.Y * 0.3)
		if not dragged[kW] then
			kW.Wrap.Position = UDim2.fromOffset(24, y)
		end
		if not dragged[mW] then
			local sc = kW.Wrap:FindFirstChildOfClass("UIScale")
			local s = sc and sc.Scale or 1
			mW.Wrap.Position = UDim2.fromOffset(24 + (LOG_W + 160) * s, y)
		end
	end
	for _, w in ipairs({ hkW, wmW, spW, kW, mW }) do
		w.Head:GetPropertyChangedSignal("AbsoluteSize"):Connect(Layout)
	end
	task.defer(Layout)

	local function Bind(w, list)
		self:_HudDrag(w.Head, w.Wrap, list and function()
			list:Toggle()
		end or nil, function()
			dragged[w] = true
		end)
	end
	Bind(hkW, self._hkList)
	Bind(wmW, nil)
	Bind(spW, self._spList)
	Bind(kW, self._killList)
	Bind(mW, self._missList)

	self._notes = Create("Frame", {
		AnchorPoint = Vector2.new(1, 1),
		Position = UDim2.new(1, -18, 1, -18),
		Size = UDim2.fromOffset(600, 400),
		BackgroundTransparency = 1,
		ZIndex = 5,
		Parent = gui,
	}, {
		Create("UIListLayout", {
			Padding = UDim.new(0, 4),
			SortOrder = Enum.SortOrder.LayoutOrder,
			VerticalAlignment = Enum.VerticalAlignment.Bottom,
			HorizontalAlignment = Enum.HorizontalAlignment.Right,
		}),
	})
	table.insert(self._hudScales, Create("UIScale", { Parent = self._notes }))

	self._specItems = {}
	self.LogsEnabled = true
	self.LogDuration = 6
	self.LogMax = 6
	self:_RefreshHotkeys()
	self:_RefreshSpectators()
	self._killList:UpdateShown()
	self._missList:UpdateShown()
end

function Window:_LogAnchor(w)
	local win = self
	local A = { Shown = true, _token = 0 }
	local logs = Create("Frame", {
		Size = UDim2.fromOffset(LOG_W + 120, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		ZIndex = 4,
		Parent = self.Gui,
	}, { List(5) })
	table.insert(self._hudScales, Create("UIScale", { Parent = logs }))
	local function Follow()
		local p, sz = w.Wrap.AbsolutePosition, w.Wrap.AbsoluteSize
		logs.Position = UDim2.fromOffset(p.X, p.Y + sz.Y + 6)
	end
	w.Wrap:GetPropertyChangedSignal("AbsolutePosition"):Connect(Follow)
	w.Wrap:GetPropertyChangedSignal("AbsoluteSize"):Connect(Follow)
	task.defer(Follow)
	A.Logs = logs

	function A:SetShown(on)
		if on == self.Shown then
			return
		end
		self.Shown = on
		self._token += 1
		local token = self._token
		if on then
			w.Wrap.Visible = true
			Tween(w.Wrap, { GroupTransparency = 0 }, 0.35, EASE)
		else
			Tween(w.Wrap, { GroupTransparency = 1 }, 0.3, EASE).Completed:Connect(function()
				if self._token == token then
					w.Wrap.Visible = false
				end
			end)
		end
	end
	function A:UpdateShown()
		self:SetShown(self.Visible ~= false and win.Visible)
	end
	function A:Toggle() end
	return A
end

function Window:_RefreshWidgets()
	for _, d in pairs(self._widgets or {}) do
		if d.List then
			d.List:UpdateShown()
		end
	end
end

function Window:SetHud(name, visible)
	local d = self._widgets and self._widgets[name]
	if not d then
		return
	end
	if d.List then
		d.List.Visible = visible
		d.List:UpdateShown()
	else
		d.W.Wrap.Visible = visible
	end
end

function Window:_SetConfig(name)
	self.Config = name
	self._cfgLbl.Text = name
	if self._wmCfg then
		self._wmCfg.Text = name
	end
end

local MODE_TEXT = { Toggle = "toggled", Hold = "holding", Always = "always" }

function Window:_RefreshHotkeys()
	if not self._hkList then
		return
	end
	local items = {}
	for _, hk in ipairs(self._hotkeys) do
		if hk.Visible and hk.Active then
			table.insert(items, {
				Id = hk,
				Left = EscText(hk.Elem.Name or "?"),
				Right = (hk.Key and ("[" .. KeyName(hk.Key) .. "] ") or "") .. MODE_TEXT[hk.Mode],
			})
		end
	end
	self._hkList:Sync(items)
end

function Window:SetSpectators(items)
	self._specItems = items or {}
	self:_RefreshSpectators()
end

function Window:_RefreshSpectators()
	if self._spList then
		self._spList:Sync(self._specItems)
	end
end

function Window:HitLog(richText, kind)
	if not self.LogsEnabled or not self._killList then
		return
	end
	local holder = (kind == "miss" and self._missList or self._killList).Logs
	local colors = { hit = T.Accent, kill = T.Danger, miss = T.Warning }
	local icons = { hit = "crosshair", kill = "skull", miss = "x" }
	local c = colors[kind] or T.SubText
	local row = Create("CanvasGroup", {
		Size = UDim2.fromOffset(0, 0),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundColor3 = Color3.fromRGB(14, 15, 17),
		BackgroundTransparency = 0.15,
		GroupTransparency = 1,
		LayoutOrder = NextOrder(),
		ZIndex = 5,
		Parent = holder,
	}, { Corner(6), Pad(0, 12, 0, 8) })
	local inner = Create("Frame", {
		Size = UDim2.fromOffset(0, 26),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundTransparency = 1,
		ZIndex = 6,
		Parent = row,
	}, { List(8, Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center) })
	Create("Frame", {
		Size = UDim2.fromOffset(3, 14),
		BackgroundColor3 = c,
		BorderSizePixel = 0,
		LayoutOrder = 0,
		ZIndex = 7,
		Parent = inner,
	}, { Round() })
	Icon(icons[kind] or "info", inner, 13, c, { LayoutOrder = 1, ZIndex = 7 })
	Create("TextLabel", {
		Size = UDim2.fromOffset(0, 26),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundTransparency = 1,
		RichText = true,
		Text = richText,
		FontFace = F.Mono,
		TextSize = 12,
		TextColor3 = Color3.fromRGB(225, 226, 230),
		LayoutOrder = 2,
		ZIndex = 7,
		Parent = inner,
	})
	local rows = {}
	for _, ch in ipairs(holder:GetChildren()) do
		if ch:IsA("CanvasGroup") then
			table.insert(rows, ch)
		end
	end
	table.sort(rows, function(x, y)
		return x.LayoutOrder < y.LayoutOrder
	end)
	while #rows > self.LogMax do
		table.remove(rows, 1):Destroy()
	end
	Tween(row, { GroupTransparency = 0, Size = UDim2.fromOffset(0, 26) }, 0.4, EASE)
	task.delay(self.LogDuration, function()
		if row.Parent then
			Tween(row, { GroupTransparency = 1, Size = UDim2.fromOffset(0, 0) }, 0.45, EASE).Completed:Connect(function()
				row:Destroy()
			end)
		end
	end)
end

function Window:Notify(o)
	o = o or {}
	local dur = o.Duration or 3

	local holder = Create("Frame", {
		Size = UDim2.fromOffset(0, 0),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundTransparency = 1,
		ClipsDescendants = false,
		LayoutOrder = NextOrder(),
		ZIndex = 6,
		Parent = self._notes,
	})
	local group = Create("CanvasGroup", {
		Position = UDim2.fromOffset(60, 0),
		Size = UDim2.fromOffset(0, 46),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundTransparency = 1,
		GroupTransparency = 1,
		ZIndex = 6,
		Parent = holder,
	}, { Pad(2, 2, 4, 2) })
	local card = Create("Frame", {
		Size = UDim2.fromOffset(0, 40),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundColor3 = T.Pill,
		ZIndex = 7,
		Parent = group,
	}, { Round(), Stroke(T.PillLine), Pad(0, 18, 0, 6) })
	local row = Create("Frame", {
		Size = UDim2.fromOffset(0, 40),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundTransparency = 1,
		ZIndex = 8,
		Parent = card,
	}, { List(10, Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center) })

	local badge = Create("Frame", {
		Size = UDim2.fromOffset(28, 28),
		BackgroundColor3 = Color3.fromRGB(12, 13, 15),
		LayoutOrder = 1,
		ZIndex = 9,
		Parent = row,
	}, { Round(), Stroke(T.PillLine) })
	Label({
		Text = self.Logo,
		FontFace = F.Logo,
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Center,
		Size = UDim2.fromScale(1, 1),
		ZIndex = 10,
		Parent = badge,
	})
	PillSepNotify(row, 2)
	if o.Icon then
		Icon(o.Icon, row, 15, T.Accent, { LayoutOrder = 3, ZIndex = 9 })
	end
	Label({
		Text = o.Title or self.Brand,
		FontFace = F.Bold,
		TextSize = 13,
		Size = UDim2.fromOffset(0, 40),
		AutomaticSize = Enum.AutomaticSize.X,
		LayoutOrder = 4,
		ZIndex = 9,
		Parent = row,
	})
	if o.Text and o.Text ~= "" then
		Label({
			Text = o.Text,
			TextSize = 13,
			TextColor3 = T.SubText,
			Size = UDim2.fromOffset(0, 40),
			AutomaticSize = Enum.AutomaticSize.X,
			LayoutOrder = 5,
			ZIndex = 9,
			Parent = row,
		})
	end

	local bar = Create("Frame", {
		AnchorPoint = Vector2.new(0.5, 1),
		Position = UDim2.new(0.5, 0, 1, -1),
		Size = UDim2.new(1, -48, 0, 2),
		BackgroundColor3 = T.Accent,
		BackgroundTransparency = 0.2,
		BorderSizePixel = 0,
		ZIndex = 11,
		Parent = group,
	}, { Round() })

	local ease = Enum.EasingStyle.Quint
	Tween(holder, { Size = UDim2.fromOffset(0, 46) }, 0.35, ease)
	Tween(group, { Position = UDim2.fromOffset(0, 0), GroupTransparency = 0 }, 0.5, ease)
	Tween(bar, { Size = UDim2.new(0, 0, 0, 2) }, dur, Enum.EasingStyle.Linear)
	task.delay(dur, function()
		Tween(group, { Position = UDim2.fromOffset(60, 0), GroupTransparency = 1 }, 0.4, ease)
		Tween(holder, { Size = UDim2.fromOffset(0, 0) }, 0.45, ease).Completed:Connect(function()
			holder:Destroy()
		end)
	end)
end

function Window:Destroy()
	for _, c in ipairs(self._conns) do
		c:Disconnect()
	end
	self.Gui:Destroy()
end

local HitLogger = {}

local GUN_NAMES = { "gun", "revolver", "pistol", "sheriff" }
local KNIFE_NAMES = { "knife", "blade", "murder" }

local function ToolKind(tool)
	local n = tool.Name:lower()
	for _, g in ipairs(GUN_NAMES) do
		if n:find(g, 1, true) then
			return "Gun"
		end
	end
	for _, k in ipairs(KNIFE_NAMES) do
		if n:find(k, 1, true) then
			return "Knife"
		end
	end
	return nil
end

local function BodyRegion(part)
	if not part then
		return nil
	end
	local n = part.Name:lower()
	if n:find("head") then
		return "head"
	elseif n:find("torso") or n:find("chest") or n == "humanoidrootpart" then
		return "body"
	elseif n:find("arm") or n:find("hand") then
		return "arm"
	elseif n:find("leg") or n:find("foot") then
		return "leg"
	end
	return nil
end

local function Esc(s)
	local r = tostring(s):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")
	return r
end

local GRAY = "8d8f98"

function HitLogger.Start(win)
	local lastAction = nil
	local conns = {}

	local function WindowFor(kind)
		return kind == "Knife" and 2.5 or 1.2
	end

	local function Recent()
		local a = lastAction
		if a and os.clock() - a.Time <= WindowFor(a.Kind) then
			return a
		end
		return nil
	end

	local function OnAction(tool)
		local kind = ToolKind(tool)
		if not kind then
			return
		end
		local mouse = LocalPlayer:GetMouse()
		local target = mouse and mouse.Target
		local action = {
			Time = os.clock(),
			Kind = kind,
			Tool = tool.Name,
			TargetPart = target,
			Aimed = nil,
			Hit = false,
		}
		lastAction = action
		return action
	end

	local function WatchMiss(action)
		if action.Aimed then
			task.delay(WindowFor(action.Kind), function()
				if not action.Hit and action.Aimed.Parent then
					win:HitLog(string.format(
						'Missed shot at <font color="#%s"><b>%s</b></font> <font color="#%s">(%s)</font>',
						T.Accent:ToHex(),
						Esc(action.Aimed.DisplayName),
						GRAY,
						Esc(action.Tool)
					), "miss")
				end
			end)
		end
	end

	function HitLogger.AimbotShot(plr, toolName)
		local action = {
			Time = os.clock(),
			Kind = "Gun",
			Tool = toolName or "Gun",
			TargetPart = plr and plr.Character and plr.Character:FindFirstChild("Head"),
			Aimed = plr,
			Hit = false,
		}
		lastAction = action
		WatchMiss(action)
	end

	local function HookTool(tool)
		if tool:IsA("Tool") then
			table.insert(conns, tool.Activated:Connect(function()
				OnAction(tool)
			end))
		end
	end

	local function HookCharacter(char)
		for _, t in ipairs(char:GetChildren()) do
			HookTool(t)
		end
		table.insert(conns, char.ChildAdded:Connect(HookTool))
	end

	local function LogKill(plr, a, region, dmg)
		local hex = T.Accent:ToHex()
		win:HitLog(string.format(
			'Killed <font color="#%s"><b>%s</b></font>%s with %s <font color="#%s">(%d damage)</font>',
			hex,
			Esc(plr.DisplayName),
			region and (" in the " .. region) or "",
			Esc(a.Tool),
			GRAY,
			math.floor(dmg + 0.5)
		), "kill")
	end

	local function LogHit(plr, region, dmg, left)
		local hex = T.Accent:ToHex()
		win:HitLog(string.format(
			'Hit <font color="#%s"><b>%s</b></font>%s for <font color="#%s">%d</font> damage <font color="#%s">(%d health left)</font>',
			hex,
			Esc(plr.DisplayName),
			region and (" in the " .. region) or "",
			hex,
			math.floor(dmg + 0.5),
			GRAY,
			math.floor(left + 0.5)
		), "hit")
	end

	local function WatchPlayer(plr)
		if plr == LocalPlayer then
			return
		end
		local function OnChar(char)
			local hum = char:WaitForChild("Humanoid", 10)
			if not hum then
				return
			end
			local health = hum.Health
			local logged = false

			local function RegionFor(a)
				if a.TargetPart and a.TargetPart:IsDescendantOf(char) then
					return BodyRegion(a.TargetPart)
				end
				return nil
			end

			table.insert(conns, hum.HealthChanged:Connect(function(newHealth)
				local old = health
				health = newHealth
				local dmg = old - newHealth
				if dmg <= 0 or logged then
					return
				end
				local a = Recent()
				if not a then
					return
				end
				a.Hit = true
				if newHealth <= 0 then
					logged = true
					LogKill(plr, a, RegionFor(a), dmg)
				else
					LogHit(plr, RegionFor(a), dmg, newHealth)
				end
			end))

			table.insert(conns, hum.Died:Connect(function()
				if logged then
					return
				end
				local a = Recent()
				if a then
					a.Hit = true
					logged = true
					LogKill(plr, a, RegionFor(a), math.max(health, 0) > 0 and health or hum.MaxHealth)
				end
			end))

			table.insert(conns, char.AncestryChanged:Connect(function(_, parent)
				if parent or logged then
					return
				end
				local a = Recent()
				if a and health > 0 then
					a.Hit = true
					logged = true
					LogKill(plr, a, RegionFor(a), health)
				end
			end))
		end
		if plr.Character then
			task.spawn(OnChar, plr.Character)
		end
		table.insert(conns, plr.CharacterAdded:Connect(OnChar))
	end

	if LocalPlayer.Character then
		HookCharacter(LocalPlayer.Character)
	end
	table.insert(conns, LocalPlayer.CharacterAdded:Connect(HookCharacter))
	for _, p in ipairs(Players:GetPlayers()) do
		WatchPlayer(p)
	end
	table.insert(conns, Players.PlayerAdded:Connect(WatchPlayer))

	return function()
		for _, c in ipairs(conns) do
			c:Disconnect()
		end
	end
end

local SpectatorTracker = {}

function SpectatorTracker.Start(win)
	local dead = {}
	local counter = 0
	local conns = {}
	local running = true

	local function Push()
		local items = {}
		for plr, order in pairs(dead) do
			if plr.Parent then
				table.insert(items, {
					Id = plr,
					Left = plr.DisplayName,
					Right = "@" .. plr.Name,
					RightColor = T.SubText,
					Order = order,
				})
			end
		end
		table.sort(items, function(a, b)
			return a.Order < b.Order
		end)
		win:SetSpectators(items)
	end

	local function Clear()
		if next(dead) then
			table.clear(dead)
			Push()
		end
	end

	local function LocalAlive()
		local c = LocalPlayer.Character
		local h = c and c:FindFirstChildOfClass("Humanoid")
		return h ~= nil and h.Health > 0
	end

	local function Watch(plr)
		if plr == LocalPlayer then
			return
		end
		local function OnChar(char)
			local hum = char:WaitForChild("Humanoid", 10)
			if not hum then
				return
			end
			table.insert(conns, hum.Died:Connect(function()
				if LocalAlive() and not dead[plr] then
					counter += 1
					dead[plr] = counter
					Push()
				end
			end))
		end
		if plr.Character then
			task.spawn(OnChar, plr.Character)
		end
		table.insert(conns, plr.CharacterAdded:Connect(OnChar))
	end

	local function OnLocalChar(char)
		Clear()
		local hum = char:WaitForChild("Humanoid", 10)
		if hum then
			table.insert(conns, hum.Died:Connect(Clear))
		end
	end

	for _, p in ipairs(Players:GetPlayers()) do
		Watch(p)
	end
	table.insert(conns, Players.PlayerAdded:Connect(Watch))
	table.insert(conns, Players.PlayerRemoving:Connect(function(p)
		if dead[p] then
			dead[p] = nil
			Push()
		end
	end))
	if LocalPlayer.Character then
		task.spawn(OnLocalChar, LocalPlayer.Character)
	end
	table.insert(conns, LocalPlayer.CharacterAdded:Connect(OnLocalChar))

	task.spawn(function()
		local last
		while running do
			local c = LocalPlayer.Character
			local root = c and c:FindFirstChild("HumanoidRootPart")
			if root then
				local pos = root.Position
				if last and (pos - last).Magnitude > 250 then
					Clear()
				end
				last = pos
			else
				last = nil
			end
			task.wait(0.25)
		end
	end)

	return function()
		running = false
		for _, c in ipairs(conns) do
			c:Disconnect()
		end
	end
end

UI.HitLogger = HitLogger
UI.SpectatorTracker = SpectatorTracker

return UI

end)()

pcall(function() NeverloseUI:SetAccent(Color3.fromRGB(168, 85, 247)) end)

-- ===== Lurima UI adapter: Shitaro-style API (y:window / tab:section / section:toggle ...) over NeverloseUI =====
local LurimaLib = {}
LurimaLib.pool = {}
LurimaLib.els = {}
LurimaLib.hooks = {}
local UIS_ = game:GetService("UserInputService")

local function noop() end

local KEY_ALIASES = { LeftCtrl = "LeftControl", RightCtrl = "RightControl" }
local function toKeyCode(v)
	if typeof(v) == "EnumItem" then return v end
	if type(v) == "string" and v ~= "" then
		local ok, kc = pcall(function() return Enum.KeyCode[KEY_ALIASES[v] or v] end)
		if ok then return kc end
	end
	return nil
end

-- icon names that Shitaro uses -> icons that exist in NeverloseUI (fallback is the star icon inside the UI)
local function icon(name)
	if type(name) ~= "string" then return nil end
	if NeverloseUI.Icons and NeverloseUI.Icons[name] then return name end
	return nil
end

-- ---------- element builders shared by sections and option menus ----------
-- `host` is a function returning a NeverloseUI container; sections build immediately,
-- option menus build lazily every time the dots-menu opens (specs keep the live value).
local Builder = {}
Builder.__index = Builder

local function newSpec(kind, o)
	return { kind = kind, o = o, value = o.default }
end

local function wrapElement(spec)
	local el = {}
	function el:get() return spec.value end
	function el:set(v, silent)
		spec.value = v
		if spec.live and spec.live.Set then
			pcall(spec.live.Set, spec.live, v, true)
		end
		if not silent and spec.o.callback and spec.kind ~= "button" then
			spec.o.callback(v)
		end
	end
	function el:setlist(list)
		spec.o.list = list
		if spec.live then spec.live.Options = list end
	end
	function el:refuse() end
	function el:load() end
	function el:status() end
	function el:scrub() end
	function el:modes() end
	el.spec = spec
	return el
end

local function buildSpec(container, spec)
	local o = spec.o
	local live
	local function cb(v)
		spec.value = v
		if o.callback then o.callback(v) end
	end
	if spec.kind == "toggle" then
		live = container:AddToggle({
			Name = o.name, Default = spec.value and true or false, Flag = nil,
			Callback = cb,
			Settings = spec.options and spec.options.settings or nil,
		})
	elseif spec.kind == "slider" then
		live = container:AddSlider({
			Name = o.name, Min = o.min, Max = o.max,
			Default = spec.value or o.min, Increment = o.step or 1,
			Suffix = (o.suffix ~= "" and o.suffix) or nil,
			Callback = cb,
		})
	elseif spec.kind == "combo" then
		local list = o.list or {}
		local def = spec.value
		if o.multi then
			if type(def) ~= "table" then def = def and { def } or {} end
		else
			if type(def) == "table" then def = def[1] end
			if def == nil then def = list[1] end
		end
		live = container:AddDropdown({
			Name = o.name, Options = list, Default = def, Multi = o.multi,
			Callback = cb,
		})
	elseif spec.kind == "color" then
		live = container:AddColorPicker({
			Name = o.name, Default = spec.value or Color3.new(1, 1, 1),
			Callback = cb,
		})
	elseif spec.kind == "keybind" then
		live = container:AddKeybind({
			Name = o.name, Default = toKeyCode(spec.value),
			Callback = function() if o.press then o.press() end end,
			Changed = function(k) spec.value = k and k.Name or nil; if o.callback then o.callback(spec.value) end end,
		})
	elseif spec.kind == "button" then
		live = container:AddButton({ Name = o.name, Callback = function() if o.callback then o.callback() end end })
	elseif spec.kind == "label" then
		live = container:AddLabel(spec.value or o.name or "")
	elseif spec.kind == "input" then
		live = container:AddTextbox({
			Name = o.name, Default = spec.value or "", Placeholder = o.hint or "",
			Callback = function(t) spec.value = t; if o.callback then o.callback(t) end end,
		})
	end
	spec.live = live
	return live
end

function Builder:_add(kind, o)
	o = o or {}
	local spec = newSpec(kind, o)
	local el = wrapElement(spec)
	if kind == "toggle" then
		spec.value = o.default and true or false
		if o.options then
			spec.options = LurimaLib._newOptions()
			el.options = spec.options
		end
	elseif kind == "label" then
		spec.value = o.name
	elseif kind == "input" then
		spec.value = o.default or ""
	end
	if self._lazy then
		-- inside an option menu: built when the menu is opened
		self._specs[#self._specs + 1] = spec
	else
		buildSpec(self._container, spec)
	end
	-- run the initial callback so internal state matches the UI defaults (what Shitaro's own lib does)
	if kind ~= "button" and kind ~= "label" and kind ~= "keybind" and o.callback then
		local init = spec.value
		if kind == "toggle" and init ~= true then init = nil end
		if init ~= nil then task.spawn(function() pcall(o.callback, init) end) end
	end
	return el
end

for _, kind in ipairs({ "toggle", "slider", "combo", "color", "keybind", "button", "label", "input" }) do
	Builder[kind] = function(self, o) return self:_add(kind, o) end
end
function Builder:player() return wrapElement(newSpec("label", {})) end
function Builder:divider() end

function LurimaLib._newOptions()
	local opt = setmetatable({ _lazy = true, _specs = {} }, Builder)
	opt.settings = function(sub)
		for _, spec in ipairs(opt._specs) do
			-- rebuild with the current value, nested options are not supported by the dots menu
			pcall(buildSpec, sub, spec)
		end
	end
	return opt
end

-- ---------- gallery (image list) ----------
local function thumbOf(item, kind)
	local id = item.id or item.Id or item.assetId or item.asset or item.value
	if type(item) == "table" and item.image then return item.image end
	if id then
		if kind == "AvatarHeadShot" then
			return ("rbxthumb://type=AvatarHeadShot&id=%s&w=150&h=150"):format(tostring(id))
		elseif kind == "BundleThumbnail" then
			return ("rbxthumb://type=BundleThumbnail&id=%s&w=150&h=150"):format(tostring(id))
		end
		return ("rbxthumb://type=Asset&id=%s&w=150&h=150"):format(tostring(id))
	end
	return ""
end

local function newGallery(group, o)
	local g = { items = o.list or {}, selected = {}, o = o }
	local Players = game:GetService("Players")
	local frame = Instance.new("Frame")
	frame.BackgroundTransparency = 1
	frame.Size = UDim2.new(1, 0, 0, (o.height or 250) + 40)
	frame.LayoutOrder = 9999
	local search = Instance.new("TextBox")
	search.PlaceholderText = "search"
	search.Text = ""
	search.ClearTextOnFocus = false
	search.Size = UDim2.new(1, -20, 0, 26)
	search.Position = UDim2.fromOffset(10, 4)
	search.BackgroundColor3 = Color3.fromRGB(30, 31, 36)
	search.TextColor3 = Color3.fromRGB(230, 230, 235)
	search.PlaceholderColor3 = Color3.fromRGB(120, 122, 130)
	search.Font = Enum.Font.Gotham
	search.TextSize = 13
	search.Parent = frame
	Instance.new("UICorner", search).CornerRadius = UDim.new(0, 6)
	local scroll = Instance.new("ScrollingFrame")
	scroll.Position = UDim2.fromOffset(6, 36)
	scroll.Size = UDim2.new(1, -12, 1, -40)
	scroll.BackgroundTransparency = 1
	scroll.BorderSizePixel = 0
	scroll.ScrollBarThickness = 3
	scroll.CanvasSize = UDim2.new()
	scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
	scroll.Parent = frame
	local grid = Instance.new("UIGridLayout")
	local cell = o.cell or 74
	grid.CellSize = UDim2.fromOffset(cell, cell + 18)
	grid.CellPadding = UDim2.fromOffset(6, 6)
	grid.SortOrder = Enum.SortOrder.LayoutOrder
	grid.Parent = scroll
	local empty = Instance.new("TextLabel")
	empty.BackgroundTransparency = 1
	empty.Size = UDim2.new(1, 0, 0, 24)
	empty.Position = UDim2.fromOffset(0, 40)
	empty.Text = o.empty or ""
	empty.TextColor3 = Color3.fromRGB(120, 122, 130)
	empty.Font = Enum.Font.Gotham
	empty.TextSize = 12
	empty.Parent = frame
	local buttons = {}

	local function nameOf(it) return tostring(it.name or it.Name or it.label or it.id or it) end
	local function keyOf(it) return tostring(it.id or it.Id or it.key or it.name or it.Name or it) end
	local function paint()
		for key, b in pairs(buttons) do
			local st = b:FindFirstChildOfClass("UIStroke")
			if st then st.Color = g.selected[key] and Color3.fromRGB(0, 170, 255) or Color3.fromRGB(45, 46, 52) end
		end
	end
	local function fire()
		if not o.callback then return end
		local out = {}
		for k in pairs(g.selected) do out[#out + 1] = k end
		table.sort(out)
		if o.multi then o.callback(out) else o.callback(out[1]) end
	end
	local function rebuild()
		for _, b in pairs(buttons) do b:Destroy() end
		table.clear(buttons)
		empty.Visible = #g.items == 0
		local q = string.lower(search.Text)
		for i, it in ipairs(g.items) do
			if type(it) ~= "table" then it = { name = tostring(it), id = it } end
			local nm = nameOf(it)
			if q == "" or string.find(string.lower(nm), q, 1, true) then
				local key = keyOf(it)
				local b = Instance.new("TextButton")
				b.Text = ""
				b.LayoutOrder = i
				b.BackgroundColor3 = Color3.fromRGB(24, 25, 29)
				b.AutoButtonColor = false
				b.Parent = scroll
				Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
				local st = Instance.new("UIStroke", b)
				st.Thickness = 1.5
				local img = Instance.new("ImageLabel")
				img.BackgroundTransparency = 1
				img.Size = UDim2.new(1, -8, 1, -26)
				img.Position = UDim2.fromOffset(4, 4)
				img.Image = thumbOf(it, o.thumb)
				img.ScaleType = Enum.ScaleType.Fit
				img.Parent = b
				local tl = Instance.new("TextLabel")
				tl.BackgroundTransparency = 1
				tl.Size = UDim2.new(1, -4, 0, 18)
				tl.Position = UDim2.new(0, 2, 1, -20)
				tl.Text = nm
				tl.TextTruncate = Enum.TextTruncate.AtEnd
				tl.TextColor3 = Color3.fromRGB(200, 202, 210)
				tl.Font = Enum.Font.Gotham
				tl.TextSize = 11
				tl.Parent = b
				buttons[key] = b
				b.Activated:Connect(function()
					if o.multi then
						g.selected[key] = not g.selected[key] or nil
					else
						local was = g.selected[key]
						table.clear(g.selected)
						if not was or o.reset == false then g.selected[key] = true end
					end
					paint()
					fire()
				end)
				b.MouseButton2Click:Connect(function()
					local ctx = o.context or (o.action and o.action.callback)
					if ctx then
						local m = UIS_:GetMouseLocation()
						pcall(ctx, key, m.X, m.Y, true, it)
					end
				end)
			end
		end
		paint()
	end
	search:GetPropertyChangedSignal("Text"):Connect(rebuild)
	rebuild()

	-- attach to the group's item frame
	local host = group.Items or (group.Box and group.Box:FindFirstChildWhichIsA("Frame"))
	frame.Parent = host

	function g:setdata(list) g.items = list or {}; rebuild() end
	function g:setdefault(v)
		table.clear(g.selected)
		if type(v) == "table" then for _, k in ipairs(v) do g.selected[tostring(k)] = true end
		elseif v ~= nil then g.selected[tostring(v)] = true end
		paint()
	end
	function g:set(v) g:setdefault(v); fire() end
	function g:get()
		local out = {}
		for k in pairs(g.selected) do out[#out + 1] = k end
		table.sort(out)
		if o.multi then return out end
		return out[1]
	end
	function g:refresh() rebuild() end
	function g:clear() table.clear(g.selected); paint() end
	function g:all()
		for _, it in ipairs(g.items) do g.selected[keyOf(type(it) == "table" and it or { id = it })] = true end
		paint(); fire()
	end
	function g:search(q) search.Text = q or "" end
	if o.default ~= nil then g:setdefault(o.default) end
	return g
end

-- ---------- sections / tabs / window ----------
local Section = setmetatable({}, { __index = Builder })
Section.__index = Section

local Tab = {}
Tab.__index = Tab

function Tab:section(o)
	o = o or {}
	local group = self._tab:AddGroup(o.name or "SECTION", (o.side == "right") and "Right" or "Left")
	return setmetatable({ _container = group, _group = group }, Section)
end

function Tab:gallery(o)
	local side = (o.side == "right") and "Right" or "Left"
	local group = self._tab:AddGroup(o.name or "LIST", side)
	return newGallery(group, o)
end

function Tab:sub(o)
	local disp = LurimaLib.tabMap[o and o.name] or (o and o.name)
	return LurimaLib.tabs[disp] or self
end
function Tab:clone() return setmetatable({}, { __index = function() return noop end }) end
function Tab:setopen() end
Tab.page = { Visible = true }

local Win = {}
Win.__index = Win

-- Shitaro menu names -> Lurima tabs (all seven are created up-front, in this order)
LurimaLib.order = {
	{ "Combat", "crosshair" }, { "ESP", "eye" }, { "Play", "play" }, { "Target", "target" },
	{ "Visual", "sparkles" }, { "Animations", "activity" }, { "Emotions", "smile" },
}
LurimaLib.tabMap = { game = "Combat", player = "Play", target = "Target", visuals = "Visual", animations = "Animations", emotes = "Emotions" }
LurimaLib.tabs = {}

function Win:_ensure()
	if self._made then return end
	self._made = true
	for _, d in ipairs(LurimaLib.order) do
		local t = self._cat:AddTab(d[1], icon(d[2]) or "star")
		LurimaLib.tabs[d[1]] = setmetatable({ _tab = t, name = d[1] }, Tab)
	end
end

function Win:tab(o)
	o = o or {}
	self:_ensure()
	local disp = LurimaLib.tabMap[o.name] or LurimaLib.tabMap[string.lower(tostring(o.name))] or o.name
	return LurimaLib.tabs[disp] or self._unused
end
function Win:toggle() self._win:SetVisible(not self._win.Visible) end
function Win:setbind() end

function LurimaLib:window(o)
	if self._w then return self._w end
	local win = NeverloseUI:CreateWindow({
		Brand = "Lurima", Logo = "LU", Game = "Murder Mystery 2", SubText = "Lifetime",
		ToggleKey = toKeyCode(o and o.bind) or Enum.KeyCode.Insert,
	})
	self._win = win
	local w = setmetatable({ _win = win, _cat = win:AddCategory("Lurima") }, Win)
	w._unused = setmetatable({ _tab = nil }, { __index = function() return function() return setmetatable({}, { __index = function() return noop end }) end end })
	w:_ensure()
	self._w = w
	return w
end

function LurimaLib:notify(o)
	o = o or {}
	if self._win then
		pcall(function()
			self._win:Notify({ Title = o.title or "Lurima", Content = o.text or "", Duration = o.life or 4 })
		end)
	end
end
function LurimaLib:popup() end
function LurimaLib:ask() return nil end
function LurimaLib:unload()
	if self._win then pcall(function() self._win:Destroy() end) end
end
function LurimaLib:hook(name, kind, get, set) LurimaLib.hooks[name] = { get = get, set = set } end
function LurimaLib:freeze() return "" end
function LurimaLib:thaw() return {} end
function LurimaLib:apply() end
-- any other call the Shitaro code makes on the library becomes a no-op instead of an error
setmetatable(LurimaLib, { __index = function(_, k) if type(k) == "string" and k:sub(1, 2) ~= "__" then return noop end end })


-- ===== Mobile open/close button (CrackHub style: round 46px, gradient, white stroke, draggable) — letter "L", purple =====
local function LurimaMobileButton(toggleFn)
	local UIS = game:GetService("UserInputService")
	if not UIS.TouchEnabled then return end
	local parent
	pcall(function() parent = (gethui and gethui()) or game:GetService("CoreGui") end)
	if not parent then parent = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui") end
	local gui = Instance.new("ScreenGui")
	gui.Name = "LurimaMobileButton"
	gui.ResetOnSpawn = false
	gui.DisplayOrder = 1000
	gui.IgnoreGuiInset = true
	gui.Parent = parent
	local btn = Instance.new("TextButton")
	btn.Position = UDim2.fromOffset(16, 16)
	btn.Size = UDim2.fromOffset(46, 46)
	btn.BackgroundColor3 = Color3.new(1, 1, 1)
	btn.AutoButtonColor = false
	btn.Text = "L"
	btn.Font = Enum.Font.GothamBold
	btn.TextSize = 18
	btn.TextColor3 = Color3.new(1, 1, 1)
	btn.Parent = gui
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 23)
	local grad = Instance.new("UIGradient", btn)
	grad.Rotation = 45
	grad.Color = ColorSequence.new(Color3.fromRGB(168, 85, 247), Color3.fromRGB(109, 40, 217))
	local st = Instance.new("UIStroke", btn)
	st.Color = Color3.new(1, 1, 1)
	st.Thickness = 1.5
	st.Transparency = 0.6
	-- drag (a tap that barely moves toggles the menu)
	local dragging, startPos, startInput, moved = false, nil, nil, false
	btn.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
			dragging, moved, startInput, startPos = true, false, i.Position, btn.Position
			i.Changed:Connect(function()
				if i.UserInputState == Enum.UserInputState.End then dragging = false end
			end)
		end
	end)
	UIS.InputChanged:Connect(function(i)
		if dragging and (i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseMovement) then
			local d = i.Position - startInput
			if d.Magnitude > 6 then moved = true end
			if moved then
				btn.Position = UDim2.fromOffset(startPos.X.Offset + d.X, startPos.Y.Offset + d.Y)
			end
		end
	end)
	btn.MouseButton1Click:Connect(function()
		if not moved then pcall(toggleFn) end
	end)
	return gui
end


LurimaLib:window({ bind = "Insert" })
getgenv().LurimaUnload = function() LurimaLib:unload() end

local function __RunShitaro()

local F = {
	[0]=buffer.copy,[1]=buffer.fill,[3]=buffer.readi8,[6]=coroutine.yield,[8]=xpcall,
	[10]=rawget,[11]=ipairs,[12]=string.char,[13]=select,[15]=buffer.readu8,[16]=buffer.readu32,
	[17]=table.insert,[20]=getfenv,[21]=buffer.len,[22]=bit32.bor,[23]=rawset,[24]=tostring,
	[25]=buffer.writei16,[29]=string.gmatch,[30]=bit32.lshift,[31]=buffer.create,[33]=string.byte,
	[34]=buffer.readi16,[36]=type,[37]=coroutine.close,[39]=getmetatable,[40]=Rect.new,[41]=string.gsub,
	[42]=bit32.countrz,[43]=Vector2.new,[45]=Color3.new,[48]=buffer.readf64,[50]=buffer.fromstring,
	[51]=setmetatable,[52]=buffer.writestring,[53]=buffer.readi32,[54]=buffer.readbits,[55]=coroutine.create,
	[56]=vector.create,[57]=buffer.writei8,[59]=string.unpack,[60]=table.pack,[63]=bit32.countlz,
	[64]=unpack,[66]=assert,[67]=string.rep,[68]=buffer.writeu8,[69]=bit32.rrotate,[70]=buffer.readu16,
	[71]=error,[73]=next,[74]=string.find,[76]=typeof,[78]=table.create,[79]=coroutine.wrap,
	[83]=table.move,[85]=buffer.readf32,[87]=string.match,[88]=string.format,[89]=buffer.writeu32,
	[91]=coroutine.isyieldable,[92]=pairs,[93]=tonumber,[94]=UDim.new,[95]=buffer.tostring,
	[96]=bit32.lrotate,[97]=pcall,[98]=buffer.writei32,[99]=bit32.band,[100]=buffer.writef32,
	[101]=bit32.rshift,[102]=table.concat,[103]=UDim2.new,[104]=coroutine.resume,[105]=buffer.readstring,
	[107]=table.clear,[108]=buffer.writebits,[109]=coroutine.status,[112]=buffer.writeu16,
	[115]=buffer.writef64,[116]=string.sub,[118]=string.pack,[122]=setfenv,[123]=bit32.bxor,
	[125]=bit32.bnot,[126]=coroutine.running,
}

function F.uT(_, t, z, ...)
	local c = table.pack(...)
	table.move(c, 1, c.n, z + 1, t)
end

function F.UT(_, t)
	return unpack(t, 1, t.n)
end

local K = {
	60, 20, 7, 0.35, 26, 13, 222, 35, 0.8, 1.32, "feet", "body",
	"erratic", 55, 1.78, 2, 17, 36, false, 3.2, 18, 1.48, 1.35, "LowerTorso",
	50, 22, 15854, 0.04, 0.15, 40, "UserInputService", 1.4, 0.22, 5, "table", "IDAT",
	1.6, 4718, 10.5, 2820, "both", 255, "flung", 4, 7.5, "LeftLowerLeg", 1, "camera",
	45, 0.3, 0.28, 4259, true, 1.9, 85, 2.3, 14448, 153, 6, "frontflip",
	"core", 0.75, "Static", 0.96, 3825, 4847, "RunService", "k", 0.47, "ta", "RightWrist", 0.65,
	2.5, 0.26, "UIScale", 120, "S2PhysicsSenderRate", "forward", 10, "Humanoid", 585, "boo", 78, 15,
	65535, 32, 0.14, 16, 0.62, 3719, 4274, 118, 115, "tw", "twirl", 0.12,
	1.66, 4292, 12, "function", 0.06, "Motor6D", 4860, 2.70158, 3.1, 2158, 9907, 2147,
	300, 0.55, 4843, 0.5, 112, 6858, 900000000, 9, "Instance", 0.53, 0.9, 3.5,
	0.6, "Attachment", 2925, "CFrame", 30, 1.3, 8606, 0.42, 75, 1.5, "Head", 46,
	"RightKnee", 0.85, 0.4, 1.70158, 24, 0.34, 0.05, 65521, 0.72, 1.95, 0.45, "HumanoidDescription",
	0.37, 2067, 1086, 14, 77, 150, "IHDR", 25, 0.08, 0.95, 1.2, 0.001,
	0.46, "Root", 762, 1000000, 9e9, 0.16, 4280, 180, 2.1, "gone", 12205, 1.05,
	0, 0.1, 4826, 3, 10011, 0.36, 2791, "rl", "UpperTorso", 2.4, 3206, 0.25,
	"TextLabel", "BallSocketConstraint", 0.7, "ParticleEmitter", 28, 4.4, 0.2, 8, 3.141592653589793, 0.014, 3.4, 95,
}

local M = { cache = {} }
local R = {}

function R.load(k)
	if not M.cache[k] then
		M.cache[k] = { c = M[k]() }
	end
	return M.cache[k].c
end

local function plain(mk, ...)
	return mk(F)({ R, ... })
end

M.a = function()
	local color = Color3.new(K[47], 0, 0)
	local color2 = Color3.new(1, 1, 1)
	local color3 = Color3.fromRGB(0, K[58], 255)
	local color4 = Color3.new(0, 0, K[47])
	local tbl = { loaded = false, roles = {}, fakes = {} }
	local color5 = Color3.fromRGB
	local v = K[47]

	local set = {
		on = K[19],
		only = false,
		me = false,
		size = K[6],
		font = 2,
		box = false,
		box_type = K[63],
		box_col = { color, 1 },
		box_out = true,
		box_out_col = { Color3.new(), 1 },
		box_grd = false,
		box_grd_col = { color, color4 },
		fill = false,
		fill_col = { color, 0.5 },
		fill_grd = false,
		fill_grd_col = { color, color4 },
		name = K[19],
		name_disp = true,
		name_col = { color2, 1 },
		name_grd = false,
		name_grd_col = { color2, color },
		avatar = K[19],
		arrows = false,
		arrow_size = 42,
		arrow_dist = 260,
		arrow_col = { mur = { color5(255, K[1], K[1]), v }, shf = { color3, 1 }, inno = { color2, 1 } },
		dist = false,
		dist_col = { color2, 1 },
		dist_grd = false,
		dist_grd_col = { color2, color },
		skel = false,
	}

	set.skel_col = { color2, K[47] }
	set.glow = false
	set.glow_only = false
	set.glow_wall = K[53]
	set.glow_fill = { mur = { color, 0.5 }, shf = { color3, 0.5 }, inno = { color2, 0.5 } }
	set.glow_out = { mur = { color, 0 }, shf = { color3, 0 }, inno = { color2, K[169] } }
	set.mat = false
	set.mat_only = false
	set.mat_type = "ForceField"
	set.mat_col = { mur = color, shf = color3, inno = color2 }
	set.mat_vis = { mur = { color, 0 }, shf = { color3, 0 }, inno = { color2, 0 } }
	set.mat_occ = { mur = { color4, 0 }, shf = { color4, K[169] }, inno = { Color3.fromRGB(K[149], K[149], 77), 0 } }
	set.chrome = false
	set.flags = K[19]
	set.flag_col = { mur = { color, 1 }, shf = { color3, 1 } }
	set.flag_grd = { mur = false, shf = false }
	set.flag_grd_col = { mur = { color, Color3.fromRGB(255, 128, 0) }, shf = { color3, Color3.fromRGB(0, 255, 255) } }
	tbl.set = set
	return tbl
end

M.b = function()
	if K then
		return "iVBORw0KGgoAAAANSUhEUgAAAycAAAMnCAYAAAAkqS2pAAABN2lDQ1BBZG9iZSBSR0IgKDE5OTgpAAAokZWPv0rDUBSHvxtFxaFWCOLgcCdRUGzVwYxJW4ogWKtDkq1JQ5ViEm6uf/oQjm4dXNx9AidHwUHxCXwDxamDQ4QMBYvf9J3fORzOAaNi152GUYbzWKt205Gu58vZF2aYAoBOmKV2q3UAECdxxBjf7wiA10277jTG+38yH6ZKAyNguxtlIYgK0L/SqQYxBMygn2oQD4CpTto1EE9AqZf7G1AKcv8ASsr1fBBfgNlzPR+MOcAMcl8BTB1da4Bakg7UWe9Uy6plWdLuJkEkjweZjs4zuR+HiUoT1dFRF8jvA2AxH2w3HblWtay99X/+PRHX82Vun0cIQCw9F1lBeKEuf1UYO5PrYsdwGQ7vYXpUZLs3cLcBC7dFtlqF8hY8Dn8AwMZP/fNTP8gAAAAJcEhZcwAACxMAAAsTAQCanBgAAAXJaVRYdFhNTDpjb20uYWRvYmUueG1wAAAAAAA8P3hwYWNrZXQgYmVnaW49Iu+7vyIgaWQ9Ilc1TTBNcENlaGlIenJlU3pOVGN6a2M5ZCI/PiA8eDp4bXBtZXRhIHhtbG5zOng9ImFkb2JlOm5zOm1ldGEvIiB4OnhtcHRrPSJBZG9iZSBYTVAgQ29yZSA3LjEtYzAwMCA3OS5hODczMWI5LCAyMDIxLzA5LzA5LTAwOjM3OjM4ICAgICAgICAiPiA8cmRmOlJERiB4bWxuczpyZGY9Imh0dHA6Ly93d3cudzMub3JnLzE5OTkvMDIvMjItcmRmLXN5bnRheC1ucyMiPiA8cmRmOkRlc2NyaXB0aW9uIHJkZjphYm91dD0iIiB4bWxuczp4bXA9Imh0dHA6Ly9ucy5hZG9iZS5jb20veGFwLzEuMC8iIHhtbG5zOmRjPSJodHRwOi8vcHVybC5vcmcvZGMvZWxlbWVudHMvMS4xLyIgeG1sbnM6cGhvdG9zaG9wPSJodHRwOi8vbnMuYWRvYmUuY29tL3Bob3Rvc2hvcC8xLjAvIiB4bWxuczp4bXBNTT0iaHR0cDovL25zLmFkb2JlLmNvbS94YXAvMS4wL21tLyIgeG1sbnM6c3RFdnQ9Imh0dHA6Ly9ucy5hZG9iZS5jb20veGFwLzEuMC9zVHlwZS9SZXNvdXJjZUV2ZW50IyIgeG1wOkNyZWF0b3JUb29sPSJBZG9iZSBQaG90b3Nob3AgMjIuNSAoV2luZG93cykiIHhtcDpDcmVhdGVEYXRlPSIyMDI0LTExLTE3VDIxOjI5OjQ2KzAzOjAwIiB4bXA6TW9kaWZ5RGF0ZT0iMjAyNC0xMS0xN1QyMTozMDoxNSswMzowMCIgeG1wOk1ldGFkYXRhRGF0ZT0iMjAyNC0xMS0xN1QyMTozMDoxNSswMzowMCIgZGM6Zm9ybWF0PSJpbWFnZS9wbmciIHBob3Rvc2hvcDpDb2xvck1vZGU9IjMiIHhtcE1NOkluc3RhbmNlSUQ9InhtcC5paWQ6OTM0NWQ3YWUtNWQ0Zi1lYjQyLTgzZGMtNDViOWQ2Njc5Zjg4IiB4bXBNTTpEb2N1bWVudElEPSJhZG9iZTpkb2NpZDpwaG90b3Nob3A6NGI4NjYxZjYtYWE0NC1iYTQxLTk2NmEtNzYyYTFiYjZmYTc3IiB4bXBNTTpPcmlnaW5hbERvY3VtZW50SUQ9InhtcC5kaWQ6ZDdjZDdhOTAtYmIyYS1hMjQxLTkyNTctZGRiZTc2ZjA3ZmE2Ij4gPHhtcE1NOkhpc3Rvcnk+IDxyZGY6U2VxPiA8cmRmOmxpIHN0RXZ0OmFjdGlvbj0iY3JlYXRlZCIgc3RFdnQ6aW5zdGFuY2VJRD0ieG1wLmlpZDpkN2NkN2E5MC1iYjJhLWEyNDEtOTI1Ny1kZGJlNzZmMDdmYTYiIHN0RXZ0OndoZW49IjIwMjQtMTEtMTdUMjE6Mjk6NDYrMDM6MDAiIHN0RXZ0OnNvZnR3YXJlQWdlbnQ9IkFkb2JlIFBob3Rvc2hvcCAyMi41IChXaW5kb3dzKSIvPiA8cmRmOmxpIHN0RXZ0OmFjdGlvbj0ic2F2ZWQiIHN0RXZ0Omluc3RhbmNlSUQ9InhtcC5paWQ6OTM0NWQ3YWUtNWQ0Zi1lYjQyLTgzZGMtNDViOWQ2Njc5Zjg4IiBzdEV2dDp3aGVuPSIyMDI0LTExLTE3VDIxOjMwOjE1KzAzOjAwIiBzdEV2dDpzb2Z0d2FyZUFnZW50PSJBZG9iZSBQaG90b3Nob3AgMjIuNSAoV2luZG93cykiIHN0RXZ0OmNoYW5nZWQ9Ii8iLz4gPC9yZGY6U2VxPiA8L3htcE1NOkhpc3Rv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XCBOAAAAALhAnAAAAABwgTgBAAAA4AJxAgAAAMAF4gQAAACAC8QJAAAAABeIEwAAAAAuECcAAAAAXCBOAAAAALhAnAAAAABwgTgBAAAA4AJxAgAAAMAF4gQAAACAC8QJAAAAABeIEwAAAAAuECcAAAAAXCBOAAAAALhAnAAAAABwgTgBAAAA4AJxAgAAAMAF4gQAAACAC8QJAAAAABeIEwAAAAAuECcAAAAAXCBOAAAAALhAnAAAAABwgTgBAAAA4AJxAgAAAMAF4gQAAACAC8QJAAAAABeIEwAAAAAuECcAAAAAXCBOAAAAALhAnAAAAABwgTgBAAAA4AJxAgAAAMAF4gQAAACAC8QJAAAAABeIEwAAAAAuECcAAAAAXCBOAAAAALhAnAAAAABwgTgBAAAA4AJxAgAAAMAF4gQAAACAC8QJAAAAABeIEwAAAAAuECcAAAAAXCBOAAAAALhAnAAAAABwgTgBAAAA4AJxAgAAAMAF4gQAAACAC8QJAAAAABeIEwAAAAAuECcAAAAAXCBOAAAAALhAnAAAAABwgTgBAAAA4AJxAgAAAMAF4gQAAACAC8QJAAAAABeIEwAAAAAuECcAAAAAXCBOAAAAALjwP3rJhYpbpOZJAAAAAElFTkSuQmCC"
	end
end

M.l = function()
	local v = game
	local getService = v.GetService
	local v2 = getService
	local players = getService(v, "Players")
	local v3 = game
	local getService2 = v3.GetService
	local v4 = getService2
	local v5 = getService2(v3, K[67])
	local v6 = game
	local getService3 = v6.GetService
	local v7 = getService3
	local stats = getService3(v6, "Stats")
	local v8 = workspace
	local localPlayer = players.LocalPlayer
	local heartbeat = v5.Heartbeat
	local stepped = v5.Stepped
	local vector = Vector3.new
	local vector2 = Vector3.zero
	local clamp = math.clamp
	local max = math.max
	local min = math.min
	local abs = math.abs
	local clock = os.clock
	local tbl = {}
	tbl.drop = vector(0, -900000000, 0)
	tbl.spin = vector(0, K[115], 0)
	tbl.roll = vector(45, 37, 29)
	tbl.force = vector(K[161], K[161], 9e9)
	tbl.lift = CFrame.new(0, 0.5, 0)
	tbl.cap = 100000
	tbl.fly = 500
	tbl.far = 60
	tbl.pace = 100
	tbl.tmo = 3
	tbl.lo = 0.2
	tbl.hi = 0.8
	tbl.pad = K[33]
	tbl.mid = 1.05
	tbl.sway = K[110]
	tbl.sway_hot = K[9]
	tbl.sway_t = 0.3
	tbl.pen = 0.6
	tbl.pen_hot = 0.85
	tbl.bob = K[187]
	tbl.bob_t = 0.27
	tbl.side = 0.6
	tbl.side_t = 0.37
	tbl.parts = { "HumanoidRootPart", "UpperTorso", K[24], "Torso", "Head" }
	tbl.span = 0.12
	tbl.keep = 24
	tbl.run = K[76]
	tbl.jump = K[150]
	tbl.wall = 1.2
	tbl.rate = "60"

	local tbl2 = {
		[Enum.HumanoidStateType.Jumping] = true,
		[Enum.HumanoidStateType.Freefall] = true,
		[Enum.HumanoidStateType.FallingDown] = true,
	}

	local obj = setmetatable({}, { __mode = K[68] })
	local obj2 = setmetatable({}, { __mode = "k" })
	local flag = false
	local n = 0.1
	local n2 = -1
	local tbl3 = {}
	local raycastParams = RaycastParams.new()
	raycastParams.FilterType = Enum.RaycastFilterType.Exclude
	raycastParams.RespectCanCollide = true

	local function fn(arg)
		if arg then
			arg = arg.Character

			if arg then
				local findFirstChild = arg.FindFirstChild
				local v9 = findFirstChild
				local humanoidRootPart = findFirstChild(arg, "HumanoidRootPart")
				if humanoidRootPart then
					return humanoidRootPart
				end
				return (arg:FindFirstChild(K[131]))
			end
		end

		return arg
	end

	local function fn2(arg)
		local flag2 = arg.byp ~= nil
		if flag2 then
			local v9 = K[53]
			return arg.byp() == v9
		end
		return flag2
	end

	local function fn3(arg, arg2, arg3, arg4, arg5)
		if arg.Parent ~= players then
			return "table"
		end

		if arg.Character ~= arg2 then
			return false
		end

		if arg5.ok then
			if not arg5.ok(arg) then
				return false
			end
		end

		if arg3 then
			if arg3:IsDescendantOf(v8) then
				local flag2 = arg4 ~= nil

				if flag2 then
					flag2 = arg4.Health > 0
					if flag2 then
						return not arg4.Sit
					end
				end

				return flag2
			end

			return K[19]
		end

		return K[19]
	end

	local function fn4(arg)
		local flag2 = arg.X == arg.X

		if flag2 then
			flag2 = arg.Y == arg.Y

			if flag2 then
				flag2 = arg.Z == arg.Z

				if flag2 then
					flag2 = abs(arg.X) < 1000000

					if flag2 then
						flag2 = abs(arg.Y) < 1000000
						if flag2 then
							return abs(arg.Z) < K[160]
						end
					end
				end
			end
		end

		return flag2
	end

	local function fn5(arg)
		local v9 = vector(arg.X, 0, arg.Z)
		local magnitude = v9.Magnitude
		if magnitude > 0.001 then
			return v9 / magnitude, magnitude
		end
		return nil, 0
	end

	local n3 = 501370210

	local function fn6(arg)
		if upv3 then
			local n4 = arg % 1

			if n4 < 0.5 then
				local n5 = K[44] * n4 - K[47]
				if n5 then
					return n5
				end
			end

			return 3 - 4 * n4
		end
	end

	local function fn7()
		if not upv3 then
			return
		end

		local v9 = clock()

		if K[112] < v9 - n2 then
			n2 = v9
			local n4 = 529553188

			local function fn8()
				local serverStatsItem = stats.Network.ServerStatsItem
				n4 = 1106550119
				return serverStatsItem["Data Ping"]:GetValue() / 1000
			end

			n4 = 435837076
			local ok, result = pcall(fn8)

			if ok then
				if type(result) == "number" then
					if result > 0 then
						n = clamp(result, 0.02, 0.5)
						return clamp(n * 2 + tbl.pad, tbl.lo, tbl.hi)
					end
				end

				error("devirt: buffer.readu8 failed: offset 379896027..379896028 out of range 414809 (at 62:77)")
			else
				local n5 = 424687200

				local function fn9()
					if upv3 then
						return localPlayer["** xp"](localPlayer) * 2
					end
				end

				n5 = 404133839
				local ok2, result2 = pcall(fn9)

				if ok2 then
					if getfenv()[""](result2) ~= "number" then
						n = clamp(nil --[[ constant not decoded ]], 0.02, 0.5)
					elseif result2 > 0 then
						n = clamp(result2, 0.02, 0.5)
					else
						n = clamp(0.1, 0.02, 0.5)
					end
				else
					n = clamp(0.1, 0.02, 0.5)
				end
			end
		end

		return clamp(n * 2 + tbl.pad, tbl.lo, tbl.hi)
	end

	local n4 = 435853430

	local function fn8(arg, arg2, arg3)
		local v9 = arg[#arg]

		if v9 then
			local magnitude = (arg3 - v9.p).Magnitude

			if magnitude > 8 then
				if K[109] * (arg2 - v9.t) < magnitude then
					table.clear(arg)
				end
			end
		end

		arg[#arg + 1] = { t = arg2, p = arg3 }

		if tbl.keep < #arg then
			table.remove(arg, 1)
		end

		return
	end

	local n5 = 443293644

	local function fn9(arg)
		local n6 = #arg
		if n6 < 3 then
			return nil, 0
		end
		local t = arg[n6].t
		local p = arg[n6].p
		local v9 = K[169]
		local n7 = 1
		local n8 = 0
		local n9 = 0
		local v10 = vector2
		local v11 = vector2
		local v12, n10, n11, n12

		if -1 <= 0 then
			if n6 >= n7 then
				while true do
					v12 = arg[n6]
					n10 = v12.t - t

					if n10 < -tbl.span then
						break
					else
						n11 = v12.p - p
						n8 += 1
						v9 += n10
						n9 += n10 * n10
						v10 += n11
						v11 += n11 * n10

						if P_1 <= 0 then
							if K_1 >= __1 then
								n6 = K_1
								continue
							end
						elseif K_1 <= __1 then
							n6 = K_1
							continue
						end

						break
					end
				end

				if not (n8 < 3) then
					n12 = n8 * n9 - v9 * v9
					if n12 < 1e-09 then
						return nil, 0
					end
					return (v11 * n8 - v10 * v9) / n12, v9 / n8
				end
			end
		elseif n6 <= n7 then
			local exitTo = nil

			while true do
				v12 = arg[n6]
				n10 = v12.t - t

				if n10 < -tbl.span then
					exitTo = 1
					break
				else
					n11 = v12.p - p
					n8 += 1
					v9 += n10
					n9 += n10 * n10
					v10 += n11
					v11 += n11 * n10

					if P_1 <= 0 then
						if K_1 >= __1 then
							n6 = K_1
							continue
						else
							exitTo = 2
							break
						end
					elseif K_1 <= __1 then
						n6 = K_1
						continue
					end

					break
				end
			end

			if exitTo == 1 then
				if not (n8 < 3) then
					n12 = n8 * n9 - v9 * v9
					if n12 < 1e-09 then
						return nil, 0
					end
					return (v11 * n8 - v10 * v9) / n12, v9 / n8
				end
			elseif exitTo == 2 then
				if not (n8 < 3) then
					n12 = n8 * n9 - v9 * v9
					if n12 < 1e-09 then
						return nil, 0
					end
					return (v11 * n8 - v10 * v9) / n12, v9 / n8
				end
			elseif not (n8 < 3) then
				n12 = n8 * n9 - v9 * v9
				if n12 < 1e-09 then
					return nil, 0
				end
				return (v11 * n8 - v10 * v9) / n12, v9 / n8
			end
		end

		return nil, 0
	end

	local function fn10(arg, arg2)
		local magnitude = arg2.Magnitude
		if magnitude < 0.25 then
			return arg2
		end
		local n6 = arg2 / magnitude
		local hit = v8:Raycast(arg, n6 * (magnitude + tbl.wall), raycastParams)
		if hit then
			return n6 * max(0, (hit.Position - arg).Magnitude - tbl.wall)
		end

		return arg2
	end

	local function fn11(arg, arg2, arg3)
		local hit = v8:Raycast(vector(arg, arg2 + 1, arg3), vector(0, -60, 0), raycastParams)

		if hit then
			local y = hit.Position.Y
			if y then
				return y
			end
		end

		return nil
	end

	n3 = 114217594

	local function fn12(arg, arg2)
		if arg2.RigType ~= Enum.HumanoidRigType.R6 then
			return arg.Size.Y * K[112] + arg2.HipHeight
		end
		return arg.Size.Y * 0.5 + K[16] + arg2.HipHeight
	end

	local function fn13(arg, arg2, arg3)
		local motion = tbl3.motion

		if type(motion) == "table" then
			if type(motion.hist) == "function" then
				if type(motion.predict) == "function" then
					local ok, result = pcall(motion.hist, arg.tp)

					if ok then
						if type(result) ~= "table" then
							return nil
						end
						local v9 = K[35]
						if type(result.t) ~= v9 then
							return nil
						end
						local n6 = #result.t
						local part = result.part
						if n6 < 10 then
							return nil
						end

						if K[170] < arg3 - result.t[n6] then
							return nil
						end

						if typeof(part) ~= "Instance" then
							return nil
						end

						if part.Parent then
							local ok2, result2, result3 = pcall(motion.predict, arg.tp, arg2)

							if ok2 then
								if typeof(result2) ~= "Vector3" then
									return nil
								end

								if result3 ~= K[13] then
									if fn4(result2) then
										return result2 + arg.root.Position - part.Position
									end
									return nil
								end

								return nil
							end

							return nil
						end

						return nil
					end

					return nil
				end
			end
		end

		return nil
	end

	n5 = 175025040

	local function fn14(arg, arg2, arg3, arg4)
		local root = arg.root
		local th = arg.th
		local position = root.Position
		local flag2, n6, v9, v10, n7, v11, v12, n8, y, n9, n10

		if arg2 then
			local v13 = fn13(arg, arg4, arg3)
			if v13 then
				return v13
			end
			flag2 = tbl2[th:GetState()] == true

			local v14, v15 = fn9(arg.tr)
			local v16, v17, moveDirection

			if v14 then
				if fn4(v14) then
					local v18

					if flag2 then
						v18 = vector
						n6 = vector(v14.X, v14.Y + v8.Gravity * v15, v14.Z)
						n6 = n6 or v14

						if fn4(n6) then
							v9, v10 = fn5(n6)

							if v9 then
								n7 = position + fn10(position, v9 * min(v10, tbl.run) * arg4)

								if n7 then
									v11 = tbl
									v12 = clamp(n6.Y, -v11.jump, tbl.jump)
									n8 = fn11(n7.X, position.Y, n7.Z)
									n8 = n8 and n8 + arg.stand
									y = position.Y

									if flag2 then
										n9 = v12 * arg4
										n10 = position.Y + n9

										if v11 then
											n9 = v8.Gravity
											y = n10 - 0.5 * n9 * arg4 * arg4

											if n8 then
												if y < n8 then
													y = n8
												end
											end
										else
											y = n10 - 0.5 * n9 * arg4 * arg4

											if n8 then
												if y < n8 then
													y = n8
												end
											end
										end
									elseif abs(v12) > 4 then
										n9 = v12 * arg4
										n10 = position.Y + n9

										if v11 then
											y = n10 - 0.5 * n9 * arg4 * arg4

											if n8 then
												if y < n8 then
													y = n8
												end
											end
										else
											y = n10 - 0.5 * n9 * arg4 * arg4

											if n8 then
												if y < n8 then
													y = n8
												end
											end
										end
									elseif n8 then
										if abs(n8 - position.Y) < 2.5 then
											y = n8
										end
									end
								else
									n7 = position
									v11 = tbl
									v12 = clamp(n6.Y, -v11.jump, tbl.jump)
									n8 = fn11(n7.X, position.Y, n7.Z)
									n8 = n8 and n8 + arg.stand
									y = position.Y

									if flag2 then
										n9 = v12 * arg4
										n10 = position.Y + n9

										if v11 then
											y = n10 - 0.5 * n9 * arg4 * arg4

											if n8 then
												if y < n8 then
													y = n8
												end
											end
										else
											y = n10 - 0.5 * n9 * arg4 * arg4

											if n8 then
												if y < n8 then
													y = n8
												end
											end
										end
									elseif abs(v12) > 4 then
										n9 = v12 * arg4
										n10 = position.Y + n9

										if v11 then
											n9 = v8.Gravity
											y = n10 - 0.5 * n9 * arg4 * arg4

											if n8 then
												if y < n8 then
													y = n8
												end
											end
										else
											y = n10 - 0.5 * n9 * arg4 * arg4

											if n8 then
												if y < n8 then
													y = n8
												end
											end
										end
									elseif n8 then
										if abs(n8 - position.Y) < 2.5 then
											y = n8
										end
									end
								end
							else
								n7 = position
								v11 = tbl
								v12 = clamp(n6.Y, -v11.jump, tbl.jump)
								n8 = fn11(n7.X, position.Y, n7.Z)
								n8 = n8 and n8 + arg.stand
								y = position.Y

								if flag2 then
									n9 = v12 * arg4
									n10 = position.Y + n9

									if v11 then
										n9 = v8.Gravity
										y = n10 - 0.5 * n9 * arg4 * arg4

										if n8 then
											if y < n8 then
												y = n8
											end
										end
									else
										y = n10 - 0.5 * n9 * arg4 * arg4

										if n8 then
											if y < n8 then
												y = n8
											end
										end
									end
								elseif abs(v12) > 4 then
									n9 = v12 * arg4
									n10 = position.Y + n9

									if v11 then
										n9 = v8.Gravity
										y = n10 - 0.5 * n9 * arg4 * arg4

										if n8 then
											if y < n8 then
												y = n8
											end
										end
									else
										y = n10 - 0.5 * n9 * arg4 * arg4

										if n8 then
											if y < n8 then
												y = n8
											end
										end
									end
								elseif n8 then
									if abs(n8 - position.Y) < 2.5 then
										y = n8
									end
								end
							end
						else
							if not upv3 then
								return
							end
							n6 = vector2
							v9, v10 = fn5(n6)

							if v9 then
								n7 = position + fn10(position, v9 * min(v10, tbl.run) * arg4)

								if n7 then
									v11 = tbl
									v12 = clamp(n6.Y, -v11.jump, tbl.jump)
									n8 = fn11(n7.X, position.Y, n7.Z)
									n8 = n8 and n8 + arg.stand
									y = position.Y

									if flag2 then
										n9 = v12 * arg4
										n10 = position.Y + n9

										if v11 then
											n9 = v8.Gravity
											y = n10 - 0.5 * n9 * arg4 * arg4

											if n8 then
												if y < n8 then
													y = n8
												end
											end
										else
											y = n10 - 0.5 * n9 * arg4 * arg4

											if n8 then
												if y < n8 then
													y = n8
												end
											end
										end
									elseif abs(v12) > 4 then
										n9 = v12 * arg4
										n10 = position.Y + n9

										if v11 then
											y = n10 - 0.5 * n9 * arg4 * arg4

											if n8 then
												if y < n8 then
													y = n8
												end
											end
										else
											y = n10 - 0.5 * n9 * arg4 * arg4

											if n8 then
												if y < n8 then
													y = n8
												end
											end
										end
									elseif n8 then
										if abs(n8 - position.Y) < 2.5 then
											y = n8
										end
									end
								else
									n7 = position
									v11 = tbl
									v12 = clamp(n6.Y, -v11.jump, tbl.jump)
									n8 = fn11(n7.X, position.Y, n7.Z)
									n8 = n8 and n8 + arg.stand
									y = position.Y

									if flag2 then
										n9 = v12 * arg4
										n10 = position.Y + n9

										if v11 then
											y = n10 - 0.5 * n9 * arg4 * arg4

											if n8 then
												if y < n8 then
													y = n8
												end
											end
										else
											y = n10 - 0.5 * n9 * arg4 * arg4

											if n8 then
												if y < n8 then
													y = n8
												end
											end
										end
									elseif abs(v12) > 4 then
										n9 = v12 * arg4
										n10 = position.Y + n9

										if v11 then
											n9 = v8.Gravity
											y = n10 - 0.5 * n9 * arg4 * arg4

											if n8 then
												if y < n8 then
													y = n8
												end
											end
										else
											y = n10 - 0.5 * n9 * arg4 * arg4

											if n8 then
												if y < n8 then
													y = n8
												end
											end
										end
									elseif n8 then
										if abs(n8 - position.Y) < 2.5 then
											y = n8
										end
									end
								end
							else
								n7 = position
								v11 = tbl
								v12 = clamp(n6.Y, -v11.jump, tbl.jump)
								n8 = fn11(n7.X, position.Y, n7.Z)
								n8 = n8 and n8 + arg.stand
								y = position.Y

								if flag2 then
									n9 = v12 * arg4
									n10 = position.Y + n9

									if v11 then
										n9 = v8.Gravity
										y = n10 - 0.5 * n9 * arg4 * arg4

										if n8 then
											if y < n8 then
												y = n8
											end
										end
									else
										y = n10 - 0.5 * n9 * arg4 * arg4

										if n8 then
											if y < n8 then
												y = n8
											end
										end
									end
								elseif abs(v12) > 4 then
									n9 = v12 * arg4
									n10 = position.Y + n9

									if v11 then
										n9 = v8.Gravity
										y = n10 - 0.5 * n9 * arg4 * arg4

										if n8 then
											if y < n8 then
												y = n8
											end
										end
									else
										y = n10 - 0.5 * n9 * arg4 * arg4

										if n8 then
											if y < n8 then
												y = n8
											end
										end
									end
								elseif n8 then
									if abs(n8 - position.Y) < 2.5 then
										y = n8
									end
								end
							end
						end

						return vector(n7.X, y, n7.Z)
					elseif abs(v14.Y) > 4 then
						v18 = vector
						n6 = vector(v14.X, v14.Y + v8.Gravity * v15, v14.Z)
						n6 = n6 or v14

						if fn4(n6) then
							v9, v10 = fn5(n6)

							if v9 then
								n7 = position + fn10(position, v9 * min(v10, tbl.run) * arg4)

								if n7 then
									v11 = tbl
									v12 = clamp(n6.Y, -v11.jump, tbl.jump)
									n8 = fn11(n7.X, position.Y, n7.Z)
									n8 = n8 and n8 + arg.stand
									y = position.Y

									if flag2 then
										n9 = v12 * arg4
										n10 = position.Y + n9

										if v11 then
											n9 = v8.Gravity
											y = n10 - 0.5 * n9 * arg4 * arg4
											if not n8 then
												return vector(n7.X, y, n7.Z)
											end

											if not (y < n8) then
												return vector(n7.X, y, n7.Z)
											end

											y = n8
											return vector(n7.X, y, n7.Z)
										else
											y = n10 - 0.5 * n9 * arg4 * arg4
											if not n8 then
												return vector(n7.X, y, n7.Z)
											end

											if not (y < n8) then
												return vector(n7.X, y, n7.Z)
											end

											y = n8
											return vector(n7.X, y, n7.Z)
										end
									else
										if not (abs(v12) > 4) then
											if n8 then
												if abs(n8 - position.Y) < 2.5 then
													y = n8
												end
											end

											return vector(n7.X, y, n7.Z)
										end

										n9 = v12 * arg4
										n10 = position.Y + n9

										if v11 then
											y = n10 - 0.5 * n9 * arg4 * arg4
											if not n8 then
												return vector(n7.X, y, n7.Z)
											end

											if not (y < n8) then
												return vector(n7.X, y, n7.Z)
											end

											y = n8
											return vector(n7.X, y, n7.Z)
										else
											y = n10 - 0.5 * n9 * arg4 * arg4
											if not n8 then
												return vector(n7.X, y, n7.Z)
											end

											if not (y < n8) then
												return vector(n7.X, y, n7.Z)
											end

											y = n8
											return vector(n7.X, y, n7.Z)
										end
									end
								else
									n7 = position
									v11 = tbl
									v12 = clamp(n6.Y, -v11.jump, tbl.jump)
									n8 = fn11(n7.X, position.Y, n7.Z)
									n8 = n8 and n8 + arg.stand
									y = position.Y

									if flag2 then
										n9 = v12 * arg4
										n10 = position.Y + n9

										if v11 then
											y = n10 - 0.5 * n9 * arg4 * arg4
											if not n8 then
												return vector(n7.X, y, n7.Z)
											end

											if not (y < n8) then
												return vector(n7.X, y, n7.Z)
											end

											y = n8
											return vector(n7.X, y, n7.Z)
										else
											y = n10 - 0.5 * n9 * arg4 * arg4
											if not n8 then
												return vector(n7.X, y, n7.Z)
											end

											if not (y < n8) then
												return vector(n7.X, y, n7.Z)
											end

											y = n8
											return vector(n7.X, y, n7.Z)
										end
									else
										if not (abs(v12) > 4) then
											if n8 then
												if abs(n8 - position.Y) < 2.5 then
													y = n8
												end
											end

											return vector(n7.X, y, n7.Z)
										end

										n9 = v12 * arg4
										n10 = position.Y + n9

										if v11 then
											n9 = v8.Gravity
											y = n10 - 0.5 * n9 * arg4 * arg4
											if not n8 then
												return vector(n7.X, y, n7.Z)
											end

											if not (y < n8) then
												return vector(n7.X, y, n7.Z)
											end

											y = n8
											return vector(n7.X, y, n7.Z)
										else
											y = n10 - 0.5 * n9 * arg4 * arg4
											if not n8 then
												return vector(n7.X, y, n7.Z)
											end

											if not (y < n8) then
												return vector(n7.X, y, n7.Z)
											end

											y = n8
											return vector(n7.X, y, n7.Z)
										end
									end
								end
							else
								n7 = position
								v11 = tbl
								v12 = clamp(n6.Y, -v11.jump, tbl.jump)
								n8 = fn11(n7.X, position.Y, n7.Z)
								n8 = n8 and n8 + arg.stand
								y = position.Y

								if flag2 then
									n9 = v12 * arg4
									n10 = position.Y + n9

									if v11 then
										n9 = v8.Gravity
										y = n10 - 0.5 * n9 * arg4 * arg4
										if not n8 then
											return vector(n7.X, y, n7.Z)
										end

										if not (y < n8) then
											return vector(n7.X, y, n7.Z)
										end

										y = n8
										return vector(n7.X, y, n7.Z)
									else
										y = n10 - 0.5 * n9 * arg4 * arg4
										if not n8 then
											return vector(n7.X, y, n7.Z)
										end

										if not (y < n8) then
											return vector(n7.X, y, n7.Z)
										end

										y = n8
										return vector(n7.X, y, n7.Z)
									end
								else
									if not (abs(v12) > 4) then
										if n8 then
											if abs(n8 - position.Y) < 2.5 then
												y = n8
											end
										end

										return vector(n7.X, y, n7.Z)
									end

									n9 = v12 * arg4
									n10 = position.Y + n9

									if v11 then
										n9 = v8.Gravity
										y = n10 - 0.5 * n9 * arg4 * arg4
										if not n8 then
											return vector(n7.X, y, n7.Z)
										end

										if not (y < n8) then
											return vector(n7.X, y, n7.Z)
										end

										y = n8
										return vector(n7.X, y, n7.Z)
									else
										y = n10 - 0.5 * n9 * arg4 * arg4
										if not n8 then
											return vector(n7.X, y, n7.Z)
										end

										if not (y < n8) then
											return vector(n7.X, y, n7.Z)
										end

										y = n8
										return vector(n7.X, y, n7.Z)
									end
								end
							end
						elseif upv3 then
							n6 = vector2
							v9, v10 = fn5(n6)

							if v9 then
								n7 = position + fn10(position, v9 * min(v10, tbl.run) * arg4)

								if n7 then
									v11 = tbl
									v12 = clamp(n6.Y, -v11.jump, tbl.jump)
									n8 = fn11(n7.X, position.Y, n7.Z)
									n8 = n8 and n8 + arg.stand
									y = position.Y

									if flag2 then
										n9 = v12 * arg4
										n10 = position.Y + n9

										if v11 then
											n9 = v8.Gravity
											y = n10 - 0.5 * n9 * arg4 * arg4
											if not n8 then
												return vector(n7.X, y, n7.Z)
											end

											if not (y < n8) then
												return vector(n7.X, y, n7.Z)
											end

											y = n8
											return vector(n7.X, y, n7.Z)
										else
											y = n10 - 0.5 * n9 * arg4 * arg4
											if not n8 then
												return vector(n7.X, y, n7.Z)
											end

											if not (y < n8) then
												return vector(n7.X, y, n7.Z)
											end

											y = n8
											return vector(n7.X, y, n7.Z)
										end
									else
										if not (abs(v12) > 4) then
											if n8 then
												if abs(n8 - position.Y) < 2.5 then
													y = n8
												end
											end

											return vector(n7.X, y, n7.Z)
										end

										n9 = v12 * arg4
										n10 = position.Y + n9

										if v11 then
											y = n10 - 0.5 * n9 * arg4 * arg4
											if not n8 then
												return vector(n7.X, y, n7.Z)
											end

											if not (y < n8) then
												return vector(n7.X, y, n7.Z)
											end

											y = n8
											return vector(n7.X, y, n7.Z)
										else
											y = n10 - 0.5 * n9 * arg4 * arg4
											if not n8 then
												return vector(n7.X, y, n7.Z)
											end

											if not (y < n8) then
												return vector(n7.X, y, n7.Z)
											end

											y = n8
											return vector(n7.X, y, n7.Z)
										end
									end
								else
									n7 = position
									v11 = tbl
									v12 = clamp(n6.Y, -v11.jump, tbl.jump)
									n8 = fn11(n7.X, position.Y, n7.Z)
									n8 = n8 and n8 + arg.stand
									y = position.Y

									if flag2 then
										n9 = v12 * arg4
										n10 = position.Y + n9

										if v11 then
											y = n10 - 0.5 * n9 * arg4 * arg4
											if not n8 then
												return vector(n7.X, y, n7.Z)
											end

											if not (y < n8) then
												return vector(n7.X, y, n7.Z)
											end

											y = n8
											return vector(n7.X, y, n7.Z)
										else
											y = n10 - 0.5 * n9 * arg4 * arg4
											if not n8 then
												return vector(n7.X, y, n7.Z)
											end

											if not (y < n8) then
												return vector(n7.X, y, n7.Z)
											end

											y = n8
											return vector(n7.X, y, n7.Z)
										end
									else
										if not (abs(v12) > 4) then
											if n8 then
												if abs(n8 - position.Y) < 2.5 then
													y = n8
												end
											end

											return vector(n7.X, y, n7.Z)
										end

										n9 = v12 * arg4
										n10 = position.Y + n9

										if v11 then
											n9 = v8.Gravity
											y = n10 - 0.5 * n9 * arg4 * arg4
											if not n8 then
												return vector(n7.X, y, n7.Z)
											end

											if not (y < n8) then
												return vector(n7.X, y, n7.Z)
											end

											y = n8
											return vector(n7.X, y, n7.Z)
										else
											y = n10 - 0.5 * n9 * arg4 * arg4
											if not n8 then
												return vector(n7.X, y, n7.Z)
											end

											if not (y < n8) then
												return vector(n7.X, y, n7.Z)
											end

											y = n8
											return vector(n7.X, y, n7.Z)
										end
									end
								end
							else
								n7 = position
								v11 = tbl
								v12 = clamp(n6.Y, -v11.jump, tbl.jump)
								n8 = fn11(n7.X, position.Y, n7.Z)
								n8 = n8 and n8 + arg.stand
								y = position.Y

								if flag2 then
									n9 = v12 * arg4
									n10 = position.Y + n9

									if v11 then
										n9 = v8.Gravity
										y = n10 - 0.5 * n9 * arg4 * arg4
										if not n8 then
											return vector(n7.X, y, n7.Z)
										end

										if not (y < n8) then
											return vector(n7.X, y, n7.Z)
										end

										y = n8
										return vector(n7.X, y, n7.Z)
									else
										y = n10 - 0.5 * n9 * arg4 * arg4
										if not n8 then
											return vector(n7.X, y, n7.Z)
										end

										if not (y < n8) then
											return vector(n7.X, y, n7.Z)
										end

										y = n8
										return vector(n7.X, y, n7.Z)
									end
								else
									if not (abs(v12) > 4) then
										if n8 then
											if abs(n8 - position.Y) < 2.5 then
												y = n8
											end
										end

										return vector(n7.X, y, n7.Z)
									end

									n9 = v12 * arg4
									n10 = position.Y + n9

									if v11 then
										n9 = v8.Gravity
										y = n10 - 0.5 * n9 * arg4 * arg4
										if not n8 then
											return vector(n7.X, y, n7.Z)
										end

										if not (y < n8) then
											return vector(n7.X, y, n7.Z)
										end

										y = n8
										return vector(n7.X, y, n7.Z)
									else
										y = n10 - 0.5 * n9 * arg4 * arg4
										if not n8 then
											return vector(n7.X, y, n7.Z)
										end

										if not (y < n8) then
											return vector(n7.X, y, n7.Z)
										end

										y = n8
										return vector(n7.X, y, n7.Z)
									end
								end
							end
						end
					else
						n6 = v14

						if not fn4(n6) then
							if not upv3 then
								return
							end
							n6 = vector2
						end

						v16, v17 = fn5(n6)

						if v16 then
							n7 = position + fn10(position, v16 * min(v17, tbl.run) * arg4)

							if n7 then
								v11 = tbl
								v12 = clamp(n6.Y, -v11.jump, tbl.jump)
								n8 = fn11(n7.X, position.Y, n7.Z)
								n8 = n8 and n8 + arg.stand
								y = position.Y

								if flag2 then
									n9 = v12 * arg4
									n10 = position.Y + n9

									if v11 then
										n9 = v8.Gravity
										y = n10 - 0.5 * n9 * arg4 * arg4
										if not n8 then
											return vector(n7.X, y, n7.Z)
										end

										if not (y < n8) then
											return vector(n7.X, y, n7.Z)
										end

										y = n8
										return vector(n7.X, y, n7.Z)
									else
										y = n10 - 0.5 * n9 * arg4 * arg4
										if not n8 then
											return vector(n7.X, y, n7.Z)
										end

										if not (y < n8) then
											return vector(n7.X, y, n7.Z)
										end

										y = n8
										return vector(n7.X, y, n7.Z)
									end
								else
									if not (abs(v12) > 4) then
										if n8 then
											if abs(n8 - position.Y) < 2.5 then
												y = n8
											end
										end

										return vector(n7.X, y, n7.Z)
									end

									n9 = v12 * arg4
									n10 = position.Y + n9

									if v11 then
										n9 = v8.Gravity
										y = n10 - 0.5 * n9 * arg4 * arg4
										if not n8 then
											return vector(n7.X, y, n7.Z)
										end

										if not (y < n8) then
											return vector(n7.X, y, n7.Z)
										end

										y = n8
										return vector(n7.X, y, n7.Z)
									else
										y = n10 - 0.5 * n9 * arg4 * arg4
										if not n8 then
											return vector(n7.X, y, n7.Z)
										end

										if not (y < n8) then
											return vector(n7.X, y, n7.Z)
										end

										y = n8
										return vector(n7.X, y, n7.Z)
									end
								end
							else
								n7 = position
								v11 = tbl
								v12 = clamp(n6.Y, -v11.jump, tbl.jump)
								n8 = fn11(n7.X, position.Y, n7.Z)
								n8 = n8 and n8 + arg.stand
								y = position.Y

								if flag2 then
									n9 = v12 * arg4
									n10 = position.Y + n9

									if v11 then
										n9 = v8.Gravity
										y = n10 - 0.5 * n9 * arg4 * arg4
										if not n8 then
											return vector(n7.X, y, n7.Z)
										end

										if not (y < n8) then
											return vector(n7.X, y, n7.Z)
										end

										y = n8
										return vector(n7.X, y, n7.Z)
									else
										y = n10 - 0.5 * n9 * arg4 * arg4
										if not n8 then
											return vector(n7.X, y, n7.Z)
										end

										if not (y < n8) then
											return vector(n7.X, y, n7.Z)
										end

										y = n8
										return vector(n7.X, y, n7.Z)
									end
								else
									if not (abs(v12) > 4) then
										if n8 then
											if abs(n8 - position.Y) < 2.5 then
												y = n8
											end
										end

										return vector(n7.X, y, n7.Z)
									end

									n9 = v12 * arg4
									n10 = position.Y + n9

									if v11 then
										n9 = v8.Gravity
										y = n10 - 0.5 * n9 * arg4 * arg4
										if not n8 then
											return vector(n7.X, y, n7.Z)
										end

										if not (y < n8) then
											return vector(n7.X, y, n7.Z)
										end

										y = n8
										return vector(n7.X, y, n7.Z)
									else
										y = n10 - 0.5 * n9 * arg4 * arg4
										if not n8 then
											return vector(n7.X, y, n7.Z)
										end

										if not (y < n8) then
											return vector(n7.X, y, n7.Z)
										end

										y = n8
										return vector(n7.X, y, n7.Z)
									end
								end
							end
						else
							n7 = position
							v11 = tbl
							v12 = clamp(n6.Y, -v11.jump, tbl.jump)
							n8 = fn11(n7.X, position.Y, n7.Z)
							n8 = n8 and n8 + arg.stand
							y = position.Y

							if flag2 then
								n9 = v12 * arg4
								n10 = position.Y + n9

								if v11 then
									n9 = v8.Gravity
									y = n10 - 0.5 * n9 * arg4 * arg4
									if not n8 then
										return vector(n7.X, y, n7.Z)
									end

									if not (y < n8) then
										return vector(n7.X, y, n7.Z)
									end

									y = n8
									return vector(n7.X, y, n7.Z)
								else
									y = n10 - 0.5 * n9 * arg4 * arg4
									if not n8 then
										return vector(n7.X, y, n7.Z)
									end

									if not (y < n8) then
										return vector(n7.X, y, n7.Z)
									end

									y = n8
									return vector(n7.X, y, n7.Z)
								end
							else
								if not (abs(v12) > 4) then
									if n8 then
										if abs(n8 - position.Y) < 2.5 then
											y = n8
										end
									end

									return vector(n7.X, y, n7.Z)
								end

								n9 = v12 * arg4
								n10 = position.Y + n9

								if v11 then
									n9 = v8.Gravity
									y = n10 - 0.5 * n9 * arg4 * arg4
									if not n8 then
										return vector(n7.X, y, n7.Z)
									end

									if not (y < n8) then
										return vector(n7.X, y, n7.Z)
									end

									y = n8
									return vector(n7.X, y, n7.Z)
								else
									y = n10 - 0.5 * n9 * arg4 * arg4
									if not n8 then
										return vector(n7.X, y, n7.Z)
									end

									if not (y < n8) then
										return vector(n7.X, y, n7.Z)
									end

									y = n8
									return vector(n7.X, y, n7.Z)
								end
							end
						end
					end
				else
					moveDirection = th.MoveDirection
					n6 = vector(moveDirection.X, 0, moveDirection.Z) * th.WalkSpeed

					if not fn4(n6) then
						if not upv3 then
							return
						end
						n6 = vector2
					end

					v16, v17 = fn5(n6)

					if v16 then
						n7 = position + fn10(position, v16 * min(v17, tbl.run) * arg4)

						if n7 then
							v11 = tbl
							v12 = clamp(n6.Y, -v11.jump, tbl.jump)
							n8 = fn11(n7.X, position.Y, n7.Z)
							n8 = n8 and n8 + arg.stand
							y = position.Y

							if flag2 then
								n9 = v12 * arg4
								n10 = position.Y + n9

								if v11 then
									n9 = v8.Gravity
									y = n10 - 0.5 * n9 * arg4 * arg4
									if not n8 then
										return vector(n7.X, y, n7.Z)
									end

									if not (y < n8) then
										return vector(n7.X, y, n7.Z)
									end

									y = n8
									return vector(n7.X, y, n7.Z)
								else
									y = n10 - 0.5 * n9 * arg4 * arg4
									if not n8 then
										return vector(n7.X, y, n7.Z)
									end

									if not (y < n8) then
										return vector(n7.X, y, n7.Z)
									end

									y = n8
									return vector(n7.X, y, n7.Z)
								end
							else
								if not (abs(v12) > 4) then
									if n8 then
										if abs(n8 - position.Y) < 2.5 then
											y = n8
										end
									end

									return vector(n7.X, y, n7.Z)
								end

								n9 = v12 * arg4
								n10 = position.Y + n9

								if v11 then
									n9 = v8.Gravity
									y = n10 - 0.5 * n9 * arg4 * arg4
									if not n8 then
										return vector(n7.X, y, n7.Z)
									end

									if not (y < n8) then
										return vector(n7.X, y, n7.Z)
									end

									y = n8
									return vector(n7.X, y, n7.Z)
								else
									y = n10 - 0.5 * n9 * arg4 * arg4
									if not n8 then
										return vector(n7.X, y, n7.Z)
									end

									if not (y < n8) then
										return vector(n7.X, y, n7.Z)
									end

									y = n8
									return vector(n7.X, y, n7.Z)
								end
							end
						else
							n7 = position
							v11 = tbl
							v12 = clamp(n6.Y, -v11.jump, tbl.jump)
							n8 = fn11(n7.X, position.Y, n7.Z)
							n8 = n8 and n8 + arg.stand
							y = position.Y

							if flag2 then
								n9 = v12 * arg4
								n10 = position.Y + n9

								if v11 then
									n9 = v8.Gravity
									y = n10 - 0.5 * n9 * arg4 * arg4
									if not n8 then
										return vector(n7.X, y, n7.Z)
									end

									if not (y < n8) then
										return vector(n7.X, y, n7.Z)
									end

									y = n8
									return vector(n7.X, y, n7.Z)
								else
									y = n10 - 0.5 * n9 * arg4 * arg4
									if not n8 then
										return vector(n7.X, y, n7.Z)
									end

									if not (y < n8) then
										return vector(n7.X, y, n7.Z)
									end

									y = n8
									return vector(n7.X, y, n7.Z)
								end
							else
								if not (abs(v12) > 4) then
									if n8 then
										if abs(n8 - position.Y) < 2.5 then
											y = n8
										end
									end

									return vector(n7.X, y, n7.Z)
								end

								n9 = v12 * arg4
								n10 = position.Y + n9

								if v11 then
									n9 = v8.Gravity
									y = n10 - 0.5 * n9 * arg4 * arg4
									if not n8 then
										return vector(n7.X, y, n7.Z)
									end

									if not (y < n8) then
										return vector(n7.X, y, n7.Z)
									end

									y = n8
									return vector(n7.X, y, n7.Z)
								else
									y = n10 - 0.5 * n9 * arg4 * arg4
									if not n8 then
										return vector(n7.X, y, n7.Z)
									end

									if not (y < n8) then
										return vector(n7.X, y, n7.Z)
									end

									y = n8
									return vector(n7.X, y, n7.Z)
								end
							end
						end
					else
						n7 = position
						v11 = tbl
						v12 = clamp(n6.Y, -v11.jump, tbl.jump)
						n8 = fn11(n7.X, position.Y, n7.Z)
						n8 = n8 and n8 + arg.stand
						y = position.Y

						if flag2 then
							n9 = v12 * arg4
							n10 = position.Y + n9

							if v11 then
								n9 = v8.Gravity
								y = n10 - 0.5 * n9 * arg4 * arg4
								if not n8 then
									return vector(n7.X, y, n7.Z)
								end

								if not (y < n8) then
									return vector(n7.X, y, n7.Z)
								end

								y = n8
								return vector(n7.X, y, n7.Z)
							else
								y = n10 - 0.5 * n9 * arg4 * arg4
								if not n8 then
									return vector(n7.X, y, n7.Z)
								end

								if not (y < n8) then
									return vector(n7.X, y, n7.Z)
								end

								y = n8
								return vector(n7.X, y, n7.Z)
							end
						else
							if not (abs(v12) > 4) then
								if n8 then
									if abs(n8 - position.Y) < 2.5 then
										y = n8
									end
								end

								return vector(n7.X, y, n7.Z)
							end

							n9 = v12 * arg4
							n10 = position.Y + n9

							if v11 then
								n9 = v8.Gravity
								y = n10 - 0.5 * n9 * arg4 * arg4
								if not n8 then
									return vector(n7.X, y, n7.Z)
								end

								if not (y < n8) then
									return vector(n7.X, y, n7.Z)
								end

								y = n8
								return vector(n7.X, y, n7.Z)
							else
								y = n10 - 0.5 * n9 * arg4 * arg4
								if not n8 then
									return vector(n7.X, y, n7.Z)
								end

								if not (y < n8) then
									return vector(n7.X, y, n7.Z)
								end

								y = n8
								return vector(n7.X, y, n7.Z)
							end
						end
					end
				end
			else
				moveDirection = th.MoveDirection
				n6 = vector(moveDirection.X, 0, moveDirection.Z) * th.WalkSpeed

				if not fn4(n6) then
					if not upv3 then
						return
					end
					n6 = vector2
				end

				v16, v17 = fn5(n6)

				if v16 then
					n7 = position + fn10(position, v16 * min(v17, tbl.run) * arg4)

					if n7 then
						v11 = tbl
						v12 = clamp(n6.Y, -v11.jump, tbl.jump)
						n8 = fn11(n7.X, position.Y, n7.Z)
						n8 = n8 and n8 + arg.stand
						y = position.Y

						if flag2 then
							n9 = v12 * arg4
							n10 = position.Y + n9

							if v11 then
								n9 = v8.Gravity
								y = n10 - 0.5 * n9 * arg4 * arg4
								if not n8 then
									return vector(n7.X, y, n7.Z)
								end

								if not (y < n8) then
									return vector(n7.X, y, n7.Z)
								end

								y = n8
								return vector(n7.X, y, n7.Z)
							else
								y = n10 - 0.5 * n9 * arg4 * arg4
								if not n8 then
									return vector(n7.X, y, n7.Z)
								end

								if not (y < n8) then
									return vector(n7.X, y, n7.Z)
								end

								y = n8
								return vector(n7.X, y, n7.Z)
							end
						else
							if not (abs(v12) > 4) then
								if n8 then
									if abs(n8 - position.Y) < 2.5 then
										y = n8
									end
								end

								return vector(n7.X, y, n7.Z)
							end

							n9 = v12 * arg4
							n10 = position.Y + n9

							if v11 then
								n9 = v8.Gravity
								y = n10 - 0.5 * n9 * arg4 * arg4
								if not n8 then
									return vector(n7.X, y, n7.Z)
								end

								if not (y < n8) then
									return vector(n7.X, y, n7.Z)
								end

								y = n8
								return vector(n7.X, y, n7.Z)
							else
								y = n10 - 0.5 * n9 * arg4 * arg4
								if not n8 then
									return vector(n7.X, y, n7.Z)
								end

								if not (y < n8) then
									return vector(n7.X, y, n7.Z)
								end

								y = n8
								return vector(n7.X, y, n7.Z)
							end
						end
					else
						n7 = position
						v11 = tbl
						v12 = clamp(n6.Y, -v11.jump, tbl.jump)
						n8 = fn11(n7.X, position.Y, n7.Z)
						n8 = n8 and n8 + arg.stand
						y = position.Y

						if flag2 then
							n9 = v12 * arg4
							n10 = position.Y + n9

							if v11 then
								n9 = v8.Gravity
								y = n10 - 0.5 * n9 * arg4 * arg4
								if not n8 then
									return vector(n7.X, y, n7.Z)
								end

								if not (y < n8) then
									return vector(n7.X, y, n7.Z)
								end

								y = n8
								return vector(n7.X, y, n7.Z)
							else
								y = n10 - 0.5 * n9 * arg4 * arg4
								if not n8 then
									return vector(n7.X, y, n7.Z)
								end

								if not (y < n8) then
									return vector(n7.X, y, n7.Z)
								end

								y = n8
								return vector(n7.X, y, n7.Z)
							end
						else
							if not (abs(v12) > 4) then
								if n8 then
									if abs(n8 - position.Y) < 2.5 then
										y = n8
									end
								end

								return vector(n7.X, y, n7.Z)
							end

							n9 = v12 * arg4
							n10 = position.Y + n9

							if v11 then
								n9 = v8.Gravity
								y = n10 - 0.5 * n9 * arg4 * arg4
								if not n8 then
									return vector(n7.X, y, n7.Z)
								end

								if not (y < n8) then
									return vector(n7.X, y, n7.Z)
								end

								y = n8
								return vector(n7.X, y, n7.Z)
							else
								y = n10 - 0.5 * n9 * arg4 * arg4
								if not n8 then
									return vector(n7.X, y, n7.Z)
								end

								if not (y < n8) then
									return vector(n7.X, y, n7.Z)
								end

								y = n8
								return vector(n7.X, y, n7.Z)
							end
						end
					end
				else
					n7 = position
					v11 = tbl
					v12 = clamp(n6.Y, -v11.jump, tbl.jump)
					n8 = fn11(n7.X, position.Y, n7.Z)
					n8 = n8 and n8 + arg.stand
					y = position.Y

					if flag2 then
						n9 = v12 * arg4
						n10 = position.Y + n9

						if v11 then
							n9 = v8.Gravity
							y = n10 - 0.5 * n9 * arg4 * arg4
							if not n8 then
								return vector(n7.X, y, n7.Z)
							end

							if not (y < n8) then
								return vector(n7.X, y, n7.Z)
							end

							y = n8
							return vector(n7.X, y, n7.Z)
						else
							y = n10 - 0.5 * n9 * arg4 * arg4
							if not n8 then
								return vector(n7.X, y, n7.Z)
							end

							if not (y < n8) then
								return vector(n7.X, y, n7.Z)
							end

							y = n8
							return vector(n7.X, y, n7.Z)
						end
					else
						if not (abs(v12) > 4) then
							if n8 then
								if abs(n8 - position.Y) < 2.5 then
									y = n8
								end
							end

							return vector(n7.X, y, n7.Z)
						end

						n9 = v12 * arg4
						n10 = position.Y + n9

						if v11 then
							n9 = v8.Gravity
							y = n10 - 0.5 * n9 * arg4 * arg4
							if not n8 then
								return vector(n7.X, y, n7.Z)
							end

							if not (y < n8) then
								return vector(n7.X, y, n7.Z)
							end

							y = n8
							return vector(n7.X, y, n7.Z)
						else
							y = n10 - 0.5 * n9 * arg4 * arg4
							if not n8 then
								return vector(n7.X, y, n7.Z)
							end

							if not (y < n8) then
								return vector(n7.X, y, n7.Z)
							end

							y = n8
							return vector(n7.X, y, n7.Z)
						end
					end
				end
			end
		else
			flag2 = tbl2[th:GetState()] == true
			n6 = root.AssemblyLinearVelocity

			if fn4(n6) then
				v9, v10 = fn5(n6)

				if v9 then
					n7 = position + fn10(position, v9 * min(v10, tbl.run) * arg4)

					if n7 then
						v11 = tbl
						v12 = clamp(n6.Y, -v11.jump, tbl.jump)
						n8 = fn11(n7.X, position.Y, n7.Z)
						n8 = n8 and n8 + arg.stand
						y = position.Y

						if flag2 then
							n9 = v12 * arg4
							n10 = position.Y + n9

							if v11 then
								n9 = v8.Gravity
								y = n10 - 0.5 * n9 * arg4 * arg4
								if not n8 then
									return vector(n7.X, y, n7.Z)
								end

								if not (y < n8) then
									return vector(n7.X, y, n7.Z)
								end

								y = n8
								return vector(n7.X, y, n7.Z)
							else
								y = n10 - 0.5 * n9 * arg4 * arg4
								if not n8 then
									return vector(n7.X, y, n7.Z)
								end

								if not (y < n8) then
									return vector(n7.X, y, n7.Z)
								end

								y = n8
								return vector(n7.X, y, n7.Z)
							end
						else
							if not (abs(v12) > 4) then
								if n8 then
									if abs(n8 - position.Y) < 2.5 then
										y = n8
									end
								end

								return vector(n7.X, y, n7.Z)
							end

							n9 = v12 * arg4
							n10 = position.Y + n9

							if v11 then
								y = n10 - 0.5 * n9 * arg4 * arg4
								if not n8 then
									return vector(n7.X, y, n7.Z)
								end

								if not (y < n8) then
									return vector(n7.X, y, n7.Z)
								end

								y = n8
								return vector(n7.X, y, n7.Z)
							else
								y = n10 - 0.5 * n9 * arg4 * arg4
								if not n8 then
									return vector(n7.X, y, n7.Z)
								end

								if not (y < n8) then
									return vector(n7.X, y, n7.Z)
								end

								y = n8
								return vector(n7.X, y, n7.Z)
							end
						end
					else
						n7 = position
						v11 = tbl
						v12 = clamp(n6.Y, -v11.jump, tbl.jump)
						n8 = fn11(n7.X, position.Y, n7.Z)
						n8 = n8 and n8 + arg.stand
						y = position.Y

						if flag2 then
							n9 = v12 * arg4
							n10 = position.Y + n9

							if v11 then
								y = n10 - 0.5 * n9 * arg4 * arg4
								if not n8 then
									return vector(n7.X, y, n7.Z)
								end

								if not (y < n8) then
									return vector(n7.X, y, n7.Z)
								end

								y = n8
								return vector(n7.X, y, n7.Z)
							else
								y = n10 - 0.5 * n9 * arg4 * arg4
								if not n8 then
									return vector(n7.X, y, n7.Z)
								end

								if not (y < n8) then
									return vector(n7.X, y, n7.Z)
								end

								y = n8
								return vector(n7.X, y, n7.Z)
							end
						else
							if not (abs(v12) > 4) then
								if n8 then
									if abs(n8 - position.Y) < 2.5 then
										y = n8
									end
								end

								return vector(n7.X, y, n7.Z)
							end

							n9 = v12 * arg4
							n10 = position.Y + n9

							if v11 then
								n9 = v8.Gravity
								y = n10 - 0.5 * n9 * arg4 * arg4
								if not n8 then
									return vector(n7.X, y, n7.Z)
								end

								if not (y < n8) then
									return vector(n7.X, y, n7.Z)
								end

								y = n8
								return vector(n7.X, y, n7.Z)
							else
								y = n10 - 0.5 * n9 * arg4 * arg4
								if not n8 then
									return vector(n7.X, y, n7.Z)
								end

								if not (y < n8) then
									return vector(n7.X, y, n7.Z)
								end

								y = n8
								return vector(n7.X, y, n7.Z)
							end
						end
					end
				else
					n7 = position
					v11 = tbl
					v12 = clamp(n6.Y, -v11.jump, tbl.jump)
					n8 = fn11(n7.X, position.Y, n7.Z)
					n8 = n8 and n8 + arg.stand
					y = position.Y

					if flag2 then
						n9 = v12 * arg4
						n10 = position.Y + n9

						if v11 then
							n9 = v8.Gravity
							y = n10 - 0.5 * n9 * arg4 * arg4
							if not n8 then
								return vector(n7.X, y, n7.Z)
							end

							if not (y < n8) then
								return vector(n7.X, y, n7.Z)
							end

							y = n8
							return vector(n7.X, y, n7.Z)
						else
							y = n10 - 0.5 * n9 * arg4 * arg4
							if not n8 then
								return vector(n7.X, y, n7.Z)
							end

							if not (y < n8) then
								return vector(n7.X, y, n7.Z)
							end

							y = n8
							return vector(n7.X, y, n7.Z)
						end
					else
						if not (abs(v12) > 4) then
							if n8 then
								if abs(n8 - position.Y) < 2.5 then
									y = n8
								end
							end

							return vector(n7.X, y, n7.Z)
						end

						n9 = v12 * arg4
						n10 = position.Y + n9

						if v11 then
							n9 = v8.Gravity
							y = n10 - 0.5 * n9 * arg4 * arg4
							if not n8 then
								return vector(n7.X, y, n7.Z)
							end

							if not (y < n8) then
								return vector(n7.X, y, n7.Z)
							end

							y = n8
							return vector(n7.X, y, n7.Z)
						else
							y = n10 - 0.5 * n9 * arg4 * arg4
							if not n8 then
								return vector(n7.X, y, n7.Z)
							end

							if not (y < n8) then
								return vector(n7.X, y, n7.Z)
							end

							y = n8
							return vector(n7.X, y, n7.Z)
						end
					end
				end
			elseif upv3 then
				n6 = vector2
				local v13, v14 = fn5(n6)

				if v13 then
					n7 = position + fn10(position, v13 * min(v14, tbl.run) * arg4)

					if n7 then
						v11 = tbl
						v12 = clamp(n6.Y, -v11.jump, tbl.jump)
						n8 = fn11(n7.X, position.Y, n7.Z)
						n8 = n8 and n8 + arg.stand
						y = position.Y

						if flag2 then
							n9 = v12 * arg4
							n10 = position.Y + n9

							if v11 then
								y = n10 - 0.5 * n9 * arg4 * arg4
								if not n8 then
									return vector(n7.X, y, n7.Z)
								end

								if not (y < n8) then
									return vector(n7.X, y, n7.Z)
								end

								y = n8
								return vector(n7.X, y, n7.Z)
							else
								y = n10 - 0.5 * n9 * arg4 * arg4
								if not n8 then
									return vector(n7.X, y, n7.Z)
								end

								if not (y < n8) then
									return vector(n7.X, y, n7.Z)
								end

								y = n8
								return vector(n7.X, y, n7.Z)
							end
						else
							if not (abs(v12) > 4) then
								if n8 then
									if abs(n8 - position.Y) < 2.5 then
										y = n8
									end
								end

								return vector(n7.X, y, n7.Z)
							end

							n9 = v12 * arg4
							n10 = position.Y + n9

							if v11 then
								n9 = v8.Gravity
								y = n10 - 0.5 * n9 * arg4 * arg4
								if not n8 then
									return vector(n7.X, y, n7.Z)
								end

								if not (y < n8) then
									return vector(n7.X, y, n7.Z)
								end

								y = n8
								return vector(n7.X, y, n7.Z)
							else
								y = n10 - 0.5 * n9 * arg4 * arg4
								if not n8 then
									return vector(n7.X, y, n7.Z)
								end

								if not (y < n8) then
									return vector(n7.X, y, n7.Z)
								end

								y = n8
								return vector(n7.X, y, n7.Z)
							end
						end
					else
						n7 = position
						v11 = tbl
						v12 = clamp(n6.Y, -v11.jump, tbl.jump)
						n8 = fn11(n7.X, position.Y, n7.Z)
						n8 = n8 and n8 + arg.stand
						y = position.Y

						if flag2 then
							n9 = v12 * arg4
							n10 = position.Y + n9

							if v11 then
								n9 = v8.Gravity
								y = n10 - 0.5 * n9 * arg4 * arg4
								if not n8 then
									return vector(n7.X, y, n7.Z)
								end

								if not (y < n8) then
									return vector(n7.X, y, n7.Z)
								end

								y = n8
								return vector(n7.X, y, n7.Z)
							else
								y = n10 - 0.5 * n9 * arg4 * arg4
								if not n8 then
									return vector(n7.X, y, n7.Z)
								end

								if not (y < n8) then
									return vector(n7.X, y, n7.Z)
								end

								y = n8
								return vector(n7.X, y, n7.Z)
							end
						else
							if not (abs(v12) > 4) then
								if n8 then
									if abs(n8 - position.Y) < 2.5 then
										y = n8
									end
								end

								return vector(n7.X, y, n7.Z)
							end

							n9 = v12 * arg4
							n10 = position.Y + n9

							if v11 then
								n9 = v8.Gravity
								y = n10 - 0.5 * n9 * arg4 * arg4
								if not n8 then
									return vector(n7.X, y, n7.Z)
								end

								if not (y < n8) then
									return vector(n7.X, y, n7.Z)
								end

								y = n8
								return vector(n7.X, y, n7.Z)
							else
								y = n10 - 0.5 * n9 * arg4 * arg4
								if not n8 then
									return vector(n7.X, y, n7.Z)
								end

								if not (y < n8) then
									return vector(n7.X, y, n7.Z)
								end

								y = n8
								return vector(n7.X, y, n7.Z)
							end
						end
					end
				else
					n7 = position
					v11 = tbl
					v12 = clamp(n6.Y, -v11.jump, tbl.jump)
					n8 = fn11(n7.X, position.Y, n7.Z)
					n8 = n8 and n8 + arg.stand
					y = position.Y

					if flag2 then
						n9 = v12 * arg4
						n10 = position.Y + n9

						if v11 then
							n9 = v8.Gravity
							y = n10 - 0.5 * n9 * arg4 * arg4
							if not n8 then
								return vector(n7.X, y, n7.Z)
							end

							if not (y < n8) then
								return vector(n7.X, y, n7.Z)
							end

							y = n8
							return vector(n7.X, y, n7.Z)
						else
							y = n10 - 0.5 * n9 * arg4 * arg4
							if not n8 then
								return vector(n7.X, y, n7.Z)
							end

							if not (y < n8) then
								return vector(n7.X, y, n7.Z)
							end

							y = n8
							return vector(n7.X, y, n7.Z)
						end
					else
						if not (abs(v12) > 4) then
							if n8 then
								if abs(n8 - position.Y) < 2.5 then
									y = n8
								end
							end

							return vector(n7.X, y, n7.Z)
						end

						n9 = v12 * arg4
						n10 = position.Y + n9

						if v11 then
							y = n10 - 0.5 * n9 * arg4 * arg4
							if not n8 then
								return vector(n7.X, y, n7.Z)
							end

							if not (y < n8) then
								return vector(n7.X, y, n7.Z)
							end

							y = n8
							return vector(n7.X, y, n7.Z)
						else
							y = n10 - 0.5 * n9 * arg4 * arg4
							if not n8 then
								return vector(n7.X, y, n7.Z)
							end

							if not (y < n8) then
								return vector(n7.X, y, n7.Z)
							end

							return vector(n7.X, n8, n7.Z)
						end
					end
				end
			end
		end
	end

	n4 = 183390502

	local function fn15(arg, arg2)
		local tbl4 = {}
		local v9 = arg2.CFrame:Inverse()
		local v10 = table.pack(K_1())

		if v10[1] then
			local findFirstChild = arg.FindFirstChild
			local v11 = findFirstChild
			local v12 = findFirstChild(arg, v10[3])
			local exitTo = nil

			while true do
				if v12 then
					exitTo = 1
					break
				else
					local v13 = table.pack(K_1())

					if v13[1] then
						local findFirstChild2 = arg.FindFirstChild
						local v14 = findFirstChild2
						v12 = findFirstChild2(arg, v13[3])
						continue
					end

					break
				end
			end

			if exitTo == 1 then
				local isA = v12.IsA
				local v13 = isA
				local basePart = isA(v12, "BasePart")

				while true do
					local v14

					if basePart then
						tbl4[#tbl4 + 1] = { v9 * v12.CFrame, v12.Size * K[112] }
						local v15 = table.pack(K_1())
						if not v15[1] then
							break
						end
						v14 = v15[3]
					else
						local v15 = table.pack(K_1())
						if not v15[1] then
							break
						end
						v14 = v15[3]
					end

					local exitTo2 = nil

					while true do
						local findFirstChild2 = arg.FindFirstChild
						local v15 = findFirstChild2
						v12 = findFirstChild2(arg, v14)

						if v12 then
							exitTo2 = 1
							break
						else
							local v16 = table.pack(K_1())
							if v16[1] then
								v14 = v16[3]
								continue
							end
							break
						end
					end

					if exitTo2 == 1 then
						local isA2 = v12.IsA
						local v15 = isA2
						basePart = isA2(v12, "BasePart")
						continue
					end

					break
				end
			end
		end

		return tbl4
	end

	local n6 = 429572696

	local function fn16(arg, arg2)
		local v9 = nil
		local v10 = nil
		local position = vector2

		for _, v11 in arg, v9, nil do
			local exitTo = nil

			while true do
				local n7 = arg2 * v11[1]
				local v12 = v11[2]
				local x = v12.X
				local y = v12.Y
				local z = v12.Z
				local n8 = n7.Position.Y - abs(n7.RightVector.Y) * x + abs(n7.UpVector.Y) * y + abs(n7.LookVector.Y) * z

				if v10 then
					if n8 < v10 then
						position = n7.Position
						v10 = n8
						local v13 = table.pack(K_1())
						if v13[1] then
							v11 = v13[3]
							continue
						end
					else
						exitTo = 1
						break
					end

					break
				else
					position = n7.Position
					v10 = n8
					local v13 = table.pack(K_1())
					if v13[1] then
						v11 = v13[3]
						continue
					end
					break
				end
			end

			if exitTo == 1 then
				continue
			end
			break
		end

		if v10 then
			return v10, position
		end
		return -1, position
	end

	local function ready(arg, arg2)
		if arg then
			local character = arg.Character

			if character then
				if obj[character] then
					return false
				end

				if arg2.once then
					if obj2[character] then
						return false
					end
				end

				local v9 = fn(arg)

				if fn3(arg, character, v9, character:FindFirstChildOfClass("Humanoid"), arg2) then
					if v9.Position.Magnitude < tbl.cap then
						local v10 = fn2(arg2)
						if v10 then
							return v10
						end
						return v9.AssemblyLinearVelocity.Magnitude < tbl.fly
					end

					return false
				end

				return false
			end
		end

		return false
	end

	n6 = 309924669
	tbl3.ready = ready

	local function fn17(arg, arg2, arg3)
		local state = 1
		local v9, v10, v11, n7, character, v12, v13, n8, genv, torso, tbl4, filterDescendantsInstances, v14, character2, v15, position, n9, v16, v17, v18, position2, v19, magnitude, n10, n11, n12, n13, flag2, v20, mid, swayHot, v21, v22, v23, n14, n15, swayHot2, v24, v25, character3, n16, v26, n17, v27, v28, v29, character4, n18, v30, v31, character5, n19, v32, v33, character6, v34, character7, n20, v35, n21, v36, character8, v37, character9, n22, v38, n23, v39, v40, v41, n24, n25, swayHot3, v42, n26, cframe, n27, v43, v44, n28, n29, n30, swayHot4, penHot, n31, n32, v45

		while true do
			if state == 1 then
				v9 = arg
				v10 = arg2
				v11 = arg3
				n7 = 25412268
				character = v9.Character
				v12 = fn(v9)

				if character then
					state = 307
				else
					state = 2
				end
			elseif state == 2 then
				v13 = character
				n8 = n7 + 2289485009

				if fn3(v9, character, v12, v13, v11) then
					state = 3
				else
					state = 308
				end
			elseif state == 3 then
				genv = getgenv()
				torso = character:FindFirstChild(K[177])

				if torso then
					state = 127
				else
					state = 4
				end
			elseif state == 4 then
				torso = character:FindFirstChild("Torso")

				if torso then
					state = 78
				else
					state = 5
				end
			elseif state == 5 then
				tbl4 = { tp = v9, root = v12, th = v13, tr = {}, stand = fn12(v12, v13) }
				filterDescendantsInstances = { v10.char }
				local players2, v46, v47 = players:GetPlayers()
				local v48 = table.pack(K_1())

				if v48[1] then
					state = 7
				else
					state = 6
				end
			elseif state == 6 then
				state = 11
			elseif state == 7 then
				v14 = t543_491_1[3]
				state = 8
			elseif state == 8 then
				character2 = v14.Character

				if character2 then
					state = 40
				else
					state = 9
				end
			elseif state == 9 then
				local v46 = table.pack(K_1())

				if v46[1] then
					state = 39
				else
					state = 10
				end
			elseif state == 10 then
				state = 11
			elseif state == 11 then
				raycastParams.FilterDescendantsInstances = filterDescendantsInstances
				v15 = clock()
				position = v12.Position
				n9 = v15 + tbl.tmo
				v8.CurrentCamera.CameraSubject = v12
				heartbeat:Wait()
				v16 = v15

				if v11.on() then
					state = 12
				else
					state = 293
				end
			elseif state == 12 then
				if localPlayer.Character ~= v10.char then
					state = 304
				else
					state = 13
				end
			elseif state == 13 then
				if v10.hrp.Parent then
					state = 14
				else
					state = 296
				end
			elseif state == 14 then
				if v10.hum.Health <= 0 then
					state = 303
				else
					state = 15
				end
			elseif state == 15 then
				if fn3(v9, character, v12, v13, v11) then
					state = 16
				else
					state = 239
				end
			elseif state == 16 then
				v17 = clock()
				v18 = fn2(v11)
				position2 = v12.Position
				v19 = tbl4.tr[#tbl4.tr]

				if v18 then
					state = 17
				else
					state = 241
				end
			elseif state == 17 then
				if v19 then
					state = 228
				else
					state = 18
				end
			elseif state == 18 then
				magnitude = K[169]
				fn8(tbl4.tr, v17, position2)
				n10 = position2 - position
				n11 = tbl.pace * (v17 - v16)

				if n10.Magnitude > n11 then
					state = 28
				else
					state = 19
				end
			elseif state == 19 then
				position = position2
				n12 = n8 + 306427526

				if position2.Magnitude < tbl.cap then
					state = 20
				else
					state = 263
				end
			elseif state == 20 then
				if tbl.far < (position2 - position).Magnitude then
					state = 265
				else
					state = 21
				end
			elseif state == 21 then
				if n9 <= v17 then
					state = 299
				else
					state = 22
				end
			elseif state == 22 then
				n13 = v17 - v15
				flag2 = n13 > tbl.tmo * 0.5
				v20 = fn7()
				mid = tbl.mid

				if flag2 then
					state = 23
				else
					state = 268
				end
			elseif state == 23 then
				swayHot = tbl.sway_hot

				if swayHot then
					state = 24
				else
					state = 270
				end
			elseif state == 24 then
				v21 = fn14(tbl4, v18, v17, v20 * (mid + swayHot * fn6(n13 / tbl.sway_t)))
				v22, v23 = fn5(v21 - position2)

				if v22 then
					state = 26
				else
					state = 25
				end
			elseif state == 25 then
				state = 27
			elseif state == 26 then
				if v23 > 1 then
					state = 36
				else
					state = 27
				end
			elseif state == 27 then
				n14 = vector2
				state = 255
			elseif state == 28 then
				n15 = position + n10.Unit * n11

				if n15 then
					state = 261
				else
					state = 29
				end
			elseif state == 29 then
				position = position2
				n12 = n8 + 306427526

				if position2.Magnitude < tbl.cap then
					state = 30
				else
					state = 263
				end
			elseif state == 30 then
				if tbl.far < (position2 - position).Magnitude then
					state = 265
				else
					state = 31
				end
			elseif state == 31 then
				if n9 <= v17 then
					state = 299
				else
					state = 32
				end
			elseif state == 32 then
				n13 = v17 - v15
				flag2 = n13 > tbl.tmo * 0.5
				v20 = fn7()
				mid = tbl.mid

				if flag2 then
					state = 33
				else
					state = 268
				end
			elseif state == 33 then
				swayHot2 = tbl.sway_hot

				if swayHot2 then
					state = 34
				else
					state = 270
				end
			elseif state == 34 then
				v21 = fn14(tbl4, v18, v17, v20 * (mid + swayHot2 * fn6(n13 / tbl.sway_t)))
				v22, v24 = fn5(v21 - position2)

				if v22 then
					state = 35
				else
					state = 272
				end
			elseif state == 35 then
				if v24 > 1 then
					state = 36
				else
					state = 274
				end
			elseif state == 36 then
				n14 = vector(v22.Z, K[169], -v22.X) * tbl.side * fn6(n13 / tbl.side_t + 0.5)
				n12 = n12 + 2289485009 + 2005482287

				if n14 then
					state = 38
				else
					state = 37
				end
			elseif state == 37 then
				n14 = vector2
				state = 278
			elseif state == 38 then
				state = 278
			elseif state == 39 then
				v14 = t543_513_1[3]
				state = 8
			elseif state == 40 then
				if character2 ~= v10.char then
					state = 65
				else
					state = 41
				end
			elseif state == 41 then
				local v46 = table.pack(K_1())

				if v46[1] then
					state = 43
				else
					state = 42
				end
			elseif state == 42 then
				state = 191
			elseif state == 43 then
				v25 = t533_579_1[3]
				state = 44
			elseif state == 44 then
				character3 = v25.Character

				if character3 then
					state = 48
				else
					state = 45
				end
			elseif state == 45 then
				local v46 = table.pack(K_1())

				if v46[1] then
					state = 47
				else
					state = 46
				end
			elseif state == 46 then
				state = 191
			elseif state == 47 then
				v25 = t543_633_1[3]
				state = 44
			elseif state == 48 then
				if character3 ~= v10.char then
					state = 52
				else
					state = 49
				end
			elseif state == 49 then
				local v46 = table.pack(K_1())

				if v46[1] then
					state = 51
				else
					state = 50
				end
			elseif state == 50 then
				state = 191
			elseif state == 51 then
				v25 = t533_755_1[3]
				state = 44
			elseif state == 52 then
				n16 = #filterDescendantsInstances
				state = 53
			elseif state == 53 then
				filterDescendantsInstances[n16 + 1] = character3
				local v46 = table.pack(K_1())

				if v46[1] then
					state = 55
				else
					state = 54
				end
			elseif state == 54 then
				state = 233
			elseif state == 55 then
				v26 = t525_738_1[3]
				state = 56
			elseif state == 56 then
				character3 = v26.Character

				if character3 then
					state = 60
				else
					state = 57
				end
			elseif state == 57 then
				local v46 = table.pack(K_1())

				if v46[1] then
					state = 59
				else
					state = 58
				end
			elseif state == 58 then
				state = 233
			elseif state == 59 then
				v26 = t543_791_1[3]
				state = 56
			elseif state == 60 then
				if character3 ~= v10.char then
					state = 64
				else
					state = 61
				end
			elseif state == 61 then
				local v46 = table.pack(K_1())

				if v46[1] then
					state = 63
				else
					state = 62
				end
			elseif state == 62 then
				state = 233
			elseif state == 63 then
				v26 = t533_879_1[3]
				state = 56
			elseif state == 64 then
				n16 = #filterDescendantsInstances
				state = 53
			elseif state == 65 then
				n17 = #filterDescendantsInstances
				state = 66
			elseif state == 66 then
				filterDescendantsInstances[n17 + 1] = character2
				local v46 = table.pack(K_1())

				if v46[1] then
					state = 68
				else
					state = 67
				end
			elseif state == 67 then
				state = 191
			elseif state == 68 then
				v27 = t525_566_1[3]
				state = 69
			elseif state == 69 then
				character2 = v27.Character

				if character2 then
					state = 73
				else
					state = 70
				end
			elseif state == 70 then
				local v46 = table.pack(K_1())

				if v46[1] then
					state = 72
				else
					state = 71
				end
			elseif state == 71 then
				state = 191
			elseif state == 72 then
				v27 = t543_616_1[3]
				state = 69
			elseif state == 73 then
				if character2 ~= v10.char then
					state = 77
				else
					state = 74
				end
			elseif state == 74 then
				local v46 = table.pack(K_1())

				if v46[1] then
					state = 76
				else
					state = 75
				end
			elseif state == 75 then
				state = 233
			elseif state == 76 then
				v28 = t533_740_1[3]
				state = 176
			elseif state == 77 then
				n17 = #filterDescendantsInstances
				state = 66
			elseif state == 78 then
				if torso:IsA("BasePart") then
					state = 103
				else
					state = 79
				end
			elseif state == 79 then
				torso = nil
				tbl4 = { tp = v9, root = v12, th = v13, tr = {}, stand = fn12(v12, v13) }
				filterDescendantsInstances = { v10.char }
				local players2, v46, v47 = players:GetPlayers()
				local v48 = table.pack(K_1())

				if v48[1] then
					state = 81
				else
					state = 80
				end
			elseif state == 80 then
				state = 233
			elseif state == 81 then
				v29 = t543_618_1[3]
				state = 82
			elseif state == 82 then
				character4 = v29.Character

				if character4 then
					state = 86
				else
					state = 83
				end
			elseif state == 83 then
				local v46 = table.pack(K_1())

				if v46[1] then
					state = 85
				else
					state = 84
				end
			elseif state == 84 then
				state = 233
			elseif state == 85 then
				v29 = t543_678_1[3]
				state = 82
			elseif state == 86 then
				if character4 ~= v10.char then
					state = 90
				else
					state = 87
				end
			elseif state == 87 then
				local v46 = table.pack(K_1())

				if v46[1] then
					state = 89
				else
					state = 88
				end
			elseif state == 88 then
				state = 233
			elseif state == 89 then
				v28 = t533_794_1[3]
				state = 176
			elseif state == 90 then
				n18 = #filterDescendantsInstances
				state = 91
			elseif state == 91 then
				filterDescendantsInstances[n18 + 1] = character4
				local v46 = table.pack(K_1())

				if v46[1] then
					state = 93
				else
					state = 92
				end
			elseif state == 92 then
				state = 233
			elseif state == 93 then
				v30 = t525_778_1[3]
				state = 94
			elseif state == 94 then
				character4 = v30.Character

				if character4 then
					state = 98
				else
					state = 95
				end
			elseif state == 95 then
				local v46 = table.pack(K_1())

				if v46[1] then
					state = 97
				else
					state = 96
				end
			elseif state == 96 then
				state = 233
			elseif state == 97 then
				v30 = t543_827_1[3]
				state = 94
			elseif state == 98 then
				if character4 ~= v10.char then
					state = 102
				else
					state = 99
				end
			elseif state == 99 then
				local v46 = table.pack(K_1())

				if v46[1] then
					state = 101
				else
					state = 100
				end
			elseif state == 100 then
				state = 233
			elseif state == 101 then
				v28 = t533_901_1[3]
				state = 176
			elseif state == 102 then
				n18 = #filterDescendantsInstances
				state = 91
			elseif state == 103 then
				tbl4 = { tp = v9, root = v12, th = v13, tr = {}, stand = fn12(v12, v13) }
				filterDescendantsInstances = { v10.char }
				local players2, v46, v47 = players:GetPlayers()
				local v48 = table.pack(K_1())

				if v48[1] then
					state = 105
				else
					state = 104
				end
			elseif state == 104 then
				state = 219
			elseif state == 105 then
				v31 = t543_556_1[3]
				state = 106
			elseif state == 106 then
				character5 = v31.Character

				if character5 then
					state = 110
				else
					state = 107
				end
			elseif state == 107 then
				local v46 = table.pack(K_1())

				if v46[1] then
					state = 109
				else
					state = 108
				end
			elseif state == 108 then
				state = 219
			elseif state == 109 then
				v31 = t543_601_1[3]
				state = 106
			elseif state == 110 then
				if character5 ~= v10.char then
					state = 114
				else
					state = 111
				end
			elseif state == 111 then
				local v46 = table.pack(K_1())

				if v46[1] then
					state = 113
				else
					state = 112
				end
			elseif state == 112 then
				state = 233
			elseif state == 113 then
				v28 = t533_722_1[3]
				state = 176
			elseif state == 114 then
				n19 = #filterDescendantsInstances
				state = 115
			elseif state == 115 then
				filterDescendantsInstances[n19 + 1] = character5
				local v46 = table.pack(K_1())

				if v46[1] then
					state = 117
				else
					state = 116
				end
			elseif state == 116 then
				state = 233
			elseif state == 117 then
				v32 = t525_702_1[3]
				state = 118
			elseif state == 118 then
				character5 = v32.Character

				if character5 then
					state = 122
				else
					state = 119
				end
			elseif state == 119 then
				local v46 = table.pack(K_1())

				if v46[1] then
					state = 121
				else
					state = 120
				end
			elseif state == 120 then
				state = 233
			elseif state == 121 then
				v32 = t543_762_1[3]
				state = 118
			elseif state == 122 then
				if character5 ~= v10.char then
					state = 126
				else
					state = 123
				end
			elseif state == 123 then
				local v46 = table.pack(K_1())

				if v46[1] then
					state = 125
				else
					state = 124
				end
			elseif state == 124 then
				state = 233
			elseif state == 125 then
				v28 = t533_858_1[3]
				state = 176
			elseif state == 126 then
				n19 = #filterDescendantsInstances
				state = 115
			elseif state == 127 then
				if torso:IsA("BasePart") then
					state = 173
				else
					state = 128
				end
			elseif state == 128 then
				torso = nil
				tbl4 = { tp = v9, root = v12, th = v13, tr = {}, stand = fn12(v12, v13) }
				filterDescendantsInstances = { v10.char }
				local players2, v46, v47 = players:GetPlayers()
				local v48 = table.pack(K_1())

				if v48[1] then
					state = 130
				else
					state = 129
				end
			elseif state == 129 then
				state = 219
			elseif state == 130 then
				v33 = t543_509_1[3]
				state = 131
			elseif state == 131 then
				character6 = v33.Character

				if character6 then
					state = 135
				else
					state = 132
				end
			elseif state == 132 then
				local v46 = table.pack(K_1())

				if v46[1] then
					state = 134
				else
					state = 133
				end
			elseif state == 133 then
				state = 219
			elseif state == 134 then
				v33 = t543_537_1[3]
				state = 131
			elseif state == 135 then
				if character6 ~= v10.char then
					state = 160
				else
					state = 136
				end
			elseif state == 136 then
				local v46 = table.pack(K_1())

				if v46[1] then
					state = 138
				else
					state = 137
				end
			elseif state == 137 then
				state = 233
			elseif state == 138 then
				v34 = t533_622_1[3]
				state = 139
			elseif state == 139 then
				character7 = v34.Character

				if character7 then
					state = 143
				else
					state = 140
				end
			elseif state == 140 then
				local v46 = table.pack(K_1())

				if v46[1] then
					state = 142
				else
					state = 141
				end
			elseif state == 141 then
				state = 233
			elseif state == 142 then
				v34 = t543_684_1[3]
				state = 139
			elseif state == 143 then
				if character7 ~= v10.char then
					state = 147
				else
					state = 144
				end
			elseif state == 144 then
				local v46 = table.pack(K_1())

				if v46[1] then
					state = 146
				else
					state = 145
				end
			elseif state == 145 then
				state = 233
			elseif state == 146 then
				v34 = t533_801_1[3]
				state = 139
			elseif state == 147 then
				n20 = #filterDescendantsInstances
				state = 148
			elseif state == 148 then
				filterDescendantsInstances[n20 + 1] = character7
				local v46 = table.pack(K_1())

				if v46[1] then
					state = 150
				else
					state = 149
				end
			elseif state == 149 then
				state = 233
			elseif state == 150 then
				v35 = t525_783_1[3]
				state = 151
			elseif state == 151 then
				character7 = v35.Character

				if character7 then
					state = 155
				else
					state = 152
				end
			elseif state == 152 then
				local v46 = table.pack(K_1())

				if v46[1] then
					state = 154
				else
					state = 153
				end
			elseif state == 153 then
				state = 233
			elseif state == 154 then
				v35 = t543_832_1[3]
				state = 151
			elseif state == 155 then
				if character7 ~= v10.char then
					state = 159
				else
					state = 156
				end
			elseif state == 156 then
				local v46 = table.pack(K_1())

				if v46[1] then
					state = 158
				else
					state = 157
				end
			elseif state == 157 then
				state = 233
			elseif state == 158 then
				v35 = t533_904_1[3]
				state = 151
			elseif state == 159 then
				n20 = #filterDescendantsInstances
				state = 148
			elseif state == 160 then
				n21 = #filterDescendantsInstances
				state = 161
			elseif state == 161 then
				filterDescendantsInstances[n21 + 1] = character6
				local v46 = table.pack(K_1())

				if v46[1] then
					state = 163
				else
					state = 162
				end
			elseif state == 162 then
				state = 233
			elseif state == 163 then
				v36 = t525_605_1[3]
				state = 164
			elseif state == 164 then
				character6 = v36.Character

				if character6 then
					state = 168
				else
					state = 165
				end
			elseif state == 165 then
				local v46 = table.pack(K_1())

				if v46[1] then
					state = 167
				else
					state = 166
				end
			elseif state == 166 then
				state = 233
			elseif state == 167 then
				v36 = t543_664_1[3]
				state = 164
			elseif state == 168 then
				if character6 ~= v10.char then
					state = 172
				else
					state = 169
				end
			elseif state == 169 then
				local v46 = table.pack(K_1())

				if v46[1] then
					state = 171
				else
					state = 170
				end
			elseif state == 170 then
				state = 233
			elseif state == 171 then
				v28 = t533_784_1[3]
				state = 176
			elseif state == 172 then
				n21 = #filterDescendantsInstances
				state = 161
			elseif state == 173 then
				tbl4 = { tp = v9, root = v12, th = v13, tr = {}, stand = fn12(v12, v13) }
				filterDescendantsInstances = { v10.char }
				local players2, v46, v47 = players:GetPlayers()
				local v48 = table.pack(K_1())

				if v48[1] then
					state = 175
				else
					state = 174
				end
			elseif state == 174 then
				state = 233
			elseif state == 175 then
				v28 = t543_484_1[3]
				state = 176
			elseif state == 176 then
				character8 = v28.Character

				if character8 then
					state = 180
				else
					state = 177
				end
			elseif state == 177 then
				local v46 = table.pack(K_1())

				if v46[1] then
					state = 179
				else
					state = 178
				end
			elseif state == 178 then
				state = 233
			elseif state == 179 then
				v28 = t543_503_1[3]
				state = 176
			elseif state == 180 then
				if character8 ~= v10.char then
					state = 212
				else
					state = 181
				end
			elseif state == 181 then
				local v46 = table.pack(K_1())

				if v46[1] then
					state = 183
				else
					state = 182
				end
			elseif state == 182 then
				state = 191
			elseif state == 183 then
				v37 = t533_561_1[3]
				state = 184
			elseif state == 184 then
				character9 = v37.Character

				if character9 then
					state = 188
				else
					state = 185
				end
			elseif state == 185 then
				local v46 = table.pack(K_1())

				if v46[1] then
					state = 187
				else
					state = 186
				end
			elseif state == 186 then
				state = 191
			elseif state == 187 then
				v37 = t543_608_1[3]
				state = 184
			elseif state == 188 then
				if character9 ~= v10.char then
					state = 199
				else
					state = 189
				end
			elseif state == 189 then
				local v46 = table.pack(K_1())

				if v46[1] then
					state = 198
				else
					state = 190
				end
			elseif state == 190 then
				state = 191
			elseif state == 191 then
				raycastParams.FilterDescendantsInstances = filterDescendantsInstances
				v15 = clock()
				position = v12.Position
				n9 = v15 + tbl.tmo
				v8.CurrentCamera.CameraSubject = v12
				heartbeat:Wait()
				v16 = v15

				if v11.on() then
					state = 192
				else
					state = 293
				end
			elseif state == 192 then
				if localPlayer.Character ~= v10.char then
					state = 304
				else
					state = 193
				end
			elseif state == 193 then
				if v10.hrp.Parent then
					state = 194
				else
					state = 296
				end
			elseif state == 194 then
				if v10.hum.Health <= 0 then
					state = 303
				else
					state = 195
				end
			elseif state == 195 then
				if fn3(v9, character, v12, v13, v11) then
					state = 196
				else
					state = 239
				end
			elseif state == 196 then
				v17 = clock()
				v18 = fn2(v11)
				position2 = v12.Position
				v19 = tbl4.tr[#tbl4.tr]

				if v18 then
					state = 197
				else
					state = 225
				end
			elseif state == 197 then
				if v19 then
					state = 228
				else
					state = 243
				end
			elseif state == 198 then
				v37 = t533_731_1[3]
				state = 184
			elseif state == 199 then
				n22 = #filterDescendantsInstances
				state = 200
			elseif state == 200 then
				filterDescendantsInstances[n22 + 1] = character9
				local v46 = table.pack(K_1())

				if v46[1] then
					state = 202
				else
					state = 201
				end
			elseif state == 201 then
				state = 233
			elseif state == 202 then
				v38 = t525_710_1[3]
				state = 203
			elseif state == 203 then
				character9 = v38.Character

				if character9 then
					state = 207
				else
					state = 204
				end
			elseif state == 204 then
				local v46 = table.pack(K_1())

				if v46[1] then
					state = 206
				else
					state = 205
				end
			elseif state == 205 then
				state = 233
			elseif state == 206 then
				v38 = t543_770_1[3]
				state = 203
			elseif state == 207 then
				if character9 ~= v10.char then
					state = 211
				else
					state = 208
				end
			elseif state == 208 then
				local v46 = table.pack(K_1())

				if v46[1] then
					state = 210
				else
					state = 209
				end
			elseif state == 209 then
				state = 233
			elseif state == 210 then
				v38 = t533_864_1[3]
				state = 203
			elseif state == 211 then
				n22 = #filterDescendantsInstances
				state = 200
			elseif state == 212 then
				n23 = #filterDescendantsInstances
				state = 213
			elseif state == 213 then
				filterDescendantsInstances[n23 + 1] = character8
				local v46 = table.pack(K_1())

				if v46[1] then
					state = 215
				else
					state = 214
				end
			elseif state == 214 then
				state = 219
			elseif state == 215 then
				v39 = t525_551_1[3]
				state = 216
			elseif state == 216 then
				character8 = v39.Character

				if character8 then
					state = 230
				else
					state = 217
				end
			elseif state == 217 then
				local v46 = table.pack(K_1())

				if v46[1] then
					state = 229
				else
					state = 218
				end
			elseif state == 218 then
				state = 219
			elseif state == 219 then
				raycastParams.FilterDescendantsInstances = filterDescendantsInstances
				v15 = clock()
				position = v12.Position
				n9 = v15 + tbl.tmo
				v8.CurrentCamera.CameraSubject = v12
				heartbeat:Wait()
				v16 = v15

				if v11.on() then
					state = 220
				else
					state = 293
				end
			elseif state == 220 then
				if localPlayer.Character ~= v10.char then
					state = 304
				else
					state = 221
				end
			elseif state == 221 then
				if v10.hrp.Parent then
					state = 222
				else
					state = 296
				end
			elseif state == 222 then
				if v10.hum.Health <= 0 then
					state = 303
				else
					state = 223
				end
			elseif state == 223 then
				if fn3(v9, character, v12, v13, v11) then
					state = 224
				else
					state = 239
				end
			elseif state == 224 then
				v17 = clock()
				v18 = fn2(v11)
				position2 = v12.Position
				v19 = tbl4.tr[#tbl4.tr]

				if v18 then
					state = 226
				else
					state = 225
				end
			elseif state == 225 then
				magnitude = v12.AssemblyLinearVelocity.Magnitude
				n8 = n8 + 2289485009 + 2005482287
				state = 246
			elseif state == 226 then
				if v19 then
					state = 228
				else
					state = 227
				end
			elseif state == 227 then
				magnitude = K[169]
				state = 258
			elseif state == 228 then
				magnitude = (position2 - v19.p).Magnitude / max(v17 - v19.t, 0.001)

				if magnitude then
					state = 246
				else
					state = 245
				end
			elseif state == 229 then
				v39 = t543_592_1[3]
				state = 216
			elseif state == 230 then
				if character8 ~= v10.char then
					state = 306
				else
					state = 231
				end
			elseif state == 231 then
				local v46 = table.pack(K_1())

				if v46[1] then
					state = 305
				else
					state = 232
				end
			elseif state == 232 then
				state = 233
			elseif state == 233 then
				raycastParams.FilterDescendantsInstances = filterDescendantsInstances
				v15 = clock()
				position = v12.Position
				n9 = v15 + tbl.tmo
				v8.CurrentCamera.CameraSubject = v12
				heartbeat:Wait()
				v16 = v15

				if v11.on() then
					state = 234
				else
					state = 293
				end
			elseif state == 234 then
				if localPlayer.Character ~= v10.char then
					state = 304
				else
					state = 235
				end
			elseif state == 235 then
				if v10.hrp.Parent then
					state = 236
				else
					state = 296
				end
			elseif state == 236 then
				if v10.hum.Health <= 0 then
					state = 303
				else
					state = 237
				end
			elseif state == 237 then
				v40 = fn3
				state = 238
			elseif state == 238 then
				if v40(v9, character, v12, v13, v11) then
					state = 240
				else
					state = 239
				end
			elseif state == 239 then
				return "gone"
			elseif state == 240 then
				v17 = clock()
				v18 = fn2(v11)
				position2 = v12.Position
				v41 = tbl4.tr[#tbl4.tr]

				if v18 then
					state = 242
				else
					state = 241
				end
			elseif state == 241 then
				magnitude = v12.AssemblyLinearVelocity.Magnitude
				n8 = n8 + 2289485009 + 2005482287
				state = 258
			elseif state == 242 then
				if v41 then
					state = 244
				else
					state = 243
				end
			elseif state == 243 then
				state = 245
			elseif state == 244 then
				magnitude = (position2 - v41.p).Magnitude / max(v17 - v41.t, 0.001)

				if magnitude then
					state = 258
				else
					state = 245
				end
			elseif state == 245 then
				magnitude = K[169]
				state = 246
			elseif state == 246 then
				fn8(tbl4.tr, v17, position2)
				n24 = position2 - position
				n25 = tbl.pace * (v17 - v16)

				if n24.Magnitude > n25 then
					state = 247
				else
					state = 260
				end
			elseif state == 247 then
				n15 = position + n24.Unit * n25

				if n15 then
					state = 261
				else
					state = 248
				end
			elseif state == 248 then
				position = position2
				n12 = n8 + 306427526

				if position2.Magnitude < tbl.cap then
					state = 249
				else
					state = 263
				end
			elseif state == 249 then
				if tbl.far < (position2 - position).Magnitude then
					state = 265
				else
					state = 250
				end
			elseif state == 250 then
				if n9 <= v17 then
					state = 299
				else
					state = 251
				end
			elseif state == 251 then
				n13 = v17 - v15
				flag2 = n13 > tbl.tmo * 0.5
				v20 = fn7()
				mid = tbl.mid

				if flag2 then
					state = 252
				else
					state = 268
				end
			elseif state == 252 then
				swayHot3 = tbl.sway_hot

				if swayHot3 then
					state = 253
				else
					state = 270
				end
			elseif state == 253 then
				v21 = fn14(tbl4, v18, v17, v20 * (mid + swayHot3 * fn6(n13 / tbl.sway_t)))
				v22, v42 = fn5(v21 - position2)

				if v22 then
					state = 273
				else
					state = 254
				end
			elseif state == 254 then
				n14 = vector2

				if torso then
					state = 256
				else
					state = 255
				end
			elseif state == 255 then
				state = 257
			elseif state == 256 then
				if torso.Parent then
					state = 281
				else
					state = 257
				end
			elseif state == 257 then
				n26 = K[47]
				cframe = CFrame.Angles(n13 * tbl.roll.X, n13 * tbl.roll.Y, n13 * tbl.roll.Z)
				n27 = n12 + 2289485009
				v43, v44 = fn16(v10.body, cframe)
				n28 = v21.Y + n26
				state = 284
			elseif state == 258 then
				fn8(tbl4.tr, v17, position2)
				n29 = position2 - position
				n30 = tbl.pace * (v17 - v16)

				if n29.Magnitude > n30 then
					state = 259
				else
					state = 260
				end
			elseif state == 259 then
				n15 = position + n29.Unit * n30

				if n15 then
					state = 261
				else
					state = 260
				end
			elseif state == 260 then
				position = position2
				state = 262
			elseif state == 261 then
				position = n15
				state = 262
			elseif state == 262 then
				n12 = n8 + 306427526

				if position2.Magnitude < tbl.cap then
					state = 264
				else
					state = 263
				end
			elseif state == 263 then
				obj[character] = "p"
				return "flung"
			elseif state == 264 then
				if tbl.far < (position2 - position).Magnitude then
					state = 265
				else
					state = 266
				end
			elseif state == 265 then
				if tbl.fly <= magnitude then
					state = 302
				else
					state = 266
				end
			elseif state == 266 then
				if n9 <= v17 then
					state = 299
				else
					state = 267
				end
			elseif state == 267 then
				n13 = v17 - v15
				flag2 = n13 > tbl.tmo * 0.5
				v20 = fn7()
				mid = tbl.mid

				if flag2 then
					state = 269
				else
					state = 268
				end
			elseif state == 268 then
				state = 270
			elseif state == 269 then
				swayHot4 = tbl.sway_hot

				if swayHot4 then
					state = 271
				else
					state = 270
				end
			elseif state == 270 then
				swayHot4 = tbl.sway
				state = 271
			elseif state == 271 then
				v21 = fn14(tbl4, v18, v17, v20 * (mid + swayHot4 * fn6(n13 / tbl.sway_t)))
				v22, v42 = fn5(v21 - position2)

				if v22 then
					state = 273
				else
					state = 272
				end
			elseif state == 272 then
				state = 274
			elseif state == 273 then
				if v42 > 1 then
					state = 275
				else
					state = 274
				end
			elseif state == 274 then
				state = 276
			elseif state == 275 then
				n14 = vector(v22.Z, K[169], -v22.X) * tbl.side * fn6(n13 / tbl.side_t + 0.5)
				n12 = n12 + 2289485009 + 2005482287

				if n14 then
					state = 277
				else
					state = 276
				end
			elseif state == 276 then
				n14 = vector2

				if torso then
					state = 279
				else
					state = 278
				end
			elseif state == 277 then
				if torso then
					state = 279
				else
					state = 278
				end
			elseif state == 278 then
				state = 280
			elseif state == 279 then
				if torso.Parent then
					state = 281
				else
					state = 280
				end
			elseif state == 280 then
				state = 282
			elseif state == 281 then
				n26 = torso.Position.Y + torso.Size.Y * K[112] - position2.Y

				if n26 then
					state = 283
				else
					state = 282
				end
			elseif state == 282 then
				n26 = K[47]
				state = 283
			elseif state == 283 then
				cframe = CFrame.Angles(n13 * tbl.roll.X, n13 * tbl.roll.Y, n13 * tbl.roll.Z)
				n27 = n12 + 2289485009
				v43, v44 = fn16(v10.body, cframe)
				n28 = v21.Y + n26

				if flag2 then
					state = 284
				else
					state = 285
				end
			elseif state == 284 then
				penHot = tbl.pen_hot

				if penHot then
					state = 286
				else
					state = 285
				end
			elseif state == 285 then
				penHot = tbl.pen
				state = 286
			elseif state == 286 then
				n31 = vector(v21.X + n14.X - v44.X, n28 - penHot + tbl.bob * fn6(n13 / tbl.bob_t + 0.25) - v43, v21.Z + n14.Z - v44.Z)

				if fn4(n31 - position2) then
					state = 288
				else
					state = 287
				end
			elseif state == 287 then
				n31 = position2 + vector(K[169], n26, 0)
				state = 288
			elseif state == 288 then
				v10.hrp.CFrame = CFrame.new(n31) * cframe
				v10.hrp.AssemblyLinearVelocity = tbl.drop
				v10.hrp.AssemblyAngularVelocity = tbl.spin

				if v10.wake then
					state = 289
				else
					state = 290
				end
			elseif state == 289 then
				pcall(v10.wake, v10.hrp, "NetworkIsSleeping", false)
				state = 290
			elseif state == 290 then
				genv.fling_pulse = v17
				stepped:Wait()
				n32 = n27 - 84868752

				if v10.hrp.Parent then
					state = 291
				else
					state = 292
				end
			elseif state == 291 then
				v10.hrp.AssemblyLinearVelocity = vector2
				v10.hrp.AssemblyAngularVelocity = vector2
				state = 292
			elseif state == 292 then
				heartbeat:Wait()
				n8 = n32 + 1783923513
				v16 = v17

				if v11.on() then
					state = 294
				else
					state = 293
				end
			elseif state == 293 then
				return "abort"
			elseif state == 294 then
				if localPlayer.Character ~= v10.char then
					state = 304
				else
					state = 295
				end
			elseif state == 295 then
				if v10.hrp.Parent then
					state = 297
				else
					state = 296
				end
			elseif state == 296 then
				return nil --[[ constant not decoded ]]
			elseif state == 297 then
				if v10.hum.Health <= 0 then
					state = 303
				else
					state = 298
				end
			elseif state == 298 then
				v40 = fn3
				state = 238
			elseif state == 299 then
				if v11.once then
					state = 301
				else
					state = 300
				end
			elseif state == 300 then
				return "fail"
			elseif state == 301 then
				obj2[character] = "p"
				return "fail"
			elseif state == 302 then
				obj[character] = true
				return "flung"
			elseif state == 303 then
				return "abort"
			elseif state == 304 then
				return "abort"
			elseif state == 305 then
				v28 = t533_712_1[3]
				state = 176
			elseif state == 306 then
				n23 = #filterDescendantsInstances
				state = 213
			elseif state == 307 then
				if fn3(v9, character, v12, character:FindFirstChildOfClass("Humanoid"), v11) then
					state = 313
				else
					state = 308
				end
			elseif state == 308 then
				if upv4 > 4295 then
					state = 309
				else
					state = 311
				end
			elseif state == 309 then
				v45 = K[53]
				state = 310
			elseif state == 310 then
				if v45 then
					state = 312
				else
					state = 311
				end
			elseif state == 311 then
				return "gone"
			elseif state == 312 then
				v45 = K[53]
				state = 310
			elseif state == 313 then
				getgenv()
				error("devirt: buffer.readu8 failed: offset 379964159..379964160 out of range 414809 (at 149:59)")
			end
		end
	end

	local function fn18(arg, cFrame)
		local v9 = K[47]
		local v10 = K[125]
		local children, v11, v12, v13, v14, isA, str, exitTo, v15, exitTo2, isA2

		if 1 <= 0 then
			if v9 >= v10 then
				if localPlayer.Character ~= arg.char then
					return
				end

				if arg.hrp.Parent then
					if not (arg.hum.Health <= 0) then
						arg.hrp.CFrame = cFrame

						while true do
							local hum = arg.hum
							hum:ChangeState(Enum.HumanoidStateType.GettingUp)
							local char = arg.char
							children, v11, v12 = char:GetChildren()
							local v16 = table.pack(K_2())

							if v16[1] then
								v13 = v16[3]
								v14 = v13
								isA = v13.IsA
								str = "BasePart"
								exitTo = nil

								while true do
									if isA(v14, str) then
										exitTo = 1
										break
									else
										local v17 = table.pack(K_2())

										if v17[1] then
											v13 = v17[3]
											v14 = v13
											isA = v13.IsA
											continue
										end

										break
									end
								end

								if exitTo == 1 then
									v13.AssemblyLinearVelocity = vector2
									v13.AssemblyAngularVelocity = vector2

									while true do
										local v17 = table.pack(K_2())

										if v17[1] then
											v15 = v17[3]
											exitTo2 = nil

											while true do
												isA2 = v15.IsA

												if isA2(v15, "BasePart") then
													exitTo2 = 1
													break
												else
													local v18 = table.pack(K_2())
													if v18[1] then
														v15 = v18[3]
														continue
													end
													break
												end
											end

											if exitTo2 == 1 then
												v15.AssemblyLinearVelocity = vector2
												v15.AssemblyAngularVelocity = vector2
												continue
											end

											break
										else
											break
										end
									end
								end

								task.wait()
								if (arg.hrp.Position - cFrame.Position).Magnitude < 25 then
									break
								end
							else
								task.wait()
								if (arg.hrp.Position - cFrame.Position).Magnitude < 25 then
									break
								end
							end

							if P_1 <= 0 then
								if not (K_1 >= __1) then
									return
								end
							elseif not (K_1 <= __1) then
								return
							end

							if localPlayer.Character ~= arg.char then
								return
							end

							if arg.hrp.Parent then
								if arg.hum.Health <= 0 then
									return
								end
								arg.hrp.CFrame = cFrame
								continue
							end

							return
						end

						return
					end

					return
				end

				return
			end
		elseif v9 <= v10 then
			if localPlayer.Character ~= arg.char then
				return
			end

			if arg.hrp.Parent then
				if not (arg.hum.Health <= 0) then
					arg.hrp.CFrame = cFrame

					while true do
						arg.hum:ChangeState(Enum.HumanoidStateType.GettingUp)
						children, v11, v12 = arg.char:GetChildren()
						local v16 = table.pack(K_2())

						if v16[1] then
							v13 = v16[3]
							v14 = v13
							isA = v13.IsA
							str = "BasePart"
							exitTo = nil

							while true do
								if isA(v14, str) then
									exitTo = 1
									break
								else
									local v17 = table.pack(K_2())

									if v17[1] then
										v13 = v17[3]
										v14 = v13
										isA = v13.IsA
										continue
									end

									break
								end
							end

							if exitTo == 1 then
								v13.AssemblyLinearVelocity = vector2
								v13.AssemblyAngularVelocity = vector2

								while true do
									local v17 = table.pack(K_2())

									if v17[1] then
										v15 = v17[3]
										exitTo2 = nil

										while true do
											isA2 = v15.IsA

											if isA2(v15, "BasePart") then
												exitTo2 = 1
												break
											else
												local v18 = table.pack(K_2())
												if v18[1] then
													v15 = v18[3]
													continue
												end
												break
											end
										end

										if exitTo2 == 1 then
											v15.AssemblyLinearVelocity = vector2
											v15.AssemblyAngularVelocity = vector2
											continue
										end

										break
									else
										break
									end
								end
							end

							task.wait()
							if (arg.hrp.Position - cFrame.Position).Magnitude < 25 then
								break
							end
						else
							task.wait()
							if (arg.hrp.Position - cFrame.Position).Magnitude < 25 then
								break
							end
						end

						if P_1 <= 0 then
							if not (K_1 >= __1) then
								return
							end
						elseif not (K_1 <= __1) then
							return
						end

						if localPlayer.Character ~= arg.char then
							return
						end

						if arg.hrp.Parent then
							if arg.hum.Health <= 0 then
								return
							end
							arg.hrp.CFrame = cFrame
							continue
						end

						return
					end

					return
				end

				return
			end

			return
		end
	end

	local function fn19()
		if type(getfflag) ~= "function" then
			return nil
		end

		if type(setfflag) ~= "function" then
			return nil
		end
		local ok, result = pcall(getfflag, K[77])

		if ok then
			if result ~= nil then
				local str = tostring(result)

				if upv8 then
					local num = tonumber(str)

					if num then
						if tonumber(tbl.rate) <= num then
							return nil
						end
					end

					if pcall(setfflag, "S2PhysicsSenderRate", tbl.rate) then
						return str
					end
					return nil
				end

				return
			end

			return nil
		end

		return nil
	end

	local function fn20(arg)
		if not arg then
			return
		end
		local ok, result = pcall(getfflag, "S2PhysicsSenderRate")

		if ok then
			if tostring(result) == tbl.rate then
				pcall(setfflag, K[77], arg)
				return
			end
		end

		return
	end

	tbl3.run = function()
		return nil --[[ constant not decoded ]]
	end

	return tbl3
end

M.n = function()
	return setmetatable({}, { __call = function(arg, arg2, arg3)
		if rawget(arg, arg2) == nil then
			rawset(arg, arg2, arg3)
		end

		return function(...)
			return rawget(arg, arg2)(...)
		end
		end })
end

M.c = plain(function(F, s, s, s)
	return function(s, z, z)
		local z = s[1]
		return function()
			local s = z.load("a")
			local C = z.load("b")
			local z, L, v = game:GetService("Players"), game:GetService("Workspace"), game:GetService("GuiService")
			local D = math.floor
			local T = math.tan
			local n = math.rad
			local x = math.sin
			local j = os.clock
			local A = string.sub
			local e = string.char
			local d = Color3.new().Lerp
			local c = Vector2.new
			local r = Vector3.new
			local K = Vector2.zero
			local X = z.LocalPlayer
			local y = X:FindFirstChildOfClass("PlayerGui") or X:WaitForChild("PlayerGui")
			local P = getgenv and getgenv() or _G
			local _, u = rawget(P, "shitaro_compat") == true
			if _ then
				u = y
			else
				if type(gethui) == "function" then
					local w, m = pcall(gethui)
					if w then
						u = if typeof(m) == "Instance" then m else u
					end
				end
			end
			local w = u or game:GetService("CoreGui") or y
			_ = L.CurrentCamera
			local u, m = _.WorldToViewportPoint, { frame = 0, cam = _ }
			m.vs = _.ViewportSize
			local _ = { players = z, space = L, guiservice = v }
			_.run = game:GetService("RunService")
			_.lighting = game:GetService("Lighting")
			_.lp = X
			_.genv = P
			_.black = Color3.new()
			_.white = Color3.new(1, 1, 1)
			_.wtvp = u
			_.rt = m
			local z = { Head = true, UpperTorso = true, LowerTorso = true, Torso = true, LeftUpperArm = true, LeftLowerArm = true, LeftHand = true, RightUpperArm = true, RightLowerArm = true, RightHand = true, LeftUpperLeg = true, LeftLowerLeg = true, LeftFoot = true, RightUpperLeg = true, RightLowerLeg = true, RightFoot = true, ["Left Arm"] = true, ["Right Arm"] = true, ["Left Leg"] = true, ["Right Leg"] = true }
			_.body = z
			local L = {}
			F:uT(L, 0, r(-1, -1, -1), r(-1, 1, -1), r(-1, 1, 1), r(-1, -1, 1), r(1, -1, -1), r(1, 1, -1), r(1, 1, 1), r(1, -1, 1))
			local F, X, P = { Murderer = "mur", Sheriff = "shf", Hero = "shf" }, setmetatable, { __mode = "k" }
			local E, b, U = X({}, P), setmetatable, { __mode = "k" }
			local X = b({}, U)
			local function P(b, U, W)
				b[U] = W
			end
			_.put = P
			local function b(U)
				if pcall(P, U, "Parent", w) then
					if not (U.Parent) then
						pcall(P, U, "Parent", y)
					end
				else
					pcall(P, U, "Parent", y)
				end
			end
			_.mount = function()
				if not (_.fold) then
					local y = Instance.new("Folder")
					y.Name = tostring(math.random(1000000, 9000000))
					b(y)
					_.fold = y
				end
				if not (_.gui) then
					local y = Instance.new("ScreenGui")
					y.Name = tostring(math.random(1000000, 9000000))
					y.ResetOnSpawn = false
					y.IgnoreGuiInset = true
					y.DisplayOrder = 100
					b(y)
					_.gui = y
				end
			end
			_.unmount = function()
				if _.fold then
					_.fold:Destroy()
					_.fold = nil
				end
				if _.gui then
					_.gui:Destroy()
					_.gui = nil
				end
			end
			_.share = function(y)
				local w = E[y]
				if w then
				else
					w = {}
					E[y] = w
				end
				local E = m.frame
				if w.frame ~= E then
					local b, U = s.set, y.Character
					w.frame = E
					w.char = U
					w.fake = s.fakes[y]
					w.role = F[s.roles[y.Name]] or "inno"
					w.on = b.on and U ~= nil and (y ~= _.lp or b.me)
				end
				return w
			end
			_.part = function(F)
				return F:IsA("BasePart") and F.Name ~= "HumanoidRootPart" and F.Name ~= "GlowShell"
			end
			local function F(s)
				return s.HasSkinnedMesh
			end
			_.soft = function(s)
				if s:FindFirstChildWhichIsA("WrapLayer") then
					return true
				end
				if z[s.Name] then
					return false
				end
				if s:FindFirstChildWhichIsA("Bone") then
					return true
				end
				local z, y = pcall(F, s)
				return z and y == true
			end
			_.dupe = function(F)
				local s = F.Archivable
				if not (s) then
					if not (pcall(P, F, "Archivable", true)) then
						return nil
					end
				end
				local z, y = pcall(F.Clone, F)
				if not (s) then
					pcall(P, F, "Archivable", false)
				end
				return z and y or nil
			end
			_.wave = function(F, s, z, y)
				return d(F, s, x(z * 3.1416 + j() * 2 + y * 6.283) * 0.5 + 0.5)
			end
			_.depth = function(F, s)
				if X[F] ~= s then
					X[F] = s
					pcall(P, F, "ZIndex", s)
				end
			end
			local F = {}
			for s = 1, 64, 1 do
				F[A("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/", s, s)] = s - 1
			end
			local function s(z)
				local x, j = {}, 0
				for d = 1, #z, 4 do
					local X, y = A(z, d + 2, d + 2), A(z, d + 3, d + 3)
					local P = (F[A(z, d, d)] or 0) * 262144 + (F[A(z, d + 1, d + 1)] or 0) * 4096 + (F[X] or 0) * 64 + (F[y] or 0)
					j += 1
					x[j] = e(D(P / 65536) % 256)
					if X ~= "=" then
						j += 1
						x[j] = e(D(P / 256) % 256)
					end
					if y ~= "=" then
						j += 1
						x[j] = e(P % 256)
					end
				end
				return table.concat(x)
			end
			local F
			_.arrow = function()
				if F then
					local z = F
					return z
				end
				F = ""
				if pcall(writefile, "arrow.png", s(C)) then
					local s, z = pcall(getcustomasset, "arrow.png")
					if s then
						if type(z) == "string" then
							F = z
						end
					end
				end
				local s = F
				return s
			end
			_.bounds = function(F)
				local s, z
				for C = 1, #F, 1 do
					local x = F[C]
					if x.Parent then
						C = x.Size
						if C.X ~= 0 or C.Y ~= 0 or C.Z ~= 0 then
							local F, j = C * 0.5, x.Position
							if s then
								s, z = (s:Min(j - F)), z:Max(j + F)
							else
								s, z = j - F, j + F
							end
						end
					end
				end
				if not (s) then
					return nil
				end
				return (s + z) * 0.5, z - s
			end
			_.corners = function(F, s, z)
				local C, x = m.cam, m.vs
				local j, A, e, d, X, y, P, w = x.X, x.Y, F.X, F.Y, F.Z, s.X * 0.5, s.Y * 0.5, s.Z * 0.5
				F, s = 0, 0
				for m = 1, 8, 1 do
					x = L[m]
					m = u(C, r(e + y * x.X, d + P * x.Y, X + w * x.Z))
					local C, L = m.X, m.Y
					j, A, F, s = if C < j then C else j, if L < A then L else A, if C > F then C else F, if L > s then L else s
				end
				j, A, F, s = D(j), D(A), D(F), D(s)
				z.tl = c(j, A)
				z.tr = c(F, A)
				z.bl = c(j, s)
				z.br = c(F, s)
				return z
			end
			_.framed = function(F, s, z, C)
				local L = C.AbsoluteSize
				if L.X <= 0 or L.Y <= 0 then
					return { tl = K, tr = K, bl = K, br = K }
				end
				local x, j = C.AbsolutePosition, L.Y / (2 * (z.CFrame.Position - F).Magnitude * T(n(z.FieldOfView / 2)))
				local C, T, n, A = s.X * j, s.Y * j * 1.15, x.X + L.X / 2, x.Y + L.Y / 2 + v:GetGuiInset().Y
				F, L, s, z = D(n - C / 2), D(A - T / 2), D(n + C / 2), D(A + T / 2)
				return { tl = c(F, L), tr = c(s, L), bl = c(F, z), br = c(s, z) }
			end
			return _
		end
	end
	end)

M.d = plain(function(F, F, F)
	return function(F)
		local s = F[1]
		return function()
			local F = s.load("c")
			local s = F.guiservice
			local z = F.genv
			local F = math.min
			local C = math.max
			local L, v, D, T, n, x, j, A, e = Vector2.new, { Line = { Visible = true, From = true, To = true }, Square = { Visible = true, Position = true, Size = true }, Text = { Visible = true, Position = true } }, {}, 0, 0, {}, 0, {}, {}
			local function d()
				T = 0
				local c = z.shitaro_drawmask
				if type(c) ~= "table" then
					return
				elseif #c == 0 then
					return
				end
				local z, r = s:GetGuiInset(), #c
				for s = 1, r, 1 do
					local r = c[s]
					if typeof(r) == "Instance" then
						if r.Parent then
							if r.Visible then
								local c, K = r.AbsolutePosition, r.AbsoluteSize
								if K.X > 0.5 then
									if K.Y > 0.5 then
										T += 1
										s = D[T]
										if s then
										else
											s = {}
											D[T] = s
										end
										s[1] = c.X + z.X
										s[2] = c.Y + z.Y
										s[3] = s[1] + K.X
										s[4] = s[2] + K.Y
									end
								end
							end
						end
					end
				end
			end
			local function s(z, c, r, K, X)
				local y = T
				for P = 1, y, 1 do
					local y = D[P]
					if z < y[3] + X then
						if r > y[1] - X then
							if c < y[4] + X then
								if K > y[2] - X then
									return true
								end
							end
						end
					end
				end
				return false
			end
			local function z(c, r)
				local K, X, y, P, _ = c.X, c.Y, r.X, r.Y, T
				local u = false
				for w = 1, _, 1 do
					local _, m, E, b, U, W = D[w], y - K, P - X, 0, 1, true
					if m == 0 then
						W = if K < _[1] then false else if K > _[3] then false else W
					else
						local B, J = (_[1] - K) / m, (_[3] - K) / m
						if B > J then
							B, J = J, B
						end
						b, U = if B > b then B else b, if J < U then J else U
					end
					if W then
						if E == 0 then
							W = if X < _[2] then false else if X > _[4] then false else W
						else
							local B, J = (_[2] - X) / E, (_[4] - X) / E
							if B > J then
								B, J = J, B
							end
							b, U = if B > b then B else b, if J < U then J else U
						end
					end
					if W then
						if b <= U then
							_ = (m * m + E * E) ^ 0.5
							if b * _ < 1 then
								if (1 - U) * _ < 1 then
									return nil
								end
							end
							if b >= 1 - U then
								local _, W = K + m * b, X + E * b
								y, P = _, W
							else
								local _, b = K + m * U, X + E * U
								K, X = _, b
							end
							w = true
							u = w
						end
					end
				end
				if not (u) then
					return c, r
				end
				return L(K, X), L(y, P)
			end
			local function c(r, K)
				local X, y = r.X, r.Y
				local P, _, u = X + K.X, y + K.Y, T
				local w = false
				for m = 1, u, 1 do
					local u = D[m]
					if X < u[3] then
						if P > u[1] then
							if y < u[4] then
								if _ > u[2] then
									local D, E, b, U, W = 0
									if u[2] > y then
										m = F(_, u[2])
										local B = (P - X) * (m - y)
										if B > D then
											D, E, b, U, W = B, X, y, P, m
										end
									end
									if u[4] < _ then
										local m = C(y, u[4])
										local B = (P - X) * (_ - m)
										if B > D then
											D, E, b, U, W = B, X, m, P, _
										end
									end
									if u[1] > X then
										local m = F(P, u[1])
										local F = (m - X) * (_ - y)
										if F > D then
											D, E, b, U, W = F, X, y, m, _
										end
									end
									if u[3] < P then
										local F = C(X, u[3])
										local C = (P - F) * (_ - y)
										if C > D then
											D, X = C, F
										else
											X, y, P, _ = E, b, U, W
										end
									else
										X, y, P, _ = E, b, U, W
									end
									if D <= 1 then
										return nil
									end
									local F = true
									w = F
								end
							end
						end
					end
				end
				if not (w) then
					return r, K
				end
				return L(X, y), L(P - X, _ - y)
			end
			local function F(C)
				local D, r = C.d, C.w
				for K in C.tr, nil, nil do
					if K ~= "Visible" then
						D[K] = r[K]
					end
				end
				C.hid = false
				D.Visible = true
			end
			local function C(D)
				local r, K, X = D.d, D.w, D.cls
				if not (K.Visible) then
					r.Visible = false
					D.hid = false
					return
				end
				if T == 0 then
					F(D)
					return
				end
				if X == "Line" then
					local y, P = z(K.From, K.To)
					if not (y) then
						r.Visible = false
						D.hid = true
						return
					end
					r.From = y
					r.To = P
					D.hid = false
					r.Visible = true
					return
				end
				if X == "Square" then
					if r.Filled then
						local z, y = c(K.Position, K.Size)
						if not (z) then
							r.Visible = false
							D.hid = true
							return
						end
						r.Position = z
						r.Size = y
						D.hid = false
						r.Visible = true
						return
					end
				end
				local z, c, y, P
				if X == "Text" then
					local X, _ = K.Position, r.TextBounds
					z = r.Center and X.X - _.X * 0.5 or X.X
					c = z + _.X
					y, P = X.Y, X.Y + _.Y
				else
					local X, _ = K.Position, K.Size
					z, y, c, P = X.X, X.Y, X.X + _.X, X.Y + _.Y
				end
				if s(z, y, c, P, D.hid and 6 or 0) then
					r.Visible = false
					D.hid = true
					return
				end
				F(D)
			end
			local function F(s)
				local z = A[s]
				if not (z) then
					return
				end
				if z.mi > 0 then
					local D = x[j]
					local c = A[D]
					x[z.mi] = D
					if c then
						c.mi = z.mi
					end
					x[j] = nil
					j -= 1
				end
				A[s] = nil
			end
			local function s(z)
				local D = A[z]
				if not (D) then
					return
				end
				F(z)
				pcall(D.d.Remove, D.d)
			end
			local z = { __index = function(D, c)
				local r = A[D]
				if not (r) then
					return nil
				end
				if c == "Remove" then
					return s
				end
				if r.tr[c] then
					return r.w[c]
				end
				return r.d[c]
				end, __newindex = function(s, D, c)
					local r = A[s]
					if not (r) then
						return
					end
					if r.tr[D] then
						if r.w[D] ~= c then
							r.w[D] = c
							if T == 0 then
								r.d[D] = c
							elseif r.mi == 0 then
								r.d[D] = c
							else
								C(r)
							end
						end
					else
						s = r.u
						if s[D] ~= c then
							s[D] = c
							r.d[D] = c
						end
					end
				end }
			local function s(D, c)
				return D[c]
			end
			e.new = function(D, c)
				local r, K, X = Drawing.new(D), v[D], {}
				for v in K, nil, nil do
					local y, P = pcall(s, r, v)
					if y then
						X[v] = P
					end
				end
				if X.Visible == nil then
					X.Visible = false
				end
				for s in K, nil, nil do
					if X[s] == nil then
						X[s] = L()
					end
				end
				local s, L = setmetatable({}, z), { d = r, cls = D, tr = K, w = X, u = {}, hid = false, mi = 0 }
				A[s] = L
				if c then
					j += 1
					x[j] = s
					L.mi = j
				end
				return s
			end
			e.step = function()
				if not (pcall(d)) then
					T = 0
				end
				local s = j > 0 and (T > 0 or n > 0)
				if s then
					local s = j
					for z = s, 1, -1 do
						local s = x[z]
						z = A[s]
						if z then
							if not (pcall(C, z)) then
								F(s)
							end
						end
					end
				end
				n = T
			end
			return e
		end
	end
	end)

M.e = plain(function(F, F, F, F)
	return function(F)
		local s = F[1]
		return function()
			local F = s.load("c")
			local z = s.load("d")
			local C = s.load("a")
			local s = F.rt
			local L = F.body
			local v = F.wave
			local D = F.depth
			local T = F.put
			local n = F.black
			local x = F.genv
			local j = F.guiservice
			local A = F.wtvp
			local e = math.floor
			local d = math.round
			local c = math.max
			local r = math.min
			local K = math.sqrt
			local X = math.deg
			local y = math.atan2
			local P = math.tan
			local _ = math.rad
			local u = table.clear
			local w = string.byte
			local m = string.char
			local E = Color3.new().Lerp
			local b = Vector2.new
			local U = UDim2.fromOffset
			local W = CFrame.fromMatrix
			local B = Vector2.zero
			local J, f, M, G = Vector3.yAxis, {}, { { "hd", "ur" }, { "ur", "lr" }, { "ur", "lua" }, { "ur", "rua" }, { "lua", "lfa" }, { "rua", "rfa" }, { "lr", "lul" }, { "lr", "rul" }, { "lul", "lll" }, { "rul", "rll" } }, { hd = { "Head" }, ur = { "UpperTorso", "Torso" }, lr = { "LowerTorso", "Torso" }, lua = { "LeftUpperArm", "Left Arm" }, rua = { "RightUpperArm", "Right Arm" }, lfa = { "LeftLowerArm", "LeftHand" }, rfa = { "RightLowerArm", "RightHand" }, lul = { "LeftUpperLeg", "Left Leg" }, rul = { "RightUpperLeg", "Right Leg" }, lll = { "LeftLowerLeg", "LeftFoot" }, rll = { "RightLowerLeg", "RightFoot" } }
			local function g(a, H)
				local t = a:FindFirstChild(H)
				if t then
					if t:IsA("BasePart") then
						return t
					end
				end
				return nil
			end
			local function a(H, t, Y, N, O, h)
				return H and E(t, Y, (N - O) / h) or t
			end
			local H = {}
			H.__index = H
			H.new = function(t)
				local Y = C.fakes[t]
				local N, O, h = setmetatable({ plr = t, fake = Y ~= nil, vp = Y and Y.vp, nick = Y and Y.nick or t.Name, bin = {}, cache = {}, valid = false, ph = math.random(), rs = {}, ro = {}, gn = {}, gd = {}, gl = {}, memo = {}, ct = {}, sp = {}, pts = {} }, H), F.gui, Instance.new("ImageLabel")
				h.Name = "\0"
				h.BackgroundTransparency = 1
				h.AnchorPoint = Vector2.new(0.5, 0.5)
				h.ScaleType = Enum.ScaleType.Fit
				h.ZIndex = 10
				h.Visible = false
				Y = Instance.new("UICorner")
				Y.CornerRadius = UDim.new(1, 0)
				Y.Parent = h
				h.Parent = O
				Y = Instance.new("Frame")
				Y.Name = "\0"
				Y.BorderSizePixel = 0
				Y.BackgroundColor3 = F.white
				Y.ZIndex = 2
				Y.Visible = false
				t = Instance.new("UIGradient")
				t.Rotation = 90
				t.Parent = Y
				Y.Parent = O
				local l = Instance.new("Frame")
				l.Name = "\0"
				l.BackgroundTransparency = 1
				l.BorderSizePixel = 0
				l.AnchorPoint = Vector2.new(0.5, 0.5)
				l.ZIndex = 60
				l.Visible = false
				local Z = Instance.new("ImageLabel")
				Z.Name = "\0"
				Z.BackgroundTransparency = 1
				Z.Size = UDim2.fromScale(1, 1)
				Z.Image = F.arrow()
				Z.ScaleType = Enum.ScaleType.Fit
				Z.ZIndex = 1
				Z.Parent = l
				l.Parent = O
				N.av = h
				N.gf = Y
				N.gfg = t
				N.arc = l
				N.ari = Z
				Y = {}
				for t = 1, 10, 1 do
					Y[t] = N:make("Line", { Thickness = 2 })
				end
				N.skel = Y
				N.fill = N:make("Square", { Filled = true })
				N.edge = N:make("Square", { Thickness = 3 })
				N.box = N:make("Square", { Thickness = 1 })
				N.tag = N:make("Text", { Center = true, Outline = true, OutlineColor = n })
				N.dist = N:make("Text", { Center = true, Outline = true, OutlineColor = n })
				N.flag = N:make("Text", { Center = true, Outline = true, OutlineColor = n })
				return N
			end
			H.make = function(t, Y, N)
				local O = z.new(Y, t.fake)
				for z, Y in N, nil, nil do
					pcall(T, O, z, Y)
				end
				O.Visible = false
				N = t.bin
				N[#N + 1] = O
				return O
			end
			H.watch = function(z, T)
				z:unwatch()
				if not (T) then
					return
				end
				local function t(Y)
					if L[Y.Name] then
						z.valid = false
					end
				end
				z.c1 = T.ChildAdded:Connect(t)
				z.c2 = T.ChildRemoved:Connect(t)
			end
			H.unwatch = function(z)
				if z.c1 then
					z.c1:Disconnect()
					z.c1 = nil
				end
				if z.c2 then
					z.c2:Disconnect()
					z.c2 = nil
				end
			end
			H.rebuild = function(z)
				local T = z.cache
				u(T)
				local t = z.char
				if t then
					if not (t.Parent) then
						return
					end
				else
					return
				end
				local Y = 0
				for N, O in t:GetChildren() do
					if L[O.Name] then
						if O:IsA("BasePart") then
							N = O.Size
							if N.X ~= 0 then
								local L = Y + 1
								T[L] = O
								Y = L
							else
								if N.Y ~= 0 then
									local L = Y + 1
									T[L] = O
									Y = L
								else
									if N.Z ~= 0 then
										local L = Y + 1
										T[L] = O
										Y = L
									end
								end
							end
						end
					end
				end
				z.valid = true
			end
			H.check = function(z)
				local L = z.char
				if L then
					if L.Parent then
						if not (z.valid) then
							return false
						end
					else
						return false
					end
				else
					return false
				end
				local T = z.cache
				z = #T
				if z == 0 then
					return false
				end
				for t = 1, r(3, z), 1 do
					if T[t].Parent ~= L then
						return false
					end
				end
				return true
			end
			H.joints = function(z)
				local L, T = z.char, z.sp
				if z.spc ~= L or not z.valid then
					z.spc = L
					for t, Y in G, nil, nil do
						T[t] = g(L, Y[1]) or Y[2] and g(L, Y[2])
					end
				end
				L = T.hd
				if L then
					if not (L.Parent) then
						z.sk = nil
						return
					end
				else
					z.sk = nil
					return
				end
				L = z.pts
				u(L)
				for G, g in T, nil, nil do
					if g.Parent then
						L[G] = g.CFrame.Position
					end
				end
				z.sk = L
			end
			H.project = function(z, L)
				local T, G = z.view, z.vp
				if G then
					z = G.AbsoluteSize
					if z.X < 1 then
						return B, false, 0
					elseif z.Y < 1 then
						return B, false, 0
					end
					local g = T.CFrame:PointToObjectSpace(L)
					if g.Z > -0.05 then
						return B, false, 0
					end
					local B, t, Y = -g.Z, P(_(T.FieldOfView * 0.5)), G.AbsolutePosition + j:GetGuiInset()
					return b(Y.X + z.X * (0.5 + g.X / (B * t * (z.X / z.Y)) * 0.5), Y.Y + z.Y * (0.5 - g.Y / (B * t) * 0.5)), true, B
				end
				local z, j = A(T, L)
				return b(z.X, z.Y), j, z.Z
			end
			H.upd = function(z)
				local L = z.plr
				if not (L.Parent) then
					z.en = false
					z.vis = false
					if z.char then
						z.char = nil
						z.hd = nil
						z.sk = nil
						z.valid = false
						u(z.cache)
						z:unwatch()
					end
					return
				end
				local T, j = F.share(L), C.set
				L = T.char
				if L ~= z.char then
					z.char = L
					z.hd = nil
					z.sk = nil
					z.dir = nil
					z.valid = false
					u(z.cache)
					z:watch(L)
				end
				z.rk = T.role
				local A, P = T.on
				if A then
					local _ = j.only
					P = (if _ then T.role ~= "inno" else not _) or z.fake
				else
					P = A
				end
				z.en = P
				if not (P) then
					z.vis = false
					z.valid = false
					z.sk = nil
					return
				end
				T = z.hd
				if if T then T.Parent ~= L else not T then
					T = L:FindFirstChild("Head")
					z.hd = T
				end
				if not T then
					z.vis = false
					z.valid = false
					z.sk = nil
					u(z.cache)
					return
				end
				L, A = s.cam, z.vp
				if A then
					if not (x.VISUALS_TAB_OPEN) then
						z.vis = false
						return
					end
					L = A.CurrentCamera or L
				end
				z.view = L
				local x = T.Position
				local P, _, B = z:project(x)
				z.vis = _
				z.range = B
				if _ then
					if j.skel then
						z:joints()
					else
						z.sk = nil
					end
					T = z.cache
					if #T == 0 then
						z:rebuild()
					elseif not (z.valid) then
						z:rebuild()
					end
					if #T == 0 then
						z.vis = false
						return
					end
					local _, G = F.bounds(T)
					if not (_) then
						z.vis = false
						z.valid = false
						return
					end
					z.corn = A and F.framed(_, G, L, A) or F.corners(_, G, z.ct)
				elseif j.arrows then
					if not (z.fake) then
						local T = P - s.vs * 0.5
						T = if B <= 0 then -T else T
						local j = T.Magnitude
						if j > 0.001 then
							z.dir = T / j
						else
							local T = L.CFrame
							local L = W(T.Position, T.RightVector, J):PointToObjectSpace(x)
							T = b(L.X, L.Z)
							L = T.Magnitude
							z.dir = L > 0.001 and T / L or z.dir or b(0, -1)
						end
					end
				end
			end
			H.mute = function(z, z)
				if z.on then
					z.on = false
					for L = 1, #z, 1 do
						z[L].Visible = false
					end
				end
			end
			H.hide = function(z)
				local L = z.bin
				for T = 1, #L, 1 do
					L[T].Visible = false
				end
				z.av.Visible = false
				z.gf.Visible = false
				z.arc.Visible = false
				z.rs.on = false
				z.ro.on = false
				z.gn.on = false
				z.gd.on = false
				z.gl.on = false
				z.skoff = true
			end
			H.rect = function(z, L, T, x, j, A, P, _, W, B)
				if A <= 0 then
					return T
				elseif P <= 0 then
					return T
				end
				local J = L[T]
				if J then
				else
					J = z:make("Square", { Filled = true, ZIndex = B })
					L[T] = J
				end
				J.Position = b(x, j)
				J.Size = b(A, P)
				J.Color = _
				J.Transparency = W
				D(J, B)
				J.Visible = true
				L.on = true
				return T + 1
			end
			H.corners = function(z, L, T, x, j, A, P)
				local _, W, B, J, G, g = z.rs, z.ro, L.tl.X, L.tl.Y, L.br.X - 1, L.br.Y - 1
				local t, Y = G - B + 1, g - J + 1
				if t <= 0 or Y <= 0 then
					z:mute(_)
					z:mute(W)
					return
				end
				local N, O, h = c(e(t * 0.25), 1), c(e(Y * 0.25), 1), g - J
				h = if h <= 0 then 1 else h
				Y = 1
				if P then
					t, L = P[1], P[2]
					Y = z:rect(W, z:rect(W, z:rect(W, z:rect(W, z:rect(W, z:rect(W, z:rect(W, z:rect(W, Y, B - 1, J - 1, N + 2, 3, t, L, 100), G - N, J - 1, N + 2, 3, t, L, 100), B - 1, g - 1, N + 2, 3, t, L, 100), G - N, g - 1, N + 2, 3, t, L, 100), B - 1, J - 1, 3, O + 2, t, L, 100), G - 1, J - 1, 3, O + 2, t, L, 100), B - 1, g - O, 3, O + 2, t, L, 100), G - 1, g - O, 3, O + 2, t, L, 100)
				end
				t, P = a(j, T, x, J, J, h), a(j, T, x, g, J, h)
				local L, l = z:rect(_, z:rect(_, z:rect(_, z:rect(_, 1, B, J, N, 1, t, A, 101), G - N + 1, J, N, 1, t, A, 101), B, g, N, 1, P, A, 101), G - N + 1, g, N, 1, P, A, 101), j and r(6, O) or 1
				for Z = 1, l, 1 do
					N, P = e(O * (Z - 1) / l), e(O * Z / l)
					P = if P <= N then N + 1 else P
					local O, l, q, o = J + N, J + P, g - P + 1, g - N + 1
					Z, t = a(j, T, x, (O + l) * 0.5, J, h), a(j, T, x, (q + o) * 0.5, J, h)
					L = z:rect(_, z:rect(_, z:rect(_, z:rect(_, L, B, O, 1, l - O, Z, A, 101), G, O, 1, l - O, Z, A, 101), B, q, 1, o - q, t, A, 101), G, q, 1, o - q, t, A, 101)
				end
				for z = L, #_, 1 do
					_[z].Visible = false
				end
				for z = Y, #W, 1 do
					W[z].Visible = false
				end
			end
			H.gbox = function(z, L, T, x, j)
				local A, P, _, W, B = z.rs, L.tl.X, L.tl.Y, L.br.X - 1, L.br.Y - 1
				local L, J = W - P + 1, B - _ + 1
				z:mute(z.ro)
				if L <= 0 then
					z:mute(A)
					return
				elseif J <= 0 then
					z:mute(A)
					return
				end
				local G, g = r(24, J), (z:rect(A, z:rect(A, 1, P, _, L, 1, T, j, 101), P, B, L, 1, x, j, 101))
				for a = 1, G, 1 do
					L, B = e(J * (a - 1) / G), e(J * a / G)
					B = if B <= L then L + 1 else B
					a = E(T, x, (L + B) * 0.5 / J)
					g = z:rect(A, z:rect(A, g, P, _ + L, 1, B - L, a, j, 101), W, _ + L, 1, B - L, a, j, 101)
				end
				for z = g, #A, 1 do
					A[z].Visible = false
				end
			end
			H.grad = function(z, L, T, x, j, A, e, P, _, E)
				local W = z.memo[L]
				if W then
				else
					W = { c = {}, s = {}, f = {}, w = {} }
					z.memo[L] = W
				end
				local B, J, G, g, a, t = W.c, W.s, W.f, W.w, #T, 0
				for W = 1, a, 1 do
					local Y = L[W]
					if Y then
					else
						Y = z:make("Text", { Center = false, Outline = true, OutlineColor = n })
						L[W] = Y
					end
					local n = w(T, W)
					if B[W] ~= n or J[W] ~= A or G[W] ~= e then
						if J[W] ~= A then
							Y.Size = A
							J[W] = A
						end
						if G[W] ~= e then
							Y.Font = e
							G[W] = e
						end
						if B[W] ~= n then
							local T = f[n]
							if T then
							else
								T = m(n)
								f[n] = T
							end
							Y.Text = T
							B[W] = n
						end
						g[W] = Y.TextBounds.X
					end
					t += g[W]
				end
				for T = a + 1, #L, 1 do
					L[T].Visible = false
				end
				e, B = x - t * 0.5, z.ph
				for z = 1, a, 1 do
					A = L[z]
					A.Color = v(_, E, a > 1 and (z - 1) / (a - 1) or 0, B)
					A.Transparency = P
					A.Position = b(e, j)
					A.Visible = true
					e += g[z]
				end
				L.on = true
			end
			H.point = function(z, L)
				local v, T = z.arc, z.dir
				if L.arrows then
					if T then
						if z.fake then
							v.Visible = false
							return
						end
					else
						v.Visible = false
						return
					end
				else
					v.Visible = false
					return
				end
				local n, x = F.arrow(), K(T.X * T.X + T.Y * T.Y)
				if n == "" then
					v.Visible = false
					return
				elseif x <= 1.0E-4 then
					v.Visible = false
					return
				end
				local F, j = s.vs, L.arrow_size
				local s, A = F.X * 0.5, F.Y * 0.5
				local F, e, K, P, _ = r(L.arrow_dist, c(0, r(s, A) - j * 0.5)), T.X / x, T.Y / x, L.arrow_col[z.rk], z.ari
				v.Size = U(d(j), d(j))
				v.Position = U(d(s + e * F), d(A + K * F))
				if _.Image ~= n then
					_.Image = n
				end
				_.Rotation = X(y(K, e)) + 90
				_.ImageColor3 = P[1]
				_.ImageTransparency = 1 - P[2]
				v.Visible = true
			end
			H.ren = function(F)
				if not (F.en) then
					if not (F.blank) then
						F.blank = true
						F:hide()
					end
					return
				end
				F.blank = false
				local s = C.set
				if not (F.vis) then
					if not (F.off) then
						F.off = true
						F:hide()
					end
					F:point(s)
					return
				end
				F.off = false
				F.arc.Visible = false
				local z = F.corn
				local C, L = z.tl, z.br
				local v, T, n, x, j, A, e, c, r, K = (C.X + z.tr.X) * 0.5, C.Y, z.bl.Y, s.size, s.font, F.box, F.edge, F.fill, F.rs, F.ro
				if s.box then
					if s.box_type == "Corners" then
						A.Visible = false
						e.Visible = false
						local X = s.box_grd
						F:corners(z, X and s.box_grd_col[1] or s.box_col[1], s.box_grd_col[2], X, s.box_col[2], s.box_out and s.box_out_col)
					else
						if s.box_grd then
							A.Visible = false
							F:gbox(z, s.box_grd_col[1], s.box_grd_col[2], s.box_col[2])
						else
							F:mute(r)
							F:mute(K)
							A.Position = C
							A.Size = L - C
							A.Color = s.box_col[1]
							A.Transparency = s.box_col[2]
							D(A, 101)
							A.Visible = true
						end
						if s.box_out then
							local X = s.box_out_col
							e.Position = C
							e.Size = L - C
							e.Color = X[1]
							e.Transparency = X[2]
							D(e, 100)
							e.Visible = true
						else
							e.Visible = false
						end
					end
				else
					A.Visible = false
					e.Visible = false
					F:mute(r)
					F:mute(K)
				end
				r = F.gf
				if s.box then
					if s.fill then
						if s.fill_grd then
							c.Visible = false
							r.Position = U(C.X, C.Y)
							r.Size = U(L.X - C.X, L.Y - C.Y)
							K = s.fill_grd_col
							if F.ga ~= K[1] or F.gb ~= K[2] then
								F.ga, F.gb = K[1], K[2]
								F.gfg.Color = ColorSequence.new(K[1], K[2])
							end
							r.BackgroundTransparency = 1 - s.fill_col[2]
							r.Visible = true
						else
							r.Visible = false
							c.Position = C
							c.Size = L - C
							c.Color = s.fill_col[1]
							c.Transparency = s.fill_col[2]
							c.Visible = true
						end
					else
						r.Visible = false
						c.Visible = false
					end
				else
					r.Visible = false
					c.Visible = false
				end
				K, r = F.tag
				if s.name then
					e = s.name_disp and F.plr.DisplayName or F.nick
					K.Size = x
					K.Font = j
					K.Text = e
					r = K.TextBounds
					A = T - r.Y - 2
					if s.name_grd then
						K.Visible = false
						F:grad(F.gn, e, v, A, x, j, s.name_col[2], s.name_grd_col[1], s.name_grd_col[2])
					else
						F:mute(F.gn)
						K.Color = s.name_col[1]
						K.Transparency = s.name_col[2]
						K.Position = b(v, A)
						K.Visible = true
					end
				else
					K.Visible = false
					F:mute(F.gn)
				end
				K = F.av
				if s.avatar then
					A = x + 6
					K.Size = U(A, A)
					C = F.plr.UserId
					if F.uid ~= C then
						F.uid = C
						K.Image = "rbxthumb://type=AvatarHeadShot&id=" .. C .. "&w=48&h=48"
					end
					if r then
						K.Position = U(v + r.X * 0.5 + A * 0.5 + 4, T - r.Y * 0.5 - 2)
					else
						K.Position = U(v, T - A * 0.5 - 2)
					end
					K.Visible = true
				else
					K.Visible = false
				end
				z, T, L = F.flag, F.rk, 0
				if s.flags and T ~= "inno" then
					A, e, K = T == "mur" and "MURDERER" or "SHERIFF", s.flag_col[T], n + 2
					z.Size = x
					z.Font = j
					z.Text = A
					if s.flag_grd[T] then
						r = s.flag_grd_col[T]
						z.Visible = false
						F:grad(F.gl, A, v, K, x, j, e[2], r[1], r[2])
					else
						F:mute(F.gl)
						z.Color = e[1]
						z.Transparency = e[2]
						z.Position = b(v, K)
						z.Visible = true
					end
					L = z.TextBounds.Y
				else
					z.Visible = false
					F:mute(F.gl)
				end
				C = F.dist
				if s.dist then
					e = d(F.range)
					if F.dr ~= e then
						F.dr = e
						F.ds = e .. " studs"
					end
					A, r = F.ds, n + 2 + L
					C.Size = x
					C.Font = j
					C.Text = A
					if s.dist_grd then
						C.Visible = false
						F:grad(F.gd, A, v, r, x, j, s.dist_col[2], s.dist_grd_col[1], s.dist_grd_col[2])
					else
						F:mute(F.gd)
						C.Color = s.dist_col[1]
						C.Transparency = s.dist_col[2]
						C.Position = b(v, r)
						C.Visible = true
					end
				else
					C.Visible = false
					F:mute(F.gd)
				end
				v, K = F.skel, F.sk
				if s.skel and K then
					F.skoff = false
					L, j = s.skel_col[1], s.skel_col[2]
					for s = 1, 10, 1 do
						r, A = v[s], M[s]
						s, n = K[A[1]], K[A[2]]
						if s then
							if n then
								C, z = F:project(s)
								e, T = F:project(n)
								if z then
									if T then
										r.From = C
										r.To = e
										r.Color = L
										r.Transparency = j
										r.Visible = true
									else
										r.Visible = false
									end
								else
									r.Visible = false
								end
							else
								r.Visible = false
							end
						else
							r.Visible = false
						end
					end
				elseif not (F.skoff) then
					F.skoff = true
					for F = 1, 10, 1 do
						v[F].Visible = false
					end
				end
			end
			H.dest = function(F)
				local s = F.bin
				for z = 1, #s, 1 do
					s[z]:Remove()
				end
				F.av:Destroy()
				F.gf:Destroy()
				F.arc:Destroy()
				F:unwatch()
				u(F)
			end
			return H
		end
	end
	end)

M.f = plain(function(F, F)
	return function(F, s, s, s)
		local s = F[1]
		return function()
			local F = s.load("c")
			local z = s.load("a")
			local s = F.rt
			local C = F.lp
			local L = F.space
			local v = F.part
			local D = F.soft
			local T = F.dupe
			local n = F.put
			local x = F.white
			local j = table.clear
			local A = Enum.HighlightDepthMode.AlwaysOnTop
			local e = Enum.HighlightDepthMode.Occluded
			local d = Enum.Material.ForceField
			local c, r, K, X, y, P, _, u, w, m = Enum.Material.Foil, 1.012, 0.025, 0.12, 3, 180, 220, 90, 2, {}
			local function E()
				local b = m.world
				if b then
					return b
				end
				local U = Instance.new("ViewportFrame")
				U.Name = "\0"
				U.Size = UDim2.fromScale(1, 1)
				U.BackgroundTransparency = 1
				U.BorderSizePixel = 0
				U.ZIndex = 1
				U.Ambient = x
				U.LightColor = x
				U.LightDirection = Vector3.new(-1, -1, -1)
				U.CurrentCamera = L.CurrentCamera
				U.Parent = F.gui
				local x = F.lighting:FindFirstChildOfClass("Sky")
				local W = x and (x:Clone())
				if W then
					W.Parent = U
				end
				b = Instance.new("WorldModel")
				b.Parent = U
				m.view = U
				m.world = b
				return b
			end
			local function x()
				local b = s.frame
				if m.frame == b then
					return m.cam
				end
				m.frame = b
				m.left = w
				b = L.CurrentCamera
				m.cam = b
				if not b then
					return nil
				end
				local w = b.ViewportSize
				m.mx = w.X + P
				m.my = w.Y + _
				w = m.view
				if w then
					if w.CurrentCamera ~= b then
						w.CurrentCamera = b
					end
				end
				return b
			end
			local function w()
				local b = m.left
				if b then
					if b <= 0 then
						return false
					end
				else
					return false
				end
				m.left = b - 1
				return true
			end
			local function b(U, W)
				local B = T(U)
				if not (B) then
					return nil
				end
				for J, J in B:GetChildren() do
					if not (J:IsA("DataModelMesh")) then
						J:Destroy()
					end
				end
				local J = B:FindFirstChildWhichIsA("DataModelMesh")
				if J then
					J.Scale = J.Scale * r
					if J:IsA("FileMesh") then
						J.TextureId = ""
					end
				else
					B.Size = B.Size * r
				end
				if B:IsA("MeshPart") then
					B.TextureID = ""
				end
				B.MaterialVariant = ""
				B.Anchored = true
				B.Massless = true
				B.CanCollide = false
				B.CanQuery = false
				B.CanTouch = false
				B.CastShadow = false
				B.LocalTransparencyModifier = 0
				B.Material = c
				B.Reflectance = X
				B.Transparency = K
				B.Color = W
				B.CFrame = U.CFrame
				return B
			end
			local function c(r)
				return r.TextureID
			end
			local r = {}
			r.__index = r
			r.new = function(X)
				local U = Instance.new("Highlight")
				U.Enabled = false
				U.DepthMode = A
				U.Parent = F.fold
				return setmetatable({ plr = X, hl = U, mats = {}, parts = {}, valid = false, dirty = true, acc = math.random() * 0.15 }, r)
			end
			r.reset = function()
				if m.view then
					m.view:Destroy()
				end
				j(m)
			end
			r.watch = function(X, U)
				X:unwatch()
				local function W(B)
					if v(B) then
						X.valid = false
						X.dirty = true
					end
				end
				X.c1 = U.DescendantAdded:Connect(W)
				X.c2 = U.DescendantRemoving:Connect(W)
			end
			r.unwatch = function(X)
				if X.c1 then
					X.c1:Disconnect()
					X.c1 = nil
				end
				if X.c2 then
					X.c2:Disconnect()
					X.c2 = nil
				end
			end
			r.grab = function(X, U)
				if X.pc ~= U then
					X.pc = U
					X.valid = false
					local W = X.mats
					for B in W, nil, nil do
						if not (B.Parent) then
							W[B] = nil
						end
					end
					X:watch(U)
				end
				local W = X.parts
				if not (X.valid) then
					j(W)
					local B = 0
					for J, J in U:GetDescendants() do
						if v(J) then
							B += 1
							W[B] = J
						end
					end
					X.valid = true
				end
				return W
			end
			r.save = function(X, U)
				local W, B = X:grab(U), X.mats
				for J = 1, #W, 1 do
					U = W[J]
					if not (B[U]) then
						if v(U) then
							X = { mat = U.Material, col = U.Color, refl = U.Reflectance }
							if U:IsA("MeshPart") then
								local f, M = pcall(c, U)
								if f then
									X.tex = M
								end
							end
							J = U:FindFirstChildWhichIsA("SpecialMesh")
							if J then
								X.mesh = J
								X.mtex = J.TextureId
							end
							X.sa = U:FindFirstChildWhichIsA("SurfaceAppearance")
							local c = U.MaterialVariant
							if c ~= "" then
								X.var = c
							end
							B[U] = X
						end
					end
				end
				return W
			end
			r.restore = function(c)
				local X = c.mats
				for c, U in X, nil, nil do
					local W, B = c.Parent ~= nil, U.sa
					if B then
						if W then
							if B.Parent ~= c then
								pcall(n, B, "Parent", c)
							end
						end
					end
					if W then
						c.Material = U.mat
						c.Color = U.col
						c.Reflectance = U.refl
						if U.var then
							pcall(n, c, "MaterialVariant", U.var)
						end
						if U.tex then
							pcall(n, c, "TextureID", U.tex)
						end
					end
					c = U.mesh
					if c then
						if c.Parent then
							if U.mtex then
								c.TextureId = U.mtex
							end
						end
					end
				end
				j(X)
			end
			r.paint = function(c, X, U)
				local W, B = c:save(X), c.mats
				for J = 1, #W, 1 do
					c = W[J]
					if v(c) then
						X = B[c]
						if X then
							J = X.sa
							if J then
								if J.Parent then
									pcall(n, J, "Parent", nil)
								end
							end
							if X.var then
								pcall(n, c, "MaterialVariant", "")
							end
							if X.tex then
								if X.tex ~= "" then
									pcall(n, c, "TextureID", "")
								end
							end
							local W = X.mesh
							if W then
								if W.Parent then
									if X.mtex ~= "" then
										W.TextureId = ""
									end
								end
							end
						end
						c.Reflectance = 0
						c.Material = d
						c.Color = U
					end
				end
			end
			r.unchrom = function(d)
				local c = d.st
				if c then
					c.model:Destroy()
					d.st = nil
				end
				d.dirty = true
			end
			r.park = function(d, c)
				local X = d.st
				if X then
					if X.up == c then
						return
					end
				else
					return
				end
				X.up = c
				X.model.Parent = c and X.world or nil
				X.hide = nil
				if c then
					X.tick = y
				end
			end
			r.chrom = function(d, c, X)
				local U = d:grab(c)
				local W, B = #U, d.st
				if (if B then B.char ~= c else not B) or d.dirty or B.count ~= W then
					d:unchrom()
					local J, f = E(), Instance.new("Model")
					f.Name = "\0"
					B = { char = c, model = f, world = J, src = {}, cfs = {}, hid = {}, list = {}, n = 0, count = W, col = X, up = false, tick = y }
					local E, M = {}, 0
					for G, G in c:GetChildren() do
						if G:IsA("CharacterMesh") then
							M += 1
							E[M] = G
						end
					end
					if M > 0 then
						J = c:FindFirstChildOfClass("Humanoid")
						local c = J and J:Clone() or Instance.new("Humanoid")
						c:ClearAllChildren()
						c.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
						c.Parent = f
						for G = 1, M, 1 do
							c = E[G]:Clone()
							c.BaseTextureId = 0
							c.OverlayTextureId = 0
							c.Parent = f
						end
					end
					local c, M, G, g, a = B.src, B.cfs, B.hid, B.list, 0
					for H = 1, W, 1 do
						E = U[H]
						if v(E) then
							if D(E) then
							else
								J = b(E, X)
								if J then
									H = a + 1
									c[H] = E
									M[H] = J.CFrame
									G[H] = false
									g[H] = J
									J.Parent = f
									a = H
								end
							end
						end
					end
					B.n = a
					d.st = B
					d.dirty = false
				elseif B.col ~= X then
					B.col = X
					local d = B.list
					for c = 1, B.n, 1 do
						d[c].Color = X
					end
				end
			end
			r.unflat = function(d)
				if d.om then
					d.om:Destroy()
					d.om = nil
				end
				if d.vh then
					d.vh:Destroy()
					d.vh = nil
				end
				if d.oh then
					d.oh:Destroy()
					d.oh = nil
				end
				d.fch = nil
			end
			r.flat = function(d, c, X, E)
				if not (c:IsDescendantOf(L)) then
					d:unflat()
					return
				end
				if d.fch ~= c or not d.om or not d.om.Parent then
					d:unflat()
					d.fch = c
					local b = Instance.new("Model")
					b.Name = "ChamsChr"
					local U = d:grab(c)
					for W = 1, #U, 1 do
						local B = U[W]
						W = v(B) and not D(B) and T(B)
						if W then
							W:ClearAllChildren()
							W.Anchored = false
							W.CanCollide = false
							W.CanQuery = false
							W.CanTouch = false
							W.Massless = true
							W.CastShadow = false
							W.LocalTransparencyModifier = 0
							if W:IsA("MeshPart") then
								pcall(n, W, "TextureID", "")
							end
							W.Size = W.Size * 0.99
							W.CFrame = B.CFrame
							W.Parent = b
							local v = Instance.new("WeldConstraint")
							v.Part0 = W
							v.Part1 = B
							v.Parent = W
						end
					end
					b.Parent = L
					d.om = b
					U = Instance.new("Highlight")
					U.DepthMode = e
					U.OutlineTransparency = 1
					U.Adornee = c
					U.Parent = F.fold
					d.vh = U
					U = Instance.new("Highlight")
					U.DepthMode = A
					U.OutlineTransparency = 1
					U.Adornee = b
					U.Parent = F.fold
					d.oh = U
				end
				local L, v = d.vh, d.oh
				L.FillColor = X[1]
				L.FillTransparency = X[2]
				v.FillColor = E[1]
				v.FillTransparency = E[2]
			end
			r.wipe = function(L)
				L:unchrom()
				L:unflat()
				L:restore()
			end
			r.upd = function(L, v)
				local D, T = L.hl, L.plr
				if not (T.Parent) then
					if L.lit ~= false then
						L.lit = false
						D.Enabled = false
					end
					L.mode = nil
					L:wipe()
					return
				end
				local n, d = F.share(T), z.set
				local z, c, X = n.char, n.role, n.fake ~= nil
				local E = n.on and d.glow and not X and (c ~= "inno" or not (d.only or d.glow_only))
				if L.lit ~= E then
					L.lit = E
					D.Enabled = E
				end
				if E then
					local E, b, U = d.glow_fill[c], d.glow_out[c], d.glow_wall and A or e
					if L.ad ~= z then
						L.ad = z
						D.Adornee = z
					end
					if L.dm ~= U then
						L.dm = U
						D.DepthMode = U
					end
					if L.gfc ~= E[1] then
						L.gfc = E[1]
						D.FillColor = E[1]
					end
					if L.gft ~= E[2] then
						L.gft = E[2]
						D.FillTransparency = E[2]
					end
					if L.goc ~= b[1] then
						L.goc = b[1]
						D.OutlineColor = b[1]
					end
					if L.got ~= b[2] then
						L.got = b[2]
						D.OutlineTransparency = b[2]
					end
				end
				D = n.on and d.mat and T ~= C and (c ~= "inno" or X or not (d.only or d.mat_only)) and d.mat_type or nil
				L.mode = D
				L.acc = L.acc + v
				if L.acc < 0.15 then
					return
				end
				L.acc = 0
				if D == "Flat" then
					L:unchrom()
					L:restore()
					if X then
						L:unflat()
					else
						L:flat(z, d.mat_vis[c], d.mat_occ[c])
					end
				elseif D == "Chromatic" then
					L:unflat()
					L:restore()
					if X then
						L:unchrom()
					else
						L:chrom(z, d.mat_col[c])
					end
				elseif D then
					L:unchrom()
					L:unflat()
					L:paint(z, d.mat_col[c])
				else
					L:wipe()
				end
			end
			r.ren = function(z)
				local C = z.st
				if not (C) then
					return
				end
				local L = F.share(z.plr)
				if z.mode ~= "Chromatic" then
					z:park(false)
					return
				elseif L.fake then
					z:park(false)
					return
				elseif L.char ~= C.char then
					z:park(false)
					return
				end
				L = x()
				if not L then
					z:park(false)
					return
				end
				local F, v = C.char, C.root
				if if v then v.Parent ~= F else not v then
					v = F:FindFirstChild("HumanoidRootPart") or F:FindFirstChild("UpperTorso") or F:FindFirstChild("Torso")
					v = v and (if v:IsA("BasePart") then v else nil)
					C.root = v
				end
				if not (v) then
					z:park(false)
					return
				end
				F = L:WorldToViewportPoint(v.Position)
				if F.Z > 0 and F.X > -P and F.X < m.mx and F.Y > -_ and F.Y < m.my then
					C.hide = nil
					if not (C.up) then
						if not (w()) then
							return
						end
						z:park(true)
					end
				elseif C.up then
					L = C.hide
					if L then
						if s.frame >= L then
							z:park(false)
							return
						end
					else
						C.hide = s.frame + u
					end
				else
					return
				end
				F = C.n
				if F == 0 then
					return
				end
				z = C.tick + 1
				L = z >= y
				C.tick = L and 0 or z
				local s, v, D, T = C.src, C.cfs, C.hid, C.list
				for n = 1, F, 1 do
					C, z = s[n], D[n]
					if L then
						local F = C.Parent
						local s = (if F then C.Transparency >= 1 else not F) or C.LocalTransparencyModifier >= 1
						if z ~= s then
							D[n] = s
							T[n].Transparency = s and 1 or K
							z = s
						end
					end
					if not z then
						local F = C.CFrame
						if v[n] ~= F then
							v[n] = F
							T[n].CFrame = F
						end
					end
				end
			end
			r.dest = function(F)
				F.hl:Destroy()
				F:wipe()
				F:unwatch()
				j(F)
			end
			return r
		end
	end
	end)

M.g = plain(function(F, F, F)
	return function(F)
		local s = F[1]
		return function()
			local F = s.load("c")
			local z = s.load("d")
			local C = s.load("e")
			local L = s.load("f")
			local v = s.load("a")
			local s = F.players
			local D = F.space
			local T = F.rt
			local n, x, j, A, e, d = table.clear, {}, {}, {}, 1, 0
			local function c(r)
				x[r] = { C.new(r), L.new(r) }
			end
			local function C(r)
				local K = x[r]
				if K then
					x[r] = nil
					K[1]:dest()
					K[2]:dest()
				end
			end
			local function r(K)
				T.frame = T.frame + 1
				local X = D.CurrentCamera
				if X then
					T.cam = X
					T.vs = X.ViewportSize
				end
				z.step()
				for z, D in x, nil, nil do
					z, X = D[1], D[2]
					z:upd()
					z:ren()
					X:upd(K)
					X:ren()
				end
			end
			local function z(D)
				d += D
				if d < 0.1 then
					return
				end
				d = 0
				n(A)
				D = 0
				for T in x, nil, nil do
					D += 1
					A[D] = T
				end
				if D == 0 then
					return
				end
				local T = math.max(1, math.ceil(D / 10))
				for d = 1, T, 1 do
					e += 1
					if e > D then
						e = 1
					end
					d = x[A[e]]
					if d then
						if not (d[1]:check()) then
							d[1].valid = false
						end
					end
				end
			end
			v.load = function()
				if v.loaded then
					return
				end
				F.mount()
				for D, D in s:GetPlayers() do
					c(D)
				end
				j[1] = s.PlayerAdded:Connect(c)
				j[2] = s.PlayerRemoving:Connect(C)
				j[3] = F.run.RenderStepped:Connect(r)
				j[4] = F.run.Heartbeat:Connect(z)
				v.loaded = true
			end
			v.unload = function()
				if not (v.loaded) then
					return
				end
				v.loaded = false
				for s = #j, 1, -1 do
					j[s]:Disconnect()
					j[s] = nil
				end
				for s in x, nil, nil do
					C(s)
				end
				n(v.fakes)
				n(A)
				L.reset()
				F.unmount()
			end
			v.clone = function(F, s, z)
				if not (v.loaded) then
					return nil
				end
				local L = { Character = F, DisplayName = s.DisplayName, Name = "__CLONE__" .. s.Name, UserId = s.UserId, Parent = s.Parent }
				v.fakes[L] = { vp = z, nick = s.Name }
				c(L)
				return L
			end
			v.reclone = function(F, s)
				if v.loaded then
					if F then
						if v.fakes[F] then
							F.Character = s
						end
					end
				end
			end
			v.unclone = function(F)
				if v.loaded then
					if not (F) then
						return
					end
				else
					return
				end
				C(F)
				v.fakes[F] = nil
			end
			return v
		end
	end
	end)

M.i = plain(function(F, F, F, F)
	return function(F, F)
		return function()
			game:GetService("RunService")
			game:GetService("ContentProvider")
			game:GetService("TextService")
			local F, F = Enum.Font.GothamBold, { go = false }
			F.ready = function()
				F.go = true
			end
			F.start = function(s)
			end
			return F
		end
	end
	end)

M.k = plain(function(F, F, F)
	return function(F, s, s)
		return function()
			local function F(z)
				local j = z.target or {}
				j.isPremium = function() return true end
				j.has = true
				j.popup = function() end
				j.dim = function() end
				j.overlay = function() return nil end
				j.badge = function() return nil end
				j.gate = function(D) return D end
				j.sec_badge = function() end
				j.tab = function() end
				return j
			end
			return F
		end
	end
	end)

M.m = plain(function(F, F)
	return function(F, F)
		return function()
			local F, s, z, C, L, v, D, T, n, x, j, A = task, game, workspace, typeof, getgenv, os, math, table, Vector3, CFrame, Enum, RaycastParams
			local function e(d)
				local c, r = d.game_tab, d.aim_bridge
				local K = d.round_state
				local X = d.motion
				local y, P = d.fx, s:GetService("Players")
				local _ = s:GetService("CollectionService")
				local u = s:GetService("RunService")
				local w, m = s:GetService("ReplicatedStorage"), P.LocalPlayer
				local s = v.clock
				local v = x.new
				local E, b, U = n.new, 0, { enabled = false, predict = true, force = false, auto = false, delay = 0, offset = 15, chance = 0.6, patience = 0.6, odds = 0, risk = 0, cooldown = 3.05, last_shot = 0, last_try = 0, last_eval = 0, since = nil }
				local W, B = c:AddSection({ Name = "sheriff", Position = "left" }), A.new()
				B.FilterType = j.RaycastFilterType.Exclude
				B.IgnoreWater = false
				local J = {}
				local f = -1
				local function M()
					local G = s()
					if G - f > 1 then
						f = G
						J = _:GetTagged("WeaponPassthrough")
					end
					local _, f = { m.Character }, J
					for J, J in f, nil, nil do
						_[#_ + 1] = J
					end
					return _
				end
				local function _(J, f, G)
					local g = f - J
					f = g.Magnitude
					if f <= 0 then
						return true
					end
					local a = r.range()
					if a then
						if f > a * 2 then
							return false
						end
					end
					local a, H = M(), g + g / f * 2.5
					for t = 1, 8, 1 do
						B.FilterDescendantsInstances = a
						f = z:Raycast(J, H, B)
						if not f then
							return true
						end
						g = f.Instance
						if g:IsDescendantOf(G) then
							return true
						end
						if g.Transparency < 1 then
							return false
						end
						a[#a + 1] = g
					end
					return false
				end
				local function B()
					local J = m.Character
					local f = J and (J:FindFirstChild("HumanoidRootPart"))
					if not (f) then
						return nil, nil
					end
					return f:FindFirstChild("GunRaycastAttachment"), f
				end
				local function J()
					local f, G = B()
					if f then
						return f.WorldCFrame
					end
					if G then
						return G.CFrame
					end
					return nil
				end
				local f, G
				local g = -1
				local function a()
					local H, t = f, G
					f, G = nil, nil
					if H then
						if t then
							if H.Parent then
								H.CFrame = t
							end
						end
					end
				end
				local function H(t)
					local Y = B()
					if not (Y) then
						return false
					end
					if f then
						if f ~= Y then
							a()
						end
					end
					if not (f) then
						f = Y
						G = Y.CFrame
					end
					g = b
					Y.WorldCFrame = t
					F.defer(a)
					return true
				end
				local F
				local function G(t)
					if t == F then
						return
					end
					F = t
					U.since = nil
				end
				d, c = w:WaitForChild("Remotes"):WaitForChild("Gameplay"), { "PlayerDataChanged", "RoleSelect", "RoundStart" }
				for t, t in c, nil, nil do
					w = d:FindFirstChild(t)
					if w then
						if w:IsA("RemoteEvent") then
							w.OnClientEvent:Connect(function()
								G(K.target(F))
								end)
						end
					end
				end
				local w = A.new()
				w.FilterType = j.RaycastFilterType.Exclude
				local function t(Y, N)
					local O = m.Character
					local h = O and (O:FindFirstChild("HumanoidRootPart"))
					if not (h) then
						return false
					end
					w.FilterDescendantsInstances = { O, N }
					N = h.Position - Y
					return N.Magnitude < 0.1 or z:Raycast(Y, N, w) == nil
				end
				local function w(Y, N, O, h)
					local l = U.offset
					local Z = { l, l * 0.5, 3 }
					for q, q in Z, nil, nil do
						l = N - O * q
						if _(l, N, Y) then
							if h then
								return l
							elseif t(l, Y) then
								return l
							end
						end
					end
					return nil
				end
				local Y = {}
				c = { n.xAxis, -n.xAxis, n.zAxis, -n.zAxis, n.yAxis, n.new(1, 0, 1), n.new(-1, 0, 1), n.new(1, 0, -1), n.new(-1, 0, -1), n.new(1, 1, 0), n.new(-1, 1, 0), n.new(0, 1, 1), n.new(0, 1, -1), n.new(1, 1, 1), n.new(-1, 1, 1), n.new(1, 1, -1), n.new(-1, 1, -1) }
				for N, N in c, nil, nil do
					Y[#Y + 1] = N.Unit
				end
				local c = { t = 0 }
				local function N(O, h, l)
					local Z = s()
					if c.player == O then
						if Z - c.t < 0.15 then
							if not (c.d) then
								return nil
							end
							local q = l - c.d * c.r
							if _(q, l, h) then
								if t(q, h) then
									return q, c.d
								end
							end
						end
					end
					c.player = O
					c.t = Z
					c.d = nil
					c.r = nil
					Z = m.Character
					O = Z and (Z:FindFirstChild("HumanoidRootPart"))
					if not O then
						return nil
					end
					local q = O.Position - l
					local o = q.Magnitude > 0.1 and q.Unit or n.zAxis
					O = T.clone(Y)
					T.sort(O, function(n, q)
						return n:Dot(o) > q:Dot(o)
						end)
					Z = { 4, 8, 14 }
					for n, n in Z, nil, nil do
						for Z, q in O, nil, nil do
							Z = l + q * n
							if _(Z, l, h) then
								if t(Z, h) then
									c.d = -q
									c.r = n
									return Z, -q
								end
							end
						end
					end
					return nil
				end
				local n = A.new()
				n.FilterType = j.RaycastFilterType.Exclude
				local function j(A, c)
					local O = M()
					for M, M in P:GetPlayers() do
						if M.Character then
							O[#O + 1] = M.Character
						end
					end
					for M = 1, 8, 1 do
						n.FilterDescendantsInstances = O
						M = z:Raycast(A, c * 1000, n)
						if not M then
							return 1000
						end
						if M.Instance.Transparency < 1 then
							return M.Distance
						end
						O[#O + 1] = M.Instance
					end
					return 1000
				end
				local function z(n, A)
					local c = K.data()
					local M, O = c and K.team(c[m.Name], m), {}
					for h, l in P:GetPlayers() do
						if l ~= m and l ~= n and K.alive(l) and (if M then K.ally(l) else not M) then
							h = l.Character
							c = h and (h:FindFirstChild("UpperTorso") or h:FindFirstChild("Torso") or h:FindFirstChild("HumanoidRootPart"))
							if c then
								O[#O + 1] = c.Position
								local n, c = pcall(X.predict, l, A)
								if n then
									if C(c) == "Vector3" then
										O[#O + 1] = c
									end
								end
							end
						end
					end
					return O
				end
				local function n(A, c, P, M)
					if #P == 0 then
						return 0
					end
					local O = c - A
					c = O.Magnitude
					if c < 0.001 then
						return 0
					end
					O /= c
					local h, l = j(A, O), 0
					for j, Z in P, nil, nil do
						j = (Z - A):Dot(O)
						if j > -2 then
							if j < h + 2 then
								local P = Z - (A + O * j)
								if P.Y > -4 then
									if P.Y < 2.4 then
										if E(P.X, 0, P.Z).Magnitude < 2 then
											local A = j < c and 1 or 1 - M
											l = if A > l then A else l
										end
									end
								end
							end
						end
					end
					return l
				end
				local function j(A)
					local c, P = A.point, A.taus
					return { P[3].point, P[2].point, P[4].point, c - E(0, 1.1, 0), c - E(0, 2, 0) }
				end
				local function A(c, P, M)
					local O = {}
					if P then
						local h = M - P.Position
						if h.Magnitude > 1 then
							local P = h.Unit
							O[1] = P
							local M = E(h.X, 0, h.Z)
							if M.Magnitude > 1 then
								if D.abs(P.Y) > 0.2 then
									O[2] = M.Unit
								end
							end
						end
					end
					for P, P in c.lines, nil, nil do
						O[#O + 1] = P.Y > 0.05 and -P or P
					end
					return O
				end
				local function c(P, M)
					local O = P.Character
					if not (O) then
						return nil
					end
					local h = J()
					if not (U.predict) then
						local l = O:FindFirstChild("UpperTorso") or O:FindFirstChild("Torso") or O:FindFirstChild("HumanoidRootPart")
						if l then
							if not (h) then
								return nil
							end
						else
							return nil
						end
						return h.Position, l.Position, 1, 0
					end
					local l = X.plan(P)
					if not l then
						return nil
					end
					local Z = l.point
					local q = m.Character
					local o = q and (q:FindFirstChild("HumanoidRootPart"))
					if M then
						if h then
							for V, V in j(l) do
								if _(h.Position, V, O) then
									return h.Position, V
								end
							end
						end
						if not (U.force) then
							return nil
						end
						q = A(l, o, Z)
						for V, p in q, nil, nil do
							V = w(O, Z, p)
							if V then
								return V, Z
							end
						end
						local V = N(P, O, Z)
						if V then
							return V, Z
						end
						for p, p in q, nil, nil do
							V = w(O, Z, p, true)
							if V then
								return V, Z
							end
						end
						for p, p in Y, nil, nil do
							V = w(O, Z, -p, true)
							if V then
								return V, Z
							end
						end
						return nil
					end
					local V = z(P, l.tau)
					local z, p, i, k, S
					local function I(R, Q, Fo, so)
						local zo = n(R, Q, V, Fo)
						local n = Fo * (1 - zo) - zo * 0.5 + so
						if S then
							if n > S then
								z, p, i, k, S = R, Q, Fo, zo, n
							end
						else
							z, p, i, k, S = R, Q, Fo, zo, n
						end
						return zo
					end
					if h then
						M, q = h.Position, {}
						for n, n in j(l) do
							q[#q + 1] = { n, X.odds(P, l, M, n) }
						end
						T.sort(q, function(n, j)
							return n[2] > j[2]
							end)
						for n, n in q, nil, nil do
							if _(M, n[1], O) then
								if I(M, n[1], n[2], 0.02) <= 0 then
									break
								end
							end
						end
					end
					if U.force then
						local n, j = A(l, o, Z), false
						local function A(o, V)
							local S = Z + V * 6
							I(o, S, X.odds(P, l, o, S), 0)
							j = true
						end
						for o, o in n, nil, nil do
							q = w(O, Z, o)
							if q then
								A(q, o)
							end
						end
						M = not j and (not z or i < 0.5)
						if M then
							local o, V = N(P, O, Z)
							if o then
								A(o, V)
							end
						end
						if not j and not z then
							for N, o in n, nil, nil do
								N = w(O, Z, o, true)
								if N then
									A(N, o)
								end
							end
							if not j then
								for j, N in Y, nil, nil do
									j = w(O, Z, -N, true)
									if j then
										A(j, -N)
										break
									end
								end
							end
						end
						A = z and i < 0.995 and (if h then (z - h.Position).Magnitude > 0.05 else not h)
						if A then
							local j, A = z, p
							local w, Y = not t(j, O), { 1.1, 2 }
							for N, o in Y, nil, nil do
								n = E(0, o, 0)
								N, o = j - n, A - n
								if _(N, Z - n, O) and (w or t(N, O)) then
									I(N, o, X.odds(P, l, N, o), 0)
								end
							end
						end
					end
					if not z then
						return nil
					end
					q, O, h, M = z, p, i, k
					return q, O, h, M
				end
				local function z()
					if F then
						if K.sheriff() then
							if not (K.alive(F)) then
								return false
							end
						else
							return false
						end
					else
						return false
					end
					local n = F.Character
					local j = n and (n:FindFirstChildOfClass("Humanoid"))
					if j then
						if j.Health <= 0 then
							return false
						end
					else
						return false
					end
					j = X.mode(F)
					return j ~= nil and j ~= "erratic"
				end
				local function n()
					if U.enabled then
						if not (z()) then
							return nil
						end
					else
						return nil
					end
					local j, A = c(F)
					if not (j) then
						return nil
					end
					local P = J()
					if U.force and (if P then (j - P.Position).Magnitude > 0.05 else not P) then
						if not (H(x.lookAt(j, A))) then
							return nil
						end
					end
					X.note(F, j, A)
					return v(A)
				end
				r.register(1, n)
				local n
				local j, A = false, 0
				r.silent_target = function()
					if not (U.enabled) then
						return nil
					end
					local P = s()
					if n ~= F or P >= A then
						n = F
						A = P + 0.05
						local n, A = z() and c(F, true) ~= nil
						if n then
							local _ = U.force
							A = if _ then B() ~= nil else not _
						else
							A = n
						end
						j = A
					end
					P = j and F or nil
					return P
				end
				local n = {}
				local function j(A, P, _, w)
					if C(A) ~= "Instance" then
						return
					end
					local E = m.Character
					if E then
						if A:IsDescendantOf(E) then
							U.last_shot = s()
							X.fired(P, _, w)
						end
					end
				end
				local function A()
					if #n > 0 then
						return
					end
					local P = r.service()
					if P then
						if C(P.GunFired) == "Instance" then
							n[1] = P.GunFired.OnClientEvent:Connect(j)
						end
					end
				end
				local function C()
					for j = 1, #n, 1 do
						n[j]:Disconnect()
					end
					T.clear(n)
				end
				local T = y("shoot", function(n, j, y)
					local P = n:FindFirstChild("Shoot")
					if P then
						if not (P:IsA("RemoteEvent")) then
							return false
						end
					else
						return false
					end
					P:FireServer(x.lookAt(j, y), v(y))
					return true
					end)
				local function v(n)
					if U.auto then
						if L().AUTOFARM_HOLD then
							return
						end
					else
						return
					end
					if not (z()) then
						U.since = nil
						return
					end
					local z, x = K.stored(m, "Gun")
					if not (z) then
						return
					end
					if not (x) then
						local j = m.Character
						local y = j and (j:FindFirstChildOfClass("Humanoid"))
						if y then
							y:EquipTool(z)
						end
						return
					end
					if n - U.last_shot < U.cooldown + U.delay then
						U.since = nil
						return
					end
					if n - U.last_try < 0.25 then
						return
					elseif n - U.last_eval < 0.05 then
						return
					end
					U.last_eval = n
					local j, y, P, _ = c(F)
					U.odds = P or 0
					U.risk = _ or 0
					if not (j) then
						U.since = nil
						return
					end
					U.since = U.since or n
					x = if U.patience > 0 then U.chance * (1 - 0.6 * D.min(1, (n - U.since) / U.patience)) else 0
					if U.odds < x then
						return
					elseif U.risk > 0.1 then
						return
					end
					X.note(F, j, y)
					if T(z, j, y) then
						U.last_try = n
						U.since = nil
					end
				end
				local z
				local D = 0
				local function T()
					if z then
						return
					end
					r.install()
					A()
					G(K.target(F))
					z = u.Heartbeat:Connect(function()
						b += 1
						if f then
							if b > g then
								a()
							end
						end
						if not (r.intact()) then
							r.install()
						end
						A()
						local n = s()
						if (if F then not K.alive(F) else not F) or n >= D then
							D = n + 0.15
							G(K.target(F))
						end
						if F then
							X.track(F)
						end
						v(n)
						end)
				end
				local function s()
					if z then
						z:Disconnect()
						z = nil
					end
					a()
					F = nil
				end
				W:AddToggle({ Name = "silent", Icon = "crosshair", Default = false, Flag = "silent", Callback = function(F)
					U.enabled = F
					L().SILENT_AIM_ACTIVE = F
					if F then
						T()
					elseif not (U.auto) then
						s()
					end
					end })
				W:AddToggle({ Name = "prediction", Icon = "brain", Default = true, Flag = "Silent Prediction", Callback = function(F)
					U.predict = F
					X.cfg.learn = F
					end })
				W:AddToggle({ Name = "force shoot", Icon = "zap", Default = false, Flag = "Silent Force", Option = true, Premium = true, Callback = function(F)
					U.force = F
					if not (F) then
						a()
					end
					end }).Option:AddSlider({ Name = "origin", Default = 15, Min = 3, Max = 40, Round = 0, Type = " studs", Flag = "silent_stand_off", Callback = function(F)
					U.offset = F
					end })
				d = W:AddToggle({ Name = "auto shoot", Icon = "target", Default = false, Flag = "Auto Shoot", Option = true, Callback = function(F)
					U.auto = F
					if F then
						T()
					elseif not (U.enabled) then
						s()
					end
					end })
				d.Option:AddSlider({ Name = "hit chance", Default = 60, Min = 0, Max = 100, Round = 0, Type = "%", Flag = "silent_auto_chance", Callback = function(F)
					U.chance = F / 100
					end })
				d.Option:AddSlider({ Name = "max wait", Default = 600, Min = 0, Max = 2000, Round = 0, Type = "ms", Flag = "silent_auto_wait", Callback = function(F)
					U.patience = F / 1000
					end })
				d.Option:AddSlider({ Name = "delay", Default = 0, Min = 0, Max = 600, Round = 0, Type = "ms", Flag = "silent_auto_delay", Callback = function(F)
					U.delay = F / 1000
					end })
				L().SILENT_UNLOAD = function()
					U.enabled = false
					U.predict = false
					U.force = false
					U.auto = false
					L().SILENT_AIM_ACTIVE = false
					s()
					C()
					r.restore()
					X.stop()
				end
			end
			return e
		end
	end
	end)

M.o = plain(function(F, F)
	return function(F, F)
		return function()
			local F, s, z, C, L, v, D, T, n = task, game, pcall, ipairs, type, require, getgenv, os, table
			local function x(j)
				local A, e = j.game_tab, j.round_state
				local d, c, r = j.fx, A:AddSection({ Name = "murder", Position = "center" }), s:GetService("ReplicatedStorage")
				local j = s:GetService("Players")
				s:GetService("RunService")
				local s, A, K, X, y, P = j.LocalPlayer, false, false, 30, false
				local function _()
					return v(r:WaitForChild("Modules"):WaitForChild("CurrentRoundClient"))
				end
				local function v()
					local r = P
					if r then
					else
						local u, w = z(_)
						if u then
							if L(w) ~= "table" then
								y = false
								return
							end
						else
							y = false
							return
						end
						P, r = w, w
					end
					local P = r.PlayerData
					if L(P) ~= "table" then
						y = false
						return
					end
					local L, r = P[s.Name], s.Character
					P = L ~= nil and not L.Dead and (L.Role == "Murderer" or L.Role == "Zombie" or L.KnifeEnabled == true or r ~= nil and r:GetAttribute("Zombie") == true)
					y = P
				end
				local function L()
					local r = s.Character
					if r then
						local P = r:FindFirstChild("Knife")
						if P then
							return P, true
						end
					end
					r = s:FindFirstChildOfClass("Backpack")
					if r then
						local P = r:FindFirstChild("Knife")
						if P then
							return P, false
						end
					end
					return nil, false
				end
				local function r()
					local P, _ = L()
					if not P then
						return nil
					end
					if not (_) then
						local L = s.Character and s.Character:FindFirstChildOfClass("Humanoid")
						if L then
							z(function()
								L:EquipTool(P)
								end)
						end
						return nil
					end
					return P
				end
				local L = d("stab", function(P)
					local _ = P:FindFirstChild("Events")
					local P = _ and (_:FindFirstChild("KnifeStabbed"))
					if P then
						z(function()
							P:FireServer()
							end)
					end
					end)
				local P, _ = d("knifehit", function(d, u)
					local w = d:FindFirstChild("Events")
					local d = w and (w:FindFirstChild("HandleTouched"))
					if d then
						z(function()
							d:FireServer(u)
							end)
					end
					end), 0
				local d, u = D(), {}
				F.spawn(function()
					while F.wait(0.3) do
						if A then
							z(v)
						elseif K then
							z(v)
						end
					end
					end)
				local function w(m, E)
					if m == s then
						return nil
					elseif e.ally(m) then
						return nil
					end
					local e = m.Character
					m = e and (e:FindFirstChildOfClass("Humanoid"))
					if m then
						if m.Health <= 0 then
							return nil
						end
					else
						return nil
					end
					m = e:FindFirstChild("HumanoidRootPart") or (e:FindFirstChild("Head"))
					if not m then
						return nil
					end
					if K then
						return m
					end
					if A then
						if E then
							if (m.Position - E.Position).Magnitude <= X then
								return m
							end
						end
					end
					return nil
				end
				local function e()
					if A then
						if y then
							if d.AUTOFARM_HOLD then
								return
							end
						else
							return
						end
					elseif K then
						if y then
							if d.AUTOFARM_HOLD then
								return
							end
						else
							return
						end
					else
						return
					end
					local d = r()
					if d then
						if T.clock() - _ < 0.05 then
							return
						end
					else
						return
					end
					local r = s.Character
					local s = r and (r:FindFirstChild("HumanoidRootPart"))
					n.clear(u)
					for n, r in C(j:GetPlayers()) do
						n = w(r, s)
						if n then
							u[#u + 1] = n
						end
					end
					if #u == 0 then
						return
					end
					L(d)
					for s = 1, #u, 1 do
						P(d, u[s])
					end
					_ = T.clock()
				end
				F.spawn(function()
					while F.wait() do
						z(e)
					end
					end)
				c:AddToggle({ Name = "kill all", Icon = "skull", Default = false, Flag = "Kill All", Callback = function(s)
					K = s
					if s then
						F.spawn(v)
					end
					end })
				D().KILLAURA_UNLOAD = function()
					A, K = false, false
				end
				return c
			end
			return x
		end
	end
	end)

M.h = function()
	return LurimaLib
end

local main = plain(function(F, s, z)
	return function(z, C, C)
		local C = z[1]
		local L = z[2]
		return function()

			local v, D = rawget(getfenv(), "request") or syn and syn.request or http and http.request or fluxus and fluxus.request or getgenv and getgenv().request or http_request or request
			if type(v) ~= "function" then
				v = function()
					return nil
				end
				D = v
			else
				D = v
			end
			D = function() return nil end
			local v, T = game:GetService("HttpService"), {}
			do
				local n = bit32.band
				local x = bit32.bxor
				local j = bit32.bnot
				local A = bit32.rrotate
				local e = bit32.rshift
				local d = string.char
				local c = string.byte
				local r = string.rep
				local K = string.sub
				local X = table.concat
				local y, P = math.floor, {}
				F:uT(P, 0, 1116352408, 1899447441, 3049323471, 3921009573, 961987163, 1508970993, 2453635748, 2870763221, 3624381080, 310598401, 607225278, 1426881987, 1925078388, 2162078206, 2614888103, 3248222580, 3835390401, 4022224774, 264347078, 604807628, 770255983, 1249150122, 1555081692, 1996064986, 2554220882, 2821834349, 2952996808, 3210313671, 3336571891, 3584528711, 113926993, 338241895, 666307205, 773529912, 1294757372, 1396182291, 1695183700, 1986661051, 2177026350, 2456956037, 2730485921, 2820302411, 3259730800, 3345764771, 3516065817, 3600352804, 4094571909, 275423344, 430227734, 506948616, 659060556, 883997877, 958139571, 1322822218, 1537002063, 1747873779, 1955562222, 2024104815, 2227730452, 2361852424, 2428436474, 2756734187, 3204031479, 3329325298)
				local function _(u)
					local w, m, E, b, U, W, B, J, f, M = getfenv(), 1779033703, 3144134277, 1013904242, 2773480762, 1359893119, 2600822924, 528734635, 1541459225, #u
					local G, g, a = M * 8 % 4294967296, y(M * 8 / 4294967296), (56 - (M + 1) % 64) % 64
					u ..= "\128" .. r("\0", a) .. d(y(g / 16777216) % 256, y(g / 65536) % 256, y(g / 256) % 256, g % 256, y(G / 16777216) % 256, y(G / 65536) % 256, y(G / 256) % 256, G % 256)
					G = table.create and table.create(64, 0) or {}
					for H = 1, #u, 64 do
						for t = 0, 15, 1 do
							a = H + t * 4
							G[t + 1] = c(u, a) * 16777216 + c(u, a + 1) * 65536 + c(u, a + 2) * 256 + c(u, a + 3)
						end
						for u = 17, 64, 1 do
							M, g = G[u - 15], G[u - 2]
							H, w = x(A(M, 7), A(M, 18), e(M, 3)), x(A(g, 17), A(g, 19), e(g, 10))
							G[u] = (G[u - 16] + H + G[u - 7] + w) % 4294967296
						end
						local e, u, w, M, g, a, H, t = W, B, J, f, m, E, b, U
						for Y = 1, 64, 1 do
							local N, O = x(A(e, 6), A(e, 11), A(e, 25)), x(n(e, u), n(j(e), w))
							local j, h = (M + N + O + P[Y] + G[Y]) % 4294967296, (x(A(g, 2), A(g, 13), A(g, 22)) + x(n(g, a), n(g, H), n(a, H))) % 4294967296
							e, M, g, t, u, w, a, H = (t + j) % 4294967296, w, (j + h) % 4294967296, H, e, u, g, a
						end
						m, E, b, U, W, B, J = (m + g) % 4294967296, (E + a) % 4294967296, (b + H) % 4294967296, (U + t) % 4294967296, (W + e) % 4294967296, (B + u) % 4294967296, (J + w) % 4294967296
						f = (f + M) % 4294967296
					end
					local function n(j)
						return d(y(j / 16777216) % 256, y(j / 65536) % 256, y(j / 256) % 256, j % 256)
					end
					return n(m) .. n(E) .. n(b) .. n(U) .. n(W) .. n(B) .. n(J) .. n(f)
				end
				local function n(j, A)
					j = if #j > 64 then _(j) else j
					j = if #j < 64 then j .. r("\0", 64 - #j) else j
					local e, P = {}, {}
					for u = 1, 64, 1 do
						local w = c(j, u)
						e[u] = d(x(w, 92))
						P[u] = d(x(w, 54))
					end
					return _(X(e) .. _(X(P) .. A))
				end
				local function j(A)
					local e, P, u, w = {}, 0, #A, 1
					while w <= u do
						local u, m, E = c(A, w), c(A, w + 1), c(A, w + 2)
						local A = u * 65536 + (m or 0) * 256 + (E or 0)
						P += 1
						e[P] = K("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_", y(A / 262144) + 1, y(A / 262144) + 1)
						P += 1
						e[P] = K("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_", y(A / 4096) % 64 + 1, y(A / 4096) % 64 + 1)
						if m then
							P += 1
							e[P] = K("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_", y(A / 64) % 64 + 1, y(A / 64) % 64 + 1)
						end
						if E then
							P += 1
							e[P] = K("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_", A % 64 + 1, A % 64 + 1)
						end
						w = w + 3
					end
					return X(e)
				end
				local A = {}
				for e = 1, 64, 1 do
					A[K("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/", e, e)] = e - 1
				end
				local function e(P)
					P = P:gsub("-", "+"):gsub("_", "/"):gsub("[^A-Za-z0-9+/=]", "")
					local u = (4 - #P % 4) % 4
					P ..= r("=", u)
					local r, w = {}, 0
					for m = 1, #P, 4 do
						local E, b, U, W = A[K(P, m, m)] or 0, A[K(P, m + 1, m + 1)] or 0, A[K(P, m + 2, m + 2)] or 0, A[K(P, m + 3, m + 3)] or 0
						u = E * 262144 + b * 4096 + U * 64 + W
						w += 1
						r[w] = d(y(u / 65536) % 256)
						if K(P, m + 2, m + 2) ~= "=" then
							w += 1
							r[w] = d(y(u / 256) % 256)
						end
						if K(P, m + 3, m + 3) ~= "=" then
							w += 1
							r[w] = d(u % 256)
						end
					end
					return X(r)
				end
				local A = (function(r)
					local K = ".."
					local function P(u)

						return d(tonumber(u, 16))
					end
					return (r:gsub(K, P))
					end)("02d417c2bd7b033a00d3c4e9fda43fc56761f68f516cf68a68a6110f2cb99e49")
				local r = Random.new(tick() * 1000000 % 2147483647 + os.time())
				local function K(P)
					local u = {}
					for w = 1, P, 1 do
						u[w] = d(r:NextInteger(0, 255))
					end
					return X(u)
				end
				local function r(P)
					local u = {}
					for w = 8, 1, -1 do
						u[w] = d(P % 256)
						P = y(P / 256)
					end
					return X(u)
				end
				local function y(P)

					return (string.gsub(P, "[^%w%-%._~/]", function(P)

						return string.format("%%%02X", string.byte(P))
						end))
				end
				local P = bit32.lshift
				local u = bit32.rshift
				local w = bit32.band
				local function m(E)
					local function b(U)
						local W, B, J, f = c(E, U, U + 3)
						return f * 16777216 + J * 65536 + B * 256 + W
					end
					local E = b(1)
					local U = b(5)
					local W = b(9)
					local B = b(13)
					local b, J, f, M
					if E == 0 and U == 0 and W == 0 and B == 0 then
						E = 2654435769
						U = 608135816
						W = 3084996962
						B = 2246822507
						b, J, f, M = E, U, W, B
					else
						b, J, f, M = E, U, W, B
					end
					local function E()
						local U = x(b, P(b, 11))
						U, b, J, f = x(U, u(U, 8)), J, f, M
						local P = x(x(M, u(M, 19)), U)
						M = P
						return P
					end
					return E
				end
				local function P(E, b)
					local W, B = m(n(A, "SHITARO-ASSET-MASK-v1\0" .. b)), #E
					if buffer and buffer.fromstring then
						local m, J = buffer.fromstring(E), 0
						while J + 4 <= B do
							buffer.writeu32(m, J, x(buffer.readu32(m, J), W()))
							J += 4
						end
						if J < B then
							local f, M = W(), 0
							while J + M < B do
								buffer.writeu8(m, J + M, x(buffer.readu8(m, J + M), w(u(f, M * 8), 255)))
								M += 1
							end
						end
						return buffer.tostring(m)
					end
					local m, U, J = {}, 1, 0
					while U <= B do
						b = W()
						for W = 0, 3, 1 do
							if U + W <= B then
								J += 1
								m[J] = d(x(c(E, U + W), w(u(b, W * 8), 255)))
							end
						end
						U = U + 4
					end
					return X(m)
				end
				local function x(d)
					local u = {}
					u.done = false
					u.ok = false
					u.response = nil
					task.spawn(function()

						u.ok, u.response = pcall(D, d)
						u.done = true
						end)
					local d = os.clock() + 8
					while true do
						local w = u.done
						if not (if w then not w else os.clock() < d) then
							break
						end
						task.wait(0.05)
					end
					return u.done and u.ok, u.response
				end
				local function d(X, u, w)
					local m, E = getfenv(), K(16)
					local b = r(os.time())
					local U = j(E .. b .. n(A, "SHITARO-" .. u .. "-REQ-v1\0" .. w .. "\0" .. E .. "\0" .. b))
					local W, B = x({ Url = X .. y(w), Method = "GET", Headers = { ["X-Shitaro-Token"] = U, Accept = "*/*", ["Cache-Control"] = "no-cache" } })
					if W then
						if type(B) ~= "table" then
							return nil
						elseif B.StatusCode ~= 200 then
							return nil
						end
					else
						return nil
					end
					b = B.Body
					if type(b) ~= "string" then
						return nil
					elseif #b == 0 then
						return nil
					end
					W = B.Headers or {}
					m = W["X-Shitaro-Sig"] or W["x-shitaro-sig"] or ""
					if m == "" then
						return nil
					end
					if e(m) ~= n(A, "SHITARO-" .. u .. "-RESP-v1\0" .. w .. "\0" .. E .. "\0" .. r(#b) .. b) then
						return nil
					end
					if u == "ASSET" then
						return P(b, E)
					end
					return b
				end
				local function x(X)
					return d("https://shitaro.lol/api/library/", "LIB", X)
				end
				T.lib = x
				local function x(X)
					return d("https://shitaro.lol/api/assets/", "ASSET", X)
				end
				T.asset = x
				local function x(d)

					return (string.gsub(d, ".", function(d)

						return string.format("%02x", c(d))
						end))
				end
				local function d(c, X, y, P)
					local w = v:JSONEncode(y)
					local m, E, b = x(_(w)), K(16), r(os.time())
					local x, K = j(E .. b .. n(A, "SHITARO-" .. X .. "-REQ-v1\0" .. m .. "\0" .. E .. "\0" .. b)), {}
					K.done = false
					task.spawn(function()

						K.ok, K.res = pcall(D, { Url = "https://shitaro.lol" .. c, Method = "POST", Headers = { ["X-Shitaro-Token"] = x, ["Content-Type"] = "application/json", Accept = "*/*", ["Cache-Control"] = "no-cache" }, Body = w })
						K.done = true
						end)
					y = os.clock() + (P or 8)
					while true do
						P = K.done
						if not (if P then not P else os.clock() < y) then
							break
						end
						task.wait(0.05)
					end
					P = K.res
					if K.done then
						if K.ok then
							if type(P) ~= "table" then
								return nil, 0
							end
						else
							return nil, 0
						end
					else
						return nil, 0
					end
					y, b = tonumber(P.StatusCode) or 0, type(P.Body) == "string" and P.Body or ""
					if y ~= 200 then
						local x, j = pcall(v.JSONDecode, v, b)
						return nil, y, x and type(j) == "table" and j or nil
					end
					local x = P.Headers or {}
					P = x["X-Shitaro-Sig"] or x["x-shitaro-sig"] or ""
					if P == "" then
						return nil, -1
					elseif e(P) ~= n(A, "SHITARO-" .. X .. "-RESP-v1\0" .. m .. "\0" .. E .. "\0" .. r(#b) .. b) then
						return nil, -1
					end
					E, P = pcall(v.JSONDecode, v, b)
					return E and type(P) == "table" and P or nil, y
				end
				T.post = d
			end
			local n
			do
				local x = bit32.bxor
				local j = bit32.lrotate
				local A = bit32.lshift
				local e = bit32.rshift
				local d = bit32.band
				local c = string.byte
				local r = string.char
				local K = string.sub
				local X, y = table.concat, {}
				F:uT(y, 0, 91, 39, 228, 145, 12, 189, 122, 54, 241, 72, 146, 174, 99, 213, 31, 140, 42, 116, 176, 89, 238, 19, 199, 109, 159, 53, 136, 76, 161, 112, 219, 38)
				local P = {}
				F:uT(P, 0, { 2654435769, 2246822507 }, { 608135816, 3266489909 }, { 3084996962, 668265263 }, { 2246822507, 374761393 })
				local _
				local function u()
					if _ then
						local w = _
						return w
					end
					_ = {}
					local w, m, E = 1, 64, 1
					for b = w, m, E do
						local m = _
						m[c("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/", b)] = b - 1
					end
					w = _
					return w
				end
				local function _(w)
					local E, b, U, W, B = u(), {}, 0, 0, 0
					for u = 1, #w, 1 do
						local J = c(w, u)
						u = E[J]
						if u then
							U = U * 64 + u
							W += 6
							if W >= 8 then
								W -= 8
								local u = 2 ^ W
								local w = math.floor(U / u)
								U -= w * u
								B += 1
								b[B] = r(w % 256)
							end
						else
							if J ~= 61 then
								if J ~= 10 then
									if J ~= 13 then
										if J ~= 32 then
											if J ~= 9 then
												return nil
											end
										end
									end
								end
							end
						end
					end
					return X(b)
				end
				local function u(w, m, E)
					local b = m
					for m = 1, #w, 1 do
						b = (x(j(x(b, w[m]), 7), E))
					end
					return b
				end
				local function w(m)

					local b = table.create(#y + #m)
					for E = 1, #y, 1 do
						b[E] = y[E]
					end
					for E = 1, #m, 1 do
						b[#y + E] = c(m, E)
					end
					local y = u(b, P[1][1], P[1][2])
					local m = u(b, P[2][1], P[2][2])
					local E = u(b, P[3][1], P[3][2])
					local U = u(b, P[4][1], P[4][2])
					local P, u, b, W
					if y == 0 and m == 0 and E == 0 and U == 0 then
						y = 2654435769
						m = 608135816
						E = 3084996962
						U = 2246822507
						P, u, b, W = y, m, E, U
					else
						P, u, b, W = y, m, E, U
					end
					local function y()
						local m = x(P, A(P, 11))
						m, P, u, b = x(m, e(m, 8)), u, b, W
						local A = x(x(W, e(W, 19)), m)
						W = A
						return A
					end
					return y
				end
				local function A(y, P)
					local u, m, E = getfenv(), w(y), #P
					if buffer and buffer.fromstring then
						local y, w = buffer.fromstring(P), 0
						while w + 4 <= E do
							buffer.writeu32(y, w, x(buffer.readu32(y, w), m()))
							w += 4
						end
						if w < E then
							local b, U = m(), 0
							while w + U < E do
								buffer.writeu8(y, w + U, x(buffer.readu8(y, w + U), d(e(b, U * 8), 255)))
								U += 1
							end
						end
						return buffer.tostring(y)
					end
					local y, w, b = {}, 1, 0
					while w <= E do
						u = m()
						for m = 0, 3, 1 do
							if w + m <= E then
								b += 1
								y[b] = r(x(c(P, w + m), d(e(u, m * 8), 255)))
							end
						end
						w = w + 4
					end
					return X(y)
				end
				local function e(d)
					local r, X, y = 608135816, #d, 1
					while y + 7 <= X do
						local P, u, w, m, E, b, U, W = c(d, y, y + 7)
						r = x(j(x(x(j(x(x(j(x(x(j(x(x(j(x(x(j(x(x(j(x(x(j(x(r, P), 7), 2654435769), u), 7), 2654435769), w), 7), 2654435769), m), 7), 2654435769), E), 7), 2654435769), b), 7), 2654435769), U), 7), 2654435769), W), 7), 2654435769)
						y = y + 8
					end
					while y <= X do
						r = x(j(x(r, c(d, y)), 7), 2654435769)
						y = y + 1
					end
					return r
				end
				local function x(j)
					local d = getfenv()
					if type(j) ~= "string" then
						return nil
					elseif #j < 11 then
						return nil
					end
					local r
					if c(j, 1) ~= 83 then
						r = _(j)
						if type(r) ~= "string" then
							return nil
						elseif #r < 11 then
							return nil
						end
					else
						r = j
					end
					if c(r, 1) ~= 83 then
						return nil
					end
					d = c(r, 2)
					if d ~= 1 then
						if d ~= 2 then
							return nil
						end
					end
					local j, X, y, P = c(r, 7, 10)
					d = A(K(r, 3, 6), K(r, 11))
					if e(d) ~= P * 16777216 + y * 65536 + X * 256 + j then
						return nil
					end
					return d
				end
				n = x
			end
			local x = game:GetService("ContentProvider")
			local j = game:GetService("UserInputService")
			local A
			pcall(function()
				A = j:GetPlatform()
				end)
			local e, d = A == Enum.Platform.Android or A == Enum.Platform.IOS
			if e then
				d = e
			else
				local A = j.TouchEnabled
				if A then
					local c = j.KeyboardEnabled
					d = if c then not j.MouseEnabled else not c
				else
					d = A
				end
			end
			local j, A, c, r = "", false, next, { identifyexecutor, getexecutorname }
			for K, X in c, r, nil do
				if type(X) == "function" then
					K, e = pcall(X)
					if K and type(e) == "string" and e ~= "" then
						j, A = string.lower(e), true
						break
					end
				end
			end
			c = string.find(j, "delta", 1, true) ~= nil
			local j = c or d and not A
			getgenv().shitaro_mobile = d
			getgenv().shitaro_delta = c
			getgenv().shitaro_compat = j
			local A = game:GetService("Players").LocalPlayer:FindFirstChildOfClass("PlayerGui") or game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
			local K = game:GetService("CoreGui")
			local function X()

				if not (j) then
					if type(gethui) == "function" then
						local P, _ = pcall(gethui)
						if P then
							if typeof(_) == "Instance" then
								return _
							end
						end
					end
				end
				return j and A or K or A
			end
			local K, y, P = {}, {}
			local _, u, w, m = j, j
			local function E(b)

				if type(b) ~= "string" then
					return nil
				elseif #b == 0 then
					return nil
				end
				local W, B = pcall(function()
					return v:JSONDecode(b)
					end)
				if W then
					if type(B) == "table" then
						if type(B.f) == "table" then
							return B
						end
					end
				end
				return nil
			end
			local function b()

				if w then
					local W = w
					return W
				end
				local W = n(T.asset("b53227f0da.png"))
				if type(W) ~= "string" then
					return nil
				elseif #W == 0 then
					return nil
				end
				local B, J = {}, {}
				for f in string.gmatch(W, "([^\n]+)") do
					local W, M, G, g = string.match(f, "^(.-)\9(.-)\9(%d+)\9(%a+)$")
					f = tonumber(G)
					if W then
						if W ~= "" then
							if M then
								if M ~= "" then
									if f then
										if f > 0 then
											B[W] = { srv = M, size = f, kind = g }
											if g ~= "data" then
												J[#J + 1] = W
											end
										end
									end
								end
							end
						end
					end
				end
				if not (next(B)) then
					return nil
				end
				table.sort(J)
				w, m = B, J
				return B
			end
			local function U()
				local W = b()
				if W then
					local B, J, f, M = {}, 1, #m, 1
					for G = J, f, M do
						local J = W[m[G]]
						B[G] = { n = m[G], s = J.size }
					end
					return B
				end
				if P then
					W = P
					return W.f
				end
				W = E(T.asset("index"))
				if W then
					P = W
					return W.f
				end
				return {}
			end
			local function E(W)
				local J = b()
				if J then
					local f = J[W]
					return f and f.size or nil
				end
				if not (P) then
					return nil
				end
				local J, f = ipairs, P
				for M, M in J(f.f) do
					if type(M) == "table" then
						if M.n == W then
							return M.s
						end
					end
				end
			end
			local function W()

				return getcustomasset or getsynasset or syn and syn.get_custom_asset or fluxus and fluxus.get_custom_asset
			end
			local function B(J)

				if string.match(J, "%.mp3$") then
					return "sound"
				elseif string.match(J, "%.wav$") then
					return "sound"
				elseif string.match(J, "%.ogg$") then
					return "sound"
				end
				return "image"
			end
			local function J(f, M)

				local g, a
				if M == "sound" then
					g = Instance.new("Sound")
					g.SoundId = f
					a = g
				else
					g = Instance.new("ImageLabel")
					g.Image = f
					a = g
				end
				local M
				pcall(function()
					x:PreloadAsync({ a }, function(x, x)
						M = x
						end)
					end)
				pcall(function()
					a:Destroy()
					end)
				f = M == Enum.AssetFetchStatus.Success
				return f
			end
			local function x(f)

				if type(delfile) ~= "function" then
					return false
				end
				return pcall(delfile, f) == true
			end
			local function f(M)

				local g = string.match(M, "(%.%w+)$") or ""
				return string.format("shv_%08x%08x%s", math.random(0, 268435455), math.random(0, 268435455), g)
			end
			local function M(G, g)
				local H = W()
				if type(H) ~= "function" then
					return nil
				elseif type(writefile) ~= "function" then
					return nil
				end
				local W, t = B(G), f(G)
				if not (pcall(writefile, t, g)) then
					return nil
				end
				local B, f = pcall(H, t)
				if B then
					if type(f) ~= "string" then
						x(t)
						return nil
					elseif f == "" then
						x(t)
						return nil
					end
				else
					x(t)
					return nil
				end
				if not (u) then
					J(f, W)
				end
				if _ then
				else
					if u then
					else
						_ = true
						if x(t) then
							if J(f, W) then
								return f
							end
							u = true
							if not (pcall(writefile, t, g)) then
								return nil
							end
							B, G = pcall(H, t)
							if B then
								if type(G) ~= "string" then
									return nil
								elseif G == "" then
									return nil
								end
							else
								return nil
							end
							J(G, W)
							f = G
						else
							u = true
						end
					end
				end
				if u then
					y[#y + 1] = t
				elseif not (x(t)) then
					y[#y + 1] = t
				end
				return f
			end
			local function _(W)
				local B = getfenv()
				if type(W) ~= "string" then
					return nil
				elseif W == "" then
					return nil
				end
				W = string.gsub(W, "\\", "/")
				W = string.gsub(W, "^%./", "")
				local f = K[W]
				if f then
					return f
				end
				f = b()
				local G = f and f[W]
				f = T.asset(G and G.srv or W)
				if type(f) ~= "string" then
					return nil
				elseif #f == 0 then
					return nil
				end
				if G then
					f = n(f)
					if type(f) ~= "string" then
						return nil
					elseif #f ~= G.size then
						return nil
					end
				else
					local G = E(W)
					if type(G) == "number" then
						if G > 0 then
							if #f ~= G then
								return nil
							end
						end
					end
				end
				B = M(W, f)
				if B then
					K[W] = B
				end
				return B
			end
			local function K()

				if type(delfile) ~= "function" then
					return
				end
				local W, B = { "assets/shitaro_index.dat", "assets/cloud_accent.png" }, {}
				if w and m then
					local w, f, G = 1, #m, 1
					for g = w, f, G do
						B[g] = { n = m[g] }
					end
				else
					if P then
						local w, m = type, P
						if w(m.f) == "table" then
							local w = P
							B = w.f
						end
					end
				end
				for P, P in ipairs(B) do
					if type(P) == "table" then
						if type(P.n) == "string" then
							W[#W + 1] = string.find(P.n, "/", 1, true) and P.n or "assets/" .. P.n
						end
					end
				end
				for P, P in ipairs(W) do
					if type(isfile) == "function" then
						local w, m = pcall(isfile, P)
						if w then
							if m then
								pcall(delfile, P)
							end
						end
					end
				end
				if type(listfiles) ~= "function" then
					return
				end
				local P, w = pcall(listfiles, "")
				if P then
					if type(w) ~= "table" then
						return
					end
				else
					return
				end
				for P, P in ipairs(w) do
					W = string.match(string.gsub(tostring(P), "\\", "/"), "([^/]+)$")
					if W then
						if string.match(W, "^shitaro_snd_%d+") then
							pcall(delfile, W)
						elseif string.match(W, "^shv_%x+") then
							pcall(delfile, W)
						end
					end
				end
			end
			local function P()
				for w = #y, 1, -1 do
					x(y[w])
					y[w] = nil
				end
			end
			getgenv().shitaro_asset = _
			getgenv().shitaro_data = function(w)
				local E = b()
				local b = E and E[w]
				if not (b) then
					return nil
				end
				w = n(T.asset(b.srv))
				if type(w) ~= "string" then
					return nil
				elseif #w ~= b.size then
					return nil
				end
				return w
			end
			getgenv().shitaro_assetlist = function(w)
				local E = {}
				for b, b in ipairs(U()) do
					if type(b) == "table" then
						if type(b.n) == "string" then
							if type(w) ~= "string" then
								E[#E + 1] = b.n
							elseif w == "" then
								E[#E + 1] = b.n
							elseif string.sub(b.n, 1, #w) == w then
								E[#E + 1] = b.n
							end
						end
					end
				end
				return E
			end
			getgenv().shitaro_volatile = function(w, m, E)

				if type(w) ~= "string" then
					return m
				elseif type(m) ~= "string" then
					return m
				elseif m == "" then
					return m
				end
				E = E == "sound" and "sound" or "image"
				if not (j) then
					J(m, E)
				end
				if u then
					y[#y + 1] = w
				elseif not (x(w)) then
					y[#y + 1] = w
				end
				return m
			end
			getgenv().shitaro_assetflush = P
			task.spawn(K)
			local x, y = "assets/cloud_accent.png"
			do
				local u = math.floor
				local w = table.unpack or unpack
				local function m(E, b)
					local U, W = 0, 1
					while E > 0 or b > 0 do
						local B, J = E % 2, b % 2
						U, E, b = if B ~= J then U + W else U, (E - B) / 2, (b - J) / 2
						W = W * 2
					end
					return U
				end
				local E, b = bit32 and bit32.bxor or m
				local function m(U)

					if not (b) then
						b = {}
						local B, J, f = 0, 255, 1
						for G = B, J, f do
							local B = G
							for J = 1, 8, 1 do
								B = if B % 2 == 1 then E(u(B / 2), 3988292384) else u(B / 2)
							end
							b[G] = B
						end
					end
					local B, J, f, G = 4294967295, 1, #U, 1
					for g = J, f, G do
						local J = b
						B = E(J[E(B % 256, string.byte(U, g))], u(B / 256))
					end
					return E(B, 4294967295)
				end
				local E = {}
				F:uT(E, 0, 3, 4, 5, 6, 7, 8, 9, 10, 11, 13, 15, 17, 19, 23, 27, 31, 35, 43, 51, 59, 67, 83, 99, 115, 131, 163, 195, 227, 258)
				local b = {}
				F:uT(b, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 5, 0)
				local U = {}
				F:uT(U, 0, 1, 2, 3, 4, 5, 7, 9, 13, 17, 25, 33, 49, 65, 97, 129, 193, 257, 385, 513, 769, 1025, 1537, 2049, 3073, 4097, 6145, 8193, 12289, 16385, 24577)
				local W = {}
				F:uT(W, 0, 0, 0, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 8, 9, 9, 10, 10, 11, 11, 12, 12, 13, 13)
				local B = {}
				F:uT(B, 0, 16, 17, 18, 0, 8, 7, 9, 6, 10, 5, 11, 4, 12, 3, 13, 2, 14, 1, 15)
				local function J(f, G)
					local a = G
					local H = 0
					local t, Y = 0, {}
					G = 0
					local function N(O)
						local h = getfenv()
						if O == 0 then
							return 0
						end
						while true do
							local l = t
							if not (l < O) then
								break
							end
							l = H
							H = l + (h.string.byte(f, a) or 0) * 2 ^ t
							h = a
							a = h + 1
							l = t
							t = l + 8
						end
						local h = H
						local l = h % 2 ^ O
						H = (H - l) / 2 ^ O
						t -= O
						return l
					end
					local function O(h, l)
						local Z, q = {}, {}
						for o = 0, 15, 1 do
							Z[o] = 0
						end
						for o = 0, l - 1, 1 do
							local V = h[o] or 0
							Z[V] = Z[V] + 1
						end
						Z[0] = 0
						local o = { [1] = 0 }
						for V = 1, 15, 1 do
							o[V + 1] = o[V] + Z[V]
						end
						for V = 0, l - 1, 1 do
							local l = h[V] or 0
							if l ~= 0 then
								q[o[l]] = V
								o[l] = o[l] + 1
							end
						end
						return { count = Z, symbol = q }
					end
					local function h(l)
						local Z, q, o = 0, 0, 0
						for V = 1, 15, 1 do
							Z += N(1)
							local p = l.count[V]
							if Z - p < q then
								return l.symbol[o + (Z - q)]
							end
							o += p
							q = (q + p) * 2
							Z = Z * 2
						end
						return nil
					end
					local l, Z
					while true do
						local q, o = N(1), N(2)
						if o == 0 then
							H = 0
							t = 0
							local H = (string.byte(f, a) or 0) + (string.byte(f, a + 1) or 0) * 256
							a += 4
							local t, V = 1, 1
							for p = t, H, V do
								G += 1
								Y[G] = string.byte(f, a) or 0
								a += 1
							end
						else
							if o == 1 or o == 2 then
								local f, g
								if o == 1 then
									if l then
									else
										local a = {}
										for H = 0, 143, 1 do
											a[H] = 8
										end
										for H = 144, 255, 1 do
											a[H] = 9
										end
										for H = 256, 279, 1 do
											a[H] = 7
										end
										for H = 280, 287, 1 do
											a[H] = 8
										end
										l = O(a, 288)
										a = {}
										for H = 0, 29, 1 do
											a[H] = 5
										end
										Z = O(a, 30)
									end
									f, g = l, Z
								else
									local a, H, t, l = N(5) + 257, N(5) + 1, N(4) + 4, {}
									for Z = 0, 18, 1 do
										l[Z] = 0
									end
									for Z = 1, t, 1 do
										l[B[Z]] = N(3)
									end
									local B, Z, o = O(l, 19), {}, 0
									while o < a + H do
										t = h(B)
										if t == nil then
											return nil
										end
										if t < 16 then
											Z[o] = t
											o += 1
										else
											if t == 16 then
												l = Z[o - 1] or 0
												for V = 1, 3 + N(2), 1 do
													Z[o] = l
													o += 1
												end
											else
												if t == 17 then
													for t = 1, 3 + N(3), 1 do
														Z[o] = 0
														o += 1
													end
												else
													for t = 1, 11 + N(7), 1 do
														Z[o] = 0
														o += 1
													end
												end
											end
										end
									end
									B, l = {}, {}
									for t = 0, a - 1, 1 do
										B[t] = Z[t] or 0
									end
									for t = 0, H - 1, 1 do
										l[t] = Z[a + t] or 0
									end
									f, g = (O(B, a)), (O(l, H))
								end
								while true do
									local B = h(f)
									if B == nil then
										return nil
									end
									if B < 256 then
										G += 1
										Y[G] = B
									else
										if B == 256 then
											break
										end
										B -= 256
										if B > 29 then
											return nil
										end
										local f, a = E[B] + N(b[B]), h(g)
										if a == nil then
											return nil
										elseif a > 29 then
											return nil
										end
										local E = G - (U[a + 1] + N(W[a + 1]))
										if E < 0 then
											return nil
										end
										for b = 1, f, 1 do
											G += 1
											Y[G] = Y[E + b]
										end
									end
								end
							else
								return nil
							end
						end
						if q == 1 then
							break
						end
					end
					return Y, G
				end
				local function E(b, U)
					local B, f, G = {}, 1, 0
					while f <= U do
						local g = f + 2047
						g = if g > U then U else g
						G += 1
						B[G] = string.char(w(b, f, g))
						f = g + 1
					end
					return table.concat(B)
				end
				local function w(b)

					return string.char(u(b / 16777216) % 256, u(b / 65536) % 256, u(b / 256) % 256, b % 256)
				end
				local function b(U, W)
					return w(#W) .. U .. W .. w(m(U .. W))
				end
				local function m(U, W)

					if type(U) ~= "string" then
						return nil
					elseif string.sub(U, 1, 8) ~= "\137PNG\13\n\26\n" then
						return nil
					end
					local f, G, g, a, H, t, Y = {}, 9
					while true do
						local N, O = G + 8, #U
						if not (N <= O + 1) then
							break
						end
						local h, l, Z, q = string.byte(U, G, G + 3)
						O, N = ((h * 256 + l) * 256 + Z) * 256 + q, string.sub(U, G + 4, G + 7)
						h = string.sub(U, G + 8, G + 7 + O)
						if N == "IHDR" then
							Z = string.byte
							g, a, H, t = ((Z(h, 1) * 256 + Z(h, 2)) * 256 + Z(h, 3)) * 256 + Z(h, 4), ((Z(h, 5) * 256 + Z(h, 6)) * 256 + Z(h, 7)) * 256 + Z(h, 8), Z(h, 9), Z(h, 10)
							Y = Z(h, 13)
						else
							if N == "IDAT" then
								f[#f + 1] = h
							elseif N == "IEND" then
								break
							end
						end
						G = G + 12 + O
					end
					if g then
						if H ~= 8 then
							return nil
						elseif Y ~= 0 then
							return nil
						end
					else
						return nil
					end
					U = t == 6 and 4 or t == 4 and 2 or nil
					if not U then
						return nil
					end
					local G = table.concat(f)
					if #G < 3 then
						return nil
					end
					local H, t = J(G, 3)
					if not (H) then
						return nil
					end
					G = g * U
					if t < a * (G + 1) then
						return nil
					end
					local J, Y, N = {}, 1
					for O = 0, a - 1, 1 do
						t, f = H[Y], {}
						Y += 1
						for h = 1, G, 1 do
							f[h] = H[Y]
							Y += 1
						end
						if t == 1 then
							for Y = U + 1, G, 1 do
								f[Y] = (f[Y] + f[Y - U]) % 256
							end
						elseif t == 2 then
							if N then
								for Y = 1, G, 1 do
									f[Y] = (f[Y] + N[Y]) % 256
								end
							end
						elseif t == 3 then
							for Y = 1, G, 1 do
								local h, l = Y > U and f[Y - U] or 0, N and N[Y] or 0
								f[Y] = (f[Y] + u((h + l) / 2)) % 256
							end
						elseif t == 4 then
							for Y = 1, G, 1 do
								local h, l, Z = Y > U and f[Y - U] or 0, N and N[Y] or 0, N and Y > U and N[Y - U] or 0
								local q = h + l - Z
								local o, V, p = math.abs(q - h), math.abs(q - l), math.abs(q - Z)
								q = if o <= V then if o <= p then h else if V <= p then l else Z else if V <= p then l else Z
								f[Y] = (f[Y] + q) % 256
							end
						elseif t ~= 0 then
							return nil
						end
						J[O] = f
						N = f
					end
					f, t = nil
					if W then
						if g > W then
							G = u(a * W / g + 0.5)
							f = if G < 1 then 1 else G
							t = W
						else
							t, f = g, a
						end
					else
						t, f = g, a
					end
					H, W = {}, 0
					for Y = 0, f - 1, 1 do
						local N, O = u(Y * a / f), u((Y + 1) * a / f) - 1
						O = if O < N then N else O
						W += 1
						H[W] = 0
						for a = 0, t - 1, 1 do
							Y, G = u(a * g / t), u((a + 1) * g / t) - 1
							G = if G < Y then Y else G
							local g, h = 0, 0
							for l = N, O, 1 do
								a = J[l]
								for N = Y, G, 1 do
									g, h = g + a[N * U + U], h + 1
								end
							end
							H[W + 1] = 255
							H[W + 2] = 255
							H[W + 3] = 255
							H[W + 4] = u(g / h + 0.5)
							W += 4
						end
					end
					J, G = 1, 0
					for g = 1, W, 1 do
						J = (J + H[g]) % 65521
						G = (G + J) % 65521
					end
					local g, a, Y = E(H, W), { "x\1" }, 1
					while Y <= #g do
						U, H = Y + 65535 > #g and 1 or 0, string.sub(g, Y, Y + 65534)
						W = #H
						local E = 65535 - W
						a[#a + 1] = string.char(U, W % 256, u(W / 256), E % 256, u(E / 256)) .. H
						Y += W
					end
					a[#a + 1] = w(G * 65536 + J)
					return "\137PNG\13\n\26\n" .. b("IHDR", w(t) .. w(f) .. "\8\6\0\0\0") .. b("IDAT", table.concat(a)) .. b("IEND", "")
				end
				y = m
			end
			if j or not (function()

				if type(isfile) ~= "function" then
					return false
				elseif type(readfile) ~= "function" then
					return false
				elseif type(writefile) ~= "function" then
					return false
				end
				local u, w = pcall(isfile, x)
				if u then
					if w then
						return true
					end
				end
				u, w = pcall(isfile, "assets/cloud.png")
				if u then
					if not w then
						return false
					end
				else
					return false
				end
				u, w = pcall(readfile, "assets/cloud.png")
				if u then
					if type(w) ~= "string" then
						return false
					end
				else
					return false
				end
				local u, m = pcall(y, w, 64)
				if u then
					if type(m) ~= "string" then
						return false
					elseif #m == 0 then
						return false
					end
				else
					return false
				end
				return pcall(writefile, x, m)
				end)() then
				x = "assets/cloud.png"
			end
			local x = C.load("g")
			local j = getgenv().shitaroebet
			if j then
				pcall(function()
					j:unload()
					end)
				getgenv().shitaroebet = nil
			end
			local y = C.load("h")
			if type(y) ~= "table" then
				warn("[shitaro] ui library unavailable, aborting")
				return
			elseif type(y.window) ~= "function" then
				warn("[shitaro] ui library unavailable, aborting")
				return
			end
			if getgenv().shitaroebet then
				if getgenv().shitaroebet ~= y then
					pcall(function()

						getgenv().shitaroebet:unload()
						end)
				end
			end
			j = nil
			getgenv().shitaroebet = y
			C.load("i").start(y)
			C.load("k")({ lib = y, http = D, target = L })
			L.has = true
			L.isPremium = function() return true end
			local j = {}
			j["circle-x"] = "x"
			j["circle-check"] = "shield-check"
			j.clipboard = "file-text"
			j["cube-vertexes"] = "box"
			j["mouse-scrollwheel"] = "mouse-pointer"
			j.person = "user"
			j.crosshairs = "crosshair"
			j["chart-four-vertical-bars"] = "activity"
			j["memory-card"] = "database"
			j.gamepad = "gamepad-2"
			local function u(w, m)

				if type(w) == "number" then
					return w
				end
				if type(w) ~= "string" then
					return m
				elseif w == "" then
					return m
				end
				return j[string.lower(w)] or w
			end
			local function j()
				return { Set = function(w)
					end, SetRender = function(w)
					end, SetText = function(w)
					end, Remove = function(w)
					end }
			end
			local w = {}
			w.new = function(m)
				m = m or {}
				y:notify({ title = m.Title or "SHITARO", text = m.Content or "", icon = u(m.Icon, "info"), life = m.Duration or 5 })
			end
			local m = {}
			m.new = function(E, b, U, W)

				y:notify({ title = tostring(b or ""), icon = u(E, "file-text"), life = U or 4, tone = typeof(W) == "Color3" and W or nil })
			end
			c, K, _ = getgenv(), "UI_SYNC", { stamp = 0, count = 0 }
			_.start, c[K] = os.clock(), _
			local function E(b)

				if type(b) ~= "function" then
					return nil
				end
				return function(...)

					local W = getgenv().UI_SYNC
					if W then
						local B = os.clock()
						if B - W.stamp > 0.4 then
							W.count = 0
						end
						W.stamp = B
						W.count = W.count + 1
					end
					return b(...)
				end
			end
			local function b(U, W)
				local B = { __sec = U, __premium = W and true or false }
				local function J(f, G)
					G = G or {}
					f = false
					local g, a = f and nil or G.Callback, f and false or (G.Default and true or false)
					local H = U:toggle({ name = G.Name or "toggle", icon = u(G.Icon), default = a, options = G.Option and true or false, flag = G.Flag, callback = E(g) })
					g = { __el = H, __gated = f }
					if G.Option then
						if H.options then
							g.Option = b(H.options, G.Premium or W)
						end
					end
					if f then
						L.gate(H, G.Option and true or false, not W)
						local function f(G)
							return false
						end
						g.GetValue = f
						g.SetValue = function(f)
						end
					else
						local function f(G)
							return H:get()
						end
						g.GetValue = f
						local function f(G, G)
							H:set(G)
						end
						g.SetValue = f
					end
					return g
				end
				B.AddToggle = J
				local function J(f, G)
					local g, a = getfenv(), G or {}
					f = false
					local G, H = f and nil or a.Callback, tonumber(a.Round or a.Rounding) or 0
					local t = H > 0 and 1 / 10 ^ H or 1
					local H = U:slider({ name = a.Name or "slider", icon = u(a.Icon), min = tonumber(a.Min) or 0, max = tonumber(a.Max) or 100, default = a.Default, step = t, suffix = type(a.Type) == "string" and a.Type ~= "" and a.Type or "", flag = a.Flag, callback = E(G) })
					g = { __el = H, __gated = f }
					if f then
						L.gate(H, false, not W)
						local function f(G)

							return a.Default or tonumber(a.Min) or 0
						end
						g.GetValue = f
						g.SetValue = function(f)
						end
					else
						local function f(G)
							return H:get()
						end
						g.GetValue = f
						local function f(G, G)
							H:set(G)
						end
						g.SetValue = f
					end
					return g
				end
				B.AddSlider = J
				local function J(f, G)
					local g = G or {}
					f = false
					local G = f and nil or g.Callback
					local a = U:combo({ name = g.Name or "dropdown", list = g.Values or {}, default = g.Default, multi = g.Multi and true or false, flag = g.Flag, callback = E(G) })
					G = { __el = a, __gated = f }
					if f then
						L.gate(a, false, not W)
						local function f(H)
							return g.Default
						end
						G.GetValue = f
						G.SetValue = function(f)
						end
						local function f(g, H)
							g = getfenv()
							if g.type(a.setlist) == "function" then
								a:setlist(H)
							end
						end
						G.SetValues = f
						G.Generate = function(f)
						end
					else
						local function f(g)
							return a:get()
						end
						G.GetValue = f
						local function f(g, g)
							a:set(g)
						end
						G.SetValue = f
						local function f(g, g)
							a:setlist(g)
						end
						G.SetValues = f
						G.Generate = function(f)
						end
					end
					return G
				end
				B.AddDropdown = J
				local function J(f, G)
					local g = G or {}
					local G, a = false, g.Callback
					local H = U:color({ name = g.Name or "color", default = g.Default, flag = g.Flag, callback = (if G then not G else a) and E(function(t)
						a(t, g.Transparency)
						end) or nil })
					f = { __el = H, __gated = G }
					if G then
						L.gate(H, false, not W)
						local function G(a)
							return g.Default
						end
						f.GetValue = G
						f.SetValue = function(G)
						end
					else
						local function G(g)
							return H:get()
						end
						f.GetValue = G
						local function G(g, g)
							H:set(g)
						end
						f.SetValue = G
					end
					return f
				end
				B.AddColorPicker = J
				local function J(f, G)
					local g = G or {}
					f = false
					local G = f and nil or g.Callback
					local a = U:keybind({ name = g.Name or "keybind", default = g.Default, flag = g.Flag, callback = E(G) })
					G = { __el = a, __gated = f }
					if f then
						L.gate(a, false, not W)
						local function f(H)
							return g.Default
						end
						G.GetValue = f
						G.SetValue = function(f)
						end
					else
						local function f(g)
							return a:get()
						end
						G.GetValue = f
						local function f(g, g)
							a:set(g)
						end
						G.SetValue = f
					end
					return G
				end
				B.AddKeybind = J
				local function J(f, f)
					local G = f or {}
					local f, g, a = false, nil, G.Callback
					a = U:button({ name = G.Name or "Button", icon = u(G.Icon), callback = f and function()
						L.popup(a and a.row or nil, G.Name)
						end or g })
					if f then
						L.gate(a, false, not W)
					end
					return { __el = a, __gated = f }
				end
				B.AddButton = J
				local function J(f, G, g)
					f = getfenv()
					local a = U:label({ name = f.tostring(G or ""), wrap = g and true or false })
					G = { __el = a }
					local function f(g, g)
						a:set(g)
					end
					G.SetValue = f
					local function f(g)
						return a:get()
					end
					G.GetValue = f
					return G
				end
				B.AddLabel = J
				local function J(f, G)
					local g = G or {}
					f = false
					local G = f and nil or g.Callback
					local a = U:input({ name = g.Name or "", icon = u(g.Icon), hint = g.Placeholder or "", default = g.Default or "", flag = g.Flag, callback = E(G) })
					G = { __el = a, __gated = f }
					if f then
						L.gate(a, false, not W)
						local function f(H)
							return g.Default or ""
						end
						G.GetValue = f
						G.SetValue = function(f)
						end
						G.Refuse = function(f)
						end
					else
						local function f(g)
							return a:get()
						end
						G.GetValue = f
						local function f(g, g)
							a:set(g, true)
						end
						G.SetValue = f
						local function f(g)
							a:refuse()
						end
						G.Refuse = f
					end
					return G
				end
				B.AddInput = J
				local function J(f, G)
					G = G or {}
					f = false
					local g = f and nil or G.Callback
					local a = U:player({ name = G.Name or "player", icon = u(G.Icon, "music"), empty = G.Empty or "nothing playing", hint = G.Hint or "", clock = G.Clock, callback = E(g) })
					g = { __el = a, __gated = f }
					local function U(G, G)
						a:load(G)
					end
					g.SetTrack = U
					local function U(G, G, H)
						a:status(G, H)
					end
					g.SetStatus = U
					local function U(G, G, H)
						a:modes(G, H)
					end
					g.SetModes = U
					local function U(G, G)
						a:scrub(G)
					end
					g.SetSeek = U
					if f then
						L.gate(a, false, not W)
					end
					return g
				end
				B.AddPlayer = J
				return B
			end
			local function U(W)
				if W == "full" then
					return "full"
				elseif W == 3 then
					return "full"
				end
				return (W == "right" or W == 2) and "right" or "left"
			end
			local function W(B)

				if type(y.popup) == "function" then
					y:popup(B)
				end
			end
			local function B(J)

				if type(y.ask) == "function" then
					return y:ask(J)
				end
			end
			local function J(f, G, g)
				local H = { Name = G, __tab = f, __premium = g and true or false }
				local G, t, Y = "Root", setmetatable, { __index = function(N, O)
					N = getfenv()
					if O == "Visible" then
						local O, h = N.pcall(function()
							return f.page.Visible
							end)
						return O and h or false
					end
					end }
				H[G] = t({}, Y)
				local function G(t, Y)
					t = getfenv()
					Y = Y or {}
					local N, O = Y.Premium or g, f:section({ name = Y.Name or "SECTION", side = U(Y.Position) })
					if Y.Premium then
						if not (g) then
							if false then
								t.pcall(L.sec_badge, O, Y.Name or "SECTION")
							end
						end
					end
					return b(O, N)
				end
				H.AddSection = G
				local function b(G, t)
					G = getfenv()
					t = t or {}
					local Y = false
					local N = Y and nil or t.Callback
					local O = f:clone({ name = t.Name or "Character", side = U(t.Position), height = G.tonumber(t.Height) or 250, zoom = G.tonumber(t.Zoom), fov = G.tonumber(t.Fov), callback = N })
					if Y then
						if G.type(O) == "table" then
							G.pcall(L.sec_badge, O, t.Name or "Character", not g)
						end
					end
					return O
				end
				H.AddClone = b
				local function b(G, t)
					local N = t or {}
					local t = false
					G = t and nil or N.Callback
					local O = f:gallery({ name = N.Name or "LIST", icon = u(N.Icon, "list"), side = U(N.Position), height = tonumber(N.Height) or 250, multi = N.Multi and true or false, thumb = N.Thumb or "Asset", cell = tonumber(N.Cell), gap = tonumber(N.Gap), search = N.Search ~= false, tools = N.Tools ~= false, reset = N.Reset and true or false, blank = N.Blank, empty = N.Empty, buttons = N.Buttons, action = N.Action, context = N.Context, list = N.Values or {}, default = N.Default, save = N.Save, flag = N.Flag, callback = E(G) })
					if t and type(O) == "table" then
						pcall(L.sec_badge, O, N.Name or "LIST", not g)
					end
					G = { __el = O, __gated = t }
					local function E(U, U)
						O:setdata(U)
					end
					G.SetData = E
					local function E(U, U)
						O:setdata(U)
					end
					G.SetValues = E
					local function E(U, U)
						O:setdefault(U)
					end
					G.SetDefault = E
					local function E(U, U)
						if not (t) then
							O:set(U)
						end
					end
					G.SetValue = E
					local function E(U)
						return t and N.Default or O:get()
					end
					G.GetValue = E
					local function E(U)
						O:refresh()
					end
					G.Refresh = E
					local function E(U)
						O:clear()
					end
					G.Clear = E
					local function E(U)
						if not (t) then
							O:all()
						end
					end
					G.All = E
					local function E(U, U)
						O:search(U)
					end
					G.Search = E
					G.Generate = function(E)
					end
					return G
				end
				H.AddImageList = b
				if type(f.sub) == "function" then
					local function E(b, U)
						b = getfenv()
						U = U or {}
						local G = f:sub({ name = U.Name or "SUB", icon = u(U.Icon, "circle-dot"), tip = U.Tip or "" })
						if b.type(f.setopen) == "function" then
							b.pcall(f.setopen, f, true)
						end
						if U.Premium then
							if not (g) then
								if false then
									L.tab(G)
								end
							end
						end
						return J(G, U.Name, U.Premium or g)
					end
					H.AddSub = E
				end
				return H
			end
			e, _, r = {}, "Colors", {}
			r.Black, e[_] = Color3.fromRGB(16, 16, 16), r
			local function E(b)
				return { Notify = function(b, b)
					b = b or {}
					LurimaLib:notify({ title = b.Title or b.Content or "", text = b.Content or b.Text or "", life = b.Duration })
					end }
			end
			e.CreateNotifier = E
			local function b(U)
				return { Notify = function(U, U)
					U = U or {}
					LurimaLib:notify({ title = U.Title or U.Content or "", life = U.Duration })
					end }
			end
			e.CreateEventNotifier = b
			e.Loader = function(U)
			end
			e.RegisterColorElement = function(U)
			end
			e.UpdateColors = function(U)
			end
			local U
			local function f(G)
				U = y:window({ bind = "Insert" })
				local G = {}
				G.Menus = {}
				G.ClickSoundId = ""
				G.__win = U
				G.SetSize = function(g)
				end
				G.Set3DRender = function(g)
				end
				local function g(a)
					U:toggle()
				end
				G.Toggle = g
				local function g(a, H)
					a = getfenv()
					H = H or {}
					local t = U
					local Y = t:tab({ name = H.Name or "TAB", icon = u(H.Icon, "circle-dot"), tip = H.Tip or "" })
					if H.Premium then
						if false then
							L.tab(Y)
						end
					end
					t = J(Y, H.Name, H.Premium)
					a.table.insert(G.Menus, t)
					return t
				end
				G.AddMenu = g
				local function u(J)
					J = U
					local g = J:tab({ name = "colors", icon = "palette", tip = "menu colors" })
					g:color({ name = "accent", key = "accent", side = "left" })
					g:color({ name = "text", key = "text", side = "right" })
					g:color({ name = "panel", key = "panel", side = "left" })
					g:color({ name = "header", key = "head", side = "right" })
					g:color({ name = "sidebar", key = "side", side = "left" })
					g:color({ name = "outline", key = "line", side = "right" })
					g:color({ name = "muted", key = "dim", side = "left" })
					g:color({ name = "network", key = "glow", side = "right" })
					g:color({ name = "background", key = "bg", side = "left" })
					return g
				end
				G.AddColors = u
				local function u(J)
					J = U
					local g = J:tab({ name = "config", icon = "save", tip = "menu settings" })
					g:configs({ name = "Configs", side = "left" })
					J = { name = "Menu", side = "right" }
					return g, g:section(J)
				end
				G.AddConfig = u
				local function u(J, J)
					U:setbind(J)
				end
				G.SetBind = u
				return G
			end
			e.new = f
			local u = e:CreateNotifier()
			local U = e:CreateEventNotifier()
			task.spawn(function()

				for G, G in ipairs(workspace:GetDescendants()) do
					if G:IsA("BasePart") and G.Name == "GlowShell" or G:IsA("Model") and (G.Name == "GlowChr" or G.Name == "ChamsChr") then
						pcall(function()
							G:Destroy()
							end)
					end
				end
				end)
			e:Loader({ Name = "SHITARO", Duration = 4 })
			u:Notify({ Title = "shitaro", Content = "yo, " .. game.Players.LocalPlayer.DisplayName .. " welcome back nigga", Icon = "clipboard" })
			u:Notify({ Title = "shitaro", Content = "тупые пастеры сосут нихуя сами не могут ебу их мать", Icon = "clipboard" })
			local J, G = e.new({ Name = "SHITARO", Expire = "Never" }), {}
			local g = task.spawn(function()

				local H = game:GetService("ReplicatedStorage")
				local t = game:GetService("Players")
				local Y
				local function N()

					if Y then
						local h = Y
						return h
					end
					local h, l = pcall(function()

						local q, o, V = require, H:WaitForChild("Modules"), "CurrentRoundClient"
						return q(o:WaitForChild(V))
						end)
					if h then
						if type(l) == "table" then
							Y = l
						end
					end
					l = Y
					return l
				end
				local H = {}
				local Y = false
				local function O()
					local l = x.set
					if not (l.flags) then
						if not (l.glow) then
							if not (l.mat) then
								if not (l.chrome) then
									if not (l.arrows) then
										if not (l.only) then
											return
										end
									end
								end
							end
						end
					end
					l = N()
					local Z = l and l.PlayerData
					table.clear(H)
					if type(Z) == "table" then
						for q, o in pairs(Z) do
							if type(o) == "table" then
								if o.Role then
									if o.KnifeEnabled ~= nil or o.GunEnabled ~= nil then
										if not (o.Dead) then
											H[q] = o.KnifeEnabled and "Murderer" or o.GunEnabled and "Sheriff" or nil
										end
									elseif not ((o.Role == "Sheriff" or o.Role == "Hero" or o.Role == "Survivor" or o.Role == "Zombie") and o.Dead) then
										H[q] = (o.Role == "Hero" or o.Role == "Survivor") and "Sheriff" or o.Role == "Zombie" and "Murderer" or o.Role
									end
								end
							end
						end
					end
					for q, q in ipairs(t:GetPlayers()) do
						l, Z = q.Character, q:FindFirstChildOfClass("Backpack")
						if l and l:FindFirstChild("Gun") or Z and Z:FindFirstChild("Gun") then
							if H[q.Name] ~= "Murderer" then
								H[q.Name] = "Sheriff"
							end
						end
						if l then
							if l:GetAttribute("Zombie") == true then
								if H[q.Name] then
									H[q.Name] = "Murderer"
								end
							end
						end
					end
					x.roles = H
				end
				local H = N()
				if H and H.PlayerDataChanged then
					pcall(function()
						G[#G + 1] = H.PlayerDataChanged.Event:Connect(function()
							Y = true
							end)
						end)
				end
				local H, N = setmetatable, { __mode = "k" }
				local h = H({}, N)
				local function l(Z)
					if Z then
						if h[Z] then
							return
						end
					else
						return
					end
					h[Z] = true
					G[#G + 1] = Z.ChildAdded:Connect(function(h)
						if h.Name == "Gun" then
							Y = true
						end
						end)
					G[#G + 1] = Z.ChildRemoved:Connect(function(h)
						if h.Name == "Gun" then
							Y = true
						end
						end)
				end
				local function h(Z)
					l(Z)
				end
				local function Z(q)
					if q.Character then
						h(q.Character)
					end
					G[#G + 1] = q.CharacterAdded:Connect(function(o)
						h(o)
						l(q:FindFirstChildOfClass("Backpack"))
						Y = true
						end)
					l(q:FindFirstChildOfClass("Backpack"))
					G[#G + 1] = q.ChildAdded:Connect(function(h)
						local q = "Backpack"
						if h:IsA(q) then
							l(h)
							Y = true
						end
						end)
				end
				for h, h in ipairs(t:GetPlayers()) do
					pcall(Z, h)
				end
				G[#G + 1] = t.PlayerAdded:Connect(function(t)

					pcall(Z, t)
					end)
				while true do
					H, N = task.wait, 0.15
					if not H(N) then
						break
					end
					Y = false
					O()
				end
				end)
			local a = J:AddMenu({ Name = "game", Icon = "crosshair", Tip = "combat", AutoFill = false })
			local H = J:AddMenu({ Name = "visuals", Tip = "visual", Icon = "eye" })
			getgenv().visualsTab = H
			local t = J:AddMenu({ Name = "player", Icon = "play", Tip = "play", AutoFill = false })
			local Y = J:AddMenu({ Name = "animations", Icon = "activity", Tip = "animations", AutoFill = false })
			local N = J:AddMenu({ Name = "target", Icon = "target", Tip = "target", AutoFill = false })
			local __sink = setmetatable({}, { __index = function() return function() return __sink end end, __call = function() return __sink end })
			local O, h = __sink, __sink
			getgenv().__LURIMA_GRAB = t:AddSection({ Name = "grab gun", Position = "left" })
			getgenv().__PLR_Q = {}
			getgenv().__PLR_QUEUE = function(l, Z, q)
				local o = getfenv()
				local V = getgenv().__PLR_Q[l]
				if V then
				else
					V = {}
					getgenv().__PLR_Q[l] = V
				end
				o, l = #V + 1, { name = Z, fn = q }
				l.order, V[o] = #V + 1, l
			end
			getgenv().__PLR_FLUSH = function(l, Z)

				local o = getgenv().__PLR_Q[l]
				if o then
					if not (Z) then
						return
					end
				else
					return
				end
				table.sort(o, function(V, p)
					local i, k = #V.name, #p.name
					if i ~= k then
						return i < k
					end
					if V.name ~= p.name then
						return V.name < p.name
					end
					return V.order < p.order
					end)
				for V, V in ipairs(o) do
					if (not getgenv().__LURIMA_ALLOW) or getgenv().__LURIMA_ALLOW[V.name] then pcall(V.fn, Z) end
				end
				getgenv().__PLR_Q[l] = nil
			end
			local l, Z, q = {}, {}, {}
			do
				f = game:GetService("Players")
				local o = f.LocalPlayer
				K = Enum.HumanoidStateType
				local V = K.Dead
				local p = K.Physics
				local i = K.FallingDown
				local k = K.GettingUp
				local S = K.Seated
				local I = K.Freefall
				local R = K.Jumping
				local Q = K.Landed
				local Fo = K.Climbing
				local so = Vector3.zero
				local zo = Vector3.new
				local Co, Lo = math.sqrt, {}
				local function vo(Do)
					local To = Lo[Do]
					if not (To) then
						return
					end
					local no = To.links
					for To = 1, #no, 1 do
						no[To]:Disconnect()
					end
					Lo[Do] = nil
				end
				local function Do(To, no)
					vo(To)
					local xo = no:FindFirstChildOfClass("Humanoid")
					local jo = xo and xo.RootPart
					if not (jo) then
						return nil
					end
					local Ao, eo = xo.MoveDirection, {}
					eo.links = {}
					eo.character = no
					eo.humanoid = xo
					eo.root = jo
					eo.direction = Ao
					eo.live = xo:GetState()
					eo.speed = 0
					eo.seen = false
					eo.state = { player = To, character = no, humanoid = xo, root = jo, position = jo.Position, direction = Ao, live = xo:GetState(), speed = 0 }
					Lo[To] = eo
					jo = eo.links
					jo[1] = xo.Running:Connect(function(no)
						eo.speed = no
						eo.seen = true
						end)
					jo[2] = xo.StateChanged:Connect(function(no, no)
						eo.live = no
						end)
					jo[3] = xo:GetPropertyChangedSignal("MoveDirection"):Connect(function()
						eo.direction = xo.MoveDirection
						end)
					jo[4] = xo.Died:Connect(function()
						vo(To)
						end)
					return eo
				end
				local function To(no)
					if no == o then
						return
					end
					local o, xo = "CharacterAdded", function()
						vo(no)
					end
					no[o]:Connect(xo)
					o, xo = "CharacterRemoving", function()
						vo(no)
					end
					no[o]:Connect(xo)
				end
				r, _, P = next, f:GetPlayers()
				for o, o in r, _, P do
					To(o)
				end
				f.PlayerAdded:Connect(To)
				f.PlayerRemoving:Connect(vo)
				local function o(vo)
					local To = vo.Character
					if To then
						if not (To.Parent) then
							return nil
						end
					else
						return nil
					end
					local no = Lo[vo]
					if no then
						if no.character == To then
							if no.humanoid.Parent then
								if no.root.Parent then
									return no
								end
							end
						end
					end
					return Do(vo, To)
				end
				l.tracked = function(vo)
					return o(vo) ~= nil
				end
				l.read = function(vo)
					local Do = o(vo)
					if not (Do) then
						return nil
					end
					vo = Do.humanoid
					if vo.Health <= 0 then
						return nil
					end
					local o, To, no = Do.root, Do.direction, Do.state
					no.position = o.Position
					no.direction = To
					no.live = Do.live
					if Do.seen then
						no.speed = Do.speed
					else
						no.speed = To.Magnitude * vo.WalkSpeed
					end
					return no
				end
				l.quality = function(o)
					local vo = o.live
					if vo == V then
						return "invalid"
					elseif vo == p then
						return "invalid"
					elseif vo == i then
						return "invalid"
					elseif vo == k then
						return "invalid"
					elseif vo == S then
						return "invalid"
					end
					if vo == I then
						return "air"
					elseif vo == R then
						return "air"
					elseif vo == Q then
						return "air"
					end
					if vo == Fo then
						return "climb"
					end
					return "ground"
				end
				l.axis = function(o)
					local V = o.direction
					o = V.X * V.X + V.Z * V.Z
					if o <= 0 then
						return nil
					end
					local p = 1 / Co(o)
					return zo(V.X * p, 0, V.Z * p)
				end
				l.velocity = function(o)
					local V = o.direction
					local p = V.X * V.X + V.Z * V.Z
					if p <= 0 then
						return so
					elseif o.speed <= 0 then
						return so
					end
					local i = o.speed / Co(p)
					return zo(V.X * i, 0, V.Z * i)
				end
				l.extent = function(o)
					local V = o.root.Size
					return Co(V.X * V.X + V.Z * V.Z) * 0.5
				end
				local o = {}
				F:uT(o, 0, "UpperTorso", "HumanoidRootPart", "LowerTorso", "Torso", "Head", "RightUpperLeg", "LeftUpperLeg", "RightUpperArm", "LeftUpperArm", "RightLowerLeg", "LeftLowerLeg", "Right Arm", "Left Arm", "Right Leg", "Left Leg")
				l.parts = function(V)
					local p = Lo[V.player]
					if not (p) then
						return nil
					end
					local i = p.rig
					if i then
						if p.rig_owner == V.character then
							return i
						end
					end
					i = {}
					for k = 1, #o, 1 do
						local S = V.character:FindFirstChild(o[k])
						if S then
							k = "BasePart"
							if S:IsA(k) then
								i[#i + 1] = S
							end
						end
					end
					p.rig = i
					p.rig_owner = V.character
					return i
				end
				l.spread = function(o)
					local V = l.parts(o)
					if not (V) then
						return l.extent(o)
					end
					local p, i = o.position, 0
					for k = 1, #V, 1 do
						local S = V[k]
						if S.Parent then
							k = S.Size
							local V = (S.Position - p).Magnitude + Co(k.X * k.X + k.Y * k.Y + k.Z * k.Z) * 0.5
							i = if V > i then V else i
						end
					end
					if i <= 0 then
						return l.extent(o)
					end
					return i
				end
				l.point = function(o, V)
					local p = o.position
					if V <= 0 then
						return p
					elseif o.speed <= 0 then
						return p
					end
					if l.quality(o) == "invalid" then
						return p
					end
					local i = o.direction
					local k = i.X * i.X + i.Z * i.Z
					if k <= 0 then
						return p
					end
					local S = o.speed * V / Co(k)
					return zo(p.X + i.X * S, p.Y, p.Z + i.Z * S)
				end
				l.sweep = function(o, V, p)
					local i = l.axis(o)
					if not (i) then
						return nil
					end
					local k = o.speed * V
					k = if k < 0 then 0 else k
					V = o.position
					return V - i * p, V + i * (k + p), i, k
				end
				l.nearest = function(o, V)
					local p = getfenv()
					local i, k = math.huge
					for S, I in o:GetChildren() do
						p = "BasePart"
						if I:IsA(p) then
							S = (I.Position - V).Magnitude
							if S < i then
								i, k = S, I
							end
						end
					end
					return i, k
				end
			end
			do
				local o, V, p, i, k, S, I, R = game:GetService("ReplicatedStorage"), {}
				local function Q()

					for so = 1, #V, 1 do
						local zo = V[so].fn()
						if typeof(zo) == "CFrame" then
							return zo
						end
					end
					return nil
				end
				Z.register = function(Fo, so)

					V[#V + 1] = { order = Fo, fn = so }
					table.sort(V, function(V, Fo)
						return V.order < Fo.order
						end)
				end
				Z.service = function()

					if p then
						local Fo = p
						return Fo
					end
					local Fo = o:FindFirstChild("ClientServices")
					local o = Fo and Fo:FindFirstChild("WeaponService")
					if o then
						Fo = "ModuleScript"
						if not (o:IsA(Fo)) then
							return nil
						end
					else
						return nil
					end
					Fo = require(o)
					if type(Fo) ~= "table" then
						return nil
					end
					p = Fo
					o = p
					return o
				end
				Z.range = function()

					if R then
						local V = R
						return V
					end
					local V = Z.service()
					local Fo = V and V.GetTargetPosition
					if type(Fo) ~= "function" then
						return nil
					end
					V = debug and debug.getconstants
					if type(V) ~= "function" then
						return nil
					end
					local so = V(Fo)
					if type(so) ~= "table" then
						return nil
					end
					Fo = nil
					for zo, zo in next, so, nil do
						Fo = if type(zo) == "number" then if Fo then if zo > Fo then zo else Fo else zo else Fo
					end
					R = Fo
					V = R
					return V
				end
				Z.intact = function()
					if p then
						if not (S) then
							return false
						end
					else
						return false
					end
					local o = p
					local V, R = o.GetMouseTargetCFrame == S
					if V then
						o = p
						R = o.GetTargetPosition == I
					else
						R = V
					end
					return R
				end
				Z.install = function()
					local V = Z.service()
					if not (V) then
						return false
					end
					if not (S) then
						function S(R, ...)
							local Fo = Q()
							if Fo then
								return Fo
							end
							Fo = i
							return Fo(R, ...)
						end
						function I(R, Fo, so, ...)
							local zo = Q()
							if zo then
								return zo
							end
							zo = k
							return zo(R, Fo, so, ...)
						end
					end
					if type(setreadonly) == "function" then
						setreadonly(V, false)
					end
					if type(V.GetMouseTargetCFrame) == "function" then
						if V.GetMouseTargetCFrame ~= S then
							i = V.GetMouseTargetCFrame
							V.GetMouseTargetCFrame = S
						end
					end
					if type(V.GetTargetPosition) == "function" then
						if V.GetTargetPosition ~= I then
							k = V.GetTargetPosition
							V.GetTargetPosition = I
						end
					end
					return true
				end
				Z.restore = function()
					local o = getfenv()
					if not (p) then
						return
					end
					if type(setreadonly) == "function" then
						setreadonly(p, false)
					end
					if i then
						o = p
						o.GetMouseTargetCFrame = i
					end
					if k then
						o = p
						o.GetTargetPosition = k
					end
				end
			end
			do
				local o = game:GetService("Players")
				local V = game:GetService("ReplicatedStorage")
				local p, i = o.LocalPlayer
				local function k()

					if i then
						local I = i
						return I
					end
					local I = V:FindFirstChild("Modules")
					local V = I and I:FindFirstChild("CurrentRoundClient")
					if V then
						I = "ModuleScript"
						if not (V:IsA(I)) then
							return nil
						end
					else
						return nil
					end
					I = require(V)
					if type(I) ~= "table" then
						return nil
					end
					i = I
					V = i
					return V
				end
				q.data = function()
					local i = k()
					local k = i and i.PlayerData
					if type(k) ~= "table" then
						return nil
					end
					return k
				end
				q.entry = function(V)
					local i = q.data()
					if not (i) then
						return nil
					end
					return i[V.Name]
				end
				q.role = function(V)
					local i = q.entry(V)
					local k, S = i and i.Role or nil, V.Character
					if k == "Zombie" then
						return "Murderer"
					elseif k then
						if S then
							if S:GetAttribute("Zombie") == true then
								return "Murderer"
							end
						end
					end
					if k == "Survivor" then
						return "Sheriff"
					end
					return k
				end
				q.perk = function(V)
					local i = q.entry(V)
					return i and i.Perk or nil
				end
				q.alive = function(V)
					local i = q.entry(V)
					if i then
						if i.Dead then
							return false
						end
					end
					i = V.Character
					V = i and i:FindFirstChildOfClass("Humanoid")
					return V ~= nil and V.Health > 0
				end
				q.stored = function(V, i)
					local k = V.Character
					local S = k and (k:FindFirstChild(i))
					if S then
						return S, true
					end
					k = V:FindFirstChildOfClass("Backpack")
					S = k and (k:FindFirstChild(i))
					if S then
						return S, false
					end
					return nil, false
				end
				q.sheriff = function()
					if q.stored(p, "Gun") ~= nil then
						return true
					end
					local V = q.role(p)
					return V == "Sheriff" or V == "Hero"
				end
				q.murderer = function()
					local V = q.data()
					if not (V) then
						return nil
					end
					for i, k in V, nil, nil do
						local V = o:FindFirstChild(i)
						i = V and V.Character
						if k.Role == "Murderer" then
							if k.Dead then
							elseif V then
								return V
							end
						elseif k.Role == "Zombie" then
							if k.Dead then
							elseif V then
								return V
							end
						elseif i then
							if i:GetAttribute("Zombie") == true then
								if k.Dead then
								elseif V then
									return V
								end
							end
						end
					end
					return nil
				end
				q.team = function(V, i)

					if type(V) ~= "table" then
						return nil
					end
					local S = i and i.Character
					if S then
						if S:GetAttribute("Zombie") == true then
							return "Zombie"
						end
					end
					if V.KnifeEnabled == nil then
						if V.GunEnabled == nil then
							if V.Role ~= "Zombie" then
								if V.Role ~= "Survivor" then
									return nil
								end
							end
						end
					end
					S = V.Team or V.Role
					return type(S) == "string" and S or nil
				end
				q.ally = function(V)
					local i = q.data()
					if i then
						if V == p then
							return false
						end
					else
						return false
					end
					local k = q.team(i[p.Name], p)
					return k ~= nil and q.team(i[V.Name], V) == k
				end
				q.target = function(V)
					local i, k = getfenv(), q.data()
					if not (k) then
						return nil
					end
					local S = q.team(k[p.Name], p)
					if not (S) then
						return q.murderer()
					end
					local p = workspace.CurrentCamera
					local I, R, Q, Fo = p and p.CFrame
					for so, zo in k, nil, nil do
						p = o:FindFirstChild(so)
						so = q.team(zo, p)
						if so then
							if so ~= S then
								if zo.Dead then
								else
									i = p and p.Character
									local o = i and i:FindFirstChild("HumanoidRootPart")
									if o then
										if q.alive(p) then
											local i = 0
											if I then
												local k = o.Position - I.Position
												i = if k.Magnitude > 0 then k.Unit:Dot(I.LookVector) else i
											end
											R = if p == V then i else R
											if Q then
												if i > Q then
													Q, Fo = i, p
												end
											else
												Q, Fo = i, p
											end
										end
									end
								end
							end
						end
					end
					if R then
						if Q - R < 0.05 then
							return V
						end
					end
					return Fo
				end
			end
			do
				local o = game:GetService("Players")
				local V, p = game:GetService("RunService"), game:GetService("HttpService")
				local i = game:GetService("CollectionService")
				local k = o.LocalPlayer
				local S = os.clock
				local I = Vector3.new
				local R = Vector3.zero
				local Q = Vector3.yAxis
				local Fo = math.sqrt
				local so = math.atan2
				local zo = math.sin
				local Co = math.cos
				local Lo = math.clamp
				local vo = math.abs
				local Do = math.max
				local To = math.min
				local no = 3.141592653589793
				local xo = math.exp
				local jo = math.log
				local Ao, eo = Enum.HumanoidStateType, {}
				eo[Ao.Jumping] = true
				eo[Ao.Freefall] = true
				local co = {}
				co[Ao.Jumping.Value] = true
				co[Ao.Freefall.Value] = true
				local ro = {}
				ro[Ao.Physics] = true
				ro[Ao.PlatformStanding] = true
				ro[Ao.Flying] = true
				ro[Ao.Swimming] = true
				ro[Ao.Ragdoll] = true
				local Ko = 480
				local Xo, yo = 0.008333333333333333, {}
				local Po = 0
				local _o = RaycastParams.new()
				_o.FilterType = Enum.RaycastFilterType.Exclude
				_o.RespectCanCollide = true
				local uo, wo, mo
				local Eo = {}
				Eo.base = 0.09
				Eo.learn = true
				l.cfg = Eo
				local bo = {}
				F:uT(bo, 0, 0.13, 0.165, 0.2, 0.24, "turn", "ring")
				local Uo = {}
				F:uT(Uo, 0, "t", "cf", "pp", "vel", "ay", "md", "st")
				local Wo = {}
				F:uT(Wo, 0, { -1.8, 0.0725 }, { -0.9, 0.2443 }, { 0, 0.3664 }, { 0.9, 0.2443 }, { 1.8, 0.0725 })
				local Bo = {}
				F:uT(Bo, 0, { 0, 0, 0, 0.2 }, { 1, 0, 0, 0.1 }, { -1, 0, 0, 0.1 }, { 0, 1, 0, 0.1 }, { 0, -1, 0, 0.1 }, { 0, 0, 1, 0.1 }, { 0, 0, -1, 0.1 }, { 0.7, 0.7, 0, 0.05 }, { -0.7, 0.7, 0, 0.05 }, { 0.7, -0.7, 0, 0.05 }, { -0.7, -0.7, 0, 0.05 })
				local Jo = {}
				Jo.Head = true
				Jo.UpperTorso = true
				Jo.LowerTorso = true
				Jo.Torso = true
				local fo = {}
				fo.LeftUpperArm = true
				fo.LeftLowerArm = true
				fo.LeftHand = true
				fo.RightUpperArm = true
				fo.RightLowerArm = true
				fo.RightHand = true
				fo.LeftUpperLeg = true
				fo.LeftLowerLeg = true
				fo.LeftFoot = true
				fo.RightUpperLeg = true
				fo.RightLowerLeg = true
				fo.RightFoot = true
				fo["Left Arm"] = true
				fo["Right Arm"] = true
				fo["Left Leg"] = true
				fo["Right Leg"] = true
				local Mo = {}
				Mo.lo = -0.1
				Mo.step = 0.01
				Mo.n = 51
				Mo.ll = {}
				Mo.mean = Eo.base
				Mo.sd = 0.05
				Mo.jit = 0.03
				Mo.shots = 0
				Mo.acc = { 1, 2 }
				for Go = 1, Mo.n, 1 do
					Mo.ll[Go] = 0
				end
				l.cal = Mo
				local Go, go = {}, {}
				local function ao(Ho)
					return I(Ho.X, 0, Ho.Z)
				end
				local function Ho(to)
					local No = #to.t
					if No <= Ko + 120 then
						return
					end
					local Oo = No - Ko
					for Ko, ho in Uo, nil, nil do
						Ko = to[ho]
						table.move(Ko, Oo + 1, No, 1)
						for to = No - Oo + 1, No, 1 do
							Ko[to] = nil
						end
					end
				end
				local function Ko(to)

					for No, No in to.links, nil, nil do
						No:Disconnect()
					end
					table.clear(to.links)
				end
				local function to(Yo, No)
					local ho = yo[Yo]
					if ho then
					else
						ho = { t = {}, cf = {}, pp = {}, vel = {}, ay = {}, md = {}, st = {}, links = {}, evq = {}, res = {}, ws = {}, dl = {}, body = {}, lerr = {}, lw = {}, pick = 2, lag = 0.165, spd = 16, jump = 50, hop = 0, ev_at = 0, lag_at = 0, track_at = 0, body_at = 0, reach = 3, cy_at = 0 }
						yo[Yo] = ho
					end
					Ko(ho)
					for lo, lo in Uo, nil, nil do
						table.clear(ho[lo])
					end
					Yo = { ho.evq, ho.res, ho.body }
					for lo, lo in Yo, nil, nil do
						table.clear(lo)
					end
					for Oo = 1, #bo, 1 do
						ho.lerr[Oo], ho.lw[Oo] = 0, 0
					end
					ho.char, ho.hum, ho.root, ho.part, ho.air_at, ho.body_at, ho.clamped, ho.ev_at, ho.hop, ho.lag, ho.spd, ho.pick, ho.cy_at, ho.cy = No, nil, nil, nil, nil, 0, false, 0, 0, 0.165, 16, 2, 0, nil
					Yo = No:FindFirstChildOfClass("Humanoid")
					local Oo = Yo and Yo.RootPart
					if not (Oo) then
						return nil
					end
					ho.hum, ho.root = Yo, Oo
					ho.part = No:FindFirstChild("UpperTorso") or No:FindFirstChild("Torso") or Oo
					return ho
				end
				local function Yo(No)
					local Oo, ho = k.Character, uo
					if ho ~= No.char or wo ~= Oo then
						uo, wo = No.char, Oo
						_o.FilterDescendantsInstances = { No.char, Oo }
					end
					ho = No.root.CollisionGroup
					if mo ~= ho then
						mo = ho
						_o.CollisionGroup = ho
					end
				end
				local function uo(wo, mo)
					local No, Oo = wo.t, wo.cf
					local ho, lo, Zo, qo, oo, Vo, po, io, ko, So, Io, Ro, Qo, Fw, sw, zw, Cw, Lw = No[mo], Oo[mo].Position, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
					for vw = mo, 1, -1 do
						wo = No[vw] - ho
						if wo < -0.15 then
							break
						end
						local Dw = Oo[vw].Position - lo
						if wo >= -0.07 then
							Zo += 1
							qo += wo
							oo += wo * wo
							Vo += Dw.X
							po += Dw.Z
							io += wo * Dw.X
							ko = ko + wo * Dw.Z
						end
						local Tw = wo * wo
						So += 1
						Io += wo
						Ro += Tw
						Qo += Tw * wo
						Fw += Tw * Tw
						sw += Dw.Y
						zw += wo * Dw.Y
						Cw, Lw = Cw + Tw * Dw.Y, vw
					end
					local wo, vw, Dw, Tw, nw = 0, 0, 0, 0, Zo * oo - qo * qo
					if Zo >= 3 and nw > 1e-10 then
						wo, vw = (Zo * io - qo * Vo) / nw, (Zo * ko - qo * po) / nw
					else
						if Lw then
							if Lw < mo then
								local Zo, qo = lo - Oo[Lw].Position, ho - No[Lw]
								local oo, Vo = Zo.X / qo, Zo.Z / qo
								wo, vw = oo, Vo
							end
						end
					end
					nw = So * (Ro * Fw - Qo * Qo) - Io * (Io * Fw - Qo * Ro) + Ro * (Io * Qo - Ro * Ro)
					if So >= 5 and vo(nw) > 1e-14 then
						Dw, Tw = (So * (zw * Fw - Qo * Cw) - sw * (Io * Fw - Qo * Ro) + Ro * (Io * Cw - zw * Ro)) / nw, 2 * (So * (Ro * Cw - zw * Qo) - Io * (Io * Cw - zw * Ro) + sw * (Io * Qo - Ro * Ro)) / nw
					else
						Dw = if Lw then if Lw < mo then (lo.Y - Oo[Lw].Position.Y) / (ho - No[Lw]) else Dw else Dw
					end
					return I(wo, Dw, vw), Tw
				end
				local function wo(mo)
					return mo.vel[#mo.vel] or R
				end
				local function mo(No)
					local Oo = No.Character
					if Oo then
						if not (Oo.Parent) then
							return nil
						end
					else
						return nil
					end
					local ho = yo[No]
					if ho then
						if ho.char == Oo then
							if ho.hum then
								if ho.hum.Parent then
									if ho.root.Parent then
										if ho.part.Parent == Oo then
											return ho
										end
									end
								end
							end
						end
					end
					return to(No, Oo)
				end
				l.hist = mo
				Ao, _ = "PlayerRemoving", function(to)
					local No = yo[to]
					if No then
						Ko(No)
						yo[to] = nil
					end
				end
				o[Ao]:Connect(_)
				local Ao
				local to = V.Heartbeat:Connect(function()
					local No = S()
					if No - Po < Xo then
						return
					end
					Po = No
					for Xo, Po in o:GetPlayers() do
						if Po ~= k then
							Xo = mo(Po)
							if Xo and Xo.hum.Health > 0 then
								local o, Po = Xo.root.CFrame, #Xo.t
								if Po > 0 then
									local Oo = (o.Position - Xo.cf[Po].Position).Magnitude
									if Oo > 8 then
										if Oo > 300 * (No - Xo.t[Po]) then
											for Oo, Oo in Uo, nil, nil do
												table.clear(Xo[Oo])
											end
											table.clear(Xo.evq)
											Po = 0
										end
									end
								end
								Po += 1
								Xo.t[Po] = No
								Xo.cf[Po] = o
								Xo.pp[Po] = Xo.part.Position
								Xo.md[Po] = Xo.hum.MoveDirection
								Xo.st[Po] = Xo.hum:GetState().Value
								Xo.vel[Po], Xo.ay[Po] = uo(Xo, Po)
								Ho(Xo)
							end
						end
					end
					for o = #go, 1, -1 do
						local Xo = go[o]
						local Po = Xo.root
						if No < Xo.stop and Po.Parent then
							local uo = Xo.ts
							if No > (uo[#uo] or -1) then
								uo[#uo + 1] = No
								Xo.cs[#Xo.cs + 1] = Po.CFrame
							end
						else
							table.remove(go, o)
							pcall(Ao, Xo)
						end
					end
					end)
				l.stop = function()

					if to then
						to:Disconnect()
						to = nil
					end
					for V, V in yo, nil, nil do
						Ko(V)
					end
					table.clear(yo)
					table.clear(Go)
					table.clear(go)
				end
				local function o(V, Ko)
					local Xo = V.t
					V = #Xo
					if V == 0 then
						return nil
					end
					if Ko >= Xo[V] then
						return V
					end
					if Ko <= Xo[1] then
						return 1
					end
					local yo, Po = V, 1
					while true do
						local V, uo = yo - Po, 1
						if not (V > uo) then
							break
						end
						uo = (Po + yo) // 2
						if Xo[uo] <= Ko then
							Po = uo
						else
							yo = uo
						end
					end
					return Po
				end
				local function V(Ko, Xo)
					local yo, Po = Ko.t, Ko.pp
					local uo = #yo
					if uo == 0 then
						return nil
					end
					if Xo >= yo[uo] then
						return Po[uo]
					end
					if Xo <= yo[1] then
						return Po[1]
					end
					uo = o(Ko, Xo)
					local Uo, Ho, to = yo[uo], Po[uo], Po[uo + 1]
					Ko = (Xo - Uo) / Do(yo[uo + 1] - Uo, 9.9999999999999995e-07)
					return Ho:Lerp(to, Ko)
				end
				local function Ko(Xo, yo, Po)

					Yo(Xo)
					Xo = workspace:Raycast(I(yo.X, Po + 0.5, yo.Z), I(0, -120, 0), _o)
					return Xo and Xo.Position.Y
				end
				local function Xo(yo)
					local Po = S()
					if Po - yo.cy_at > 0.03 then
						yo.cy_at = Po
						yo.cy = Ko(yo, yo.root.Position, yo.part.Position.Y)
					end
					return yo.cy
				end
				local function yo(Po, uo, Uo, Ho)

					if Ho <= Uo + 0.3 then
						return Ho
					end
					Yo(Po)
					Po = workspace:Raycast(I(uo.X, Uo, uo.Z), I(0, Ho - Uo + 2, 0), _o)
					if Po then
						return To(Ho, Do(Uo, Po.Position.Y - 2))
					end
					return Ho
				end
				local function Po(uo)
					local Ho, to, No = uo.t, uo.md, uo.vel
					local Oo, ho = #Ho, {}
					for lo = Oo, 1, -3 do
						if Ho[Oo] - Ho[lo] > 1 then
							break
						end
						local Ho = to[lo]
						if Ho.X * Ho.X + Ho.Z * Ho.Z > 0.25 then
							local Ho = No[lo]
							ho[#ho + 1] = Fo(Ho.X * Ho.X + Ho.Z * Ho.Z)
						end
					end
					if #ho < 6 then
						uo.spd = uo.hum.WalkSpeed
						return
					end
					table.sort(ho)
					uo.spd = Do(ho[math.floor(#ho * 0.6) + 1] or ho[#ho], uo.hum.WalkSpeed)
				end
				local function uo(Uo)
					local Ho, to, No = Uo.t, Uo.st, Uo.vel
					local Oo = #Ho
					for ho = Do(2, Oo - 300), Oo - 1, 1 do
						local lo = Ho[ho]
						if lo > Uo.ev_at then
							local Zo, qo = co[to[ho - 1]], co[to[ho]]
							if qo and not Zo then
								if Ho[Oo] - lo < 0.4 then
									break
								end
								local oo = 0
								for Vo = ho, Oo, 1 do
									if Ho[Vo] - lo > 0.4 then
										break
									end
									oo = if No[Vo].Y > oo then No[Vo].Y else oo
								end
								if oo > 20 then
									Uo.jump = Uo.jump * 0.6 + oo * 0.4
								end
								Uo.ev_at = lo
							elseif Zo and not qo then
								if Ho[Oo] - lo < 0.2 then
									break
								end
								local No = false
								for Zo = ho + 1, Oo, 1 do
									if Ho[Zo] - lo > 0.2 then
										break
									end
									if co[to[Zo]] then
										No = true
										break
									end
								end
								Uo.hop = Uo.hop * 0.6 + (No and 0.4 or 0)
								Uo.ev_at = lo
							end
						end
					end
				end
				local function Uo(Ho)
					local to, No = Ho.t, Ho.st
					Ho = #to
					for Oo = Ho, 2, -1 do
						if to[Ho] - to[Oo] > 0.4 then
							return nil
						end
						if co[No[Oo]] then
							if not (co[No[Oo - 1]]) then
								return to[Oo]
							end
						end
					end
					return nil
				end
				local function co(Ho)
					local to = S()
					if to - Ho.lag_at > 0.25 then
						Ho.lag_at = to
						Po(Ho)
						uo(Ho)
					end
				end
				local function Po(uo)
					local to, No, Oo = uo.hum, uo.root, wo(uo)
					local ho = to:GetState()
					if Oo.Magnitude > 250 then
						return "erratic"
					end
					if ro[ho] then
						return "fly"
					elseif to.PlatformStand then
						return "fly"
					end
					local ro, lo = to.HipHeight + No.Size.Y / 2, Ko(uo, No.Position, No.Position.Y)
					local Zo = (lo and No.Position.Y - lo - ro or 99) > 0.8 or vo(Oo.Y) > 6
					if eo[ho] then
						if not (uo.air_at) then
							uo.air_at = S()
						end
					else
						uo.air_at = nil
					end
					if eo[ho] then
						if not (Zo) then
							return "prejump"
						end
					end
					if Zo then
						if vo((uo.ay[#uo.ay] or -workspace.Gravity) + workspace.Gravity) < workspace.Gravity * 0.5 then
							return "air"
						elseif eo[ho] then
							return "air"
						end
						return "fly"
					end
					lo, ro = ao(to.MoveDirection), ao(Oo)
					Zo = ro.Magnitude
					if Zo < 1 then
						if lo.Magnitude < 0.1 then
							return "idle"
						end
					end
					if Zo > 6 then
						if lo.Magnitude < 0.3 then
							if Zo > to.WalkSpeed * 1.6 then
								return "fly"
							end
						elseif lo.Unit:Dot(ro.Unit) < 0.2 then
							if Zo > to.WalkSpeed * 1.6 then
								return "fly"
							end
						end
					end
					return "ground"
				end
				l.mode = function(eo)
					local ro = mo(eo)
					return ro and #ro.t > 10 and Po(ro) or nil
				end
				local function eo(ro, uo, Ho, to)
					local No, Oo = ro.t, ro.md
					local ho = #No
					local lo = No[ho]
					local Zo = lo - to
					local qo, oo, Vo = To(lo, Zo + uo), o(ro, Zo) or ho, R
					while oo < ho and No[oo] < qo do
						lo, to = Do(No[oo], Zo), To(No[oo + 1], qo)
						if to > lo then
							local No = ao(Oo[oo])
							local Oo = No.Magnitude
							Vo = if Oo > 0 then Vo + No.Unit * Ho * To(1, Oo) * (to - lo) else Vo
						end
						oo = oo + 1
					end
					to, lo = uo - (qo - Zo), ao(ro.hum.MoveDirection)
					return if to > 0 then if lo.Magnitude > 0 then Vo + lo.Unit * Ho * To(1, lo.Magnitude) * to else Vo else Vo
				end
				local function ro(uo, Ho, to)
					local No, Oo = uo.t, uo.vel
					local ho, lo = #No
					local Zo, qo, oo, Vo, po, io = 0, 0, 0, 0, 0, 0
					for ko = o(uo, No[ho] - 0.22) or ho, ho, 1 do
						local So = Oo[ko]
						if So.X * So.X + So.Z * So.Z > 16 then
							local Io = so(So.Z, So.X)
							if lo then
								local So = Io - lo
								Zo = if So > no then Zo - 2 * no else if So < -no then Zo + 2 * no else Zo
							end
							local So, Ro = No[ko] - No[ho], Io + Zo
							lo, qo, oo, Vo, po, io = Io, qo + So, oo + Ro, Vo + So * So, po + So * Ro, io + 1
						end
					end
					Oo = 0
					if io >= 6 then
						No = io * Vo - qo * qo
						Oo = if vo(No) > 1.0000000000000001e-09 then Lo((io * po - qo * oo) / No, -12, 12) else Oo
					end
					local No, lo, Zo, qo = Fo(Ho.X * Ho.X + Ho.Z * Ho.Z), so(Ho.Z, Ho.X) + Oo * 0.035
					if vo(Oo) < 0.05 then
						Zo, qo = Ho.X * to, Ho.Z * to
					else
						Zo, qo = No / Oo * (zo(lo + Oo * to) - zo(lo)), - (No / Oo) * (Co(lo + Oo * to) - Co(lo))
					end
					lo = Lo(uo.ay[ho] or 0, -250, 250)
					return I(Zo, Ho.Y * to + 0.5 * lo * to * to, qo)
				end
				local function uo(Ho, to)
					local No, Oo = Ho.t, Ho.cf
					local ho = #No
					local lo = o(Ho, No[ho] - 0.3) or 1
					if ho - lo < 12 then
						return nil
					end
					local Zo, qo, oo, Vo, po, io, ko, So, Io, Ro = Oo[ho].Position, 0, 0, 0, 0, 0, 0, 0, 0, 0
					for Qo = lo, ho, 1 do
						Ho = Oo[Qo].Position
						local Fw, sw = Ho.X - Zo.X, Ho.Z - Zo.Z
						Qo = Fw * Fw + sw * sw
						qo, oo, Vo, po, io, ko, So, Io, Ro = qo + 1, oo + Fw, Vo + sw, po + Fw * Fw, io + sw * sw, ko + Fw * sw, So + Fw * Qo, Io + sw * Qo, Ro + Qo
					end
					Ho = po * (io * qo - Vo * Vo) - ko * (ko * qo - Vo * oo) + oo * (ko * Vo - io * oo)
					if vo(Ho) < 1.0000000000000001e-09 then
						return nil
					end
					local Qo, Fw, sw = (So * (io * qo - Vo * Vo) - ko * (Io * qo - Vo * Ro) + oo * (Io * Vo - io * Ro)) / Ho, (po * (Io * qo - Vo * Ro) - So * (ko * qo - Vo * oo) + oo * (ko * Ro - Io * oo)) / Ho, (po * (io * Ro - Io * Vo) - ko * (ko * Ro - Io * oo) + So * (ko * Vo - io * oo)) / Ho
					local qo, oo = Qo / 2, Fw / 2
					Ho = sw + qo * qo + oo * oo
					if Ho <= 0 then
						return nil
					end
					sw = Fo(Ho)
					if sw < 1.5 then
						return nil
					elseif sw > 40 then
						return nil
					end
					Qo, Ho = 0
					local Vo, po, io, ko, So, Io = 0, 0, 0, 0, 0, 0
					for Ro = lo, ho, 1 do
						Fw = Oo[Ro].Position
						local lo, zw = Fw.X - Zo.X - qo, Fw.Z - Zo.Z - oo
						local qo = Fo(lo * lo + zw * zw) - sw
						Qo += qo * qo
						qo = so(zw, lo)
						if Ho then
							lo = qo - Ho
							Vo = if lo > no then Vo - 2 * no else if lo < -no then Vo + 2 * no else Vo
						end
						lo, zw = No[Ro] - No[ho], qo + Vo
						po += 1
						Ho, io, ko, So, Io = qo, io + lo, ko + zw, So + lo * lo, Io + lo * zw
					end
					if Qo / po > 0.25 then
						return nil
					end
					ho = po * So - io * io
					if vo(ho) < 1.0000000000000001e-09 then
						return nil
					end
					Zo = (po * Io - io * ko) / ho
					if vo(Zo) < 2 then
						return nil
					elseif vo(Zo) > 30 then
						return nil
					end
					Ho = (ko - Zo * io) / po
					Oo = Ho + Zo * to
					return I(sw * (Co(Oo) - Co(Ho)), 0, sw * (zo(Oo) - zo(Ho)))
				end
				local function so(zo, Co, no)
					local to = no.Magnitude
					if to < 0.05 then
						return no
					end
					Yo(zo)
					zo = no.Unit
					local Yo = workspace:Raycast(Co, no + zo * 1.2, _o)
					if not (Yo) then
						return no
					end
					local No = ao(Yo.Normal)
					if No.Magnitude < 0.3 then
						return no
					end
					No = No.Unit
					local Oo = zo * Lo((Yo.Position - Co).Magnitude - 1.2, 0, to)
					Yo = no - Oo
					Yo -= No * Yo:Dot(No)
					if Yo.Magnitude < 0.05 then
						return Oo
					end
					to = Co + Oo
					no = workspace:Raycast(to, Yo + Yo.Unit * 1.2, _o)
					return Oo + (if no then Yo.Unit * Do(0, (no.Position - to).Magnitude - 1.2) else Yo)
				end
				local zo = {}
				local Co = -1
				local function no()
					local _o, Ho = getfenv(), S()
					if Ho - Co < 0.2 then
						return zo
					end
					Co = Ho
					table.clear(zo)
					_o = "ServerCoinPart"
					for Co, Ho in i:GetTagged(_o) do
						Co = "BasePart"
						if Ho:IsA(Co) then
							if Ho.Parent then
								if Ho:GetAttribute("Collected") ~= true then
									zo[#zo + 1] = Ho.Position
								end
							end
						end
					end
					return zo
				end
				local function i(zo, Co, _o)
					local Ho = Fo(Co.X * Co.X + Co.Z * Co.Z)
					if Ho < 4 then
						return _o
					end
					local to = no()
					if #to == 0 then
						return _o
					end
					local no, Yo, No, Oo, ho, lo, Zo = Co.X / Ho, Co.Z / Ho, Fo(_o.X * _o.X + _o.Z * _o.Z) + 0.5, zo.root.Position
					for qo, oo in to, nil, nil do
						Ho, Co = oo.X - Oo.X, oo.Z - Oo.Z
						qo = Ho * no + Co * Yo
						if qo > 0.05 then
							if qo < No then
								if vo(oo.Y - Oo.Y) < 12 then
									if vo(Ho * Yo - Co * no) < 1.5 then
										if ho then
											if qo < ho then
												ho, lo, Zo = qo, Ho, Co
											end
										else
											ho, lo, Zo = qo, Ho, Co
										end
									end
								end
							end
						end
					end
					if not (ho) then
						return _o
					end
					zo.docked = true
					return I(lo, _o.Y, Zo)
				end
				local function zo(Co, no, _o, Ho)
					local to, Yo = getfenv(), bo[Ho or Co.pick]
					local No, Oo, ho, lo = type(Yo) == "number" and Yo or Co.lag, Co.hum, Co.root, Co.part
					local Zo, qo = lo.Position, wo(Co)
					Co.clamped, Co.docked = false, false
					if _o == "idle" then
						return Zo
					elseif _o == "erratic" then
						return Zo
					elseif #Co.t < 10 then
						return Zo
					end
					if _o == "fly" then
						Ho = Lo(Co.ay[#Co.ay] or 0, -250, 250)
						return Zo + i(Co, qo, I(qo.X * no, qo.Y * no + 0.5 * Ho * no * no, qo.Z * no))
					end
					local i, oo = ao(Oo.MoveDirection), if Yo == "ring" then uo(Co, no) else nil
					if if oo then not oo else Yo == "turn" or Yo == "ring" or _o == "air" and i.Magnitude < 0.3 then
						oo = ro(Co, qo, no)
						oo = I(oo.X, 0, oo.Z)
					end
					oo = oo or eo(Co, no, Co.spd, No)
					i, Yo, Ho = Zo + so(Co, ho.Position, oo), lo.Position.Y - ho.Position.Y + Oo.HipHeight + ho.Size.Y / 2, workspace.Gravity
					if _o == "air" then
						to, lo = Zo.Y + qo.Y * no - 0.5 * Ho * no * no, Ko(Co, i, Zo.Y)
						if lo then
							if to < lo + Yo then
								Oo = lo + Yo
								local so, eo, ro = (qo.Y + Fo(qo.Y * qo.Y + 2 * Ho * Do(0, Zo.Y - Oo))) / Ho, S(), Uo(Co)
								ro = ro and ro + No
								ro = if ro and ro > eo + so - 0.05 then ro else Co.hop > 0.5 and eo + so + 0.02 or nil
								if ro then
									if eo + no > ro then
										so = eo + no - ro
										to = Do(Oo, Oo + Co.jump * so - 0.5 * Ho * so * so)
									else
										to = Oo
									end
								else
									to = Oo
								end
								Co.clamped = true
							end
						end
						i = I(i.X, yo(Co, i, Zo.Y, to), i.Z)
					else
						if _o == "prejump" then
							ho = S() + no - ((Co.air_at or S()) + No)
							if ho > 0 then
								local so = Ko(Co, i, Zo.Y) or Zo.Y - Yo
								local no = so + Yo + Co.jump * ho - 0.5 * Ho * ho * ho
								i = I(i.X, yo(Co, i, Zo.Y, Do(no, so + Yo)), i.Z)
							end
						else
							if _o == "ground" then
								local so, no = i.X - Zo.X, i.Z - Zo.Z
								if so * so + no * no > 0.36 then
									local so = Xo(Co)
									local no = so and Ko(Co, i, Zo.Y)
									if no then
										local Co = no - so
										i = if Co > -3.2 then if Co < 3.2 then I(i.X, Zo.Y + Co, i.Z) else i else i
									end
								end
							end
						end
					end
					return i
				end
				local function i()
					return Lo(k:GetNetworkPing() + Eo.base, 0.08, 0.4)
				end
				local function so()
					return Lo(k:GetNetworkPing() + Mo.mean, 0.04, 0.6), Lo(Fo(Mo.sd * Mo.sd + Mo.jit * Mo.jit), 0.02, 0.15)
				end
				l.tau = so
				local function Co(no)
					local ro = ao(no)
					ro = ro.Magnitude > 1 and ro.Unit or I(1, 0, 0)
					no = Vector3.yAxis
					return ro, ro:Cross(no)
				end
				local function no(eo, ro)
					if ro == "fly" then
						local Ko = wo(eo)
						if Ko.X * Ko.X + Ko.Z * Ko.Z < 4 then
							return "flys"
						end
						return eo.docked and "flyc" or "flym"
					end
					if ro ~= "ground" then
						if ro ~= "air" then
							return ro
						end
					end
					local Ko, Xo = eo.t, eo.md
					local yo = #Ko
					local _o, uo = Xo[yo], 1
					for Uo = yo - 1, 1, -1 do
						local Ho = Ko[yo] - Ko[Uo]
						if Ho > 0.6 then
							break
						end
						if (Xo[Uo] - _o).Magnitude > 0.35 then
							uo = Ho
							break
						end
					end
					yo = ro .. (uo > eo.lag + 0.2 and "s" or "t")
					return if eo.clamped then yo .. "l" else yo
				end
				local function eo(ro, Ko, Xo, yo, _o)
					local uo = xo((ro[1] - Ko) / 0.75)
					return (if ro[6] ~= Xo then uo * (ro[5] == yo and 0.35 or 0.06) else uo) * xo(-vo(ro[7] - _o) / 25)
				end
				local function ro(Ko)
					local yo, _o, uo, Uo, Ho = S(), Ko.part.Position, Ko.t[#Ko.t], Ko.evq, 1
					while Ho <= #Uo do
						local to = Uo[Ho]
						if yo >= to.t then
							if yo - to.t < 0.05 then
								local Yo = uo and to.t <= uo and V(Ko, to.t) or _o
								local V, No, Oo, ho, lo = Yo - to.p, Ko.res, #Ko.res + 1, {}, "f"
								local Zo, qo = V:Dot(to[lo]), "c"
								F:uT(ho, 0, yo, Zo, V:Dot(to[qo]), V.Y, to.mode, to.key, to.sh)
								No[Oo] = ho
								Zo = to.alt
								if Zo then
									ho, lo, qo, No = Ko.lerr, Ko.lw, math.huge
									for to = 1, #bo, 1 do
										Oo = ao(Yo - Zo[to])
										ho[to] = ho[to] * 0.93 + Oo:Dot(Oo)
										lo[to] = lo[to] * 0.93 + 1
										V = ho[to] / lo[to]
										if V < qo then
											qo, No = V, to
										end
									end
									local V = Ko.pick
									if No then
										if lo[No] > 6 then
											if qo < 0.85 * ho[V] / lo[V] then
												Ko.pick = No
												if type(bo[No]) == "number" then
													Ko.lag = bo[No]
												end
											end
										end
									end
								end
							end
							table.remove(Uo, Ho)
						else
							Ho += 1
						end
					end
					while #Ko.res > 0 and yo - Ko.res[1][1] > 3 do
						table.remove(Ko.res, 1)
					end
					if yo - Ko.track_at > 0.03333333333333333 then
						Ko.track_at = yo
						local V, Xo, Ho = Po(Ko), so(), wo(Ko)
						uo, _o = Co(Ho)
						local to, Yo, No
						if V == "ground" or V == "air" or V == "prejump" then
							No = {}
							for Oo = 1, #bo, 1 do
								No[Oo] = zo(Ko, Xo, V, Oo)
								if Oo == Ko.pick then
									Yo, to = No[Oo], (no(Ko, V))
								end
							end
						end
						if Yo then
						else
							Yo = zo(Ko, Xo, V)
							to = (no(Ko, V))
						end
						local Ko, bo = #Uo + 1, { t = yo + Xo, p = Yo, alt = No, f = uo, c = _o, mode = V, key = to }
						bo.sh, Uo[Ko] = ao(Ho).Magnitude, bo
					end
				end
				local function V(Ko, Xo, yo, _o)
					local uo, bo, Uo = getfenv(), S(), Ko.ws
					table.clear(Uo)
					local Ho, to, Yo, No = 0, 0, 0, 0
					for Oo, ho in Ko.res, nil, nil do
						uo = eo(ho, bo, Xo, yo, _o)
						Uo[Oo] = uo
						Ho += uo
						to += uo * ho[2]
						Yo += uo * ho[3]
						No = No + uo * ho[4]
					end
					if Ho < 3 then
						return nil
					end
					to /= Ho
					Yo /= Ho
					No /= Ho
					local yo, Oo, ho, lo, Zo, qo = 0, 0, 0, 0, 0, 0
					for oo, Vo in Ko.res, nil, nil do
						_o, uo, bo, Xo = Uo[oo], Vo[2] - to, Vo[3] - Yo, Vo[4] - No
						yo, Oo, ho, lo, Zo, qo = yo + _o * uo * uo, Oo + _o * uo * bo, ho + _o * uo * Xo, lo + _o * bo * bo, Zo + _o * bo * Xo, qo + _o * Xo * Xo
					end
					Xo, _o, bo = 1, 0.3, 0.3
					for oo = 1, 16, 1 do
						Ko, Uo, oo = yo * Xo + Oo * _o + ho * bo, Oo * Xo + lo * _o + Zo * bo, ho * Xo + Zo * _o + qo * bo
						uo = Fo(Ko * Ko + Uo * Uo + oo * oo)
						if uo < 1.0000000000000001e-09 then
							break
						end
						Xo, _o, bo = Ko / uo, Uo / uo, oo / uo
					end
					return I(to, Yo, No), I(Xo, _o, bo), Ho
				end
				local function I(Ko)
					local yo, _o = S(), Ko.body
					if #_o > 0 then
						if yo - Ko.body_at < 0.5 then
							return _o, Ko.reach
						end
					end
					table.clear(_o)
					local uo, bo, Uo, Ho = Ko.part.Position, Ko.root.CFrame, Ko.char, 0
					for to, Yo in Uo:GetDescendants() do
						to = "BasePart"
						if Yo:IsA(to) then
							if Yo.CanQuery then
								if Yo ~= Ko.root then
									local to = Yo.Name
									local No = Yo.Parent == Uo and (Jo[to] and 1 or fo[to] and 2) or 3
									if No < 3 or Yo.Transparency < 1 then
										to = Yo.CFrame
										local Uo, Jo = to.Position - uo, Yo.Size / 2
										local uo = Jo.Magnitude
										_o[#_o + 1] = { to - to.Position, Uo, Jo, uo, bo:ToObjectSpace(to), Yo, No }
										Ho = Do(Ho, Uo.Magnitude + uo)
									end
								end
							end
						end
					end
					table.sort(_o, function(Xo, uo)
						return Xo[7] < uo[7]
						end)
					Ko.body_at, Ko.reach = yo, Ho
					return _o, Ho
				end
				local Ko
				local function Xo(yo, _o, uo, bo, Uo, Jo, fo)
					local Ho, to = getfenv(), Jo - uo
					uo = to:Dot(bo)
					if uo < -_o then
						return 0
					elseif (to - bo * uo).Magnitude > _o then
						return 0
					end
					_o, Jo = math.huge, 0
					for Yo, No in yo, nil, nil do
						uo = to + No[2]
						local yo, to = uo:Dot(bo), No[4]
						if yo > -to then
							if yo - to < _o then
								if (uo - bo * yo).Magnitude <= to then
									local yo, bo, to = No[1]:PointToObjectSpace(-uo), Uo[Yo], No[3]
									Ho = Ko(yo.X, yo.Y, yo.Z, bo.X, bo.Y, bo.Z, to.X, to.Y, to.Z)
									if Ho then
										if Ho < _o then
											yo = No[7]
											_o, Jo = Ho, yo
										end
									end
								end
							end
						end
					end
					if Jo == 0 then
						return 0
					end
					if Jo == 3 then
						return fo
					end
					return 1
				end
				local function yo()
					local _o, uo = getfenv(), {}
					local bo = -math.huge
					for Uo = 1, Mo.n, 1 do
						_o = (Mo.lo + (Uo - 1) * Mo.step - Eo.base) / 0.05
						local Jo = Mo.ll[Uo] - 0.5 * _o * _o
						uo[Uo] = Jo
						bo = if Jo > bo then Jo else bo
					end
					local Uo, Jo = 0, 0
					for fo = 1, Mo.n, 1 do
						_o = xo(uo[fo] - bo)
						uo[fo] = _o
						Uo, Jo = Uo + _o, Jo + _o * (Mo.lo + (fo - 1) * Mo.step)
					end
					Jo /= Uo
					_o = 0
					for bo = 1, Mo.n, 1 do
						local fo = Mo.lo + (bo - 1) * Mo.step - Jo
						_o += uo[bo] * fo * fo
					end
					Mo.mean, Mo.sd = Jo, Fo(_o / Uo)
				end
				local function _o()

					if type(writefile) ~= "function" then
						return
					end
					pcall(function()

						writefile("shitaro_aim.json", p:JSONEncode({ v = 1, ll = Mo.ll, jit = Mo.jit, shots = Mo.shots, acc = Mo.acc }))
						end)
				end
				local function uo()

					if type(isfile) ~= "function" then
						return
					elseif type(readfile) ~= "function" then
						return
					end
					local Uo, Jo = pcall(function()

						if not (isfile("shitaro_aim.json")) then
							return nil
						end
						local Ho = table.pack(readfile("shitaro_aim.json"))
						return p:JSONDecode(F:UT(Ho))
						end)
					if Uo then
						if type(Jo) ~= "table" then
							return
						elseif Jo.v ~= 1 then
							return
						elseif type(Jo.ll) ~= "table" then
							return
						elseif #Jo.ll ~= Mo.n then
							return
						end
					else
						return
					end
					for p = 1, Mo.n, 1 do
						Uo = tonumber(Jo.ll[p])
						Mo.ll[p] = Uo and Uo == Uo and Uo * 0.5 or 0
					end
					Uo = tonumber(Jo.jit)
					if Uo then
						if Uo == Uo then
							Mo.jit = Lo(Uo, 0.01, 0.12)
						end
					end
					Mo.shots = tonumber(Jo.shots) or 0
					Uo = type(Jo.acc) == "table" and Jo.acc or nil
					local p, Jo = Uo and tonumber(Uo[1]), Uo and tonumber(Uo[2])
					if p then
						if Jo then
							if p >= 0 then
								if Jo > 0 then
									if p <= Jo then
										Mo.acc = { p, Jo }
									end
								end
							end
						end
					end
					yo()
				end
				local function p(bo, Uo, Jo)
					local fo = bo:PointToObjectSpace(Jo)
					local bo, Jo, Ho = Do(vo(fo.X) - Uo.X, 0), Do(vo(fo.Y) - Uo.Y, 0), Do(vo(fo.Z) - Uo.Z, 0)
					return Fo(bo * bo + Jo * Jo + Ho * Ho)
				end
				Ko = function(bo, Uo, Jo, fo, Ho, to, Yo, No, Oo)
					local ho, lo = 0, 1000000000
					if vo(fo) < 1.0000000000000001e-09 then
						if bo < -Yo then
							return nil
						elseif bo > Yo then
							return nil
						end
					else
						local Zo, qo = (-Yo - bo) / fo, (Yo - bo) / fo
						if Zo > qo then
							Zo, qo = qo, Zo
						end
						ho, lo = if Zo > ho then Zo else ho, if qo < lo then qo else lo
					end
					if vo(Ho) < 1.0000000000000001e-09 then
						if Uo < -No then
							return nil
						elseif Uo > No then
							return nil
						end
					else
						Yo, bo = (-No - Uo) / Ho, (No - Uo) / Ho
						if Yo > bo then
							Yo, bo = bo, Yo
						end
						ho, lo = if Yo > ho then Yo else ho, if bo < lo then bo else lo
					end
					if vo(to) < 1.0000000000000001e-09 then
						if Jo < -Oo then
							return nil
						elseif Jo > Oo then
							return nil
						end
					else
						Uo, No = (-Oo - Jo) / to, (Oo - Jo) / to
						if Uo > No then
							Uo, No = No, Uo
						end
						ho, lo = if Uo > ho then Uo else ho, if No < lo then No else lo
					end
					if ho > lo then
						return nil
					end
					return ho
				end
				local function vo(bo, Uo)
					local Jo, fo = bo.ts, bo.cs
					bo = #Jo
					if bo == 0 then
						return nil
					elseif Uo < Jo[1] - 0.02 then
						return nil
					elseif Uo > Jo[bo] + 0.02 then
						return nil
					end
					if Uo <= Jo[1] then
						return fo[1]
					end
					if Uo >= Jo[bo] then
						return fo[bo]
					end
					local Ho, to = bo, 1
					while true do
						local Yo, No = Ho - to, 1
						if not (Yo > No) then
							break
						end
						bo = (to + Ho) // 2
						if Jo[bo] <= Uo then
							to = bo
						else
							Ho = bo
						end
					end
					local bo, Yo, No = fo[to], fo[Ho], (Uo - Jo[to]) / Do(Jo[Ho] - Jo[to], 9.9999999999999995e-07)
					return bo:Lerp(Yo, No)
				end
				Ao = function(Ao)
					local Uo, Jo = Ao.ts, Ao.cs
					local fo = #Uo
					if fo < 6 then
						return
					end
					for Ho = 2, fo, 1 do
						if (Jo[Ho].Position - Jo[Ho - 1].Position).Magnitude > 10 then
							return
						end
					end
					Uo, Jo = Ao.s, Ao.e
					fo = Jo - Uo
					local Ho = fo.Magnitude
					if Ho < 0.05 then
						return
					end
					local to, Yo, No, Oo, ho, lo, Zo, qo = fo / Ho, Ao.tpl, Ao.hit, Ao.kind, {}, {}, 0, 0
					for oo = 1, Mo.n, 1 do
						fo = vo(Ao, Ao.t + Ao.ping + Mo.lo + (oo - 1) * Mo.step)
						if fo then
							local vo
							if Oo == 1 then
								local Vo, po = math.huge, 0.8
								if No then
									local io = Yo[No]
									Vo, po = p(fo * io[1], io[2], Jo), if io[4] == 1 then 0.45 else po
								else
									for io, io in Yo, nil, nil do
										Vo = To(Vo, p(fo * io[1], io[2], Jo))
									end
								end
								vo = jo(0.03 + xo(-Vo * Vo / (2 * po * po)))
							else
								local p
								for To, Vo in Yo, nil, nil do
									To = fo * Vo[1]
									local po, io, ko = To:PointToObjectSpace(Uo), To:VectorToObjectSpace(to), Vo[2]
									To = Ko(po.X, po.Y, po.Z, io.X, io.Y, io.Z, ko.X, ko.Y, ko.Z)
									p = if To then if To < Ho - 0.25 then if p then if Vo[4] < p then Vo[4] else p else Vo[4] else p else p
								end
								vo = p and jo(p == 1 and 0.12 or p == 2 and 0.4 or 0.25) or 0
							end
							ho[oo], lo[oo] = vo, true
							Zo, qo = Zo + vo, qo + 1
						end
					end
					if qo < Mo.n * 0.6 then
						return
					end
					Uo, fo = Zo / qo, Mo.mean
					for p = 1, Mo.n, 1 do
						Mo.ll[p] = Mo.ll[p] * 0.985 + (lo[p] and ho[p] or Uo)
					end
					Mo.shots += 1
					if Oo == 1 then
						to = -math.huge
						for p = 1, Mo.n, 1 do
							to = if lo[p] then if ho[p] > to then ho[p] else to else to
						end
						local p, vo, To = 0, 0, 0
						for jo = 1, Mo.n, 1 do
							if lo[jo] then
								if ho[jo] > to - 1 then
									Jo = xo(ho[jo] - to)
									local xo, Ko, bo = p + Jo, vo + Jo * (Mo.lo + (jo - 1) * Mo.step), To + 1
									p, vo, To = xo, Ko, bo
								end
							end
						end
						if p > 0 then
							if To <= 24 then
								if to > Uo + 1.5 then
									Ho = vo / p - fo
									Mo.jit = Lo(Fo(Mo.jit * Mo.jit * 0.85 + Ho * Ho * 0.15), 0.01, 0.12)
								end
							end
						end
						local p = No and Yo[No]
						if p then
							if p[4] == 3 then
								local p = Ao.char
								local Fo = p and p:FindFirstChildOfClass("Humanoid")
								Mo.acc[2] += 1
								if if p then not p.Parent else not p then
									Mo.acc[1] += 1
								elseif Fo then
									if Fo.Health <= 0 then
										Mo.acc[1] += 1
									end
								else
									Mo.acc[1] += 1
								end
								if Mo.acc[2] > 60 then
									Mo.acc[1], Mo.acc[2] = Mo.acc[1] * 0.5, Mo.acc[2] * 0.5
								end
							end
						end
					end
					yo()
					_o()
				end
				l.track = function(p)
					local Fo = mo(p)
					if Fo then
						if #Fo.t > 10 then
							if Fo.hum.Health > 0 then
								co(Fo)
								ro(Fo)
							end
						end
					end
				end
				l.lead = function(p)
					local Fo = mo(p)
					return Fo and i(Fo) or k:GetNetworkPing()
				end
				l.predict = function(p, Fo)
					local vo = mo(p)
					if vo then
						if #vo.t < 10 then
							return nil
						end
					else
						return nil
					end
					co(vo)
					p = Po(vo)
					return zo(vo, Fo or (i(vo)), p), p
				end
				l.odds = function(p, i, Fo, vo)
					local To, xo = getfenv(), mo(p)
					if xo then
						if i then
							if not (i.taus) then
								return 0, 0
							end
						else
							return 0, 0
						end
					else
						return 0, 0
					end
					p = vo - Fo
					if p.Magnitude < 0.001 then
						return 0, 0
					end
					p = p.Unit
					local jo, Ao = I(xo)
					vo = xo.dl
					table.clear(vo)
					for ro, Ko in jo, nil, nil do
						vo[ro] = Ko[1]:VectorToObjectSpace(p)
					end
					local ro, Ko, yo, _o = Mo.acc[1] / Mo.acc[2], i.cloud, i.cw, 0
					for bo, Uo in i.taus, nil, nil do
						xo, To = Uo.point, 0
						for i, i in Ko, nil, nil do
							bo = Xo(jo, Ao, Fo, p, vo, xo + i[1], ro)
							To = if bo > 0 then To + bo * i[2] else To
						end
						_o += To * Uo.w
					end
					return Lo(_o / Do(yo, 9.9999999999999995e-07), 0, 1), yo
				end
				l.plan = function(p)
					local Fo = mo(p)
					if Fo then
						if #Fo.t < 10 then
							return nil
						elseif Fo.hum.Health <= 0 then
							return nil
						end
					else
						return nil
					end
					co(Fo)
					local Lo, vo, To = Po(Fo), so()
					local so, xo, jo = zo(Fo, vo, Lo), no(Fo, Lo), wo(Fo)
					local no, Ao = Co(jo)
					local Co, co, ro, Ko = ao(jo).Magnitude, {}, {}, {}
					jo, p = { mode = Lo, key = xo, tau = vo, sd = To, f = no, c = Ao, sh = Co, mean = R, lines = co, cloud = ro, taus = Ko, cw = 0 }
					if Eo.learn then
						if Lo ~= "idle" then
							local Xo, yo = V(Fo, xo, Lo, Co)
							if Xo then
								local V = no * Xo.X + Ao * Xo.Y + Q * Xo.Z
								jo.mean = Xo
								co[#co + 1] = (no * yo.X + Ao * yo.Y + Q * yo.Z).Unit
								p = V
							else
								p = R
							end
						else
							p = R
						end
					else
						p = R
					end
					for V, R in Wo, nil, nil do
						local Xo = Do(0.02, vo + R[1] * To)
						Ko[V] = { tau = Xo, w = R[2], point = (R[1] == 0 and so or zo(Fo, Xo, Lo)) + p }
					end
					jo.point = Ko[3].point
					p = 0
					if Eo.learn then
						vo, so, To = S(), jo.mean, {}
						for V, R in Fo.res, nil, nil do
							V = eo(R, vo, xo, Lo, Co)
							if V > 0.04 then
								To[#To + 1] = { no * (R[2] - so.X) + Ao * (R[3] - so.Y) + Q * (R[4] - so.Z), V }
							end
						end
						if #To > 28 then
							table.sort(To, function(V, i)
								return V[2] > i[2]
								end)
							for V = #To, 29, -1 do
								To[V] = nil
							end
						end
						for V, V in To, nil, nil do
							ro[#ro + 1] = V
							p += V[2]
						end
					end
					To = Lo == "air" or Lo == "prejump" or Lo == "fly"
					vo, Fo = To and 1.7 or 0.35, To and 1.25 or 1
					To, so = (0.3 + 0.045 * Co) * Fo, (0.3 + 0.025 * Co) * Fo
					for V, V in Bo, nil, nil do
						ro[#ro + 1] = { no * (V[1] * To) + Ao * (V[2] * so) + Q * (V[3] * vo), V[4] * 1.5 }
					end
					jo.cw = p + 1.5
					p = Ko[#Ko].point - Ko[1].point
					if p.Magnitude > 0.5 then
						co[#co + 1] = p.Unit
					end
					co[#co + 1] = -Q
					return jo
				end
				l.note = function(V, p, i)

					if typeof(p) ~= "Vector3" then
						return
					elseif typeof(i) ~= "Vector3" then
						return
					end
					local Q = mo(V)
					if Q then
						if #Q.t < 2 then
							return
						end
					else
						return
					end
					V = {}
					for Fo, so in I(Q), nil, nil do
						V[Fo] = { so[5], so[3], so[6], so[7] }
					end
					Go[#Go + 1] = { t = S(), ping = k:GetNetworkPing(), h = Q, char = Q.char, root = Q.root, o = p, a = i, tpl = V }
					if #Go > 16 then
						table.remove(Go, 1)
					end
				end
				l.fired = function(V, p, i)
					local k = getfenv()
					if typeof(p) ~= "Vector3" then
						return
					end
					if typeof(i) == "Instance" then
						if i.Parent == nil then
							return
						end
					end
					local I = S()
					local S, R
					for Q = #Go, 1, -1 do
						local Fo = Go[Q]
						if I - Fo.t > 1.5 then
							break
						end
						local so = typeof(V) == "Vector3" and V or Fo.o
						local zo, Co = p - so, Fo.a - so
						if zo.Magnitude > 0.05 then
							if Co.Magnitude > 0.05 then
								Fo = 1 - zo.Unit:Dot(Co.Unit)
								if S then
									if Fo < S then
										S, R = Fo, Q
									end
								else
									S, R = Fo, Q
								end
							end
						end
					end
					if R then
						if S > 0.0004 then
							return
						end
					else
						return
					end
					I = table.remove(Go, R)
					local S = { t = I.t, ping = I.ping, s = typeof(V) == "Vector3" and V or I.o, e = p, tpl = I.tpl, char = I.char, root = I.root, ts = {}, cs = {}, kind = 0, stop = I.t + I.ping + Mo.lo + (Mo.n - 1) * Mo.step + 0.05 }
					if typeof(i) == "Instance" and i:IsDescendantOf(I.char) then
						S.kind = 1
						for V, R in I.tpl, nil, nil do
							if R[3] == i then
								S.hit = V
								break
							end
						end
					end
					i = I.h
					if i.char == I.char then
						p, k = i.t, i.cf
						for V = o(i, I.t - 0.25) or 1, #p, 1 do
							S.ts[#S.ts + 1] = p[V]
							S.cs[#S.cs + 1] = k[V]
						end
					end
					go[#go + 1] = S
				end
				uo()
			end
			C.load("l").motion = l
			K, P = C.load("m"), { game_tab = a, aim_bridge = Z, round_state = q, motion = l }
			P.fx = C.load("n")
			K(P)
			e = C.load("o")({ game_tab = a, round_state = q, fx = C.load("n") })
			do
				local o = game:GetService("Players")
				local V = game:GetService("CollectionService")
				local p = game:GetService("RunService")
				local i = o.LocalPlayer
				local k = os.clock
				local S, I = CFrame.new, {}
				I.silent = false
				I.predict = true
				I.instant = false
				I.range = 400
				I.impact = 12
				I.speed = 96
				I.charge = 0
				local function R()
					local Q, Fo = q.stored(i, "Knife")
					if Q then
						local so = "Tool"
						if not (Q:IsA(so)) then
							return nil, false
						end
					else
						return nil, false
					end
					return Q, Fo
				end
				local function Q()
					local so = R()
					if not (so) then
						return
					end
					local zo = so:GetAttribute("ThrowSpeed")
					if type(zo) == "number" then
						if zo > 0 then
							I.charge = zo
						end
					end
				end
				Q()
				i.CharacterAdded:Connect(Q)
				r = i:FindFirstChildOfClass("Backpack")
				if r then
					f, E = "ChildAdded", function(Fo)
						if Fo.Name == "Knife" then
							Q()
						end
					end
					r[f]:Connect(E)
				end
				d, b = "ChildAdded", function(Fo)
					local so = "Backpack"
					if Fo:IsA(so) then
						local so, zo = "ChildAdded", function(Co)
							if Co.Name == "Knife" then
								Q()
							end
						end
						Fo[so]:Connect(zo)
					end
				end
				i[d]:Connect(b)
				local function Fo()
					local so = R()
					local zo = so and so:FindFirstChild("Events")
					if not (zo) then
						return nil
					end
					local so, Co = zo:FindFirstChild("KnifeStabbed"), "HandleTouched"
					return so, zo:FindFirstChild(Co)
				end
				local so = C.load("n")("strike", function(zo)
					if zo then
						if not (zo.Parent) then
							return false
						end
					else
						return false
					end
					local Co, Lo = Fo()
					if Co then
						if not (Lo) then
							return false
						end
					else
						return false
					end
					Co:FireServer()
					Lo:FireServer(zo)
					return true
					end)
				local function Fo(zo)
					local Co = "BasePart"
					if zo:IsA(Co) then
						return zo
					end
					Co = zo:WaitForChild("BladePosition", 2)
					if Co then
						local Lo = "BasePart"
						if Co:IsA(Lo) then
							return Co
						end
					end
					Co = "BasePart"
					return zo:FindFirstChildWhichIsA(Co)
				end
				local zo, Co, Lo
				local vo = RaycastParams.new()
				vo.FilterType = Enum.RaycastFilterType.Exclude
				local function Do()
					zo, Co = nil, nil
					if Lo then
						Lo:Disconnect()
						Lo = nil
					end
				end
				local function To(no, xo, jo)
					local eo = { jo }
					local co, ro, Ko = next, o:GetPlayers()
					for Xo, Xo in co, ro, Ko do
						if Xo.Character then
							eo[#eo + 1] = Xo.Character
						end
					end
					ro, co, jo = next, V:GetTagged("WeaponPassthrough")
					for Ko, Ko in ro, co, jo do
						eo[#eo + 1] = Ko
					end
					while true do
						vo.FilterDescendantsInstances = eo
						co = workspace:Raycast(no, xo * 600, vo)
						if not co then
							return 600
						end
						if co.Instance.Transparency < 1 then
							return co.Distance
						end
						eo[#eo + 1] = co.Instance
					end
				end
				local function vo()
					local no, xo = getfenv(), i.Character
					local jo = xo and xo:FindFirstChild("HumanoidRootPart")
					if not (jo) then
						return nil
					end
					local xo, Ao, eo, co, ro = jo.Position, I.range, next, o:GetPlayers()
					no = nil
					for o, Ko in eo, co, ro do
						if Ko ~= i then
							if q.alive(Ko) then
								if q.ally(Ko) then
								else
									o = l.read(Ko)
									if o then
										jo = (o.position - xo).Magnitude
										if jo <= Ao then
											Ao, no = jo, o
										end
									end
								end
							end
						end
					end
					return no
				end
				local function o(no)
					return no.character:FindFirstChild("UpperTorso") or no.character:FindFirstChild("Torso") or no.root
				end
				local function no(xo, jo)
					if not (I.predict) then
						return xo.position
					end
					if l.quality(xo) == "invalid" then
						return xo.position
					end
					local Ao, eo = l.lead(xo.player), I.speed > 0 and I.speed or 96
					local co = l.predict(xo.player, Ao) or xo.position
					if not (jo) then
						return co
					end
					for ro = 1, 4, 1 do
						co = l.predict(xo.player, Ao + (co - jo).Magnitude / eo) or co
					end
					return co
				end
				local function xo(jo, Ao, eo)
					if not (jo) then
						return (Ao - eo).Magnitude
					end
					local co = Ao - jo
					local ro = co:Dot(co)
					if ro <= 0 then
						return (Ao - eo).Magnitude
					end
					Ao = (eo - jo):Dot(co) / ro
					return (jo + co * (if Ao < 0 then 0 else if Ao > 1 then 1 else Ao) - eo).Magnitude
				end
				local function jo()
					local Ao = zo
					local eo = Ao.part
					if eo then
						if eo.Parent then
							return eo
						end
					end
					local co, ro = l.read, zo
					Ao = co(ro.player)
					eo = Ao and (o(Ao))
					ro = zo
					ro.part = eo
					return eo
				end
				local function Ao()
					local co, ro = k(), zo
					if co - ro.at > 6 then
						Do()
						return
					else
						local Ko, Xo = q.alive, zo
						if not (Ko(Xo.player)) then
							Do()
							return
						end
					end
					ro = jo()
					if not ro then
						Do()
						return
					end
					local jo = Co
					if not (jo) then
						local Ko = zo
						if co - Ko.at > 1.5 then
							Do()
						end
						return
					end
					local Ko = jo.gone and jo.stop or math.min((co - jo.at) * jo.speed, jo.stop)
					co = jo.origin + jo.dir * Ko
					if xo(jo.last, co, ro.Position) <= I.impact then
						if so(ro) then
							Do()
							return
						end
					end
					jo.last = co
					if jo.gone then
						Do()
					elseif Ko >= jo.stop then
						Do()
					end
				end
				V:GetInstanceAddedSignal("ThrowingKnife"):Connect(function(so)
					local jo = so:GetAttribute("ThrowSpeed")
					if type(jo) == "number" then
						if jo > 0 then
							I.speed = jo
						end
					end
					if zo then
						if Co then
							return
						end
					else
						return
					end
					local eo, co = Fo(so), i.Character
					jo = co and co:FindFirstChild("HumanoidRootPart")
					if eo then
						if jo then
							if zo then
								if Co then
									return
								end
							else
								return
							end
						else
							return
						end
					else
						return
					end
					co = eo.Position
					if (co - jo.Position).Magnitude > 50 then
						return
					end
					jo = so:GetAttribute("Direction")
					if typeof(jo) ~= "Vector3" then
						eo = zo
						jo = eo.aim - co
					else
						if jo.Magnitude < 0.001 then
							local Fo = zo
							jo = Fo.aim - co
						end
					end
					if jo.Magnitude < 0.001 then
						return
					end
					jo = jo.Unit
					Co = { instance = so, origin = co, dir = jo, speed = I.speed, stop = To(co, jo, so), at = k(), last = co }
					end)
				V:GetInstanceRemovedSignal("ThrowingKnife"):Connect(function(V)
					if Co then
						local Fo = Co
						if Fo.instance == V then
							local V = Co
							V.gone = true
						end
					end
					end)
				local function V()
					if not (I.silent) then
						return nil
					end
					local Fo, so = R()
					if Fo then
						if so then
							if Fo:GetAttribute("Disabled") == true then
								return nil
							end
						else
							return nil
						end
					else
						return nil
					end
					Fo = vo()
					if not Fo then
						return nil
					end
					so = i.Character
					local i = so and so:FindFirstChild("HumanoidRootPart")
					so = no(Fo, i and i.Position or nil)
					if I.instant then
						Co = nil
						zo = { player = Fo.player, part = o(Fo), aim = so, at = k() }
						Lo = Lo or p.Heartbeat:Connect(Ao)
					else
						Do()
					end
					return S(so)
				end
				Z.register(2, V)
				c = e:AddToggle({ Name = "throw silent", Icon = "sword", Default = false, Flag = "Knife Silent", Option = true, Premium = true, Callback = function(o)
					I.silent = o
					if o then
						Z.install()
						Q()
					else
						Do()
					end
					end })
				c.Option:AddToggle({ Name = "insta kill", Icon = "zap", Default = false, Flag = "Knife Instance Kill", Callback = function(o)
					I.instant = o
					if not (o) then
						Do()
					end
					end })
				c.Option:AddSlider({ Name = "radius", Default = 12, Min = 2, Max = 40, Round = 0, Type = " studs", Flag = "knife_impact_radius", Callback = function(o)
					I.impact = o
					end })
				c.Option:AddSlider({ Name = "range", Default = 400, Min = 20, Max = 600, Round = 0, Type = " studs", Flag = "knife_range", Callback = function(o)
					I.range = o
					end })
				e:AddToggle({ Name = "prediction", Icon = "brain", Default = true, Flag = "Knife Prediction", Callback = function(o)
					I.predict = o
					end })
				getgenv().KNIFE_UNLOAD = function()
					I.silent = false
					I.predict = false
					I.instant = false
					Do()
				end
			end
			do
				local o = game:GetService("Players")
				local V = o.LocalPlayer
				local p = false
				local i = game:GetService("ReplicatedStorage")
				local k
				local function S()

					if not (k) then
						local R, Q = pcall(function()

							local so, zo, Co = require, i:WaitForChild("Modules"), "CurrentRoundClient"
							return so(zo:WaitForChild(Co))
							end)
						if R then
							if type(Q) == "table" then
								k = Q
							end
						end
					end
					local i, R = k
					if i then
						local Q = k
						R = Q.PlayerData
					else
						R = i
					end
					if type(R) ~= "table" then
						return false
					end
					i = R[V.Name]
					return i ~= nil and i.Role ~= nil and not i.Dead
				end
				local function i()
					local k = V.Character
					if k then
						local I = "Knife"
						if k:FindFirstChild(I) then
							return true
						end
					end
					k = V:FindFirstChildOfClass("Backpack")
					if k then
						local I = "Knife"
						if k:FindFirstChild(I) then
							return true
						end
					end
					return false
				end
				local k = {}
				local I = C.load("n")("grabgun", function()

					for Q in pairs(k) do
						if not (Q.Parent) then
							k[Q] = nil
						end
					end
					if type(firetouchinterest) ~= "function" then
						return
					elseif next(k) == nil then
						return
					end
					if i() then
						return
					elseif q.stored(V, "Gun") then
						return
					elseif not (S()) then
						return
					end
					local i = V.Character
					local S = i and i:FindFirstChild("HumanoidRootPart")
					if S then
						if not (S.CanTouch) then
							return
						end
					else
						return
					end
					for i, Q in pairs(k) do
						if i:FindFirstChildOfClass("TouchTransmitter") and (Q or (i.Position - S.Position).Magnitude <= 10) then
							k[i] = false
							pcall(firetouchinterest, S, i, 0)
							pcall(firetouchinterest, S, i, 1)
						end
					end
					end)
				task.spawn(function()

					while true do
						local S, R = task.wait, 0.25
						if not S(R) then
							break
						end
						if p then
							pcall(I)
						end
					end
					end)
				local function i(S)
					if S.Name == "GunDrop" then
						local I = "BasePart"
						if S:IsA(I) then
							k[S] = true
						end
					end
				end
				local function S()

					for R, R in ipairs(workspace:GetDescendants()) do
						i(R)
					end
				end
				local I
				local function R()

					if I then
						pcall(function()
							I:Disconnect()
							end)
						I = nil
					end
					table.clear(k)
				end
				local k, Q = game:GetService("RunService"), game:GetService("CollectionService")
				local Fo = game:GetService("ReplicatedStorage")
				local so = game:GetService("Stats")
				local zo = false
				local Co = false
				local Lo = false
				local vo = false
				local Do, To = false
				local no = {}
				local xo = 23
				local jo = 0
				local Ao, eo = 0
				local co = {}
				local ro = 0
				local Ko = "Basic"
				local Xo = false
				local yo = false
				local Po, _o, uo = false
				local wo, mo, Eo, bo = 0
				local Uo, Wo = {}, {}
				Wo.coin = nil
				Wo.pos = nil
				Wo.from = nil
				Wo.at = 0
				Wo.settle = 0
				Wo.poke = 0
				Wo.slow = 1
				Wo.miss = 0
				Wo.fails = 0
				Wo.pause = 0
				Wo.deep = 2.5
				b, P, r = "ban", setmetatable, { __mode = "k" }
				Wo[b] = P({}, r)
				local Bo
				local Jo = 0
				getgenv().AUTOFARM_HOLD = false
				local function fo()
					local Mo = V.Character
					return Mo and Mo:FindFirstChild("HumanoidRootPart")
				end
				local function Mo()

					if not (eo) then
						local go, ao = pcall(function()

							local to, Yo, No = require, Fo:WaitForChild("Modules"), "CurrentRoundClient"
							return to(Yo:WaitForChild(No))
							end)
						if go then
							if type(ao) == "table" then
								eo = ao
							end
						end
					end
					local Go, go = eo
					if Go then
						local ao = eo
						go = ao.PlayerData
					else
						go = Go
					end
					return go
				end
				local function eo()
					local go = V.Character
					local ao = go and go:FindFirstChildOfClass("Humanoid")
					if ao then
						if ao.Health <= 0 then
							return false
						end
					else
						return false
					end
					go = Mo()
					if type(go) == "table" then
						ao = go[V.Name]
						if ao then
							if ao.Role then
								if ao.Dead then
									return false
								end
							else
								return false
							end
						else
							return false
						end
					end
					return true
				end
				local function Go()
					local ao = V:FindFirstChild("PlayerGui")
					local Ho = ao and ao:FindFirstChild("MainGUI")
					ao = Ho and Ho:FindFirstChild("Game")
					Ho = ao and ao:FindFirstChild("CoinBags")
					ao = Ho and Ho:FindFirstChild("Container")
					if not ao then
						return false
					end
					Ho = false
					for to, Yo in ipairs(ao:GetChildren()) do
						to = "Frame"
						if Yo:IsA(to) then
							if Yo.Visible then
								local go, ao = true, Yo:FindFirstChild("Full")
								if ao then
									if not (ao.Visible) then
										return false
									end
								else
									return false
								end
								Ho = go
							end
						end
					end
					return Ho
				end
				local function go()

					getgenv().AUTOFARM_HOLD = zo and Lo and not vo
				end
				local function ao(Ho)

					if Ho then
						for Yo in pairs(Uo) do
							if Yo.Parent then
								Yo.CanTouch = true
							end
						end
						table.clear(Uo)
						return
					end
					Ho = V.Character
					if not Ho then
						return
					end
					for Yo, No in ipairs(Ho:GetDescendants()) do
						Yo = "BasePart"
						if No:IsA(Yo) then
							if No.CanTouch then
								Uo[No] = true
								No.CanTouch = false
							end
						end
					end
				end
				local function Uo()

					co = {}
					ro = 0
					vo = false
					Do, To = false, nil
					Wo.coin = nil
					Wo.pos = nil
					Wo.from = nil
					Wo.slow = 1
					Wo.miss = 0
					Wo.fails = 0
					Wo.pause = 0
					table.clear(Wo.ban)
					ao(true)
					go()
				end
				task.spawn(function()

					local to, Yo = pcall(function()
						local Ho, No, Oo = Fo:WaitForChild("Remotes"):WaitForChild("Gameplay"), "CoinsStarted", 15
						return Ho:WaitForChild(No, Oo)
						end)
					if to then
						if Yo then
							Yo.OnClientEvent:Connect(Uo)
						end
					end
					end)
				V.CharacterAdded:Connect(function()
					Po, _o, uo, no = false, nil, nil, {}
					Uo()
					end)
				local Ho = game:GetService("VirtualUser")
				V.Idled:Connect(function()

					if zo then
						pcall(function()

							Ho:CaptureController()
							Ho:ClickButton2(Vector2.new())
							end)
					end
					end)
				local function Ho(to)
					return to and to.Parent and to:IsA("BasePart") and not to:GetAttribute("Collected") and not to:GetAttribute("Delete")
				end
				local function to()
					local No = {}
					for Oo, ho in ipairs(o:GetPlayers()) do
						Oo = ho ~= V and ho.Character
						local Yo, ho = Oo and Oo:FindFirstChild("HumanoidRootPart"), Oo and Oo:FindFirstChildOfClass("Humanoid")
						if Yo then
							if ho then
								if ho.Health > 0 then
									No[#No + 1] = Yo.Position
								end
							end
						end
					end
					return No
				end
				local function Yo(No, Oo, ho)

					for Zo, qo in ipairs(ho) do
						Zo = (qo - No).Magnitude
						if Zo < 6 then
							if Zo < Oo then
								return true
							end
						end
					end
					return false
				end
				local function No(Oo, ho)
					local Zo = to()
					local qo, oo = math.huge
					for Vo, po in ipairs(ho) do
						Vo = (po.Position - Oo).Magnitude
						Vo = if Yo(po.Position, Vo, Zo) then Vo + 1000 else Vo
						if Vo < qo then
							qo, oo = Vo, po
						end
					end
					return oo
				end
				local function Oo(ho)
					local Zo = V.Character
					local qo = Zo and Zo:FindFirstChildOfClass("Humanoid")
					if ho then
						if not (Zo) then
							return
						end
						if not (Po) then
							local ho = Zo:FindFirstChild("HumanoidRootPart")
							if ho then
								_o = ho.Position
							end
						end
						Po = true
						if qo then
							pcall(function()
								qo.PlatformStand = true
								end)
						end
						local ho, oo = ipairs, table.pack(Zo:GetDescendants())
						for Zo, Vo in ho(F:UT(oo)) do
							Zo = "BasePart"
							if Vo:IsA(Zo) then
								if Vo.CanCollide then
									if no[Vo] == nil then
										local ho = no
										ho[Vo] = Vo.CanCollide
									end
									Vo.CanCollide = false
								end
							end
						end
					else
						Po = false
						ao(true)
						if qo then
							pcall(function()
								qo.PlatformStand = false
								end)
						end
						local ho, Zo = pairs, no
						for qo, oo in ho(Zo) do
							if qo and qo.Parent then
								pcall(function()
									qo.CanCollide = oo
									end)
							end
						end
						no = {}
					end
				end
				local function no(ho, lo)

					pcall(function()

						ho.CFrame = CFrame.new(lo) * CFrame.Angles(-1.5707963267948966, 0, 0)
						ho.AssemblyLinearVelocity = Vector3.zero
						ho.AssemblyAngularVelocity = Vector3.zero
						end)
				end
				local ho = RaycastParams.new()
				ho.FilterType = Enum.RaycastFilterType.Exclude
				ho.IgnoreWater = true
				ho.RespectCanCollide = true
				local function lo(Zo)
					local oo = {}
					for Vo, Vo in ipairs(o:GetPlayers()) do
						if Vo.Character then
							oo[#oo + 1] = Vo.Character
						end
					end
					ho.FilterDescendantsInstances = oo
					local oo, Vo, po = workspace, Zo + Vector3.new(0, 1, 0), Vector3.new(0, -60, 0)
					return oo:Raycast(Vo, po, ho)
				end
				local function ho()
					local qo = fo()
					local oo = qo and qo.Parent:FindFirstChildOfClass("Humanoid")
					if not qo or not oo then
						return
					elseif oo.Health <= 0 then
						return
					end
					local Vo = lo(_o or qo.Position) or _o and lo(qo.Position)
					local po = Vo and Vo.Position + Vector3.new(0, oo.HipHeight + qo.Size.Y / 2 + 0.2, 0) or _o
					if not po then
						return
					end
					oo = qo.CFrame.LookVector
					local Vo = Vector3.new(oo.X, 0, oo.Z)
					pcall(function()

						qo.CFrame = Vo.Magnitude > 0.05 and CFrame.lookAt(po, po + Vo) or CFrame.new(po)
						qo.AssemblyLinearVelocity = Vector3.zero
						qo.AssemblyAngularVelocity = Vector3.zero
						end)
				end
				local function Zo()
					Wo.coin = nil
					if not (Po) then
						return
					end
					ho()
					uo = nil
					Oo(false)
				end
				local ho
				local qo = 0
				local function oo()
					local Vo = getfenv()
					local po = os.clock()
					if po - qo < 0.25 then
						local io = ho
						return io
					end
					qo, ho = po, nil
					po = Mo()
					if type(po) == "table" then
						local qo, io = po[V.Name], V.Character
						if qo then
							if qo.Role == "Murderer" then
								return nil
							elseif qo.Role == "Zombie" then
								return nil
							elseif io then
								if io:GetAttribute("Zombie") == true then
									return nil
								end
							end
						end
						local ko, So, Io = fo(), math.huge, pairs
						for Ro, Qo in Io(po) do
							io = o:FindFirstChild(Ro)
							qo = io and io.Character
							local po = type(Qo) == "table" and (Qo.Role == "Murderer" or Qo.Role == "Zombie" or qo and qo:GetAttribute("Zombie") == true)
							if po then
								if Qo.Dead then
								else
									if Ro ~= V.Name then
										local po, io = qo and qo:FindFirstChild("HumanoidRootPart"), qo and qo:FindFirstChildOfClass("Humanoid")
										local qo = po and (if io then io.Health > 0 else not io)
										if qo then
											io = ko and (po.Position - ko.Position).Magnitude or 0
											if io < So then
												ho, So = po, io
											end
										end
									end
								end
							end
						end
					end
					Vo = ho
					return Vo
				end
				local function ho(qo, Vo)

					return Vector3.new(qo.X - Vo.X, 0, qo.Z - Vo.Z).Magnitude
				end
				local function qo(Vo, po, io)

					if Xo then
						if not (io) then
							return No(Vo, po)
						end
					else
						return No(Vo, po)
					end
					local No, So, Io = to(), -1
					local to, Ro = math.huge
					for Qo, Fw in ipairs(po) do
						Qo = ho(Fw.Position, io)
						if Qo > So then
							So, Io = Qo, Fw
						end
						if Qo >= 40 then
							local po = (Fw.Position - Vo).Magnitude
							po = if Yo(Fw.Position, po, No) then po + 1000 else po
							if po < to then
								to, Ro = po, Fw
							end
						end
					end
					if Ro then
						return Ro
					end
					if Io then
						if So >= 24 then
							return Io
						end
					end
					return nil
				end
				local function to(Yo, No)
					if not (Ho(Yo)) then
						return false
					end
					if Xo then
						if No then
							if ho(Yo.Position, No) < 24 then
								return false
							end
						end
					end
					return true
				end
				local function Yo(No, Vo, po)

					if Xo then
						if not (po) then
							return Vo
						end
					else
						return Vo
					end
					local ko = ho(No, po)
					if ko >= 40 then
						return Vo
					end
					local So = Vector3.new(No.X - po.X, 0, No.Z - po.Z)
					So = (if So.Magnitude < 0.1 then Vector3.new(1, 0, 0) else So).Unit
					po = Vector3.new(Vo.X - No.X, 0, Vo.Z - No.Z)
					local Io = po.Magnitude
					if Io < 0.1 then
						return Vo
					end
					local Ro = 1 + (1 - ko / 40) * 2
					ko = po.Unit + So * Ro
					Ro = No + (if ko.Magnitude < 0.1 then So else ko.Unit) * Io
					return Vector3.new(Ro.X, Vo.Y, Ro.Z)
				end
				local function No(Vo)
					local io, ko = {}, {}
					local function So(Io)
						if Io then
							if not (ko[Io]) then
								local Ro = "BasePart"
								if Io:IsA(Ro) then
									local Ro = "TouchTransmitter"
									if Io:FindFirstChildOfClass(Ro) then
										ko[Io] = true
										io[#io + 1] = Io
									end
								end
							end
						end
					end
					So(Vo)
					for ko, ko in ipairs(Vo:GetChildren()) do
						So(ko)
					end
					local ko = Vo.Parent
					if ko then
						local Io = "BasePart"
						if ko:IsA(Io) then
							So(ko)
						end
						for Io, Io in ipairs(ko:GetChildren()) do
							So(Io)
						end
					end
					if #io == 0 then
						io[1] = Vo
					end
					return io
				end
				local Vo = C.load("n")("collect", function(po)

					if type(firetouchinterest) ~= "function" then
						return
					end
					if po then
						if not (po.Parent) then
							return
						end
					else
						return
					end
					local ko = os.clock()
					if ko - Jo < 0.05 then
						return
					end
					Jo = ko
					ko = fo()
					if not ko then
						return
					end
					for Jo, Jo in ipairs(No(po)) do
						pcall(firetouchinterest, ko, Jo, 0)
						pcall(firetouchinterest, ko, Jo, 1)
					end
					end)
				local function Jo()

					local po = os.clock()
					local io = po - Ao
					if io >= 0.25 then
						Ao = po
						local Ao, po = pcall(function()
							return so.Network.ServerStatsItem["Data Ping"]:GetValue() / 1000
							end)
						po = math.clamp(Ao and tonumber(po) or V:GetNetworkPing(), 0, 1)
						local so, ko = po > jo and po
						if so then
							ko = so
						else
							Ao = jo
							ko = Ao + (po - Ao) * math.min(io, 1)
						end
						jo = ko
					end
					local so, Ao, po, io, ko, So = math.min, xo, 23, 1, math.max, jo
					return so(Ao, po / (io + ko(So - 0.1, 0) * 1.5))
				end
				local function so(jo, Ao, No)
					local io = Ao - jo.Position
					local ko, So = io.Magnitude
					if ko > 0.1 then
						local Io, Ro, Qo, Fw = jo.Position, io.Unit, math.min, Ko
						So = Io + Ro * Qo((Fw == "Teleport" and 23 or (Jo())) * No, ko)
					else
						So = Ao
					end
					local Ao, Jo, No = CFrame.new(So), Ko
					if Jo ~= "Basic" then
						Ao *= CFrame.Angles(-1.5707963267948966, 0, 0)
						No = Ao
					else
						No = Ao
					end
					pcall(function()

						jo.CFrame = No
						jo.AssemblyLinearVelocity = Vector3.zero
						jo.AssemblyAngularVelocity = Vector3.zero
						end)
				end
				local function jo(Ao, Jo)

					if not (uo) then
						local po, io = mo
						if po then
							local ko = mo
							io = ko.Parent
						else
							io = po
						end
						if not (io) then
							mo = nil
							local ko, So = ipairs, table.pack(workspace:GetChildren())
							for Io, Io in ko(F:UT(So)) do
								po = Io:IsA("Model") and (Io:GetAttribute("MapID") ~= nil or Io:FindFirstChild("CoinContainer"))
								if po then
									mo = Io
									Eo, bo = Io:GetBoundingBox()
									break
								end
							end
							if not (mo) then
								return false
							end
						end
						io = Eo
						po = io:PointToObjectSpace(Ao.Position)
						local mo, ko = math.abs(po.X), bo
						if mo > ko.X / 2 then
							return false
						else
							local So, Io = math.abs(po.Z), bo
							if So > Io.Z / 2 then
								return false
							end
						end
						ko = Po and _o or Ao.Position
						io, po, mo = lo(ko), math.max, Eo
						local Eo, lo = mo.Position.Y, bo
						mo = po(Eo - lo.Y / 2, (io and io.Position.Y or ko.Y) - 60) - 8
						uo = Vector3.new(ko.X, mo, ko.Z)
					end
					Oo(true)
					so(Ao, uo, Jo)
					return true
				end
				local function Ao(mo, Eo)

					if mo >= Wo.settle then
						ao(true)
					end
					local Jo = Wo.coin
					if not (Jo) then
						return
					end
					local No = Ho(Jo)
					local Ho = not No
					if if No then Eo and not to(Jo, Eo) else Ho then
						if Ho then
							if mo >= Wo.settle then
								Wo.from, Wo.at = Wo.pos, mo
								Wo.miss = 0
								Wo.slow = math.max(1, Wo.slow * 0.9)
							end
						end
						Wo.coin = nil
					elseif mo - Wo.settle > 1.2 then
						Wo.ban[Jo] = mo + 6
						if Wo.deep > 0 then
							Wo.deep = math.max(0, Wo.deep - 1)
						else
							Wo.miss += 1
							Wo.fails += 1
							Wo.slow = math.min(4, Wo.slow * 1.5)
							if Wo.miss >= 2 then
								Wo.pause = Wo.fails >= 4 and math.huge or mo + 6
							end
						end
						Wo.coin = nil
					end
				end
				local function mo(Eo, bo, Jo)

					local No = os.clock()
					Ao(No, Jo)
					local lo = Wo.coin
					if lo then
						Oo(true)
						no(Eo, Wo.pos)
						if No >= Wo.settle then
							if No >= Wo.poke then
								Wo.poke = No + 0.2
								Vo(lo)
							end
						end
						return
					end
					lo = nil
					if No >= Wo.pause then
						local po = {}
						for io, ko in ipairs(bo) do
							io = Wo.ban[ko]
							if io then
								if No >= io then
									po[#po + 1] = ko
								end
							else
								po[#po + 1] = ko
							end
						end
						lo = qo(Wo.from or Eo.Position, po, Jo)
					end
					if lo then
						Jo = lo.Position
						local po, io = Wo.from and Wo.at + math.max(0.4, (Jo - Wo.from).Magnitude / 23) * Wo.slow or No, 0.15 + math.min((Jo - Eo.Position).Magnitude, 300) / 1000
						if No >= po - io then
							bo = Jo - Vector3.new(0, Wo.deep, 0)
							Wo.coin = lo
							Wo.pos = bo
							Wo.settle = math.max(No + io, po)
							Wo.poke = 0
							Oo(true)
							_o, uo = Jo, nil
							ao(false)
							no(Eo, bo)
							return
						end
						if Po then
							Oo(true)
							no(Eo, Wo.pos or Eo.Position)
						end
						return
					end
					if Po then
						if Wo.pos then
							Oo(true)
							no(Eo, Wo.pos)
							return
						end
					end
					Zo()
				end
				task.spawn(function()
					local Eo = Fo:WaitForChild("Remotes"):WaitForChild("Gameplay"):WaitForChild("TeleportToPart", 15)
					if not (Eo) then
						return
					end
					Eo.OnClientEvent:Connect(function()

						wo, uo, To = os.clock() + 0.25, nil, nil
						Do = false
						Wo.coin = nil
						Wo.pos = nil
						Wo.from = nil
						if Po then
							Oo(false)
						end
						end)
					end)
				local Eo = {}
				Eo.en = false
				Eo.on = false
				Eo.gen = 0
				Eo.fl = C.load("l")
				Eo.o = {}
				local function bo(Jo, Ho)
					local lo = Ho[Jo.Name]
					return type(lo) == "table" and not lo.Dead and lo.Role == "Murderer"
				end
				Eo.mur = bo
				local function bo()
					local Ho = Mo()
					if type(Ho) ~= "table" then
						return nil, false
					end
					local No = false
					for lo, po in ipairs(o:GetPlayers()) do
						if po ~= V then
							if Eo.mur(po, Ho) then
								lo = true
								if Eo.fl.ready(po, Eo.o) then
									return po, true
								end
								No = lo
							end
						end
					end
					return nil, No
				end
				Eo.pick = bo
				local function o()

					for Ho, No in ipairs(workspace:GetChildren()) do
						Ho = "Model"
						if No:IsA(Ho) then
							if No:GetAttribute("MapID") ~= nil then
								return true
							end
							local Jo = "CoinContainer"
							if No:FindFirstChild(Jo) then
								return true
							end
						end
					end
					return false
				end
				Eo.map = o
				local function o()
					Eo.gen += 1
					Eo.on = false
				end
				Eo.stop = o
				local function Jo()

					if Eo.en then
						if q.role(V) == "Murderer" then
							return false
						elseif not (select(2, Eo.pick())) then
							return false
						end
					else
						return false
					end
					Eo.stop()
					Eo.on = true
					local No = Eo.gen
					local lo = V.Character
					local po = os.clock()
					local function io()
						local ko = V.Character
						local So = ko ~= lo and ko and ko:FindFirstChildOfClass("Humanoid")
						return So and So.Health > 0 and ko:FindFirstChild("HumanoidRootPart") ~= nil
					end
					task.spawn(function()

						while Eo.gen == No and not io() and os.clock() - po < 15 do
							task.wait(0.25)
						end
						if Eo.gen == No and io() then
							task.wait(1)
							while Eo.gen == No and Eo.o.on() and Eo.map() do
								local lo, po = Eo.pick()
								if not (po) then
									break
								end
								po = lo and select(2, pcall(Eo.fl.run, lo, Eo.o))
								task.wait(po == "fail" and 1 or 0.25)
							end
						end
						if Eo.gen == No then
							Eo.on = false
						end
						end)
					return true
				end
				Eo.start = Jo
				local function Jo()
					local No = V.Character and V.Character:FindFirstChildOfClass("Humanoid")
					if No then
						pcall(function()
							No.Health = 0
							end)
					end
				end
				Eo.reset = Jo
				local function Jo()
					local function Ho(No)
						local lo = y.pool[No]
						return lo ~= nil and lo.get() == true
					end
					if q.role(V) == "Murderer" then
						return Ho("Kill All") or Ho("Kill Aura")
					end
					return q.stored(V, "Gun") ~= nil and Ho("Auto Shoot")
				end
				Eo.kill = Jo
				local function V()

					task.spawn(function()

						local Ho = os.clock()
						while true do
							local No = zo and vo
							if not (No and eo() and Eo.kill() and os.clock() - Ho < 30) then
								break
							end
							task.wait(0.5)
						end
						if zo then
							if vo then
								if eo() then
									if Eo.start() then
										Eo.reset()
									elseif Co then
										Eo.reset()
									end
								end
							end
						end
						end)
				end
				Eo.hold = V
				Eo.o.on = function()
					local V = zo and Eo.en and Eo.on
					return V
				end
				Eo.o.ok = function(V)
					local Ho = Mo()
					return type(Ho) == "table" and Eo.mur(V, Ho)
				end
				Eo.o.nxt = function()
					return (Eo.pick())
				end
				task.spawn(function()
					local V, Jo = getfenv(), Fo:WaitForChild("Remotes"):WaitForChild("Gameplay")
					local Fo, Mo = ipairs, { "VictoryScreen", "CoinsStarted" }
					for Ho, Ho in Fo(Mo) do
						V = Jo:WaitForChild(Ho, 15)
						if V then
							V.OnClientEvent:Connect(Eo.stop)
						end
					end
					end)
				local V = k.Stepped:Connect(function(k, Fo)

					if zo then
						if os.clock() < wo then
							return
						end
					else
						return
					end
					if not (eo()) then
						To = nil
						Zo()
						return
					end
					k = fo()
					if not k then
						return
					end
					local eo, wo, Mo = {}, ipairs, "CoinVisual"
					local Ho = table.pack(Q:GetTagged(Mo))
					for Q, No in wo(F:UT(Ho)) do
						if No then
							if No.Parent then
								Mo = "BasePart"
								if No:IsA(Mo) then
									Q = "Collected"
									if No:GetAttribute(Q) then
										local Q = No:GetAttribute("CoinID")
										if Q then
											if not (co[Q]) then
												local lo = co
												lo[Q] = true
												lo = ro
												ro = lo + 1
											end
										end
									else
										local Q = "Delete"
										if not (No:GetAttribute(Q)) then
											eo[#eo + 1] = No
										end
									end
								end
							end
						end
					end
					local function Q()
						To = nil
						Zo()
						if not (vo) then
							vo = true
							go()
							local co = Lo and (Co or Eo.en)
							if co and Eo.kill() then
								Eo.hold()
							elseif Eo.start() then
								Eo.reset()
							elseif Co then
								Eo.reset()
							end
						end
					end
					if Do then
						if Go() then
							Q()
							return
						end
					end
					if #eo > 0 then
						Do = true
						if vo then
							vo = false
							go()
						end
						Mo = Xo and oo() or nil
						Ho, wo = Mo and Mo.Position or nil, Ko
						if wo == "Teleport" then
							mo(k, eo, Ho)
							return
						end
						if not (to(To, Ho)) then
							To = qo(k.Position, eo, Ho)
						end
						if To then
							Oo(true)
							uo = nil
							local eo = To
							local co = eo.Position
							Bo = co.Y
							local eo, wo = Ko
							if eo == "Down" then
								local eo, mo = ho(k.Position, co), if Ho then ho(k.Position, Ho) > 20 else not Ho
								mo = eo <= 4 and mo
								if mo then
									Vo(To)
									_o, wo = co, co
								else
									wo = Vector3.new(co.X, co.Y - 6, co.Z)
								end
							else
								if (co - k.Position).Magnitude <= 6 then
									Vo(To)
									_o = co
								end
								wo = co
							end
							so(k, Yo(k.Position, wo, Ho), Fo)
						elseif Ho then
							Oo(true)
							local eo = Vector3.new(k.Position.X - Ho.X, 0, k.Position.Z - Ho.Z)
							eo = (if eo.Magnitude < 0.1 then Vector3.new(1, 0, 0) else eo).Unit
							local co, _o = k.Position.Y, Ko
							if _o == "Down" then
								if Bo then
									local _o = Bo
									co = _o - 6
								end
							end
							so(k, k.Position + eo * 40 + Vector3.new(0, co - k.Position.Y, 0), Fo)
						end
					else
						To = nil
						Ao(os.clock(), nil)
						local so = Ko
						if so == "Teleport" and Do and Po and Wo.pos then
							no(k, Wo.pos)
						else
							local so, no = Do and not vo
							if so then
								local Ao = ro
								no = Ao > 0
							else
								no = so
							end
							if no then
								Q()
							elseif vo then
								Zo()
							elseif Do then
								Zo()
							elseif yo then
								if not (jo(k, Fo)) then
									Zo()
								end
							else
								Zo()
							end
						end
					end
					end)
				bo = a:AddSection({ Name = "autos", Position = "right" })
				getgenv().__LURIMA_GRAB:AddToggle({ Name = "grab gun", Icon = "hand", Default = false, Flag = "Auto Gun", Callback = function(k)

					p = k
					if k then
						I = I or workspace.DescendantAdded:Connect(i)
						task.spawn(S)
					else
						R()
					end
					end })
				o = bo:AddToggle({ Name = "farm", Icon = "coins", Default = false, Flag = "Auto Farm", Option = true, Callback = function(i)

					zo = i
					getgenv().AUTOFARM_ON = i
					Uo()
					local S = fo()
					if i then
						if S then
							Wo.from, Wo.at = S.Position, os.clock()
						end
					end
					if not (i) then
						Zo()
					end
					end })
				o.Option:AddDropdown({ Name = "type", Default = "Basic", Values = { "Basic", "Down", "Teleport" }, Flag = "farm type detka", Callback = function(i)

					local S = type(i) == "table" and i[1] or i
					S = if S ~= "Basic" then if S ~= "Down" then if S ~= "Teleport" then "Basic" else S else S else S
					if S == Ko then
						return
					end
					Ko, To = S, nil
					Wo.coin = nil
					ao(true)
					i = fo()
					if i then
						Wo.from, Wo.at = i.Position, os.clock()
					end
					end })
				o.Option:AddSlider({ Name = "speed", Default = 23, Min = 10, Max = 23, Round = 0, Flag = "Farm Speed", Callback = function(i)

					xo = tonumber(i) or 23
					end })
				o.Option:AddToggle({ Name = "safe start", Icon = "shield", Default = false, Flag = "Farm Safe", Premium = true, Callback = function(i)
					yo, uo = i, nil
					end })
				o.Option:AddToggle({ Name = "auto reset", Icon = "refresh-cw", Default = false, Flag = "Auto Reset", Callback = function(i)
					Co = i
					end })
				o.Option:AddToggle({ Name = "auto fling", Icon = "zap", Default = false, Flag = "Auto Fling", Callback = function(i)
					Eo.en = i
					if not (i) then
						Eo.stop()
					end
					end })
				o.Option:AddToggle({ Name = "auto kill", Icon = "skull", Default = false, Flag = "Auto FarmK", Premium = true, Callback = function(i)
					Lo = i
					go()
					end })
				o.Option:AddToggle({ Name = "murder check", Icon = "scan-eye", Default = false, Flag = "bypass by shitaro ezez", Premium = true, Callback = function(o)
					Xo, To = o, nil
					end })
				getgenv().AUTOFARM_UNLOAD = function()

					zo = false
					getgenv().AUTOFARM_ON = false
					Co = false
					Lo = false
					vo = false
					Do, To = false, nil
					getgenv().AUTOFARM_HOLD = false
					Xo = false
					yo = false
					Ko = "Basic"
					Eo.en = false
					Eo.stop()
					if V then
						pcall(function()
							V:Disconnect()
							end)
						V = nil
					end
					Zo()
				end
				getgenv().AUTOGRAB_UNLOAD = function()
					p = false
					R()
				end
				getgenv().__AUTOS_SEC = bo
			end
			local o = {}
			do local f = H:AddSection({ Name = "aura", Position = "left" })
				do
					local yo, mo = game:GetService("Players").LocalPlayer, {}
					mo.angel = "97658130917593"
					mo.starlight = "134645216613107"
					mo.heavenly = "139300897520961"
					mo.ribbon = "132069507632161"
					mo.sakura = "81755778619404"
					mo.wind = "80694081850877"
					mo.flow = "119913533725648"
					mo.star = "73754563740680"
					local bo, Uo, Wo = { "angel", "starlight", "heavenly", "ribbon", "sakura", "wind", "flow", "star" }, {}, {}
					local Bo = false
					local Jo = "angel"
					local fo = Color3.fromRGB(133, 220, 255)
					local Mo, Go
					local go = 0
					uo, b = setmetatable, { __mode = "k" }
					local ao = uo({}, b)
					local Ho
					local to = {}
					to.head = { "Head" }
					to.torso = { "Torso", "UpperTorso", "LowerTorso", "HumanoidRootPart", "Root" }
					to.larm = { "Left Arm", "LeftUpperArm", "LeftLowerArm", "LeftHand" }
					to.rarm = { "Right Arm", "RightUpperArm", "RightLowerArm", "RightHand" }
					to.lleg = { "Left Leg", "LeftUpperLeg", "LeftLowerLeg", "LeftFoot" }
					to.rleg = { "Right Leg", "RightUpperLeg", "RightLowerLeg", "RightFoot" }
					local Yo = {}
					for No, Oo in pairs(to) do
						for ho = 1, #Oo, 1 do
							Yo[Oo[ho]] = No
						end
					end
					local function No()
						local Oo = getfenv()
						local ho = _G.FAKE_MODEL_RIG
						if typeof(ho) ~= "Instance" then
							return nil
						end
						Oo = "Model"
						if ho:IsA(Oo) then
							if not (ho.Parent) then
								return nil
							end
						else
							return nil
						end
						return ho
					end
					local function Oo(ho)
						local Zo = ho.PrimaryPart
						if Zo then
							local qo = "BasePart"
							if Zo:IsA(qo) then
								return Zo
							end
						end
						local qo, oo = -1
						for Vo, po in ipairs(ho:GetDescendants()) do
							Vo = "BasePart"
							if po:IsA(Vo) then
								Zo = po.Size
								local ho = Zo.X * Zo.Y * Zo.Z
								if ho > qo then
									qo, oo = ho, po
								end
							end
						end
						return oo
					end
					local function ho(lo, Zo, qo)
						local oo = lo:FindFirstChild(Zo, true)
						if oo then
							local Vo = "BasePart"
							if oo:IsA(Vo) then
								return oo
							end
						end
						oo = Yo[Zo]
						if oo then
							Zo = to[oo]
							for to = 1, #Zo, 1 do
								local Yo = lo:FindFirstChild(Zo[to], true)
								if Yo then
									to = "BasePart"
									if Yo:IsA(to) then
										return Yo
									end
								end
							end
						end
						return qo
					end
					local function to()

						local lo = _G.BACKTRACK_CLONES
						if not (lo) then
							return
						end
						for Zo in pairs(lo) do
							if typeof(Zo) == "Instance" and Zo.Parent then
								local lo = Zo:GetDescendants()
								local qo = #lo
								if ao[Zo] ~= qo then
									for oo = 1, qo, 1 do
										local qo = lo[oo]
										if qo:IsA("ParticleEmitter") or qo:IsA("Beam") or qo:IsA("Trail") or qo:IsA("PointLight") or qo:IsA("SpotLight") or qo:IsA("SurfaceLight") then
											pcall(function()
												qo:Destroy()
												end)
										end
									end
									ao[Zo] = #Zo:GetDescendants()
								end
							end
						end
					end
					local function Yo(lo)

						if Uo[lo] then
							return Uo[lo]
						end
						local qo = mo[lo]
						if not (qo) then
							return nil
						end
						local oo, Vo = pcall(game.GetObjects, game, "rbxassetid://" .. qo)
						if oo then
							if Vo then
								if Vo[1] then
									Uo[lo] = Vo[1]
									return Vo[1]
								end
							end
						end
						return nil
					end
					local function lo(Zo, qo)

						local Vo = ColorSequence.new(qo)
						for po, io in ipairs(Zo:GetDescendants()) do
							po = "PointLight"
							if io:IsA(po) then
								io.Color = qo
							else
								local Zo = "ParticleEmitter"
								if io:IsA(Zo) then
									io.Color = Vo
								else
									local Zo = "Beam"
									if io:IsA(Zo) then
										io.Color = Vo
									else
										local Zo = "Trail"
										if io:IsA(Zo) then
											io.Color = Vo
										end
									end
								end
							end
						end
					end
					local function Zo()

						for oo = #Wo, 1, -1 do
							pcall(function()
								Wo[oo]:Destroy()
								end)
							Wo[oo] = nil
						end
						local function oo(Vo)

							if not (Vo) then
								return
							end
							if _G.BACKTRACK_CLONES then
								if _G.BACKTRACK_CLONES[Vo] then
									return
								end
							end
							if _G.VIEWPORT_CLONE then
								if Vo == _G.VIEWPORT_CLONE then
									return
								end
							end
							for io, ko in ipairs(Vo:GetChildren()) do
								io = "BasePart"
								if ko:IsA(io) then
									for Vo, io in ipairs(ko:GetChildren()) do
										if io:IsA("ParticleEmitter") or io:IsA("Beam") or io:IsA("Trail") or io:IsA("PointLight") then
											Vo = false
											for ko, So in pairs(mo) do
												if io.Name:lower():find(ko) or io.Name:find("Aura") or io.Name:find("Effect") then
													Vo = true
													break
												end
											end
											if Vo then
												pcall(function()
													io:Destroy()
													end)
											end
										end
									end
								end
							end
						end
						local mo = yo.Character
						if mo then
							oo(mo)
						end
						for Vo, Vo in ipairs(workspace:GetChildren()) do
							mo = "Model"
							if Vo:IsA(mo) then
								if Vo.Name == yo.Name then
									oo(Vo)
								end
							end
						end
						mo = workspace:FindFirstChild("Players")
						if mo then
							for Vo, po in ipairs(mo:GetChildren()) do
								Vo = "Model"
								if po:IsA(Vo) then
									if po.Name == yo.Name then
										oo(po)
									end
								end
							end
						end
					end
					local function mo()
						local oo = yo.Character
						if not (oo) then
							return nil
						end
						if _G.BACKTRACK_CLONES then
							if _G.BACKTRACK_CLONES[oo] then
								return nil
							end
						end
						if _G.VIEWPORT_CLONE then
							if oo == _G.VIEWPORT_CLONE then
								return nil
							end
						end
						local Vo = "1"
						if oo:GetAttribute(Vo) then
							return nil
						end
						if oo.Parent == workspace then
							return oo
						end
						for po, io in ipairs(workspace:GetChildren()) do
							oo = "Model"
							if io:IsA(oo) then
								if io.Name == yo.Name then
									if not (_G.BACKTRACK_CLONES and _G.BACKTRACK_CLONES[io]) then
										if io ~= _G.VIEWPORT_CLONE then
											po = "1"
											if not (io:GetAttribute(po)) then
												Vo = io:FindFirstChild("HumanoidRootPart")
												if Vo then
													local qo = "BasePart"
													if Vo:IsA(qo) then
														return io
													end
												end
											end
										end
									end
								end
							end
						end
						return nil
					end
					local function qo()
						local oo = No()
						if oo then
							return oo, true
						end
						return mo(), false
					end
					local function mo()

						Zo()
						Ho = nil
						local oo, Vo = qo()
						if not (oo) then
							return
						end
						local po = Yo(Jo)
						if not (po) then
							return
						end
						lo(po, fo)
						local Yo, io = Vo and Oo(oo) or nil, po:Clone()
						for Oo, Oo in ipairs(io:GetChildren()) do
							po = if Vo then ho(oo, Oo.Name, Yo) else oo:FindFirstChild(Oo.Name)
							if po and po:IsA("BasePart") then
								for Yo, Yo in ipairs(Oo:GetChildren()) do
									Yo.Parent = po
									Wo[#Wo + 1] = Yo
								end
							end
						end
						io:Destroy()
						Ho = oo
					end
					local function Yo()
						if not (Bo) then
							return
						end
						local No = qo()
						if No ~= Ho then
							mo()
							return
						end
						if not (No) then
							return
						end
						No = Wo[1]
						if No then
							if not (No.Parent) then
								mo()
							end
						end
					end
					_ = f:AddToggle({ Name = "aura", Icon = "circle-dot", Default = false, Flag = "world_aura", Option = true, Callback = function(Wo)

						Bo = Wo
						Zo()
						Ho = nil
						if Mo then
							pcall(function()
								Mo:Disconnect()
								end)
							Mo = nil
						end
						if Go then
							pcall(function()
								Go:Disconnect()
								end)
							Go = nil
						end
						if Wo then
							task.spawn(mo)
							Mo = yo.CharacterAdded:Connect(function()

								task.wait(0.5)
								if Bo then
									mo()
								end
								end)
							go = 0
							table.clear(ao)
							Go = game:GetService("RunService").Heartbeat:Connect(function(yo)
								go += yo
								yo = go
								if yo < 0.2 then
									return
								end
								go = 0
								to()
								Yo()
								end)
						end
						end })
					_.Option:AddDropdown({ Name = "type", Default = "angel", Values = bo, Flag = "world_aura_type", Callback = function(yo)

						Jo = type(yo) == "table" and yo[1] or yo
						if Bo then
							task.spawn(mo)
						end
						end })
					_.Option:AddColorPicker({ Name = "color", Default = fo, Flag = "world_aura_col", Callback = function(yo)

						fo = yo
						for Wo, Wo in pairs(Uo) do
							lo(Wo, yo)
						end
						if Bo then
							task.spawn(mo)
						end
						end })
					getgenv().AURA_UNLOAD = function()

						Bo = false
						if Mo then
							pcall(function()
								Mo:Disconnect()
								end)
							Mo = nil
						end
						if Go then
							pcall(function()
								Go:Disconnect()
								end)
							Go = nil
						end
						table.clear(ao)
						Zo()
						Ho = nil
					end
				end
			end
			do
				local r = game:GetService("Players")
				local o = game:GetService("CollectionService")
				local V = r.LocalPlayer
				local p, i = os.clock, {}
				i.hold = 0
				local k, S, I, R, Q, Fo, so, zo, Co = {}, {}, {}, {}, {}, {}, {}, {}, {}
				q.kills = i
				local function Lo(vo, Do, To, no)

					for jo = 1, #k, 1 do
						task.spawn(k[jo], vo, Do, To, no)
					end
				end
				local function vo(Do)
					if Do.sent then
						return
					end
					Do.sent = true
					Lo("death", Do.k, Do.p, Do.c)
				end
				local function Do(To, no)
					if no then
						To.done, To.p, no.k = true, no.p, To.k
					end
					if not (To.live) then
						To.live = true
						Lo("kill", To.k, To.p, no and no.c)
					end
					if no then
						vo(no)
					end
				end
				local function Lo(To)

					for xo = #Q, 1, -1 do
						if To - Q[xo].t > 1 then
							table.remove(Q, xo)
						end
					end
				end
				local function To(no)
					local xo = p()
					Lo(xo)
					for jo = #Q, 1, -1 do
						local Ao = Q[jo]
						if Ao.k == no then
							if Ao.ts then
								if xo - Ao.ts < 0.15 then
									return
								end
							elseif xo - Ao.t < 0.5 then
								Ao.ts = xo
								Do(Ao)
								return
							end
						end
					end
					local jo = { t = xo, ts = xo, k = no }
					Q[#Q + 1] = jo
					xo = nil
					for no, no in Fo, nil, nil do
						xo = if no.sent then xo else if xo then if no.t > xo.t then no else xo else no
					end
					Do(jo, xo)
				end
				local function no(xo)
					local jo = p()
					Lo(jo)
					local Ao
					for eo = #Q, 1, -1 do
						local co = Q[eo]
						if co.k == "sheriff" then
							if not (co.gun) then
								if jo - co.t < 0.5 then
									if co.p == nil then
										Ao = co
										break
									elseif co.p == xo then
										Ao = co
										break
									end
								end
							end
						end
					end
					if Ao then
						Ao.gun, Ao.p = true, Ao.p or xo
					else
						Ao = { t = jo, k = "sheriff", p = xo, gun = true }
						Q[#Q + 1] = Ao
					end
					local eo = Fo[xo]
					if Ao.done then
					elseif eo then
						if not (eo.k) then
							if jo - eo.t < 0.25 then
								Do(Ao, eo)
							end
						end
					end
				end
				local function xo(jo, Ao)
					local co = p()
					Lo(co)
					local Lo = { t = co, p = jo, c = Ao }
					Fo[jo] = Lo
					Ao = nil
					for ro = #Q, 1, -1 do
						co = Q[ro]
						if co.done then
						else
							if co.p == jo then
								Ao = co
								break
							end
							Ao = Ao or (if co.p == nil then if co.live then co else Ao else Ao)
						end
					end
					if Ao then
						Do(Ao, Lo)
					elseif i.hold > 0 then
						task.delay(i.hold, vo, Lo)
					else
						vo(Lo)
					end
				end
				local function Lo(vo)
					if vo.Name == "Gun" then
						return "sheriff"
					else
						local Do = "Weapon_Gun"
						if o:HasTag(vo, Do) then
							return "sheriff"
						end
						local Do = "GunClient"
						if vo:FindFirstChild(Do) then
							return "sheriff"
						end
						local Do = "Shoot"
						if vo:FindFirstChild(Do) then
							return "sheriff"
						end
					end
					if vo.Name == "Knife" then
						return "murder"
					else
						local Do = "Weapon_Knife"
						if o:HasTag(vo, Do) then
							return "murder"
						end
						local o = "KnifeClient"
						if vo:FindFirstChild(o) then
							return "murder"
						end
						local o = "Events"
						if vo:FindFirstChild(o) then
							return "murder"
						end
					end
					return nil
				end
				local function o(vo)
					local Do = R[vo]
					if not (Do) then
						return
					end
					R[vo] = nil
					for jo = 1, 3, 1 do
						Do[jo]:Disconnect()
					end
					if I[Do.k] then
						vo.Volume = Do.v
					end
				end
				local function vo(Do, jo)
					if R[Do] then
						return
					end
					local Ao = {}
					Ao.k = jo
					Ao.v = Do.Volume
					Ao.at = 0
					R[Do] = Ao
					local function eo()
						local co = p()
						if co - Ao.at < 0.1 then
							return
						end
						Ao.at = co
						if I[jo] then
							Do:Stop()
						end
						To(jo)
					end
					Ao[1] = Do.Played:Connect(eo)
					Ao[2] = Do:GetPropertyChangedSignal("Playing"):Connect(function()
						if Do.Playing then
							eo()
						end
						end)
					Ao[3] = Do.Destroying:Connect(function()
						o(Do)
						end)
					if I[jo] then
						Do.Volume = 0
					end
				end
				local function p(Do)
					local To = "Sound"
					if Do:IsA(To) then
						if Do.Name ~= "GunKill" then
							if Do.Name ~= "Kill" then
								return
							end
						end
					else
						return
					end
					To = Do.Parent
					local jo = To and To.Name == "Handle" and To.Parent
					To = jo and jo:IsA("Tool") and Lo(jo)
					if To then
						vo(Do, To)
					end
				end
				local function Lo(vo)
					if not (vo) then
						return
					end
					Co[#Co + 1] = vo.DescendantAdded:Connect(p)
					for Do, Do in vo:GetDescendants() do
						p(Do)
					end
				end
				local function p(vo, Do, To, jo)
					To, Do = getfenv(), V.Character
					if To.typeof(vo) ~= "Instance" then
						return
					elseif To.typeof(jo) ~= "Instance" then
						return
					elseif Do then
						if not (vo:IsDescendantOf(Do)) then
							return
						end
					else
						return
					end
					for vo in so, nil, nil do
						Do = vo.Character
						if Do then
							if jo:IsDescendantOf(Do) then
								no(vo)
								break
							end
						end
					end
				end
				local function vo()

					for To = #Co, 1, -1 do
						Co[To]:Disconnect()
						Co[To] = nil
					end
					Lo(V.Character)
					Lo(V:FindFirstChildOfClass("Backpack"))
					if zo[5] then
						return
					end
					local Lo, To = pcall(Z.service)
					local no = Lo and type(To) == "table" and To.GunFired
					if typeof(no) == "Instance" then
						Lo = "RemoteEvent"
						if no:IsA(Lo) then
							zo[5] = no.OnClientEvent:Connect(p)
						end
					end
				end
				local function p(Lo, Do, To)
					local no = To:WaitForChild("Humanoid", 5)
					if no then
						if so[Lo] ~= Do then
							return
						elseif Lo.Character ~= To then
							return
						end
					else
						return
					end
					if Do.d then
						Do.d:Disconnect()
					end
					Do.d = no.Died:Connect(function()
						xo(Lo, To)
						end)
				end
				local function Lo(Do)

					if Do == V then
						return
					elseif so[Do] then
						return
					end
					local no = {}
					so[Do] = no
					no.c = Do.CharacterAdded:Connect(function(xo)
						p(Do, no, xo)
						end)
					if Do.Character then
						task.spawn(p, Do, no, Do.Character)
					end
				end
				local function p(Do)
					local To = so[Do]
					if not (To) then
						return
					end
					so[Do] = nil
					Fo[Do] = nil
					To.c:Disconnect()
					if To.d then
						To.d:Disconnect()
					end
				end
				local function Do()
					if zo[1] then
						return
					end
					zo[1] = r.PlayerAdded:Connect(Lo)
					zo[2] = r.PlayerRemoving:Connect(p)
					zo[3] = V.CharacterAdded:Connect(vo)
					zo[4] = V.ChildAdded:Connect(function(V)
						local To = "Backpack"
						if V:IsA(To) then
							vo()
						end
						end)
					for V, V in r:GetPlayers() do
						Lo(V)
					end
					vo()
				end
				local function r()

					for Lo, vo in zo, nil, nil do
						vo:Disconnect()
						zo[Lo] = nil
					end
					for zo = #Co, 1, -1 do
						Co[zo]:Disconnect()
						Co[zo] = nil
					end
					for zo in so, nil, nil do
						p(zo)
					end
					for p in R, nil, nil do
						o(p)
					end
					table.clear(Q)
					table.clear(Fo)
				end
				i.sub = function(o)
					k[#k + 1] = o
				end
				i.need = function(o, V)

					S[o] = V or nil
					if next(S) then
						Do()
					else
						r()
					end
				end
				i.mute = function(o, V)
					V = V or nil
					if I[o] == V then
						return
					end
					I[o] = V
					for p, Q in R, nil, nil do
						if Q.k == o then
							p.Volume = V and 0 or Q.v
						end
					end
				end
				i.stop = function()

					table.clear(S)
					table.clear(k)
					r()
					table.clear(I)
				end
			end
			do
				local A = game:GetService("RunService")
				local r = game:GetService("Players").LocalPlayer
				local M = A.RenderStepped
				local o = M.Wait
				local V = Vector3.new
				local p = CFrame.new
				local i = Vector3.zero
				local k = CFrame.Angles
				local S = math.random
				local I = math.rad
				local R = os.clock
				local Q = math.floor
				local Fo = task.spawn
				local so, so = task.wait, pcall
				local zo = tostring
				local Co = getgenv()
				local Lo = setfflag
				local vo = sethiddenproperty
				local function Do(To, no)
					local xo = 10 ^ (no or 0)
					return Q(To * xo + 0.5 - (To < 0 and 1 or 0)) / xo
				end
				local Q = p()
				local To, no = p(), {}
				local xo, jo = 200, {}
				local Ao = false
				getgenv().FAKE_POS_ACTIVE = false
				getgenv().FAKE_POS_MULTI_AXIS = { X = true, Y = true, Z = true }
				getgenv().FAKE_POS_RANGE_X = 9000000000
				getgenv().FAKE_POS_RANGE_Y = 9000000000
				getgenv().FAKE_POS_RANGE_Z = 9000000000
				local function eo(co, ro)
					local Ko = #co
					for Xo = ro, Ko - 1, 1 do
						co[Xo] = co[Xo + 1]
					end
					co[Ko] = nil
				end
				local co, ro, Ko, Xo = {}, {}, {}, {}
				local function yo(Po)

					if co[Po] then
						return
					end
					local uo = co
					uo[Po] = true
					uo = getrawmetatable(Po)
					if not uo then
						return
					end
					local wo = uo.__index
					local mo, Eo = uo.__newindex, Xo
					Eo[Po] = { mt = uo, target = Po }
					Eo = { __index = newcclosure(function(bo, Uo)

						if checkcaller() then
						elseif bo then
							if Uo == "CFrame" then
								if #jo ~= 0 then
									local Wo = To
									return Wo
								end
							end
						end
						return wo(bo, Uo)
						end), __newindex = newcclosure(function(wo, bo, Uo)

							if checkcaller() then
							elseif wo then
								if bo == "Anchored" then
									return
								end
								if bo == "CFrame" then
									if #jo ~= 0 then
										return
									end
								elseif bo == "Position" then
									if #jo ~= 0 then
										return
									end
								end
							end
							return mo(wo, bo, Uo)
							end) }
					for wo, mo in uo, nil, nil do
						if not (Eo[wo]) then
							Eo[wo] = mo
						end
					end
					setrawmetatable(Po, Eo)
				end
				local function Po(_o)

					if ro[_o] then
						return
					end
					local wo = ro
					wo[_o] = true
					wo = getrawmetatable(_o)
					if not wo then
						return
					end
					local mo = wo.__newindex
					if not mo then
						return
					end
					local Eo = Xo
					Eo[_o] = { mt = wo, target = _o }
					Eo = {}
					for bo, Uo in wo, nil, nil do
						Eo[bo] = Uo
					end
					Eo.__newindex = newcclosure(function(wo, bo, Uo)

						if checkcaller() then
						elseif wo then
							if bo == "Anchored" then
								return
							elseif bo == "CanCollide" then
								return
							end
						end
						return mo(wo, bo, Uo)
						end)
					setrawmetatable(_o, Eo)
				end
				local function _o(uo)

					if Ko[uo] then
						return
					end
					local mo = Ko
					mo[uo] = true
					mo = getrawmetatable(uo)
					if not mo then
						return
					end
					local Eo = mo.__newindex
					if not Eo then
						return
					end
					local bo = Xo
					bo[uo] = { mt = mo, target = uo }
					bo = {}
					for Uo, Wo in mo, nil, nil do
						bo[Uo] = Wo
					end
					bo.__newindex = newcclosure(function(mo, Uo, Wo)

						if checkcaller() then
						elseif mo then
							if Ao then
								if Uo == "Health" then
									if type(Wo) == "number" then
										if Wo <= 0 then
											return
										end
									end
								end
							end
						end
						return Eo(mo, Uo, Wo)
						end)
					setrawmetatable(uo, bo)
				end
				local uo, wo, mo, Eo = false
				so(function()

					Eo = getfflag("S2PhysicsSenderRate")
					end)
				local bo, Uo, Wo, Bo
				local Jo = true
				local fo = Color3.fromRGB(193, 247, 255)
				local Mo = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
				local Go, go = (function(ao)
					local Ho, to = ao:gsub("[^ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/=]", ""):gsub(".", function(ao)
						if ao == "=" then
							return ""
						end
						local Yo, No = "", Mo:find(ao) - 1
						for Mo = 6, 1, -1 do
							Yo ..= No % 2 ^ Mo - No % 2 ^ (Mo - 1) > 0 and "1" or "0"
						end
						return Yo
						end), "%d%d%d?%d?%d?%d?%d?%d?"
					local function Mo(ao)

						if #ao ~= 8 then
							return ""
						end
						local No = 0
						for Oo = 1, 8, 1 do
							No += ao:sub(Oo, Oo) == "1" and 2 ^ (8 - Oo) or 0
						end
						return string.char(No)
					end
					return (Ho:gsub(to, Mo))
					end)("iVBORw0KGgoAAAANSUhEUgAAAB0AAAAdCAMAAABhTZc9AAAAAXNSR0IArs4c6QAAAARnQU1BAACxjwv8YQUAAAAPUExURQAAAP///wwMDP39/QAAAJn0DigAAAAFdFJOU/////8A+7YOUwAAAAlwSFlzAABLlgAAS5YBPIKNxAAAABh0RVh0U29mdHdhcmUAUGFpbnQuTkVUIDUuMS4y+7wDtgAAALZlWElmSUkqAAgAAAAFABoBBQABAAAASgAAABsBBQABAAAAUgAAACgBAwABAAAAAgAAADEBAgAQAAAAWgAAAGmHBAABAAAAagAAAAAAAAD7fwcA6AMAAPt/BwDoAwAAUGFpbnQuTkVUIDUuMS4yAAMAAJAHAAQAAAAwMjMwAaADAAEAAAABAAAABaAEAAEAAACUAAAAAAAAAAIAAQACAAQAAABSOTgAAgAHAAQAAAAwMTAwAAAAAFgdiCkiK10LAAAAZ0lEQVQ4T+XT0QqAMAgF0Gv5/9/cdJrXPYweopeEoe5MGKOgHMDSR/aAiPSNyBaGnT9S4Oi3pnqOtuEqE5kfaiHxG8pYTJoHrMzdzFu1h0qt57oLH58a/YhFfUU/4s967tT/Iv4mVS+LEAmXjonxPAAAAABJRU5ErkJggg=="), {}
				local function Mo(ao, Ho, to)
					if go[Ho] then
						return
					end
					if not (so(function()
						ao[Ho] = to
						end)) then
						go[Ho] = true
					end
				end
				local go = Drawing.new("Image")
				Mo(go, "Data", Go)
				Mo(go, "Color", fo)
				Mo(go, "Transparency", 0.35)
				Mo(go, "ZIndex", 1)
				Mo(go, "Visible", false)
				local ao = Drawing.new("Image")
				Mo(ao, "Data", Go)
				Mo(ao, "Color", fo)
				Mo(ao, "Transparency", 1)
				Mo(ao, "ZIndex", 2)
				Mo(ao, "Visible", false)
				local function Go()
					Mo(go, "Visible", false)
					Mo(ao, "Visible", false)
				end
				local function Ho(to, Yo)

					Mo(go, "Size", Vector2.new(46, 46))
					Mo(go, "Position", Vector2.new(to - 23, Yo - 23))
					Mo(go, "Color", fo)
					Mo(go, "Visible", true)
					Mo(ao, "Size", Vector2.new(30, 30))
					Mo(ao, "Position", Vector2.new(to - 15, Yo - 15))
					Mo(ao, "Color", fo)
					Mo(ao, "Visible", true)
				end
				local function Mo(to)
					if to then
						so(function()

							Bo = gethiddenproperty(workspace, "FallenPartsDestroyHeight")
							end)
						so(function()

							sethiddenproperty(workspace, "FallenPartsDestroyHeight", -9000000000)
							end)
					else
						so(function()

							sethiddenproperty(workspace, "FallenPartsDestroyHeight", Bo or -500)
							end)
					end
				end
				local Bo, to = {}
				local Yo, No = false, {}
				local function Oo(ho)

					if to ~= ho then
						to = ho
						Yo = false
						for Zo = 1, #No, 1 do
							so(function()
								No[Zo]:Disconnect()
								end)
						end
						table.clear(No)
						if ho then
							local function Zo(qo)
								local oo = "BasePart"
								if qo:IsA(oo) then
									Yo = false
								end
							end
							No[1] = ho.DescendantAdded:Connect(Zo)
							No[2] = ho.DescendantRemoving:Connect(Zo)
						end
					end
					if not (Yo) then
						table.clear(Bo)
						local lo = 0
						for Zo, qo in ho:GetDescendants() do
							Zo = "BasePart"
							if qo:IsA(Zo) then
								if qo.Name ~= "HumanoidRootPart" then
									local ho = lo + 1
									Bo[ho] = qo
									lo = ho
								end
							end
						end
						Yo = true
					end
					return Bo
				end
				local function Bo(ho)
					local lo = r.Character
					if not (lo) then
						return
					end
					local Zo, qo = Oo(lo), ho and 0.6 or 0
					for Oo = 1, #Zo, 1 do
						lo = Zo[Oo]
						if lo.Parent then
							lo.LocalTransparencyModifier = qo
						end
					end
				end
				local function Oo()
					if Q then
						local ho = Q
						wo = ho.p
					end
				end
				local ho
				local lo = 0
				local function Zo(qo, oo)
					if Lo then
						so(Lo, "S2PhysicsSenderRate", zo(Do(xo, 1)))
					end
					if uo then
						wo = nil
						return
					end
					if qo > 0.45 then
						return
					end
					if oo then
						if vo then
							so(vo, oo, "NetworkIsSleeping", false)
						end
						so(function()
							if oo.AssemblyLinearVelocity.Magnitude < 1 then
								oo.AssemblyLinearVelocity = V(0, 0.1, 0)
							end
							end)
					end
					local Vo, po, io, ko, So, Io = Co.FAKE_POS_MULTI_AXIS, Co.FAKE_POS_RANGE_X, Co.FAKE_POS_RANGE_Y, Co.FAKE_POS_RANGE_Z, To
					if So then
						qo = To
						Io = qo.p
					else
						Io = So
					end
					So = Io or i
					local qo, Io, Ro = Vo.X and (S() * 2 - 1) * po or So.X, Vo.Y and -S() * io or So.Y, Vo.Z and (S() * 2 - 1) * ko or So.Z
					if ho then
						so(function()
							oo.CFrame = ho
							oo.AssemblyLinearVelocity = i
							oo.AssemblyAngularVelocity = i
							end)
						To, ho = ho, nil
					end
					po, io = oo.CFrame, p(V(qo, Io, Ro)) * k(I(S(1, 359)), I(S(1, 359)), I(S(1, 359)))
					mo = io.Position
					oo.CFrame = io
					o(M)
					oo.CFrame = po
				end
				getgenv().SHITARO_TELEPORT = function(k)

					local qo
					if typeof(k) == "Vector3" then
						k = p(k)
						qo = k
					else
						qo = k
					end
					if typeof(qo) ~= "CFrame" then
						return false
					end
					local I = no.HumanoidRootPart
					if not I then
						return false
					end
					if Ao then
						k = p(qo.Position)
						lo, ho, qo = R() + 0.35, k, k
					else
						so(function()
							I.CFrame = qo
							end)
						To, qo = qo, qo
					end
					return true
				end
				local function p(k)
					local k = no.Humanoid
					if not k then
						return
					end
					uo = k.Sit
					if Wo then
						so(function()
							Wo:Disconnect()
							end)
						Wo = nil
					end
					Wo = k:GetPropertyChangedSignal("Sit"):Connect(function()
						uo = k.Sit
						if uo then
							local k, I = To
							if k then
								local uo = To
								I = uo.p
							else
								I = k
							end
							wo = I
						else
							Fo(Oo)
						end
						end)
				end
				local function k(I)
					local uo = getfenv()
					wo, ho, Ao = nil, nil, I
					getgenv().FAKE_POS_ACTIVE = I
					local wo, ho, qo = 1, #jo, 1
					for oo = wo, ho, qo do
						if jo[oo] == Zo then
							eo(jo, oo)
							break
						end
					end
					if bo then
						so(function()
							bo:Disconnect()
							end)
						bo = nil
					end
					if Uo then
						so(function()
							Uo:Disconnect()
							end)
						Uo = nil
					end
					if Wo then
						so(function()
							Wo:Disconnect()
							end)
						Wo = nil
					end
					Bo(I)
					if I then
						Mo(true)
						uo = jo
						uo[#uo + 1] = Zo
						local I = no.HumanoidRootPart
						if I then
							so(function()

								sethiddenproperty(I, "NetworkIsSleeping", false)
								I.AssemblyLinearVelocity = V(0, 0.1, 0)
								end)
						end
						bo = r.CharacterAdded:Connect(function()

							task.wait(0.5)
							Fo(Oo)
							if no.Humanoid then
								p(r.Character)
							end
							if Ao then
								Bo(true)
							end
							end)
						if r.Character then
							p(r.Character)
						end
						Fo(Oo)
					else
						Mo(false)
						so(function()

							setfflag("S2PhysicsSenderRate", Eo or "15")
							end)
						so(function()

							setfpscap(0)
							end)
						local p = no.HumanoidRootPart
						if p and To then
							so(function()

								sethiddenproperty(p, "NetworkIsSleeping", false)
								p.CFrame = To
								p.AssemblyLinearVelocity = V(0, 0.1, 0)
								end)
						end
						mo = nil
						Go()
					end
				end
				local function p(I)
					if not (I) then
						return
					end
					local uo = I:WaitForChild("HumanoidRootPart", 5)
					if uo then
						no.HumanoidRootPart = uo
						local wo = I:WaitForChild("Humanoid", 5)
						no.Humanoid = wo
						yo(uo)
						if wo then
							_o(wo)
						end
						for yo, uo in I:GetDescendants() do
							yo = "BasePart"
							if uo:IsA(yo) then
								Po(uo)
							end
						end
						local yo, uo = "DescendantAdded", function(wo)
							local bo = "BasePart"
							if wo:IsA(bo) then
								Po(wo)
							else
								local Po = "Humanoid"
								if wo:IsA(Po) then
									_o(wo)
								end
							end
						end
						I[yo]:Connect(uo)
						if Ao then
							Bo(true)
						end
					end
				end
				p(r.Character)
				local I = r.CharacterAdded:Connect(p)
				local r = R()
				local p = A.Heartbeat:Connect(function(yo)
					xo = 1 / (R() - r)
					r = R()
					local r = no.HumanoidRootPart
					if r then
						To = r.CFrame
					end
					if r and R() < lo then
						so(function()
							r.AssemblyLinearVelocity = i
							r.AssemblyAngularVelocity = i
							end)
					end
					local Po, _o, uo = 1, #jo, 1
					for wo = Po, _o, uo do
						local Po = jo[wo]
						if Po then
							Fo(Po, yo, r)
						end
					end
					if r then
						Q = r.CFrame
					end
					end)
				local r = A.RenderStepped:Connect(function()
					local Q = getfenv()
					if Ao then
						Bo(true)
						if Jo then
							if mo then
								local Fo = workspace.CurrentCamera
								Q = Fo:WorldToViewportPoint(mo)
								if Q.Z > 0 then
									Ho(Q.X, Q.Y)
								else
									Go()
								end
							else
								Go()
							end
						else
							Go()
						end
					else
						Go()
					end
					end)
				local function Q(Fo)
					return Fo.Position
				end
				A:BindToRenderStep("shitaro_fakepos_cam", Enum.RenderPriority.Camera.Value - 1, function()
					if not (Ao) then
						return
					end
					local Fo = no.HumanoidRootPart
					if not Fo or not To then
						return
					end
					local no, yo = so(Q, Fo)
					if no then
						local Q = To
						if (yo - Q.p).Magnitude > 500 then
							so(function()
								Fo.CFrame = To
								end)
						end
					end
					end)
				getgenv().FAKE_POS_UNLOAD = function()

					if Ao then
						k(false)
					end
					if p then
						so(function()
							p:Disconnect()
							end)
						p = nil
					end
					if r then
						so(function()
							r:Disconnect()
							end)
						r = nil
					end
					so(function()
						A:UnbindFromRenderStep("shitaro_fakepos_cam")
						end)
					if I then
						so(function()
							I:Disconnect()
							end)
						I = nil
					end
					Mo(false)
					Bo(false)
					for A = 1, #No, 1 do
						so(function()
							No[A]:Disconnect()
							end)
					end
					table.clear(No)
					to = nil
					Yo, mo = false, nil
					so(function()
						go:Remove()
						end)
					so(function()
						ao:Remove()
						end)
					local A, r = pairs, Xo
					for p, I in A(r) do
						so(function()

							setrawmetatable(p, I.mt)
							end)
					end
					Xo, co, ro, Ko, jo = {}, {}, {}, {}, {}
					so(function()

						setfflag("S2PhysicsSenderRate", Eo or "15")
						end)
					so(function()

						setfpscap(0)
						end)
				end
				local A, A = { Name = "FAKE", Icon = "heart", Color = "Green" }, j()
				local r = "low"
				local function p(I, Q)
					if Q then
						if (Co.FLING_ACTIVE or 0) == 0 then
							if Lo then
								so(Lo, "S2PhysicsSenderRate", zo(Do(xo, 1)))
							end
							if vo then
								so(vo, Q, "NetworkIsSleeping", false)
							end
							local Fo, zo, vo = Q.AssemblyLinearVelocity, Q.AssemblyAngularVelocity, r
							local Do, To = vo == "y high" and V(0, 16384, 0)
							if Do then
								To = Do
							else
								vo = r
								To = vo == "limit" and V(S(-9.2233720368547758e+18, 9.2233720368547758e+18), S(-9.2233720368547758e+18, 9.2233720368547758e+18), S(-9.2233720368547758e+18, 9.2233720368547758e+18))
							end
							I = nil
							if To then
								I = To
							else
								Do = r
								I = Do == "low" and V(S(1, 2) == 1 and -300 or 300, S(1, 2) == 1 and -300 or 300, S(1, 2) == 1 and -300 or 300)
							end
							Do = nil
							if I then
								Do = I
							else
								vo = r
								Do = vo == "high" and V(S(1, 2) == 1 and -16384 or 16384, S(1, 2) == 1 and -14384 or 16384, S(1, 2) == 1 and -16384 or 16384)
							end
							vo = nil
							if Do then
								vo = Do
							else
								To = r
								vo = To == "zero" and i
							end
							Do = vo or i
							Co.VELOCITY_DESYNC_UNTIL = R() + 0.35
							Q.AssemblyLinearVelocity = Do
							o(M)
							Q.AssemblyLinearVelocity = Fo
							Q.AssemblyAngularVelocity = zo
							Co.VELOCITY_DESYNC_UNTIL = R() + 0.05
						end
					end
				end
				local function M(o)
					local V, i, S = 1, #jo, 1
					for I = V, i, S do
						if jo[I] == p then
							eo(jo, I)
							break
						end
					end
					if o then
						V = jo
						V[#V + 1] = p
					elseif Lo then
						so(Lo, "S2PhysicsSenderRate", Eo or "15")
					end
				end
				getgenv().__PLR_QUEUE("misc", "fake", function(o)
					local p = o:AddToggle({ Name = "fake", Icon = "ghost", Default = false, Flag = "Fake Position", Option = true, Premium = true, Callback = function(o)
						A:Set(o)
						k(o)
						end })
					p.Option:AddSlider({ Name = "x", Default = 9, Min = 1, Max = 9, Round = 0, Flag = "player_fake_pos_range_x", Callback = function(A)

						getgenv().FAKE_POS_RANGE_X = A * 1000000000
						end })
					p.Option:AddSlider({ Name = "y", Default = 9, Min = 1, Max = 9, Round = 0, Flag = "player_fake_pos_range_y", Callback = function(A)

						getgenv().FAKE_POS_RANGE_Y = A * 1000000000
						end })
					p.Option:AddSlider({ Name = "z", Default = 9, Min = 1, Max = 9, Round = 0, Flag = "player_fake_pos_range_z", Callback = function(A)

						getgenv().FAKE_POS_RANGE_Z = A * 1000000000
						end })
					p.Option:AddToggle({ Name = "marker", Icon = "map-pin", Default = true, Flag = "Marker", Callback = function(A)
						Jo = A
						if not (A) then
							Go()
						end
						end })
					p.Option:AddColorPicker({ Name = "color", Default = Color3.fromRGB(193, 247, 255), Flag = "player_fake_pos_marker_col", Callback = function(A)
						fo = A
						end })
					end)
				getgenv().__PLR_QUEUE("misc", "velocity spoof", function(A)
					A:AddToggle({ Name = "Anti Aim", Icon = "gauge", Default = false, Flag = "player_vel_desync", Option = true, Premium = true, Callback = function(A)
						M(A)
						end }).Option:AddDropdown({ Name = "preset", Default = "low", Values = { "low", "high", "y high", "limit", "zero" }, Flag = "player_vel_desync_type", Callback = function(A)
						r = A
						end })
					end)
			end;
			(function()
				local r, M = t:AddSection({ Name = "misc", Position = "left" }), t:AddSection({ Name = "character", Position = "right" })
				getgenv().__PLAYER_CHAR_SEC = M
				local o = game:GetService("Players")
				local V = game:GetService("RunService")
				local p = game:GetService("UserInputService")
				local i = game:GetService("VirtualUser")
				local k = game:GetService("CollectionService")
				local S = game:GetService("ReplicatedStorage")
				local I = workspace
				local R = o.LocalPlayer
				local function Q()
					local Fo = R.Character
					return Fo and Fo:FindFirstChild("HumanoidRootPart")
				end
				local Fo = false
				local so = false
				local zo = false
				local Co = false
				local Lo = false
				local vo = false
				local Do = false
				local To = false
				local no = false
				local xo = false
				local jo = false
				local Ao = false
				local eo = false
				local co = I.FallenPartsDestroyHeight
				local ro = false
				local Ko = false
				local Xo = false
				local yo = false
				local Po = 60
				local _o = I.Gravity
				local uo = true
				local wo = true
				local mo = Enum.KeyCode.Space
				local Eo, bo, Uo, Wo = Enum.KeyCode.LeftControl, {}, {}
				local function Bo(Jo)

					pcall(function()
						Jo.Archivable = true
						Wo = { clone = Jo:Clone(), parent = Jo.Parent }
						Jo:Destroy()
						end)
				end
				local function Jo()

					local Mo, Go = ipairs, "CoinVisual"
					for go, go in Mo(k:GetTagged(Go)) do
						pcall(function()
							go:Destroy()
							end)
					end
					for Mo, Mo in ipairs(I:GetDescendants()) do
						if Mo.Name == "CoinContainer" then
							Bo(Mo)
						end
					end
				end
				local function fo()

					if Wo then
						local Go = Wo
						if Go.clone then
							pcall(function()
								local Mo = Wo
								local Go, go, ao = Mo.clone, "Parent", Wo
								Go[go] = ao.parent or I
								end)
							Wo = nil
						end
					end
				end
				local Wo, Mo, Go, go = R:FindFirstChildOfClass("PlayerGui"), {}, {}, {}
				go.CameraFade = true
				go.SpawnFade = true
				go.Fade = true
				go.DeathFade = true
				local ao
				local function Ho()
					if Wo then
						local to = Wo
						if to.Parent then
							local to = Wo
							return to
						end
					end
					Wo = R:FindFirstChildOfClass("PlayerGui")
					local to = Wo
					return to
				end
				local function Wo(to)

					if not to or not to.Parent then
						return
					else
						local No = "GuiObject"
						if not (to:IsA(No)) then
							return
						end
					end
					if Mo[to] == nil then
						local No = Mo
						No[to] = to.Visible
					end
					if to.Visible then
						pcall(function()
							to.Visible = false
							end)
					end
					if not (Go[to]) then
						local Yo = Go
						Yo[to] = to:GetPropertyChangedSignal("Visible"):Connect(function()

							if eo then
								if to.Visible then
									pcall(function()
										to.Visible = false
										end)
								end
							end
							end)
					end
				end
				local function to(Yo)
					local No = "GuiObject"
					if not (Yo:IsA(No)) then
						return false
					end
					No = Yo.Parent
					if not No then
						return false
					end
					if Yo.Name == "Fade" or Yo.Name == "Frame" then
						local Oo = "ScreenGui"
						if No:IsA(Oo) then
							if go[No.Name] then
								return true
							end
						end
					end
					if Yo.Name == "Fade" then
						if No.Name == "Game" then
							return true
						end
					end
					return false
				end
				local function Yo()
					local No, Oo, ho = getfenv(), {}, Ho()
					if not (ho) then
						return Oo
					end
					for lo, Zo in ipairs(ho:GetChildren()) do
						if Zo:IsA("ScreenGui") and go[Zo.Name] then
							for go, go in ipairs(Zo:GetChildren()) do
								lo = "GuiObject"
								if go:IsA(lo) then
									if go.Name == "Fade" then
										Oo[#Oo + 1] = go
									elseif go.Name == "Frame" then
										Oo[#Oo + 1] = go
									end
								end
							end
						end
					end
					No = ho:FindFirstChild("MainGUI")
					ho = No and No:FindFirstChild("Game")
					No = ho and ho:FindFirstChild("Fade")
					if No then
						ho = "GuiObject"
						if No:IsA(ho) then
							Oo[#Oo + 1] = No
						end
					end
					return Oo
				end
				local function go()
					if ao then
						return
					end
					local No = Ho()
					if not (No) then
						return
					end
					ao = No.DescendantAdded:Connect(function(No)

						if not (eo) then
							return
						end
						if not (to(No)) then
							return
						end
						task.defer(function()

							if eo then
								if No.Parent then
									pcall(Wo, No)
								end
							end
							end)
						end)
				end
				local function to()

					go()
					for go, go in ipairs(Yo()) do
						pcall(Wo, go)
					end
				end
				local function Wo()

					local Yo, No = pairs, Go
					for Oo, Oo in Yo(No) do
						pcall(function()
							Oo:Disconnect()
							end)
					end
					Go = {}
					No, Yo = pairs, Mo
					for Go, Oo in No(Yo) do
						if Go and Go.Parent then
							pcall(function()
								Go.BackgroundTransparency = 1
								Go.Visible = Oo
								end)
						end
					end
					Mo = {}
				end
				local Mo, Go = {}, {}
				local go, Yo = false
				local No = 0
				local Oo = 0
				local function ho()

					if Ko then
						return true
					end
					if os.clock() < (getgenv().VELOCITY_DESYNC_UNTIL or 0) then
						return true
					end
					local Zo = getgenv().FLING_ACTIVE
					if Zo then
						if Zo > 0 then
							local Zo, qo = os.clock(), Oo
							if qo == 0 then
								Oo = Zo
							elseif Zo - (getgenv().fling_pulse or 0) < 1 then
								Oo = Zo
							end
							if Zo - Oo < 20 then
								return true
							end
							getgenv().FLING_ACTIVE = 0
							Oo = 0
							return false
						end
					end
					Oo = 0
					return false
				end
				local function Oo(lo)
					if Uo[lo] == nil then
						Uo[lo] = lo.CanCollide
					end
					if lo.CanCollide then
						lo.CanCollide = false
					end
				end
				local function lo(Zo)
					local oo = Mo[Zo]
					if not oo then
						return
					end
					Mo[Zo] = nil
					for Zo = 1, #oo.conns, 1 do
						pcall(function()
							oo.conns[Zo]:Disconnect()
							end)
					end
					for Zo in pairs(oo.parts) do
						local Vo = Uo[Zo]
						Uo[Zo] = nil
						if Vo ~= nil then
							if Zo.Parent then
								pcall(function()
									Zo.CanCollide = Vo
									end)
							end
						end
					end
					table.clear(oo.parts)
				end
				local function Zo(qo)

					if no then
						if not qo then
							return
						end
					else
						return
					end
					if Mo[qo] then
						return
					elseif qo == R.Character then
						return
					end
					local Vo = {}
					Vo.parts = {}
					Vo.conns = {}
					Mo[qo] = Vo
					local function po(io)
						local So = "BasePart"
						if io:IsA(So) then
							if not (Vo.parts[io]) then
								Vo.parts[io] = true
								if no then
									pcall(Oo, io)
								end
							end
						end
					end
					for Oo, Oo in qo:GetDescendants() do
						pcall(po, Oo)
					end
					local function Oo(oo)
						Vo.conns[#Vo.conns + 1] = oo
					end
					Oo(qo.DescendantAdded:Connect(function(oo)

						if no then
							pcall(po, oo)
						end
						end))
					Oo(qo.DescendantRemoving:Connect(function(oo)
						if Vo.parts[oo] then
							Vo.parts[oo] = nil
							Uo[oo] = nil
						end
						end))
					Oo(qo.AncestryChanged:Connect(function(Oo, Oo)
						if not (Oo) then
							lo(qo)
						end
						end))
				end
				local function Oo(qo)
					return qo ~= R.Character and qo:IsA("Model") and qo:FindFirstChildOfClass("Humanoid") ~= nil
				end
				local function qo()
					for oo, oo in o:GetPlayers() do
						if oo ~= R then
							if oo.Character then
								Zo(oo.Character)
							end
						end
					end
					for oo, oo in I:GetChildren() do
						if Oo(oo) then
							Zo(oo)
						end
					end
				end
				local function oo()

					for po, io in pairs(Mo) do
						local ko = po.Parent
						if if ko then po == R.Character else not ko then
							lo(po)
						else
							for po in pairs(io.parts) do
								if po.Parent then
									if po.CanCollide then
										if Uo[po] == nil then
											Uo[po] = true
										end
										po.CanCollide = false
									end
								else
									io.parts[po] = nil
									Uo[po] = nil
								end
							end
						end
					end
				end
				local function Vo(po)
					local ko = Q()
					if ko then
						if not (ko.Parent) then
							Yo = nil
							return
						end
					else
						Yo = nil
						return
					end
					if ho() then
						Yo = nil
						return
					end
					local ho, So = ko.AssemblyLinearVelocity, ko.AssemblyAngularVelocity
					local Io, Ro = ho.Magnitude > 700 or So.Magnitude > 90, os.clock()
					if Io then
						No = Ro + 0.25
					end
					if Io or Ro < No then
						ko.AssemblyLinearVelocity = Vector3.zero
						ko.AssemblyAngularVelocity = Vector3.zero
						if po then
							if Yo then
								local io, So = ko.Position, Yo
								if (io - So.Position).Magnitude > 60 then
									ko.CFrame = Yo
								end
							end
						end
					elseif po then
						if ho.Magnitude < 250 then
							Yo = ko.CFrame
						end
					end
				end
				local function ho()

					go = false
					for io = 1, #Go, 1 do
						pcall(function()
							Go[io]:Disconnect()
							end)
					end
					table.clear(Go)
				end
				local function po()
					if go then
						return
					end
					go = true
					local function io(ko)
						Go[#Go + 1] = ko
					end
					local function Go(ko)
						if ko == R then
							return
						end
						io(ko.CharacterAdded:Connect(function(So)
							if no then
								Zo(So)
							end
							end))
						io(ko.CharacterRemoving:Connect(function(ko)
							lo(ko)
							end))
					end
					for ko, ko in o:GetPlayers() do
						Go(ko)
					end
					io(o.PlayerAdded:Connect(function(ko)
						Go(ko)
						if no then
							if ko.Character then
								Zo(ko.Character)
							end
						end
						end))
					io(o.PlayerRemoving:Connect(function(o)
						if o.Character then
							lo(o.Character)
						end
						end))
					io(I.ChildAdded:Connect(function(o)

						if not (no) then
							return
						end
						task.defer(function()
							if no then
								if o.Parent == I then
									if Oo(o) then
										Zo(o)
									end
								end
							end
							end)
						end))
					io(R.CharacterAdded:Connect(function(o)

						lo(o)
						Yo = nil
						No = 0
						if no then
							task.defer(qo)
						end
						end))
					qo()
				end
				local function o()

					ho()
					for Oo in pairs(Mo) do
						lo(Oo)
					end
					table.clear(Mo)
					for Mo, Oo in pairs(Uo) do
						if Mo and Mo.Parent then
							pcall(function()
								Mo.CanCollide = Oo
								end)
						end
					end
					table.clear(Uo)
					Yo = nil
					No = 0
				end
				local Uo = 0
				local Mo = false
				local Go = 16
				local Yo, No = 50
				local function Oo()
					local ho = R.Character
					return ho and ho:FindFirstChildOfClass("Humanoid")
				end
				local function ho()
					local Zo = Ho()
					if not (Zo) then
						return
					end
					for Ho, Ho in ipairs(Zo:GetChildren()) do
						if Ho.Name == "TrapGUI" then
							pcall(function()
								Ho:Destroy()
								end)
						end
					end
				end
				local function Ho(lo)

					if not lo or not lo.Parent then
						return
					end
					pcall(function()
						if lo.WalkSpeed <= 1 then
							lo.WalkSpeed = Go
						end
						if lo.JumpPower <= 1 then
							lo.JumpPower = Yo
						end
						end)
				end
				local function lo()

					if not (jo) then
						return
					end
					Uo = os.clock() + 5
					local qo = Oo()
					if qo then
						if qo.WalkSpeed > 1 then
							Go = qo.WalkSpeed
						end
						if qo.JumpPower > 1 then
							Yo = qo.JumpPower
						end
					end
					ho()
					if Mo then
						return
					end
					Mo = true
					task.spawn(function()

						while true do
							local Yo = jo and os.clock() < Uo
							if not Yo then
								break
							end
							Ho(Oo())
							ho()
							V.Heartbeat:Wait()
						end
						Mo = false
						end)
				end
				local function Mo()

					if No then
						return
					end
					local Yo, ho = pcall(function()
						local Go = S:FindFirstChild("TrapSystem")
						return Go and Go:FindFirstChild("TrapHitLocal")
						end)
					if Yo then
						if not (ho) then
							return
						end
					else
						return
					end
					No = ho.OnClientEvent:Connect(function()

						task.spawn(lo)
						end)
				end
				local function S()

					if No then
						pcall(function()
							No:Disconnect()
							end)
						No = nil
					end
					Uo = 0
					Ho(Oo())
				end
				local Uo = false
				local Go = false
				local Ho = false
				local Yo = 0
				local No = game:GetService("ReplicatedStorage")
				local Oo, ho = R:WaitForChild("PlayerGui"), {}
				ho.SendRequest = true
				ho.AcceptRequest = true
				ho.OfferItem = true
				ho.AcceptTrade = true
				local lo = {}
				lo.TradeGUI = true
				lo.TradeGUI_Phone = true
				local Zo = {}
				Zo.Enabled = true
				Zo.Parent = true
				Zo.Visible = true
				Zo.Position = true
				Zo.Size = true
				Zo.DisplayOrder = true
				Zo.GroupTransparency = true
				local qo = {}
				qo.Destroy = true
				qo.destroy = true
				qo.Remove = true
				qo.remove = true
				qo.ClearAllChildren = true
				local io, ko = getgenv().__STL_OWN
				if io then
					ko = io
				else
					local So, Io = setmetatable, { __mode = "k" }
					ko = So({}, Io)
				end
				getgenv().__STL_OWN = ko
				local So = No:FindFirstChild("Trade")
				local function Io(Ro)

					if So then
						if typeof(Ro) ~= "Instance" then
							return false
						end
					else
						return false
					end
					local Qo = Ro.Parent == So and ho[Ro.Name] == true
					return Qo
				end
				local function ho(Ro)
					local Qo = getfenv()
					if typeof(Ro) ~= "Instance" then
						return false
					elseif ko[Ro] then
						return false
					end
					Qo = Ro
					while Qo do
						Ro = Qo.Parent
						if Ro == Oo then
							return lo[Qo.Name] == true
						end
						Qo = Ro
					end
					return false
				end
				local function Oo(lo)

					if os.clock() - Yo < 2 then
						return
					end
					Yo = os.clock()
					task.spawn(function()

						pcall(function()

							u:Notify({ Title = "SHITARO", Content = "stealer blocked: " .. tostring(lo), Duration = 5, Icon = "shield" })
							end)
						end)
				end
				local function Yo()

					if Ho then
						return
					end
					if type(hookmetamethod) ~= "function" then
						return
					elseif type(checkcaller) ~= "function" then
						return
					elseif type(getnamecallmethod) ~= "function" then
						return
					end
					Ho = true
					So = So or No:FindFirstChild("Trade")
					if not (So) then
						No.ChildAdded:Connect(function(Ho)
							if Ho.Name == "Trade" then
								So = Ho
							end
							end)
					end
					local Ho
					Ho = hookmetamethod(game, "__namecall", newcclosure(function(No, ...)

						if Go then
							if checkcaller() then
								local So = getnamecallmethod()
								if So == "FireServer" or So == "InvokeServer" then
									if Io(No) then
										Oo(No.Name)
										return nil
									end
								end
								if qo[So] then
									if ho(No) then
										Oo("hide gui")
										return nil
									end
								end
							end
						end
						return Ho(No, ...)
						end))
					local Ho
					Ho = hookmetamethod(game, "__newindex", newcclosure(function(No, qo, ko)

						if Go then
							if checkcaller() then
								if Zo[qo] then
									if ho(No) then
										Oo("hide gui")
										return
									end
								end
								if qo == "OnClientInvoke" then
									if Io(No) then
										Oo("request hook")
										return
									end
								end
							end
						end
						return Ho(No, qo, ko)
						end))
					if type(hookfunction) == "function" then
						pcall(function()

							local No, ho = Instance.new("RemoteEvent"), Instance.new("RemoteFunction")
							local lo, Zo
							lo = hookfunction(No.FireServer, newcclosure(function(qo, ...)

								if Go then
									if checkcaller() then
										if Io(qo) then
											Oo(qo.Name)
											return nil
										end
									end
								end
								return lo(qo, ...)
								end))
							Zo = hookfunction(ho.InvokeServer, newcclosure(function(Ho, ...)

								if Go then
									if checkcaller() then
										if Io(Ho) then
											Oo(Ho.Name)
											return nil
										end
									end
								end
								return Zo(Ho, ...)
								end))
							No:Destroy()
							ho:Destroy()
							end)
					end
				end
				local function Ho()
					local Oo = Fo and Uo
					if Oo ~= Go then
						Go = Oo
						if Go then
							Yo()
						end
					end
					To = Fo and so
					Oo = Fo and Co
					if Oo ~= xo then
						xo = Oo
						pcall(function()
							I.FallenPartsDestroyHeight = xo and -9000000000 or co
							end)
					end
					Oo = Fo and zo
					if Oo ~= no then
						no = Oo
						if no then
							po()
						else
							o()
						end
					end
					Oo = Fo and Lo
					if Oo ~= Ao then
						Ao = Oo
						if Ao then
							Jo()
						else
							fo()
						end
					end
					Oo = Fo and vo
					if Oo ~= eo then
						eo = Oo
						if eo then
							to()
						else
							Wo()
						end
					end
					Oo = Fo and Do
					if Oo ~= jo then
						jo = Oo
						if jo then
							Mo()
						else
							S()
						end
					end
				end
				local Jo = R.Idled:Connect(function()

					if To then
						pcall(function()

							i:CaptureController()
							i:ClickButton2(Vector2.new())
							end)
					end
					end)
				local i = k:GetInstanceAddedSignal("CoinVisual"):Connect(function(k)

					if Ao then
						task.wait()
						if Ao then
							pcall(function()
								k:Destroy()
								end)
						end
					end
					end)
				local k = I.DescendantAdded:Connect(function(Mo)

					if Ao then
						if Mo.Name == "CoinContainer" then
							task.wait()
							if Ao then
								Bo(Mo)
							end
						end
					end
					end)
				local function Bo()

					local to, Yo = pairs, bo
					for Mo, No in to(Yo) do
						if Mo then
							if Mo.Parent then
								Mo.CanCollide = No
							end
						end
					end
					bo = {}
				end
				io, M = setmetatable, { __mode = "k" }
				local Mo = io({}, M)
				local function M(to)
					local Yo, No, Oo = getfenv(), Mo[to]
					if No then
						Oo = No
					else
						Oo = {}
						Oo.list = {}
						Oo.valid = false
						Mo[to] = Oo
						local function No(ho)
							local lo = "BasePart"
							if ho:IsA(lo) then
								Oo.valid = false
							end
						end
						Oo.added = to.DescendantAdded:Connect(No)
						Oo.removing = to.DescendantRemoving:Connect(No)
					end
					if not (Oo.valid) then
						local No = Oo.list
						Yo.table.clear(No)
						Yo = 0
						for ho, lo in to:GetDescendants() do
							ho = "BasePart"
							if lo:IsA(ho) then
								Yo += 1
								No[Yo] = lo
							end
						end
						Oo.valid = true
					end
					return Oo.list
				end
				local function to()

					local No, Oo = pairs, Mo
					for ho, ho in No(Oo) do
						if ho.added then
							pcall(function()
								ho.added:Disconnect()
								end)
						end
						if ho.removing then
							pcall(function()
								ho.removing:Disconnect()
								end)
						end
					end
					Oo, No = setmetatable, { __mode = "k" }
					Mo = Oo({}, No)
				end
				local Mo = V.Stepped:Connect(function()

					if no then
						if not (go) then
							pcall(po)
						end
						pcall(oo)
						pcall(Vo, true)
					end
					if ro then
						if (getgenv().FLING_ACTIVE or 0) == 0 then
							local go = R.Character
							if go then
								local No, Oo = M(go), 1
								local M, go = #No, 1
								for ho = Oo, M, go do
									local M = No[ho]
									if M.Parent then
										if M.CanCollide then
											if bo[M] == nil then
												ho = bo
												ho[M] = M.CanCollide
											end
											M.CanCollide = false
										end
									end
								end
							end
						elseif next(bo) then
							Bo()
						end
					end
					end)
				local M = V.Heartbeat:Connect(function()

					if no then
						pcall(Vo, false)
					end
					end)
				local bo
				local function go()
					local Yo = getfenv()
					if bo then
						local No = bo
						return No
					end
					local No, Oo = pcall(function()
						local lo = R:FindFirstChild("PlayerScripts")
						local Zo = lo and lo:FindFirstChild("PlayerModule")
						if not (Zo) then
							return nil
						end
						return require(Zo):GetControls()
						end)
					if No then
						if Oo then
							bo = Oo
						end
					end
					Yo = bo
					return Yo
				end
				local function bo(Yo)

					local Oo = Vector3.new(Yo.X, 0, Yo.Z)
					if Oo.Magnitude > 0 then
						return Oo.Unit
					end
					return Vector3.zero
				end
				local function Yo(No)
					local ho = go()
					if ho then
						local go, lo = pcall(function()
							return ho:GetMoveVector()
							end)
						if go then
							if typeof(lo) == "Vector3" then
								if lo.Magnitude > 0.05 then
									return lo
								end
							end
						end
					end
					local go = R.Character
					local ho = go and go:FindFirstChildOfClass("Humanoid")
					if ho then
						if No then
							go = ho.MoveDirection
							if go.Magnitude > 0.05 then
								local ho, lo = bo(No.CFrame.LookVector), bo(No.CFrame.RightVector)
								return Vector3.new(go:Dot(lo), 0, -go:Dot(ho))
							end
						end
					end
					return Vector3.zero
				end
				local go = RaycastParams.new()
				go.FilterType = Enum.RaycastFilterType.Exclude
				go.IgnoreWater = true
				local No = {}
				F:uT(No, 0, 0, 0.45, -0.45, 0.9, -0.9, 1.4, -1.4, 2, -2, 2.6, -2.6, 3.14)
				local function Oo(ho, lo)
					local qo, oo = I.CurrentCamera, bo(lo.MoveDirection)
					oo = if oo == Vector3.zero then qo and bo(qo.CFrame.LookVector) or Vector3.zero else oo
					if oo == Vector3.zero then
						return nil
					end
					go.FilterDescendantsInstances = { R.Character }
					qo = ho.Position
					for Vo = 1, #No, 1 do
						ho, lo = math.cos(No[Vo]), math.sin(No[Vo])
						Vo = Vector3.new(oo.X * ho + oo.Z * lo, 0, oo.Z * ho - oo.X * lo) * 3
						local No = I:Raycast(qo, Vo, go) or I:Raycast(qo - Vector3.new(0, 2, 0), Vo, go)
						if No then
							if math.abs(No.Normal.Y) < 0.5 then
								return No
							end
						end
					end
					return nil
				end
				local go = 0
				local No = 0
				local ho = p.JumpRequest:Connect(function()

					go = os.clock()
					if Ko then
						return
					elseif not (Xo) then
						if not (yo) then
							return
						end
					end
					local Zo, qo = Q(), R.Character
					local oo = qo and qo:FindFirstChildOfClass("Humanoid")
					if Zo then
						if oo then
							if oo.Health <= 0 then
								return
							end
						else
							return
						end
					else
						return
					end
					if Xo then
						oo:ChangeState(Enum.HumanoidStateType.Jumping)
						return
					end
					if oo.FloorMaterial ~= Enum.Material.Air then
						return
					end
					qo = os.clock()
					if qo - No < 0.1 then
						return
					end
					No = qo
					qo = Oo(Zo, oo)
					if not qo then
						return
					end
					local No = bo(qo.Normal)
					oo:ChangeState(Enum.HumanoidStateType.Jumping)
					oo = Zo.AssemblyLinearVelocity
					Zo.AssemblyLinearVelocity = Vector3.new(oo.X + No.X * 3, oo.Y, oo.Z + No.Z * 3)
					end)
				local No = V.RenderStepped:Connect(function()

					if not (Ko) then
						return
					end
					local lo = Q()
					if not (lo) then
						return
					end
					local Zo, qo = I.CurrentCamera, Vector3.zero
					qo = if p:IsKeyDown(Enum.KeyCode.W) then qo + Zo.CFrame.LookVector else qo
					qo = if p:IsKeyDown(Enum.KeyCode.S) then qo - Zo.CFrame.LookVector else qo
					qo = if p:IsKeyDown(Enum.KeyCode.A) then qo - Zo.CFrame.RightVector else qo
					qo = if p:IsKeyDown(Enum.KeyCode.D) then qo + Zo.CFrame.RightVector else qo
					local oo = Yo(Zo)
					qo = if oo.Magnitude > 0.05 then qo + Zo.CFrame.LookVector * -oo.Z + Zo.CFrame.RightVector * oo.X else qo
					oo = os.clock() - go < 0.2
					qo = if uo then if p:IsKeyDown(mo) then qo + Vector3.yAxis else if oo then qo + Vector3.yAxis else qo else qo
					qo = if wo then if p:IsKeyDown(Eo) then qo - Vector3.yAxis else qo else qo
					qo = if qo.Magnitude > 0 then qo.Unit * Po else qo
					lo.AssemblyLinearVelocity = qo
					end)
				getgenv().MISC_UNLOAD = function()
					local go, Yo, Oo, lo = false, false, false, false
					Fo, To, no, xo = go, Yo, Oo, lo
					Oo, go = false, false
					Lo, Ao = Oo, go
					Yo, go = false, false
					vo, eo = Yo, go
					Oo, go = false, false
					Do, jo = Oo, go
					lo, Oo = false, false
					Uo, Go = lo, Oo
					pcall(function()
						I.FallenPartsDestroyHeight = co
						end)
					Yo, Oo = false, false
					ro, Ko = Yo, Oo
					lo, go = false, false
					Xo, yo = lo, go
					if Jo then
						pcall(function()
							Jo:Disconnect()
							end)
						Jo = nil
					end
					if i then
						pcall(function()
							i:Disconnect()
							end)
						i = nil
					end
					if k then
						pcall(function()
							k:Disconnect()
							end)
						k = nil
					end
					if ao then
						pcall(function()
							ao:Disconnect()
							end)
						ao = nil
					end
					if Mo then
						pcall(function()
							Mo:Disconnect()
							end)
						Mo = nil
					end
					if M then
						pcall(function()
							M:Disconnect()
							end)
						M = nil
					end
					if No then
						pcall(function()
							No:Disconnect()
							end)
						No = nil
					end
					if ho then
						pcall(function()
							ho:Disconnect()
							end)
						ho = nil
					end
					S()
					fo()
					Wo()
					Bo()
					o()
					to()
					I.Gravity = _o
				end
				getgenv().__PLR_QUEUE("char", "fly", function(M)
					local o = M:AddToggle({ Name = "fly", Icon = "rocket", Default = false, Flag = "Fly", Option = true, Callback = function(M)

						Ko = M
						if M then
							I.Gravity = 0
						else
							I.Gravity = _o
							local M = Q()
							if M then
								M.AssemblyLinearVelocity = Vector3.zero
							end
						end
						end })
					o.Option:AddSlider({ Name = "speed", Default = 60, Min = 10, Max = 300, Round = 0, Flag = "misc_fly_speed", Callback = function(M)
						Po = M
						end })
					o.Option:AddToggle({ Name = "up", Icon = "chevron-up", Default = true, Flag = "FluUp", Callback = function(M)
						uo = M
						end })
					o.Option:AddToggle({ Name = "down", Icon = "chevron-down", Default = true, Flag = "FlyDown", Callback = function(M)
						wo = M
						end })
					o.Option:AddKeybind({ Name = "up", Default = "Space", Flag = "misc_fly_up_key", Callback = function(M)

						local i, k = pcall(function()

							return Enum.KeyCode[M]
							end)
						if i then
							if k then
								mo = k
							end
						end
						end })
					o.Option:AddKeybind({ Name = "down", Default = "LeftControl", Flag = "misc_fly_down_key", Callback = function(M)

						local p, i = pcall(function()

							return Enum.KeyCode[M]
							end)
						if p then
							if i then
								Eo = i
							end
						end
						end })
					end)
				getgenv().__PLR_QUEUE("misc", "anti", function(M)
					local o = M:AddToggle({ Name = "anti", Icon = "shield", Default = false, Flag = "Anti", Option = true, Callback = function(M)
						Fo = M
						Ho()
						end })
					o.Option:AddToggle({ Name = "afk", Icon = "clock", Default = false, Flag = "Afk", Callback = function(M)
						so = M
						Ho()
						end })
					o.Option:AddToggle({ Name = "fling", Icon = "shield-check", Default = false, Flag = "AFling", Callback = function(M)
						zo = M
						Ho()
						end })
					o.Option:AddToggle({ Name = "void kill", Icon = "skull", Default = false, Flag = "AVoid", Callback = function(M)
						Co = M
						Ho()
						end })
					o.Option:AddToggle({ Name = "coin", Icon = "coins", Default = false, Flag = "ACoin", Premium = true, Callback = function(M)
						Lo = M
						Ho()
						end })
					o.Option:AddToggle({ Name = "fade", Icon = "eye-off", Default = false, Flag = "AFade", Callback = function(M)
						vo = M
						Ho()
						end })
					o.Option:AddToggle({ Name = "trap", Icon = "lock", Default = false, Flag = "ATrap", Premium = true, Callback = function(M)
						Do = M
						Ho()
						end })
					o.Option:AddToggle({ Name = "stealer", Icon = "hand", Default = false, Flag = "AStealer", Premium = true, Callback = function(M)
						Uo = M
						Ho()
						end })
					end)
				getgenv().__PLR_QUEUE("char", "noclip", function(M)
					M:AddToggle({ Name = "noclip", Icon = "ghost", Default = false, Flag = "Noclip", Callback = function(M)
						ro = M
						if not (M) then
							Bo()
						end
						end })
					end)
				getgenv().__PLR_QUEUE("misc", "wallhop", function(M)
					M:AddToggle({ Name = "wallhop", Icon = "move", Default = false, Flag = "Wallhop", Callback = function(M)
						yo = M
						end })
					end)
				local M = false
				local o = 34
				local p = false
				local i = 0
				local k, S, Q, Fo = 0
				local so = RaycastParams.new()
				so.FilterType = Enum.RaycastFilterType.Exclude
				so.IgnoreWater = true
				local zo = {}
				F:uT(zo, 0, 0, 0.3, -0.3, 0.62, -0.62, 0.95, -0.95)
				local Co = {}
				F:uT(Co, 0, -0.35, -0.15, 0.06, 0.26, 0.5, 0.85, 1.25)
				local Lo = Vector3.new(0, -5.5, 0)
				local vo = Vector3.new(0, -6.4, 0)
				local Do = j({ Name = "SURF", Icon = "cube-vertexes", Color = "White" })
				local function j()

					if not (Q) then
						local no = Instance.new("Part")
						no.Name = "PixelStep"
						no.Anchored = true
						no.CanCollide = false
						no.CanQuery = false
						no.CanTouch = false
						no.Transparency = 1
						no.Material = Enum.Material.SmoothPlastic
						no.TopSurface = Enum.SurfaceType.Smooth
						no.BottomSurface = Enum.SurfaceType.Smooth
						no.CustomPhysicalProperties = PhysicalProperties.new(0.01, 0, 0, 100, 1)
						no.Size = Vector3.new(11, 1.6, 2.6)
						Q = no
					end
					local To = Q
					if To.Parent ~= I then
						local no = Q
						no.Parent = I
					end
					To = Q
					return To
				end
				local function To()

					if Q then
						local xo = Q
						if xo.Parent then
							local jo = Q
							jo.Parent = nil
						end
						xo = Fo
						if xo ~= false then
							Fo = false
							local xo = Q
							xo.CanCollide = false
						end
					end
					i, S = 0, nil
					if p then
						p = false
						pcall(function()
							Do:Set(false)
							end)
					end
				end
				local function no(xo, jo)
					local Ao, eo, co = "FilterDescendantsInstances", {}, R.Character
					F:uT(eo, 0, co, Q)
					so[Ao] = eo
					return I:Raycast(xo, jo, so)
				end
				local function so(xo, jo)
					local Ao = jo.HipHeight
					if Ao > 0 then
						return xo.Position.Y - xo.Size.Y * 0.5 - Ao
					end
					return xo.Position.Y - 3
				end
				local function xo(jo, Ao)

					local co, ro = math.cos(Ao), math.sin(Ao)
					return Vector3.new(jo.X * co + jo.Z * ro, 0, jo.Z * co - jo.X * ro)
				end
				local function jo(Ao, eo, co)
					local Ko = no(Ao, co)
					if Ko then
						if math.abs(Ko.Normal.Y) < 0.45 then
							return Ko
						end
					end
					Ko = no(Vector3.new(Ao.X, eo + 0.8, Ao.Z), co)
					if Ko then
						if math.abs(Ko.Normal.Y) < 0.45 then
							return Ko
						end
					end
					return nil
				end
				local function Ao(eo, co, ro, Ko)
					local Po = eo.Position
					for _o = 1, 2, 1 do
						eo = _o == 1 and ro or Ko
						if eo ~= Vector3.zero and (_o == 1 or ro == Vector3.zero or ro:Dot(Ko) < 0.99) then
							for ro = 1, #zo, 1 do
								local Ko = jo(Po, co, xo(eo, zo[ro]) * 5)
								if Ko then
									return Ko
								end
							end
						end
					end
					return nil
				end
				local function zo(xo, jo, eo, co, ro)
					local yo = so(xo, jo)
					jo = Ao(xo, yo, eo, co)
					if not jo then
						return nil
					end
					co = bo(jo.Normal)
					if co == Vector3.zero then
						return nil
					end
					eo = no(xo.Position, vo)
					local so, vo, Ao, Po, _o = eo and eo.Position.Y or -1000000000, jo.Position
					for uo = 1, #Co, 1 do
						eo = vo + co * Co[uo]
						uo = no(Vector3.new(eo.X, yo + 2.9, eo.Z), Lo)
						if uo then
							if uo.Normal.Y > 0.35 then
								xo = uo.Position.Y
								if xo > so + 0.75 then
									if xo < yo + 2.9 - 0.25 then
										if xo > yo - 2.4 then
											jo = if ro then math.abs(xo - ro) else if xo >= yo - 0.3 then xo - yo else 1000 - xo
											if Ao then
												if jo < Ao then
													local so = uo.Position
													Ao, Po, _o = jo, xo, so
												end
											else
												local so = uo.Position
												Ao, Po, _o = jo, xo, so
											end
										end
									end
								end
							end
						end
					end
					if not (Po) then
						return nil
					end
					return Vector3.new(_o.X, Po, _o.Z), co, yo
				end
				local function so(Co, Lo)

					if not (M) then
						return
					end
					Co = R.Character
					local R, no = Co and Co:FindFirstChild("HumanoidRootPart"), Co and Co:FindFirstChildOfClass("Humanoid")
					if R then
						if no then
							if no.Health <= 0 then
								To()
								return
							end
						else
							To()
							return
						end
					else
						To()
						return
					end
					local xo, jo = I.CurrentCamera, bo(no.MoveDirection)
					local I, Ao, eo = xo and bo(xo.CFrame.LookVector) or Vector3.zero, p and S
					if Ao then
						xo = S
						eo = xo.Y
					else
						eo = Ao
					end
					Co, Ao, xo = zo(R, no, jo, I, eo or nil)
					if not Co then
						if os.clock() - k > 0.3 then
							To()
						end
						return
					end
					eo = bo(Ao:Cross(Vector3.yAxis))
					if eo == Vector3.zero then
						return
					end
					local zo = R.Position
					local co, ro = Co.X - zo.X, Co.Z - zo.Z
					local Ko, yo = math.sqrt(co * co + ro * ro), jo ~= Vector3.zero and jo:Dot(Ao) or 0
					if p then
						if Ko > 4.5 then
							To()
							return
						elseif yo > 0.5 then
							To()
							return
						end
					elseif no.FloorMaterial ~= Enum.Material.Air or Ko > 2.8 or jo == Vector3.zero or yo > -0.15 then
						if os.clock() - k > 0.3 then
							To()
						end
						return
					end
					k = os.clock()
					yo = math.min(Lo or 0.016, 0.1)
					if S then
						if (S - Co).Magnitude < 2 then
							ro = S
							Co = ro:Lerp(Co, 1 - math.exp(-16 * yo))
						end
					end
					S = Co
					co, Lo = j(), Co + Ao * 0.8500000000000001 - Vector3.new(0, 0.8200000000000001, 0)
					co.CFrame = CFrame.lookAt(Lo, Lo - Ao)
					ro = Fo
					ro = if xo >= Co.Y - 0.06 then true else if xo < Co.Y - 0.55 then false else ro
					if Fo ~= ro then
						Fo = ro
						co.CanCollide = ro
					end
					if not (p) then
						p = true
						i = 0
						pcall(function()
							Do:Set(true)
							end)
					end
					Ko = jo:Dot(eo)
					if math.abs(Ko) > 0.35 then
						i = Ko > 0 and 1 or -1
					else
						no = i
						if no == 0 then
							i = I:Dot(eo) < 0 and -1 or 1
						end
					end
					ro, I = R.AssemblyLinearVelocity, Co.Y - xo
					xo, Ko, Lo = if I > 0.05 then math.min(I * 14 + 1.5, 34) else if I < -0.4 then math.max(ro.Y, I * 8) else if ro.Y > 0 then ro.Y else I * 8, 1 - math.exp(-14 * yo), ro.X * eo.X + ro.Z * eo.Z
					jo, yo = Lo + (o * i - Lo) * Ko, (zo.X - Co.X) * Ao.X + (zo.Z - Co.Z) * Ao.Z
					ro = math.clamp((0.75 - yo) * 9, -9, 9)
					I = eo * jo + Ao * ro
					R.AssemblyLinearVelocity = Vector3.new(I.X, xo, I.Z)
				end
				local j = V.Stepped:Connect(so)
				getgenv().PIXEL_SURF_UNLOAD = function()

					M = false
					if j then
						pcall(function()
							j:Disconnect()
							end)
						j = nil
					end
					To()
					if Q then
						pcall(function()
							Q:Destroy()
							end)
						Q = nil
					end
					pcall(function()
						Do:Set(false)
						end)
				end
				getgenv().__PLR_QUEUE("misc", "pixel surf", function(j)
					j:AddToggle({ Name = "pixel surf", Icon = "gamepad-2", Default = false, Flag = "PixelSurf", Option = true, Premium = true, Callback = function(j)
						M = j
						if not (j) then
							To()
						end
						end }).Option:AddSlider({ Name = "speed", Default = 34, Min = 8, Max = 90, Round = 0, Flag = "misc_surf_speed", Callback = function(j)
						o = j
						end })
					end)
				getgenv().__PLR_QUEUE("char", "infinite jump", function(j)
					j:AddToggle({ Name = "infinite jump", Icon = "chevron-up", Default = false, Flag = "InfiniteJump", Callback = function(j)
						Xo = j
						end })
					end)
				getgenv().__PLAYER_MISC_SEC = r
				end)();
			do
				local j, A = game:GetService("Players"), game:GetService("RunService")
				local r = workspace
				local M = j.LocalPlayer
				local j = game:GetService("UserInputService")
				local o = false
				local V = 40
				local p = false
				local i = 80
				local k = false
				local S = 40
				local I = false
				local R = false
				local Q = false
				local Fo, so, zo, Co = 100
				local Lo = CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)
				local vo = false
				local Do = false
				local To = 0
				local no = 0
				j.JumpRequest:Connect(function()

					no = os.clock()
					end)
				local function xo()

					if os.clock() - no < 0.2 then
						return true
					end
					local no = Enum.KeyCode.Space
					if j:IsKeyDown(no) then
						return true
					end
					return false
				end
				local j
				local function no()
					local Ao = r.CurrentCamera
					if not (Ao) then
						return nil
					end
					local eo = Ao.CFrame.LookVector
					return math.atan2(-eo.X, -eo.Z)
				end
				local function jo()
					local Ao = M.Character
					return Ao and Ao:FindFirstChildOfClass("Humanoid")
				end
				local function Ao()
					local eo = M.Character
					return eo and eo:FindFirstChild("HumanoidRootPart")
				end
				local eo = A.Stepped:Connect(function()
					local co = jo()
					if not (co) then
						return
					end
					if o then
						if co.WalkSpeed ~= V then
							co.WalkSpeed = V
						end
					end
					if p then
						if not (co.UseJumpPower) then
							co.UseJumpPower = true
						end
						if co.JumpPower ~= i then
							co.JumpPower = i
						end
					end
					end)
				local co = A.Heartbeat:Connect(function()

					if not (k) then
						vo = false
						Do = false
						To, j = 0, nil
						return
					end
					local Ko, Xo = jo(), Ao()
					if if Ko then not Xo else not Ko then
						vo = false
						Do = false
						To, j = 0, nil
						return
					end
					local Ao = Ko:GetState()
					local yo = Ao == Enum.HumanoidStateType.Jumping
					local Po = yo or Ao == Enum.HumanoidStateType.Freefall
					if I or R then
						To = 0
						if yo then
							if not (vo) then
								Ao = Ko.MoveDirection
								Ao = if Ao.Magnitude < 0.1 then Xo.CFrame.LookVector else Ao
								Ao = Vector3.new(Ao.X, 0, Ao.Z)
								if Ao.Magnitude > 0 then
									Ao = Ao.Unit
									local _o = Xo.AssemblyLinearVelocity
									Xo.AssemblyLinearVelocity = Vector3.new(Ao.X * S, _o.Y, Ao.Z * S)
									Do = true
								end
							end
						end
						if Do and Po then
							if R then
								local Ao = no()
								if Ao and j then
									local _o = Ao - j
									while _o > 3.141592653589793 do
										_o -= 6.283185307179586
									end
									while _o < -3.141592653589793 do
										_o += 6.283185307179586
									end
									if math.abs(_o) > 0.0005 then
										local Ao = Xo.AssemblyLinearVelocity
										local uo = Vector3.new(Ao.X, 0, Ao.Z)
										if uo.Magnitude > 1 then
											local wo = CFrame.fromEulerAnglesYXZ(0, _o, 0) * uo
											Xo.AssemblyLinearVelocity = Vector3.new(wo.X, Ao.Y, wo.Z)
										end
									end
								end
							end
							local Ao = Ko.MoveDirection
							if Ao.Magnitude > 0.1 then
								Ao = Vector3.new(Ao.X, 0, Ao.Z).Unit
								local _o = Xo.AssemblyLinearVelocity
								local uo, wo = Vector3.new(_o.X, 0, _o.Z), Ao * S
								local Ao = uo:Lerp(wo, 0.3)
								Xo.AssemblyLinearVelocity = Vector3.new(Ao.X, _o.Y, Ao.Z)
							elseif R then
								local Ao = Xo.AssemblyLinearVelocity
								local _o = Vector3.new(Ao.X, 0, Ao.Z)
								if _o.Magnitude > 0.1 then
									if _o.Magnitude < S then
										local uo = _o.Unit * S
										Xo.AssemblyLinearVelocity = Vector3.new(uo.X, Ao.Y, uo.Z)
									end
								end
							end
						end
						if not (Po) then
							Do = false
						end
					else
						local Ao = math.max(Ko.WalkSpeed, 1)
						local _o, uo, wo = math.max(S, Ao), math.max, S
						local mo = uo(wo * 0.1, 1)
						if To < Ao then
							To = Ao
						end
						if yo then
							if not (vo) then
								To = math.min(To + mo, _o)
								Ao = Xo.AssemblyLinearVelocity
								uo = Vector3.new(Ao.X, 0, Ao.Z)
								wo = nil
								if uo.Magnitude > 0.1 then
									wo = uo.Unit
								else
									local Eo = Ko.MoveDirection
									if Eo.Magnitude > 0.1 then
										wo = Vector3.new(Eo.X, 0, Eo.Z).Unit
									else
										local Eo = Xo.CFrame.LookVector
										wo = Vector3.new(Eo.X, 0, Eo.Z)
										wo = wo.Magnitude > 0 and wo.Unit or Vector3.new(0, 0, 0)
									end
								end
								if wo.Magnitude > 0 then
									Xo.AssemblyLinearVelocity = Vector3.new(wo.X * To, Ao.Y, wo.Z * To)
									Do = true
								end
							end
						end
						if Po then
							if Do then
								uo = Xo.AssemblyLinearVelocity
								_o, mo = Vector3.new(uo.X, 0, uo.Z), Ko.MoveDirection
								local Ao = if mo.Magnitude > 0.1 then Vector3.new(mo.X, 0, mo.Z).Unit else if _o.Magnitude > 0.1 then _o.Unit else nil
								if Ao then
									local wo = math.max(_o.Magnitude, To)
									Xo.AssemblyLinearVelocity = Vector3.new(Ao.X * wo, uo.Y, Ao.Z * wo)
								end
							end
						end
						if not (Po) then
							Do = false
							if xo() then
								Ko.Jump = true
							else
								To = 0
							end
						end
					end
					j, vo = no(), yo
					end)
				A:BindToRenderStep("shitaro_aspect", Enum.RenderPriority.Camera.Value + 1, function()
					if not (Q) then
						return
					end
					local j = r.CurrentCamera
					if j then
						j.CFrame = j.CFrame * Lo
					end
					end)
				getgenv().__PLR_QUEUE("char", "walkspeed", function(j)
					j:AddToggle({ Name = "walkspeed", Icon = "gauge", Default = false, Flag = "WalkSpeed", Option = true, Callback = function(j)
						local vo = jo()
						if j then
							if vo then
								so = vo.WalkSpeed
							end
							o = true
						else
							o = false
							if vo then
								if so then
									vo.WalkSpeed = so
								end
							end
						end
						end }).Option:AddSlider({ Name = "Value", Default = 40, Min = 16, Max = 300, Round = 0, Flag = "char_walkspeed_value", Callback = function(j)
						V = j
						end })
					end)
				getgenv().__PLR_QUEUE("char", "jumppower", function(j)
					j:AddToggle({ Name = "jumppower", Icon = "rocket", Default = false, Flag = "JumpPower", Option = true, Callback = function(j)
						local V = jo()
						if j then
							if V then
								Co = V.UseJumpPower
								zo = V.JumpPower
							end
							p = true
						else
							p = false
							if V then
								if Co ~= nil then
									V.UseJumpPower = Co
								end
								if zo then
									V.JumpPower = zo
								end
							end
						end
						end }).Option:AddSlider({ Name = "Value", Default = 80, Min = 0, Max = 500, Round = 0, Flag = "char_jumppower_value", Callback = function(j)
						i = j
						end })
					end)
				getgenv().__PLR_QUEUE("misc", "bhop", function(j)
					local V = j:AddToggle({ Name = "bhop", Icon = "footprints", Default = false, Flag = "Bhop", Option = true, Callback = function(j)
						k = j
						end })
					V.Option:AddSlider({ Name = "Power", Default = 40, Min = 10, Max = 150, Round = 0, Flag = "char_bhop_power", Callback = function(j)
						S = j
						end })
					V.Option:AddToggle({ Name = "strafe", Icon = "move", Default = false, Flag = "BhopStrafe", Callback = function(j)
						I = j
						end })
					V.Option:AddToggle({ Name = "auto strafe", Icon = "compass", Default = false, Flag = "BhopAutoStrafe", Callback = function(j)
						R = j
						end })
					end)
				getgenv().__PLR_QUEUE("misc", "aspect ratio", function(j)
					j:AddToggle({ Name = "aspect ratio", Icon = "monitor", Default = false, Flag = "Aspect Ratio", Option = true, Callback = function(j)
						Q = j
						end }).Option:AddSlider({ Name = "Value", Default = 100, Min = 1, Max = 100, Round = 0, Flag = "char_aspect_value", Callback = function(j)

						Fo = j
						Lo = CFrame.new(0, 0, 0, 1, 0, 0, 0, j / 100, 0, 0, 0, 1)
						end })
					end)
				local j = false
				local V, i = 70
				local S = false
				local function I()
					local R = r.CurrentCamera
					if j then
						if R then
							if R.FieldOfView ~= V then
								R.FieldOfView = V
							end
						end
					end
				end
				getgenv().__PLR_QUEUE("misc", "custom fov", function(R)
					R:AddToggle({ Name = "custom fov", Icon = "video", Default = false, Flag = "Custom Fov", Option = true, Callback = function(R)

						j = R
						local Lo = r.CurrentCamera
						if R then
							if Lo then
								i = Lo.FieldOfView
								Lo.FieldOfView = V
							end
							if not (S) then
								S = true
								A:BindToRenderStep("shitaro_fov", Enum.RenderPriority.Camera.Value + 1, I)
							end
						else
							if Lo then
								if i then
									Lo.FieldOfView = i
								end
							end
							if S then
								S = false
								A:UnbindFromRenderStep("shitaro_fov")
							end
						end
						end }).Option:AddSlider({ Name = "Value", Default = 70, Min = 30, Max = 120, Round = 0, Flag = "char_fov_value", Callback = function(I)
						V = I
						if j then
							local R = r.CurrentCamera
							if R then
								R.FieldOfView = I
							end
						end
						end })
					end)
				M.CharacterAdded:Connect(function()
					local M = getfenv()
					task.wait(0.1)
					if j then
						M = r.CurrentCamera
						if M then
							i = i or M.FieldOfView
							M.FieldOfView = V
						end
					end
					end)
				getgenv().CHARACTER_UNLOAD = function()
					local V, I, R, Fo, Lo = false, false, false, false, false
					o, p, k, Q, j = V, I, R, Fo, Lo
					if eo then
						pcall(function()
							eo:Disconnect()
							end)
						eo = nil
					end
					if co then
						pcall(function()
							co:Disconnect()
							end)
						co = nil
					end
					if S then
						S = false
						pcall(A.UnbindFromRenderStep, A, "shitaro_fov")
					end
					pcall(function()
						A:UnbindFromRenderStep("shitaro_aspect")
						end)
					local j = jo()
					if j then
						if so then
							pcall(function()
								j.WalkSpeed = so
								end)
						end
						if Co ~= nil then
							pcall(function()
								j.UseJumpPower = Co
								end)
						end
						if zo then
							pcall(function()
								j.JumpPower = zo
								end)
						end
					end
					local j = r.CurrentCamera
					if j and i then
						pcall(function()
							j.FieldOfView = i
							end)
					end
				end
			end;
			getgenv().__LURIMA_ALLOW = { ["velocity spoof"] = true, fly = true, anti = true, walkspeed = true, jumppower = true, bhop = true, ["custom fov"] = true, ["sheriff kill"] = true, ["murder kill"] = true }
			getgenv().__PLR_FLUSH("misc", getgenv().__PLAYER_MISC_SEC)
			getgenv().__PLR_FLUSH("char", getgenv().__PLAYER_CHAR_SEC)
			d = type(Y.AddSub) == "function" and Y:AddSub({ Name = "emotes", Icon = "video", Tip = "emote library" }) or Y
			do
				local j, A = game:GetService("Players"), game:GetService("HttpService")
				local r, u = j.LocalPlayer, {}
				F:uT(u, 0, { "Idle", "idle" }, { "Walk", "walk" }, { "Run", "run" }, { "Jump", "jump" }, { "Fall", "fall" }, { "Climb", "climb" }, { "Swim", "swim" }, { "Swim Idle", "swimidle" })
				b, K = {}, {}
				for j, j in ipairs(u) do
					b[#b + 1] = j[1]
					K[j[1]] = j[2]
				end
				local j, M, o, V, p = {}, {}, {}, {}, {}
				local i, k = false
				local S = false
				local I = false
				local R = 0
				local Q = 0
				local function Fo()
					local so = r.Character
					if not (so) then
						return
					end
					local zo, Co = so:FindFirstChildOfClass("Humanoid"), "Animate"
					return so, zo, so:FindFirstChild(Co)
				end
				local function so(zo, Co)
					if zo then
						if Co then
							if Co.MoveDirection.Magnitude == 0 then
								zo.Disabled = true
								zo.Disabled = false
							end
						end
					end
				end
				local function zo(Co)

					if not (Co) then
						return
					end
					for vo, vo in pairs(Co:GetPlayingAnimationTracks()) do
						pcall(function()
							vo:Stop()
							end)
					end
				end
				local function Co(Lo)

					local Do = tostring(Lo.id)
					if o[Do] then
						return o[Do]
					end
					local To = Lo.bundledItems
					if type(To) ~= "table" then
						return nil
					end
					local no = {}
					for xo, jo in pairs(To) do
						if type(jo) == "table" then
							for To, To in pairs(jo) do
								Lo, xo = pcall(game.GetObjects, game, "rbxassetid://" .. To)
								if Lo and xo then
									local function Lo(To, jo)

										for eo, co in ipairs(To:GetChildren()) do
											eo = "Animation"
											if co:IsA(eo) then
												local To = (jo .. "." .. co.Name):split(".")
												no[#no + 1] = { category = To[#To - 1], name = To[#To], id = co.AnimationId }
											elseif #co:GetChildren() > 0 then
												Lo(co, jo .. "." .. co.Name)
											end
										end
									end
									for To, To in ipairs(xo) do
										Lo(To, To.Name)
										pcall(function()
											To:Destroy()
											end)
									end
								end
							end
						end
					end
					o[Do] = no
					return no
				end
				local function o(Lo, vo)
					local To = Co(Lo)
					if not (To) then
						return nil
					end
					Lo = {}
					for Co, Co in ipairs(To) do
						if Co.category then
							if Co.category:lower() == vo then
								Lo[Co.name:lower()] = Co.id
							end
						end
					end
					return Lo
				end
				local function Co(Lo, vo, Do)

					if Lo then
						if not (Do) then
							return
						end
					else
						return
					end
					local no = o(Do, vo)
					if no then
						if not (next(no)) then
							return
						end
					else
						return
					end
					Do = Lo:FindFirstChild(vo)
					if not Do then
						return
					end
					vo, Lo = next(no)
					local o, vo = ipairs, table.pack(Do:GetChildren())
					for To, xo in o(F:UT(vo)) do
						To = "Animation"
						if xo:IsA(To) then
							local o = no[xo.Name:lower()] or Lo
							if o then
								if p[xo] == nil then
									local Lo = p
									Lo[xo] = xo.AnimationId
								end
								xo.AnimationId = o
								xo.Parent = nil
								xo.Parent = Do
							end
						end
					end
				end
				local function o(Lo)
					local vo = getfenv()
					local Do = ipairs
					for To, no in Do(u) do
						To = V
						vo = To[no[2]]
						if vo then
							if vo ~= "none" then
								if M[vo] then
									Co(Lo, no[2], M[vo])
								end
							end
						end
					end
				end
				local function Co()

					local vo, Do = pairs, p
					for To, no in vo(Do) do
						if To and To.Parent then
							pcall(function()
								local Lo = To.Parent
								To.AnimationId = no
								To.Parent = nil
								To.Parent = Lo
								end)
						end
					end
					p = {}
				end
				local function Lo()
					local Do = Q
					Q = Do + 1
					local Do = Q
					task.spawn(function()
						local vo, vo, To = Fo()
						if To then
							if Do ~= Q then
								return
							end
						else
							return
						end
						zo(vo)
						Co()
						o(To)
						if Do == Q then
							so(To, vo)
						end
						end)
				end
				local function o()
					if not (i) then
						return
					end
					if not (S) then
						I = true
						return
					end
					Lo()
				end
				local function Lo()
					local Do, To = { "https://raw.githubusercontent.com/7yd7/sniper-Emote/refs/heads/test/AnimationSniper.json", "https://raw.githubusercontent.com/7yd7/sniper-Emote/refs/heads/test/AnimationSniperoffsale.json" }, {}
					for no, xo in ipairs(Do) do
						local Do, jo = pcall(function()

							local eo = game:HttpGet(xo)
							return eo ~= "" and A:JSONDecode(eo) or nil
							end)
						if Do and type(jo) == "table" then
							no = jo.data or jo
							for Do, xo in pairs(no) do
								Do = tonumber(xo.id)
								if Do then
									if Do > 0 then
										if xo.bundledItems then
											if not (To[Do]) then
												To[Do] = true
												local To = tostring(xo.name or "Animation_" .. Do)
												To = if M[To] then To .. " [" .. Do .. "]" else To
												M[To] = { id = Do, bundledItems = xo.bundledItems }
												j[#j + 1] = { name = To, id = Do }
											end
										end
									end
								end
							end
						end
					end
				end
				local vo
				local Do = false
				local function To()
					local xo = {}
					local jo = ipairs
					for Ao, eo in jo(u) do
						Ao = V
						local jo = Ao[eo[2]]
						if type(jo) == "string" then
							if jo ~= "" then
								if jo ~= "none" then
									xo[jo] = true
								end
							end
						end
					end
					return xo
				end
				local function no()
					if k then
						return
					end
					k = r.CharacterAdded:Connect(function(r)

						r:WaitForChild("Humanoid")
						local jo = r:WaitForChild("Animate", 5)
						task.wait(0.3)
						if i then
							if jo then
								p = {}
								o()
							end
						end
						end)
				end
				local function r()

					if k then
						pcall(function()
							k:Disconnect()
							end)
						k = nil
					end
				end
				local function p()
					local xo, xo, jo = Fo()
					zo(xo)
					Co()
					so(jo, xo)
				end
				local function so()

					if not (vo) then
						return
					end
					local jo = {}
					for Ao in pairs(To()) do
						jo[#jo + 1] = Ao
					end
					Do = true
					pcall(function()
						vo:SetValue(jo)
						end)
					Do = false
				end
				local function xo()

					if next(To()) ~= nil then
						i = true
						no()
						o()
					else
						i = false
						I = false
						local no = Q
						Q = no + 1
						r()
						p()
					end
				end
				local function r(p)
					local no = getfenv()
					local jo = ipairs
					for Ao, Ao in jo(u) do
						no = V
						if no[Ao[2]] ~= p then
							return false
						end
					end
					return true
				end
				local function p(no, jo, Ao)
					local eo = getfenv()
					if jo == "all" then
						local co = ipairs
						for ro, Ko in co(u) do
							if Ao then
								ro = V
								ro[Ko[2]] = no
							else
								eo = V
								if eo[Ko[2]] == no then
									local eo = V
									eo[Ko[2]] = nil
								end
							end
						end
					elseif Ao then
						V[jo] = no
					elseif V[jo] == no then
						V[jo] = nil
					end
					so()
					xo()
				end
				local function no(jo, Ao, eo, co)

					if not (M[jo]) then
						return
					end
					local M, Ko = { { icon = "layers", name = "All", on = r(jo), callback = function()
						p(jo, "all", not r(jo))
						return r(jo)
						end } }, ipairs
					for r, r in Ko(u) do
						local ro = r[2]
						M[#M + 1] = { icon = "circle-dot", name = r[1], on = V[ro] == jo, callback = function()
							p(jo, ro, V[ro] ~= jo)
							local r = V[ro]
							return r == jo
							end }
					end
					W({ title = jo, icon = "footprints", x = Ao, y = eo, follow = co, items = M })
				end
				vo = Y:AddImageList({ Name = "animations", Icon = "footprints", Position = "full", Multi = true, Thumb = "BundleThumbnail", Height = 300, Cell = 74, Tools = false, Empty = "loading bundles", Values = j, Flag = "player_anim_bundle", Action = { icon = "sliders-horizontal", callback = function(r, M, M, p, jo)
					no(r, M, p, jo)
					end }, Context = function(r, M, M, p, jo)
						no(r, M, p, jo)
					end, Callback = function(r)

						if Do then
							return
						elseif os.clock() < R then
							return
						end
						local p = {}
						if type(r) == "table" then
							for Do, Do in ipairs(r) do
								if type(Do) == "string" then
									if Do ~= "" then
										p[#p + 1] = Do
									end
								end
							end
						elseif type(r) == "string" then
							if r ~= "" then
								p[1] = r
							end
						end
						r = {}
						for Do = 1, #p, 1 do
							r[p[Do]] = true
						end
						local Do, no = To(), next
						for To in no, r, nil do
							if not (Do[To]) then
								p = ipairs
								for jo, Ao in p(u) do
									jo = V
									jo[Ao[2]] = To
								end
							end
						end
						no = next
						for To in no, Do, nil do
							if not (r[To]) then
								p = ipairs
								for r, M in p(u) do
									r = V
									if r[M[2]] == To then
										local r = V
										r[M[2]] = nil
									end
								end
							end
						end
						so()
						xo()
					end })
				y:hook("player_anim_sel", "string", function()

					local u, M = pcall(function()
						local r = V
						return A:JSONEncode(r)
						end)
					return u and M or "{}"
					end, function(r)
						local M = {}
						if type(r) == "table" then
							for p, Do in pairs(r) do
								if type(p) == "string" then
									if type(Do) == "string" then
										M[p] = Do
									end
								end
							end
						elseif type(r) == "string" then
							if r ~= "" then
								pcall(function()
									local Do = A:JSONDecode(r)
									if type(Do) == "table" then
										for A, r in pairs(Do) do
											if type(A) == "string" then
												if type(r) == "string" then
													M[A] = r
												end
											end
										end
									end
									end)
							end
						end
						R = os.clock() + 0.35
						task.defer(function()
							V = M
							so()
							xo()
							end)
					end)
				task.spawn(function()

					Lo()
					S = true
					pcall(function()
						vo:SetData(j)
						end)
					so()
					if I then
						I = false
						o()
					end
					end)
				getgenv().ANIM_UNLOAD = function()

					i = false
					I = false
					local A = Q
					Q = A + 1
					pcall(function()
						y:unhook("player_anim_sel")
						end)
					if k then
						pcall(function()
							k:Disconnect()
							end)
						k = nil
					end
					local A, A, r = Fo()
					zo(A)
					Co()
					if r then
						pcall(function()
							r.Disabled = true
							r.Disabled = false
							end)
					end
				end
			end
			do
				local j, A = game:GetService("Players"), game:GetService("HttpService")
				local r, u = j.LocalPlayer, {}
				F:uT(u, 0, { "Griddy", "129149402922241" })
				local j, M, o, V, p, i, k, S, I = {}, {}, {}, {}, {}, {}
				local R = true
				local function Q()

					if not (isfile and isfile("emotes.json")) then
						if I ~= nil then
							I, j = nil, {}
							return true
						end
						return false
					end
					local so, zo = pcall(readfile, "emotes.json")
					if so then
						if zo == I then
							return false
						end
					else
						return false
					end
					I, j = zo, {}
					local I, Co = pcall(function()
						return A:JSONDecode(zo)
						end)
					if I and type(Co) == "table" then
						so = pairs
						for I, zo in so(Co) do
							local so, Co
							if type(zo) == "table" then
								so, Co = (tostring(zo.name or zo[1] or I)), tostring(zo.id or zo[2] or "")
							else
								so, Co = (tostring(I)), tostring(zo)
							end
							if so ~= "" then
								if Co ~= "" then
									zo = j
									zo[#zo + 1] = { so, Co }
								end
							end
						end
					end
					return true
				end
				local function I()

					M, o = {}, {}
					local function so(zo, Co)

						zo = tostring(zo)
						zo = if M[zo] then zo .. " [" .. tostring(Co) .. "]" else zo
						local vo = M
						vo[zo] = tostring(Co)
						vo = o
						local Do, To = #vo + 1, { name = zo }
						To.id, vo[Do] = tonumber((tostring(Co):gsub("%D", ""))) or Co, To
					end
					for zo, zo in ipairs(u) do
						so(zo[1], zo[2])
					end
					local u, zo = ipairs, j
					for j, j in u(zo) do
						so(j[1], j[2])
					end
					for j, j in ipairs(p) do
						so(j.name, j.id)
					end
				end
				Q()
				I()
				local function j()
					local u = r.Character
					return u and u:FindFirstChildOfClass("Humanoid")
				end
				local function u()

					if k then
						pcall(function()
							k:Stop()
							end)
						k = nil
					end
				end
				local function Fo(so)

					if V[so] then
						return V[so]
					end
					local Co = "://"
					if so:find(Co) then
						V[so] = so
						return so
					end
					Co = so:gsub("%D", "")
					local Lo, vo = pcall(game.GetObjects, game, "rbxassetid://" .. Co)
					if Lo and type(vo) == "table" then
						local Do
						local function To(no)

							if Do then
								return
							end
							local jo = "Animation"
							if no:IsA(jo) then
								if no.AnimationId ~= "" then
									Do = no.AnimationId
									return
								end
							end
							for jo, jo in ipairs(no:GetChildren()) do
								To(jo)
							end
						end
						for no, no in ipairs(vo) do
							To(no)
							pcall(function()
								no:Destroy()
								end)
						end
						if Do then
							V[so] = Do
							return Do
						end
					end
					Lo = "rbxassetid://" .. Co
					V[so] = Lo
					return Lo
				end
				local function V()
					local zo = j()
					if not zo or not S then
						return
					end
					u()
					local j = Instance.new("Animation")
					j.AnimationId = Fo(S)
					local Fo, Co = pcall(function()
						return zo:LoadAnimation(j)
						end)
					j:Destroy()
					if Fo then
						if Co then
							Co.Priority = Enum.AnimationPriority.Action
							Co.Looped = true
							Co:Play()
							k = Co
						end
					end
				end
				local j = d:AddImageList({ Name = "emotes", Icon = "video", Position = "full", Thumb = "Asset", Height = 300, Cell = 74, Reset = true, Tools = false, Empty = "loading emotes", Values = o, Flag = "player_emote_library", Callback = function(k)

					local so = type(k) == "table" and k.name or k
					if type(so) ~= "string" then
						S = nil
						u()
						return
					elseif so == "" then
						S = nil
						u()
						return
					end
					S = M[so]
					if S then
						V()
					else
						u()
					end
					end })
				local function M()

					if Q() then
						I()
						pcall(function()
							j:SetData(o)
							end)
					end
				end
				local function k()

					local Fo, so = pcall(function()

						local Co = game:HttpGet("https://raw.githubusercontent.com/7yd7/sniper-Emote/refs/heads/test/EmoteSniper.json")
						return Co ~= "" and A:JSONDecode(Co) or nil
						end)
					if Fo and type(so) == "table" then
						local A, Fo = so.data or so, {}
						for so, zo in pairs(A) do
							so = tonumber(zo.id)
							if so then
								if so > 0 then
									if not (Fo[so]) then
										Fo[so] = true
										local A = tostring(zo.name or "Emote_" .. so)
										A = if i[A] then A .. " [" .. so .. "]" else A
										i[A] = tostring(so)
										p[#p + 1] = { name = A, id = so }
									end
								end
							end
						end
					end
				end
				task.spawn(function()

					k()
					I()
					pcall(function()
						j:SetData(o)
						end)
					end)
				local j = r.CharacterAdded:Connect(function()

					task.wait(1)
					if S then
						V()
					end
					end)
				task.spawn(function()

					while true do
						local r = R and task.wait(3)
						if not r then
							break
						end
						M()
					end
					end)
				getgenv().EMOTE_UNLOAD = function()

					R, S = false, nil
					u()
					if j then
						pcall(function()
							j:Disconnect()
							end)
						j = nil
					end
				end
			end
			do
				local j = game:GetService("Players")
				local A, r = game:GetService("RunService"), workspace
				local u, M, o = j.LocalPlayer, {}, {}
				local V, p, i = false
				local k = false
				local S = false
				local I = false
				local R = false
				local Q = false
				local Fo = 3
				local so, zo, Co, Lo = false
				local vo = 0
				local Do = 0
				local To = 0
				local function no()
					local xo = u.Character
					return xo and xo:FindFirstChild("HumanoidRootPart")
				end
				local function xo(jo)
					local Ao = jo and jo.Character
					return Ao and (Ao:FindFirstChild("HumanoidRootPart") or Ao:FindFirstChild("Head"))
				end
				local function jo(Ao)
					local eo = getfenv()
					if getgenv().SHITARO_TELEPORT then
						if getgenv().SHITARO_TELEPORT(Ao) then
							return
						end
					end
					eo = no()
					if eo then
						eo.CFrame = Ao
					end
				end
				local function Ao(eo)
					local ro = {}
					for Ko, Ko in ipairs(j:GetPlayers()) do
						if Ko ~= u then
							if Ko ~= eo then
								ro[#ro + 1] = { name = Ko.Name, display = Ko.DisplayName, id = Ko.UserId }
							end
						end
					end
					return ro
				end
				local function eo(co)
					if not (co) then
						return "none"
					end
					local ro = j:FindFirstChild(co)
					return ro and ro.DisplayName or co
				end
				local function co()
					local Ko = {}
					if S then
						Ko[#Ko + 1] = "spec"
					end
					if R then
						Ko[#Ko + 1] = "sit"
					end
					if Q then
						Ko[#Ko + 1] = "bang"
					end
					if I then
						Ko[#Ko + 1] = "tp"
					end
					if #Ko == 0 then
						return ""
					end
					return " [" .. table.concat(Ko, " ") .. "]"
				end
				local function ro()
					if not (i) then
						return
					end
					local Ko = #o
					if Ko == 0 then
						i:SetValue("target: none")
					elseif Ko == 1 then
						i:SetValue("target: " .. eo(p) .. co())
					else
						i:SetValue("target: " .. eo(p) .. " (+" .. Ko - 1 .. ")" .. co())
					end
				end
				local function eo(co)
					local Xo = {}
					for yo = 1, #co, 1 do
						Xo[co[yo]] = true
					end
					for yo = #o, 1, -1 do
						if not (Xo[o[yo]]) then
							table.remove(o, yo)
						end
					end
					local Ko, yo, Po = 1, #co, 1
					for _o = Ko, yo, Po do
						local Ko = M
						if not (Ko[co[_o]]) then
							o[#o + 1] = co[_o]
						end
					end
					M = Xo
					if p then
						Xo = p
						if not (j:FindFirstChild(Xo)) then
							p = o[#o]
						end
					else
						p = o[#o]
					end
					ro()
				end
				local function co(Ko)

					if V then
						return
					end
					local V = {}
					if type(Ko) == "table" then
						for yo, yo in ipairs(Ko) do
							if type(yo) == "string" then
								if yo ~= "" then
									V[#V + 1] = yo
								end
							end
						end
					elseif type(Ko) == "string" then
						if Ko ~= "" then
							V[1] = Ko
						end
					end
					eo(V)
				end
				local V
				local eo = N:AddImageList({ Name = "players", Icon = "users", Position = "left", Multi = true, Thumb = "AvatarHeadShot", Height = 262, Cell = 62, Empty = "nobody around", Default = {}, Values = {}, Tools = false, Flag = "target_players", Action = { icon = "ellipsis", callback = function(Ko, Xo, Xo, yo, Po)
					if V then
						V(Ko, Xo, yo, Po)
					end
					end }, Context = function(Ko, Xo, Xo, yo, Po)
						if V then
							V(Ko, Xo, yo, Po)
						end
					end, Callback = co })
				f = N:AddSection({ Name = "actions", Position = "right" })
				i = f:AddLabel("target: none", false)
				local function i(co)
					local Xo, yo = Ao(co), {}
					for Ao = 1, #Xo, 1 do
						yo[Xo[Ao].name] = true
					end
					local Ao, Po, _o = #o, 1, -1
					for uo = Ao, Po, _o do
						if not (yo[o[uo]]) then
							co = M
							co[o[uo]] = nil
							table.remove(o, uo)
						end
					end
					if p then
						Ao = p
						if not (j:FindFirstChild(Ao)) then
							p = nil
						end
					end
					p = p or o[#o]
					pcall(function()
						eo:SetData(Xo)
						end)
					ro()
				end
				local Ao = j.PlayerAdded:Connect(function()
					i()
					end)
				local eo = j.PlayerRemoving:Connect(function(co)
					i(co)
					end)
				i()
				local function i()
					local co, Ko = {}, {}
					for Xo = 1, #o, 1 do
						local yo = o[Xo]
						if not (Ko[yo]) then
							Xo = j:FindFirstChild(yo)
							if Xo then
								if Xo ~= u then
									Ko[yo] = true
									co[#co + 1] = Xo
								end
							end
						end
					end
					return co
				end
				local co = C.load("l")
				local Ko, Xo = false
				local yo = {}
				yo.on = function()
					local Po = k
					return Po
				end
				yo.ok = function(Po)
					local _o = M
					return _o[Po.Name] and true or false
				end
				yo.byp = function()
					local M = so
					return M
				end
				local function M(Po)
					local uo = i()
					local wo, mo = #uo, Po and table.find(uo, Po) or 0
					for _o = 1, wo, 1 do
						Po = uo[(mo + _o - 1) % wo + 1]
						if co.ready(Po, yo) then
							return Po
						end
					end
					return nil
				end
				yo.nxt = function(Po)
					local _o = M(Po)
					if _o then
						Xo = _o
					end
					return _o
				end
				local function Po()

					if Ko then
						return
					end
					Ko = true
					task.spawn(function()

						while true do
							local uo = k
							if not uo then
								break
							end
							uo = no() and M(Xo)
							if uo then
								Xo = uo
								pcall(co.run, uo, yo)
							end
							if k then
								task.wait(0.25)
							end
						end
						Ko = false
						end)
				end
				f:AddToggle({ Name = "fling", Icon = "zap", Default = false, Option = true, Flag = "Fling Targets", Callback = function(M)
					k = M
					if M then
						Po()
					end
					end }).Option:AddToggle({ Name = "velocity check", Icon = "gauge", Default = false, Flag = "Fling Bypass(targets)", Callback = function(M)
					so = M
					end })
				local M = game:GetService("ReplicatedStorage")
				local so
				local function co()

					local Xo, yo, Po = require, M:WaitForChild("Modules"), "CurrentRoundClient"
					return Xo(yo:WaitForChild(Po))
				end
				local function M()

					if not (so) then
						local Xo, yo = pcall(co)
						if Xo then
							if type(yo) ~= "table" then
								return nil
							end
						else
							return nil
						end
						so = yo
					end
					local co = so
					return co.PlayerData
				end
				local function so(co, Ko)
					local yo = co and co[Ko.Name]
					if type(yo) ~= "table" then
						return false
					end
					if yo.Dead then
						return false
					end
					co = Ko.Character
					if co then
						if co:GetAttribute("Zombie") == true then
							return false
						end
					end
					return yo.Role == "Innocent" or yo.Role == "Sheriff" or yo.Role == "Hero" or yo.Role == "Survivor"
				end
				local function co()
					local Ko = u.Character
					if Ko then
						local Xo = Ko:FindFirstChild("Knife")
						if Xo then
							return Xo, true
						end
					end
					Ko = u:FindFirstChildOfClass("Backpack")
					if Ko then
						local Xo = Ko:FindFirstChild("Knife")
						if Xo then
							return Xo, false
						end
					end
					return nil, false
				end
				local function Ko()
					local Xo, yo, Po = getfenv(), co()
					if not yo then
						return nil
					end
					if not (Po) then
						local co = u.Character and u.Character:FindFirstChildOfClass("Humanoid")
						if co then
							Xo.pcall(function()
								co:EquipTool(yo)
								end)
						end
						return nil
					end
					return yo
				end
				local co = C.load("n")("stab", function(Xo)
					local Po = Xo:FindFirstChild("Events")
					local Xo = Po and Po:FindFirstChild("KnifeStabbed")
					if Xo then
						pcall(function()
							Xo:FireServer()
							end)
					end
					end)
				local Xo = C.load("n")("knifehit", function(yo, Po)
					local uo = yo:FindFirstChild("Events")
					local yo = uo and uo:FindFirstChild("HandleTouched")
					if yo then
						pcall(function()
							yo:FireServer(Po)
							end)
					end
					end)
				local yo = false
				local Po, _o = 0
				local function uo()

					if _o then
						return
					end
					_o = task.spawn(function()

						while true do
							local mo = yo
							if not mo then
								break
							end
							mo = M()
							local M, Eo = mo and mo[u.Name], u.Character
							if not (M ~= nil and (M.Role == "Murderer" or M.Role == "Zombie" or Eo ~= nil and Eo:GetAttribute("Zombie") == true) and not M.Dead) then
								task.wait(0.3)
								continue
							end
							if getgenv().AUTOFARM_HOLD then
								task.wait()
								continue
							end
							Eo = Ko()
							if not Eo then
								task.wait(0.1)
								continue
							end
							if os.clock() - Po < 0.05 then
								task.wait()
								continue
							end
							local Ko, bo = i(), {}
							for i = 1, #Ko, 1 do
								M = Ko[i]
								if so(mo, M) then
									i = M.Character
									local M, so = i and i:FindFirstChildOfClass("Humanoid"), i and (i:FindFirstChild("HumanoidRootPart") or i:FindFirstChild("Head"))
									if M then
										if M.Health > 0 then
											if so then
												bo[#bo + 1] = so
											end
										end
									end
								end
							end
							if #bo > 0 then
								co(Eo)
								for M, M in ipairs(bo) do
									Xo(Eo, M)
								end
								Po = os.clock()
							end
							task.wait()
						end
						_o = nil
						end)
				end
				f:AddToggle({ Name = "kill", Icon = "skull", Default = false, Flag = "Kill Targets", Callback = function(M)
					yo = M
					if M then
						uo()
					end
					end })
				local function M()
					local i = p or o[#o]
					if i then
						if i == "" then
							return nil
						end
					else
						return nil
					end
					local o = j:FindFirstChild(i)
					if o then
						if o ~= u then
							return o
						end
					end
				end
				local o = A.RenderStepped:Connect(function()
					if not (S) then
						return
					end
					local i = M()
					local so, co = xo(i), i and i.Character and i.Character:FindFirstChildOfClass("Humanoid")
					if so then
						r.CurrentCamera.CameraSubject = co or so
					end
					end)
				local i = A.Heartbeat:Connect(function()

					if not (I) then
						return
					end
					local co, Ko = xo(M()), no()
					if co then
						if Ko then
							jo(co.CFrame + Vector3.new(vo, Do, To))
						end
					end
					end)
				local function so()
					local co = u.Character
					return co and co:FindFirstChildOfClass("Humanoid")
				end
				local function co(Ko)
					local Po = Ko and Ko:FindFirstChildOfClass("Humanoid")
					return Po ~= nil and Po.RigType == Enum.HumanoidRigType.R15
				end
				local Ko = A.Heartbeat:Connect(function()

					if not (R) then
						return
					end
					local Po, _o, uo = xo(M()), no(), so()
					if Po then
						if _o then
							if uo then
								uo.Sit = true
								_o.CFrame = Po.CFrame * CFrame.new(0, 1.6, 0.4)
							end
						end
					end
					end)
				local function Xo()
					local _o = so()
					if not _o then
						return
					end
					if Lo == _o then
						if zo then
							return
						end
					end
					if zo then
						pcall(function()
							zo:Stop()
							end)
						zo = nil
					end
					if Co then
						pcall(function()
							Co:Destroy()
							end)
						Co = nil
					end
					Co = Instance.new("Animation")
					local uo = Co
					uo.AnimationId = co(u.Character) and "rbxassetid://5918726674" or "rbxassetid://148840371"
					local co, wo = pcall(function()
						local Po = Co
						return _o:LoadAnimation(Po)
						end)
					if co then
						if wo then
							zo = wo
							uo = zo
							uo.Looped = true
							local co = zo
							co:Play(0.1, 1, 1)
							zo:AdjustSpeed(Fo)
							Lo = _o
						end
					end
				end
				local function co()

					if zo then
						pcall(function()
							zo:Stop()
							end)
						zo = nil
					end
					if Co then
						pcall(function()
							Co:Destroy()
							end)
						Co = nil
					end
					Lo = nil
				end
				local Co = A.Stepped:Connect(function()

					if not (Q) then
						return
					end
					Xo()
					local Lo, Po = xo(M()), no()
					if Lo then
						if Po then
							Po.CFrame = Lo.CFrame * CFrame.new(0, 0, 1.1)
						end
					end
					end)
				local function A()
					local M = u.Character and u.Character:FindFirstChildOfClass("Humanoid")
					if M then
						r.CurrentCamera.CameraSubject = M
					end
				end
				local function M(Lo)
					p = Lo
					ro()
				end
				local function Lo(Po, _o, uo)
					M(Po)
					if _o == "spectate" then
						S = uo
						if not (uo) then
							A()
						end
					elseif _o == "headsit" then
						R = uo
						if not (uo) then
							Po = so()
							if Po then
								Po.Sit = false
							end
						end
					elseif _o == "bang" then
						Q = uo
						if uo then
							Xo()
						else
							co()
						end
					elseif _o == "looptp" then
						I = uo
					end
					ro()
					return uo
				end
				V = function(A, V, so, ro)
					local Xo = j:FindFirstChild(A)
					if not Xo or Xo == u then
						return
					end
					local j, Po, _o, uo, wo, mo = p == A, { title = Xo.DisplayName, icon = "user", x = V, y = so, follow = ro }, "items", {}, { icon = "map-pin", name = "teleport", callback = function()

						M(A)
						local so, ro = xo(Xo), no()
						if so then
							if ro then
								jo(so.CFrame + Vector3.new(vo, Do, To))
							end
						end
						end }, { icon = "crosshair", name = "set", callback = function()
						M(A)
						end }
					local M, V, so, no = { icon = "video", name = "spectate", on = j and S, callback = function()
						local xo, jo = "spectate", not (p == A and S)
						return Lo(A, xo, jo)
						end }, { icon = "person-standing", name = "headsit", on = j and R, callback = function()
						local xo, jo = "headsit", not (p == A and R)
						return Lo(A, xo, jo)
						end }, { icon = "heart", name = "bang", on = j and Q, callback = function()
						local xo, jo = "bang", not (p == A and Q)
						return Lo(A, xo, jo)
						end }, { icon = "move", name = "loop tp", on = j and I, callback = function()
						local j, xo = "looptp", not (p == A and I)
						return Lo(A, j, xo)
						end }
					F:uT(uo, 0, wo, mo, M, V, so, no)
					Po[_o] = uo
					W(Po)
				end
				f:AddSlider({ Name = "bang speed", Default = 3, Min = 1, Max = 10, Round = 1, Flag = "target_bang_speed", Callback = function(j)

					Fo = j
					if zo then
						pcall(function()
							zo:AdjustSpeed(Fo)
							end)
					end
					end })
				f:AddSlider({ Name = "x", Default = 0, Min = 0, Max = 5, Round = 1, Flag = "target_tp_x", Callback = function(j)
					vo = j
					end })
				f:AddSlider({ Name = "y", Default = 0, Min = 0, Max = 5, Round = 1, Flag = "target_tp_y", Callback = function(j)
					Do = j
					end })
				f:AddSlider({ Name = "z", Default = 0, Min = 0, Max = 5, Round = 1, Flag = "target_tp_z", Callback = function(j)
					To = j
					end })
				getgenv().TARGET_UNLOAD = function()
					local A, W, M = false, false, false
					k, S, I = A, W, M
					M, A = false, false
					R, Q = M, A
					yo = false
					if Ao then
						pcall(function()
							Ao:Disconnect()
							end)
						Ao = nil
					end
					if eo then
						pcall(function()
							eo:Disconnect()
							end)
						eo = nil
					end
					if o then
						pcall(function()
							o:Disconnect()
							end)
						o = nil
					end
					if i then
						pcall(function()
							i:Disconnect()
							end)
						i = nil
					end
					if Ko then
						pcall(function()
							Ko:Disconnect()
							end)
						Ko = nil
					end
					if Co then
						pcall(function()
							Co:Disconnect()
							end)
						Co = nil
					end
					pcall(co)
					local A = u.Character and u.Character:FindFirstChildOfClass("Humanoid")
					if A then
						pcall(function()
							A.Sit = false
							end)
					end
					pcall(function()
						r.FallenPartsDestroyHeight = -500
						end)
					if A then
						pcall(function()
							r.CurrentCamera.CameraSubject = A
							end)
					end
				end
			end
			do
				local v, D = game:GetService("Players"), game:GetService("SoundService")
				local j, j = v.LocalPlayer, {}
				j.sheriff = { on = false, name = "mc bow", volume = 1 }
				j.murder = { on = false, name = "skeet", volume = 1 }
				local v, A, r = { "primordial", "neverlose", "sparkle", "mc bow", "skeet", "break", "rust" }, { "applepay", "bubble", "combobreak", "killcard", "xp", "na naxuy", "stony", "hentai" }, {}
				r.hentai = "hentai1"
				local u = {}
				u[".ogg"] = true
				u[".mp3"] = true
				u[".wav"] = true
				local w = {}
				F:uT(w, 0, "shitaroebet/", "assets/", "khen_juju/assets/", "khen_juju/custom/", "sounds/", "", "shitaro_sounds/")
				local W = {}
				F:uT(W, 0, ".ogg", ".mp3", ".wav", "")
				local B, M = {}, {}
				for o, o in ipairs(v) do
					B[#B + 1] = o
					M[o] = true
				end
				for v, v in ipairs(A) do
					B[#B + 1] = v
				end
				local v, A, o = #B, {}
				local V, p, i, k, S, I, R = {}, {}, {}, {}, {}, {}, {}
				local Q, Fo = true, {}
				Fo.sheriff = 0
				Fo.murder = 0
				local function so()

					return type(isfile) == "function" and type(readfile) == "function" and type(writefile) == "function" and type(getcustomasset) == "function"
				end
				local function zo(Co)

					local vo, Do = pcall(isfile, Co)
					if vo then
						if not (Do) then
							return nil
						end
					else
						return nil
					end
					vo, Do = pcall(readfile, Co)
					if vo then
						if type(Do) == "string" then
							if not (#Do > 0) then
								return nil
							end
						else
							return nil
						end
					else
						return nil
					end
					vo = string.match(Co, "(%.[^%./\\]+)$")
					Co = vo and string.lower(vo) or ".ogg"
					Co = if u[Co] then Co else ".ogg"
					local vo = "shitaro_snd_" .. tostring(math.random(100000, 999999)) .. Co
					if not (pcall(writefile, vo, Do)) then
						return nil
					end
					Co, Do = pcall(getcustomasset, vo)
					if not (Co and type(Do) == "string" and Do ~= "") then
						pcall(function()

							if type(delfile) == "function" then
								delfile(vo)
							end
							end)
						return nil
					end
					Co = getgenv().shitaro_volatile
					if type(Co) == "function" then
						local To, no = pcall(Co, vo, Do, "sound")
						Do = if To then if type(no) == "string" then if no ~= "" then no else Do else Do else Do
					else
						R[#R + 1] = vo
					end
					return Do
				end
				local function Co(Lo)
					local Do = A[Lo]
					if Do then
						local To = zo(Do)
						if To then
							return To, Do
						end
					end
					Do = r[Lo] or Lo
					for To, no in ipairs(w) do
						for w, w in ipairs(W) do
							To = no .. Do .. w
							Lo = zo(To)
							if Lo then
								return Lo, To
							end
						end
					end
					return nil, nil
				end
				local function w()

					if type(isfolder) ~= "function" then
						return false
					elseif type(makefolder) ~= "function" then
						return false
					end
					local zo, Lo = pcall(isfolder, "sounds/")
					if not (zo) then
						return false
					end
					if Lo then
						return true
					end
					return pcall(makefolder, "sounds/") == true
				end
				local function W()
					local Lo = {}
					if type(listfiles) ~= "function" then
						return Lo
					end
					if not (w()) then
						return Lo
					end
					local vo, Do = pcall(listfiles, "sounds/")
					if vo then
						if type(Do) ~= "table" then
							return Lo
						end
					else
						return Lo
					end
					vo = {}
					for To, no in ipairs(Do) do
						if type(no) == "string" then
							To = string.gsub(no, "\\", "/")
							local Do, no = string.match(To, "([^/]+)(%.[^%./]+)$")
							if Do then
								if no then
									if u[string.lower(no)] then
										if not (vo[Do]) then
											vo[Do] = true
											Lo[#Lo + 1] = { name = Do, path = To }
										end
									end
								end
							end
						end
					end
					table.sort(Lo, function(u, zo)

						return string.lower(u.name) < string.lower(zo.name)
						end)
					return Lo
				end
				local function u(zo)

					if not zo then
						return
					end
					pcall(function()
						local vo = zo:GetValue()
						zo:SetValues(B)
						zo:Generate()
						vo = if type(vo) == "table" then vo[1] else vo
						if type(vo) == "string" and vo ~= "" and zo:GetValue() ~= vo then
							for Lo = 1, #B, 1 do
								if B[Lo] == vo then
									zo:SetValue(vo)
									break
								end
							end
						end
						end)
				end
				local function zo()
					local vo, Do = W(), {}
					for W = 1, #vo, 1 do
						Do[W] = vo[W].name
					end
					local W = table.concat(Do, "|")
					if W == o then
						return
					end
					o = W
					for W in pairs(A) do
						p[W] = nil
						S[W] = nil
					end
					table.clear(A)
					for W = 1, #vo, 1 do
						A[vo[W].name] = vo[W].path
						p[vo[W].name] = nil
						S[vo[W].name] = nil
					end
					for W = #B, v + 1, -1 do
						B[W] = nil
					end
					vo = {}
					for W = 1, v, 1 do
						vo[B[W]] = true
					end
					for v = 1, #Do, 1 do
						if not (vo[Do[v]]) then
							vo[Do[v]] = true
							B[#B + 1] = Do[v]
						end
					end
					u(V.sheriff)
					u(V.murder)
				end
				local function v(u)
					local W = getfenv()
					local Lo = getgenv().shitaro_asset
					if type(Lo) ~= "function" then
						return nil
					end
					local vo, Do = r[u] or u, getgenv().shitaro_assetlist
					if type(Do) == "function" then
						local r, To = pcall(Do, "")
						if r and type(To) == "table" then
							for r, no in ipairs(To) do
								u, r = string.match(no, "^([^/]+)(%.[^%.]+)$")
								if u == vo then
									if r == ".mp3" then
										local To = Lo(no)
										if To then
											return To
										end
									elseif r == ".wav" then
										local To = Lo(no)
										if To then
											return To
										end
									elseif r == ".ogg" then
										local r = Lo(no)
										if r then
											return r
										end
									end
								end
							end
						end
						return nil
					end
					Do, u = ipairs, { ".mp3", ".wav", ".ogg" }
					for r, r in Do(u) do
						W = Lo(vo .. r)
						if W then
							return W
						end
					end
					return nil
				end
				local function r(u)

					if k[u] ~= nil then
						return k[u]
					end
					if not (M[u]) then
						k[u] = false
						return false
					end
					local M = "shitaro_sounds/" .. u .. ".ogg"
					local Lo, vo = pcall(isfile, M)
					if Lo then
						if vo then
							k[u] = true
							return true
						end
					end
					if type(isfolder) ~= "function" then
						k[u] = false
						return false
					elseif type(makefolder) ~= "function" then
						k[u] = false
						return false
					end
					if not (pcall(function()

						if not (isfolder("shitaro_sounds/")) then
							makefolder("shitaro_sounds/")
						end
						end)) then
						k[u] = false
						return false
					end
					local Do = "https://github.com/khenn791/lmao/raw/refs/heads/main/" .. string.gsub(u, " ", "%%20") .. ".ogg"
					Lo, vo = pcall(function()

						return game:HttpGet(Do)
						end)
					if Lo then
						if type(vo) ~= "string" then
							k[u] = false
							return false
						elseif #vo < 1024 then
							k[u] = false
							return false
						end
					else
						k[u] = false
						return false
					end
					k[u] = pcall(writefile, M, vo) == true
					return k[u]
				end
				local function u(W)
					local k = p[W]
					if k ~= nil then
						if k == false then
							return nil
						end
						return k
					end
					if not (so()) then
						p[W] = false
						return nil
					end
					local k, so = Co(W)
					if k then
					else
						k = v(W)
						so = if k then W else so
					end
					if k then
					else
						if r(W) then
							k, so = Co(W)
						end
					end
					p[W] = k or false
					i[W] = so
					if not (k) then
						if not (S[W]) then
							S[W] = true
							if U then
								pcall(function()
									U:Notify({ Title = "Sound file '" .. W .. "' not found", Icon = "clipboard", Duration = 5 })
									end)
							end
						end
					end
					return k
				end
				local function v(r)
					local W = j[r]
					if not W then
						return nil
					end
					local M = u(W.name)
					if not M then
						local i = I[r]
						if i then
							pcall(function()
								i:Destroy()
								end)
							I[r] = nil
						end
						return nil
					end
					local i = I[r]
					if i and i.Parent then
						if i.SoundId == M then
							pcall(function()
								i.Volume = W.volume
								end)
							return i
						end
					end
					if i then
						pcall(function()
							i:Destroy()
							end)
					end
					local i, k = pcall(function()

						local Co = Instance.new("Sound")
						Co.Name = "\0"
						Co.SoundId = M
						Co.Volume = W.volume
						Co.Looped = false
						Co.Parent = D
						return Co
						end)
					if i then
						if not k then
							I[r] = nil
							return nil
						end
					else
						I[r] = nil
						return nil
					end
					I[r] = k
					task.spawn(function()

						pcall(function()

							game:GetService("ContentProvider"):PreloadAsync({ k })
							end)
						end)
					return k
				end
				local function r(U)
					local M = I[U] or v(U)
					if not M then
						return false
					end
					return (pcall(function()
						local i = M:Clone()
						i.Volume = j[U].volume
						i.Looped = false
						i.PlayOnRemove = false
						i.TimePosition = 0
						i.Parent = D
						i:Play()
						task.delay(0.3, function()

							if not (i.Parent) then
								return
							end
							if i.IsPlaying then
								return
							elseif i.TimePosition > 0 then
								return
							end
							pcall(function()
								i.PlayOnRemove = true
								i:Destroy()
								end)
							end)
						task.delay(8, function()

							pcall(function()
								i:Destroy()
								end)
							end)
						end))
				end
				local function U()
					return j.sheriff.on or j.murder.on
				end
				local function W()

					for i, k in pairs(I) do
						pcall(function()
							k:Destroy()
							end)
						I[i] = nil
					end
				end
				local function M()

					for k, so in pairs(j) do
						q.kills.mute(k, so.on and v(k) ~= nil)
					end
					q.kills.need("snd", Q and U())
				end
				q.kills.sub(function(i, k)
					local Co = j[k]
					if i ~= "kill" then
						return
					elseif Q then
						if Co then
							if not (Co.on) then
								return
							end
						else
							return
						end
					else
						return
					end
					if not (I[k]) then
						if not (v(k)) then
							return
						end
					end
					Co = os.clock()
					if Co - Fo[k] < 0.15 then
						return
					end
					Fo[k] = Co
					r(k)
					end)
				task.spawn(function()

					while true do
						local r = Q
						if not r then
							break
						end
						if w() then
							pcall(zo)
						end
						if U() then
							pcall(M)
						end
						task.wait(2)
					end
					end)
				local function v(r, w)

					j[r].on = w
					pcall(M)
					if not (U()) then
						W()
					end
				end
				local function r(w, i)
					local Fo = u(w)
					if not Fo then
						return
					end
					pcall(function()

						local w = Instance.new("Sound")
						w.SoundId = Fo
						w.Volume = i
						w.Looped = false
						w.Parent = D
						w:Play()
						task.delay(8, function()

							pcall(function()
								w:Destroy()
								end)
							end)
						end)
				end
				local function D()

					local w = getgenv().UI_SYNC
					if not (w) then
						return false
					end
					if os.clock() - w.start < 3 then
						return true
					end
					return os.clock() - w.stamp < 0.7 and w.count >= 3
				end
				local u = 0
				local function w(i, k)
					local so = u
					u = so + 1
					local so = u
					task.delay(0.3, function()
						if so ~= u then
							return
						end
						if not (Q) then
							return
						end
						if D() then
							return
						end
						r(i, k)
						end)
				end
				local function D(r, u)

					u = if type(u) == "table" then u[1] else u
					if type(u) ~= "string" then
						return
					elseif u == "" then
						return
					end
					j[r].name = u
					if U() then
						pcall(M)
					end
					w(u, j[r].volume)
				end
				local function r(u, w)

					j[u].volume = w
					local i = I[u]
					if i then
						pcall(function()
							i.Volume = w
							end)
					end
				end
				getgenv().__PLR_QUEUE("alerts", "sheriff kill", function(u)
					local w = u:AddToggle({ Name = "sheriff kill", Icon = "volume-2", Default = false, Flag = "SoundsSheriffKill", Option = true, Premium = true, Callback = function(u)
						v("sheriff", u)
						end })
					V.sheriff = w.Option:AddDropdown({ Name = "sound", Default = "mc bow", Values = B, Flag = "SoundsSheriffValue", Callback = function(u)
						D("sheriff", u)
						end })
					w.Option:AddSlider({ Name = "volume", Default = 1, Min = 0.1, Max = 5, Round = 1, Flag = "SoundsSheriffVolume", Callback = function(u)
						r("sheriff", u)
						end })
					end)
				getgenv().__PLR_QUEUE("alerts", "murder kill", function(u)
					local w = u:AddToggle({ Name = "murder kill", Icon = "volume-2", Default = false, Flag = "SoundsMurderKill", Option = true, Premium = true, Callback = function(u)
						v("murder", u)
						end })
					V.murder = w.Option:AddDropdown({ Name = "sound", Default = "skeet", Values = B, Flag = "SoundsMurderValue", Callback = function(v)
						D("murder", v)
						end })
					w.Option:AddSlider({ Name = "volume", Default = 1, Min = 0.1, Max = 5, Round = 1, Flag = "SoundsMurderVolume", Callback = function(v)
						r("murder", v)
						end })
					end)
				getgenv().SOUNDS_UNLOAD = function()

					Q = false
					j.sheriff.on = false
					j.murder.on = false
					pcall(M)
					W()
					if type(delfile) == "function" then
						for D = 1, #R, 1 do
							pcall(delfile, R[D])
						end
					end
					table.clear(R)
					table.clear(p)
					table.clear(S)
					table.clear(A)
					table.clear(V)
					o = nil
				end
			end
			getgenv().__PLR_FLUSH("alerts", H:AddSection({ Name = "sounds", Position = "right" }))
		end
	end
	end, {})

main()

end
local __ok, __err = pcall(__RunShitaro)
if not __ok then warn("[Lurima] Shitaro features: " .. tostring(__err)) end

local __ok2, __err2 = pcall(function()

-- ===== ESP tab: all ESP functions from RuzHub (role ESP + dropped gun ESP), same logic =====
do
	local Players = game:GetService("Players")
	local Workspace = game:GetService("Workspace")
	local RunService = game:GetService("RunService")
	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	local LocalPlayer = Players.LocalPlayer

	local espOn, espConn = false, nil
	local roleData, lastPoll = {}, 0
	local show = { Murderer = true, Sheriff = true, Hero = true, Innocent = true, Self = true }
	local colors = {
		Murderer = Color3.fromRGB(255, 40, 40), Sheriff = Color3.fromRGB(40, 130, 255),
		Hero = Color3.fromRGB(255, 215, 0), Innocent = Color3.fromRGB(0, 220, 0),
	}
	local gunEsp = true
	local gunHighlight, gunBillboard, gunMarker

	local function note(text) LurimaLib:notify({ title = "Lurima", text = text, life = 3 }) end

	local function clearGun()
		if gunHighlight then gunHighlight:Destroy() gunHighlight = nil end
		if gunBillboard then gunBillboard:Destroy() gunBillboard = nil end
		if gunMarker then gunMarker:Destroy() gunMarker = nil end
	end

	local function clearPlayers()
		for _, pl in ipairs(Players:GetPlayers()) do
			if pl.Character then
				local h = pl.Character:FindFirstChild("CandyZone_ESP")
				if h then h:Destroy() end
			end
		end
		roleData, lastPoll = {}, 0
	end

	local function roleOf(pl)
		local r = "Innocent"
		local d = roleData[pl.Name]
		if d then
			local v = tostring(d.Role or d.role or d.Team or ""):lower()
			if v:find("murd") then return "Murderer" end
			if v:find("sheriff") or v:find("gun") then return "Sheriff" end
			if v:find("hero") then r = "Hero" end
		end
		return r
	end

	local function paint(char, color)
		local h = char:FindFirstChild("CandyZone_ESP") or Instance.new("Highlight")
		h.Name = "CandyZone_ESP"
		h.Parent = char
		h.FillColor = color
		h.FillTransparency = 0.7
		h.OutlineColor = Color3.fromRGB(255, 255, 255)
		h.OutlineTransparency = 0.15
		h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
	end

	local function startEsp()
		local remote = ReplicatedStorage:FindFirstChild("GetCurrentPlayerData", true)
		if remote and remote:IsA("RemoteFunction") then
			if espConn then espConn:Disconnect() espConn = nil end
			espConn = RunService.Heartbeat:Connect(function()
				if not espOn then return end
				if tick() - lastPoll > 0.5 then
					local ok, res = pcall(function() return remote:InvokeServer() end)
					if ok and type(res) == "table" then roleData = res end
					lastPoll = tick()
				end
				for _, pl in ipairs(Players:GetPlayers()) do
					if pl.Character then
						local role = roleOf(pl)
						local on = show[role]
						if pl == LocalPlayer and not show.Self then on = false end
						if not on then
							local h = pl.Character:FindFirstChild("CandyZone_ESP")
							if h then h:Destroy() end
						else
							paint(pl.Character, colors[role])
						end
					end
				end
			end)
			return
		end
		note("ESP remote not found!")
		espOn = false
	end

	-- dropped gun
	local gold = Color3.fromRGB(255, 215, 0)
	local function pulseMarker(pos)
		if gunMarker then gunMarker:Destroy() gunMarker = nil end
		local p = Instance.new("Part")
		p.Name = "RuzGunMarker"
		p.Size = Vector3.new(1.5, 0.15, 1.5)
		p.Anchored = true
		p.CanCollide = false
		p.CastShadow = false
		p.Material = Enum.Material.Neon
		p.Color = Color3.fromRGB(50, 255, 80)
		p.Transparency = 0.25
		p.CFrame = CFrame.new(pos)
		p.Parent = Workspace
		task.spawn(function()
			while p and p.Parent do
				for i = 0, 1, 0.05 do
					if not p or not p.Parent then break end
					p.Transparency = 0.25 + 0.5 * math.sin(i * math.pi)
					task.wait(0.03)
				end
			end
		end)
		gunMarker = p
	end

	local function showGun(gun)
		if not gunEsp then return end
		if gunHighlight then gunHighlight:Destroy() gunHighlight = nil end
		if gunBillboard then gunBillboard:Destroy() gunBillboard = nil end
		local h = Instance.new("Highlight")
		h.Adornee = gun
		h.FillColor = gold
		h.OutlineColor = Color3.fromRGB(255, 255, 255)
		h.FillTransparency = 0.35
		h.OutlineTransparency = 0
		h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
		h.Parent = gun
		gunHighlight = h
		local part = gun:FindFirstChild("Handle") or (gun:IsA("Model") and gun.PrimaryPart or gun:FindFirstChildWhichIsA("BasePart"))
		if not part then
			if gun:IsA("Model") then pulseMarker(gun:GetModelCFrame().Position + Vector3.new(0, 0.1, 0)) end
			return
		end
		pulseMarker(part.Position + Vector3.new(0, 0.1, 0))
		local bb = Instance.new("BillboardGui")
		bb.Adornee = part
		bb.Size = UDim2.new(0, 130, 0, 36)
		bb.StudsOffset = Vector3.new(0, 4, 0)
		bb.AlwaysOnTop = true
		bb.MaxDistance = 300
		bb.Parent = part
		local fr = Instance.new("Frame", bb)
		fr.Size = UDim2.new(1, 0, 1, 0)
		fr.BackgroundColor3 = Color3.new(0, 0, 0)
		fr.BackgroundTransparency = 0.4
		fr.BorderSizePixel = 0
		Instance.new("UICorner", fr).CornerRadius = UDim.new(0, 6)
		local st = Instance.new("UIStroke", fr)
		st.Color = gold
		st.Thickness = 1.5
		st.Transparency = 0.1
		local tl = Instance.new("TextLabel", fr)
		tl.Size = UDim2.new(1, 0, 1, 0)
		tl.BackgroundTransparency = 1
		tl.Text = "GUN ON MAP"
		tl.TextColor3 = gold
		tl.Font = Enum.Font.GothamBlack
		tl.TextSize = 13
		tl.TextStrokeTransparency = 0.4
		tl.TextStrokeColor3 = Color3.new(0, 0, 0)
		gunBillboard = bb
	end

	local function gunDropped(gun)
		if gunEsp then showGun(gun) end
		note("Gun dropped on the map!")
	end

	local watched = {}
	local function watch(container)
		if watched[container] then return end
		watched[container] = true
		container.ChildAdded:Connect(function(child)
			if child.Name == "GunDrop" then
				task.wait(0.1)
				gunDropped(child)
			end
			if child:IsA("Model") or child:IsA("Folder") then watch(child) end
		end)
		container.ChildRemoved:Connect(function(child)
			if child.Name == "GunDrop" then clearGun() end
		end)
		for _, c in ipairs(container:GetChildren()) do
			if c:IsA("Model") or c:IsA("Folder") then watch(c) end
		end
	end
	watch(Workspace)
	task.spawn(function()
		task.wait(1.5)
		local g = Workspace:FindFirstChild("GunDrop", true)
		if g then gunDropped(g) end
	end)

	local function watchDeath(pl, character)
		local hum = character:WaitForChild("Humanoid", 5)
		if not hum then return end
		hum.Died:Connect(function()
			if pl.Backpack:FindFirstChild("Gun") or character:FindFirstChild("Gun") then
				task.delay(0.8, function()
					local g = Workspace:FindFirstChild("GunDrop", true)
					if g then gunDropped(g) end
				end)
			end
		end)
	end
	local function hookPlayer(pl)
		if pl == LocalPlayer then return end
		if pl.Character then task.spawn(watchDeath, pl, pl.Character) end
		pl.CharacterAdded:Connect(function(c) watchDeath(pl, c) end)
	end
	for _, pl in ipairs(Players:GetPlayers()) do hookPlayer(pl) end
	Players.PlayerAdded:Connect(hookPlayer)

	-- ----- UI -----
	local tab = LurimaLib.tabs["ESP"]
	local sec = tab:section({ name = "esp", side = "left" })
	sec:toggle({ name = "Enable ESP", default = false, callback = function(v)
		espOn = v
		if not v then
			if espConn then espConn:Disconnect() espConn = nil end
			task.delay(0.1, clearPlayers)
		else
			startEsp()
		end
		note(v and "ESP ON" or "ESP OFF")
	end })
	sec:toggle({ name = "Show Murderer", default = true, callback = function(v) show.Murderer = v end })
	sec:toggle({ name = "Show Sheriff", default = true, callback = function(v) show.Sheriff = v end })
	sec:toggle({ name = "Show Hero", default = true, callback = function(v) show.Hero = v end })
	sec:toggle({ name = "Show Innocents", default = true, callback = function(v) show.Innocent = v end })
	sec:toggle({ name = "Show Self", default = true, callback = function(v) show.Self = v end })
	local gsec = tab:section({ name = "gun / colors", side = "right" })
	gsec:toggle({ name = "Dropped Gun ESP", default = true, callback = function(v)
		gunEsp = v
		if not v then clearGun() end
		note(v and "Gun ESP ON" or "Gun ESP OFF")
	end })
	gsec:color({ name = "Murderer Color", default = colors.Murderer, callback = function(c) colors.Murderer = c end })
	gsec:color({ name = "Sheriff Color", default = colors.Sheriff, callback = function(c) colors.Sheriff = c end })
	gsec:color({ name = "Hero Color", default = colors.Hero, callback = function(c) colors.Hero = c end })
	gsec:color({ name = "Innocent Color", default = colors.Innocent, callback = function(c) colors.Innocent = c end })
end

end)
if not __ok2 then warn("[Lurima] ESP: " .. tostring(__err2)) end

local __ok3, __err3 = pcall(function()
-- ===== Visual: Jump Circles (Crack Hub) =====
do
	local LocalPlayer = game:GetService("Players").LocalPlayer
	local ACCENT = Color3.fromRGB(168, 85, 247)
	local JC_IMAGES = {
		["Anti coch"] = "rbxassetid://88780097731670",
		["Variant 1"] = "rbxassetid://117531140240025",
		["Variant 2"] = "rbxassetid://131999592540959",
		["Variant 3"] = "rbxassetid://91662607192874",
		["Variant 4"] = "rbxassetid://102473000557286",
	}
	local JC_LIST = { "Anti coch", "Variant 1", "Variant 2", "Variant 3", "Variant 4" }

	local V = {
		JumpCircles = true,
		Style = "Variant 1",
		When = "Jump",
		Size = 6,
		Speed = 5,
		Transparency = 0,
		Spin = true,
		Rainbow = false,
		Color = ACCENT,
	}

	local JCFolder = Instance.new("Folder")
	JCFolder.Name = "CrackHubJumpCircles"
	JCFolder.Parent = workspace

	local jcRay = RaycastParams.new()
	jcRay.FilterType = Enum.RaycastFilterType.Exclude

	local function SpawnCircle(hrp)
		if not hrp or not hrp.Parent then return end
		local char = hrp.Parent
		jcRay.FilterDescendantsInstances = { char, JCFolder }


		local hit = workspace:Raycast(hrp.Position, Vector3.new(0, -12, 0), jcRay)
		local pos, normal
		if hit then
			pos, normal = hit.Position, hit.Normal
		else
			local hum = char:FindFirstChildOfClass("Humanoid")
			pos = hrp.Position - Vector3.new(0, hrp.Size.Y / 2 + (hum and hum.HipHeight or 2), 0)
			normal = Vector3.yAxis
		end


		local fwd = Vector3.zAxis - normal * normal:Dot(Vector3.zAxis)
		if fwd.Magnitude < 0.01 then fwd = Vector3.xAxis - normal * normal:Dot(Vector3.xAxis) end
		local base = pos + normal * 0.06
		local cf = CFrame.lookAt(base, base + fwd.Unit, normal)

		local part = Instance.new("Part")
		part.Name = "JumpCircle"
		part.Anchored = true
		part.CanCollide = false
		part.CanQuery = false
		part.CanTouch = false
		part.CastShadow = false
		part.Transparency = 1
		part.Size = Vector3.new(0.001, 0.001, 0.001)
		part.CFrame = cf
		part.Parent = JCFolder

		local dur = 3 / math.max(V.Speed, 0.1)
		local diameter = V.Size * 2
		local alpha = math.clamp(V.Transparency, 0, 1)
		local sizes, fades = {}, {}
		for i = 0, 10 do
			local t = i / 10
			table.insert(sizes, NumberSequenceKeypoint.new(t, 0.4 + (diameter - 0.4) * (1 - (1 - t) ^ 5)))
			table.insert(fades, NumberSequenceKeypoint.new(t, alpha + (1 - alpha) * t * t))
		end
		local emitter = Instance.new("ParticleEmitter")
		emitter.Name = "JumpCircleSprite"
		emitter.Enabled = false
		emitter.Rate = 0
		emitter.Texture = JC_IMAGES[V.Style] or JC_IMAGES["Variant 1"]
		emitter.Color = ColorSequence.new(V.Rainbow and Color3.fromHSV((os.clock() * 0.25) % 1, 0.8, 1) or V.Color)
		emitter.LightEmission = 1
		emitter.LightInfluence = 0
		emitter.Brightness = 1
		emitter.Lifetime = NumberRange.new(dur)
		emitter.Size = NumberSequence.new(sizes)
		emitter.Transparency = NumberSequence.new(fades)
		emitter.Orientation = Enum.ParticleOrientation.VelocityPerpendicular
		emitter.EmissionDirection = Enum.NormalId.Top
		emitter.Speed = NumberRange.new(0.001)
		emitter.SpreadAngle = Vector2.zero
		emitter.Acceleration = Vector3.zero
		emitter.Drag = 0
		emitter.VelocityInheritance = 0
		emitter.LockedToPart = true
		emitter.Rotation = NumberRange.new(0)
		emitter.RotSpeed = NumberRange.new(V.Spin and 180 / dur or 0)
		emitter.Parent = part
		emitter:Emit(1)

		task.delay(dur + 0.05, function() part:Destroy() end)
	end


	local JCState = { Conns = {}, CharConn = nil }
	local function HookJumpCircles(char)
		if JCState.CharConn then JCState.CharConn:Disconnect() end
		local hum = char:WaitForChild("Humanoid", 10)
		if not hum then return end
		JCState.CharConn = hum.StateChanged:Connect(function(_, new)
			if not V.JumpCircles then return end
			local hrp = char:FindFirstChild("HumanoidRootPart")
			if new == Enum.HumanoidStateType.Jumping and V.When ~= "Landing" then
				SpawnCircle(hrp)
			elseif new == Enum.HumanoidStateType.Landed and V.When ~= "Jump" then
				SpawnCircle(hrp)
			end
		end)
	end
	table.insert(JCState.Conns, LocalPlayer.CharacterAdded:Connect(HookJumpCircles))
	if LocalPlayer.Character then task.spawn(HookJumpCircles, LocalPlayer.Character) end

	local jc = LurimaLib.tabs["Visual"]:section({ name = "jump circles", side = "right" })
	jc:toggle({ name = "Jump Circles", default = V.JumpCircles, callback = function(v) V.JumpCircles = v end })
	jc:combo({ name = "Ring style", list = JC_LIST, default = V.Style, callback = function(v) V.Style = v end })
	jc:combo({ name = "When", list = { "Jump", "Landing", "Both" }, default = V.When, callback = function(v) V.When = v end })
	jc:slider({ name = "Size", min = 1, max = 20, default = V.Size, step = 0.5, suffix = " st", callback = function(v) V.Size = v end })
	jc:slider({ name = "Speed", min = 1, max = 10, default = V.Speed, step = 0.5, callback = function(v) V.Speed = v end })
	jc:slider({ name = "Transparency", min = 0, max = 90, default = V.Transparency * 100, suffix = "%", callback = function(v) V.Transparency = v / 100 end })
	jc:color({ name = "Ring color", default = V.Color, callback = function(col) V.Color = col end })
	jc:toggle({ name = "Rainbow", default = V.Rainbow, callback = function(v) V.Rainbow = v end })
	jc:toggle({ name = "Spin", default = V.Spin, callback = function(v) V.Spin = v end })
	jc:button({ name = "Check", callback = function()
		local char = LocalPlayer.Character
		SpawnCircle(char and char:FindFirstChild("HumanoidRootPart"))
	end })
end

-- ===== Visual: Shahed drone with ACRO flight (Crack Hub) =====
do
	local function LPH_NO_VIRTUALIZE(f) return f end
	local CrackHubEnvironment = { sethiddenproperty = sethiddenproperty }
	local CrackHub = { Notify = function(_, o) o = o or {} LurimaLib:notify({ title = o.Title, text = o.Content, life = o.Duration }) end }
function CrackHub.InstallWeapons(Window, FunTab)
    local Players = game:GetService("Players")
    local localPlayer = Players.LocalPlayer
    local RunService = game:GetService("RunService")
    local UserInputService = game:GetService("UserInputService")
    local TweenService = game:GetService("TweenService")
    local Lighting = game:GetService("Lighting")
    local sethiddenproperty = CrackHubEnvironment.sethiddenproperty or sethiddenproperty
    local flag, flag4 = false, false
    local tbl2, created, tbl7, controls = {}, {}, {}, {}
    local tbl17 = {antiFling = false}
    local tbl29 = {real = nil, pause = 0, on = false}
    local tbl28, tbl = {}, {fling = 0}
    local color9 = Color3.fromRGB(255, 255, 255)
    local fn86, fn87, fn88, fn89, fn90, fn91
    fn87, fn89, fn90, fn91 = function() end, function() end, function() end, function() end
    local fn69, fn70, fn71, fn72, fn73, fn74
    local fn; fn = LPH_NO_VIRTUALIZE(function() return localPlayer.Character end)
    local function fn46()
        local character = fn()
        return character and character:FindFirstChildOfClass("Humanoid")
    end
    local function fn75(title, message)
        if not flag then
            CrackHub:Notify({Title = title, Content = tostring(message), Duration = 5})
        end
    end
    local fn3; fn3 = LPH_NO_VIRTUALIZE(function(signal, callback)
        local connection = signal:Connect(function(...)
            if not flag then callback(...) end
        end)
        table.insert(tbl2, connection)
        if flag then connection:Disconnect() end
        return connection
    end)
    local fn5; fn5 = LPH_NO_VIRTUALIZE(function(callback, ...)
        local args = table.pack(...)
        return task.spawn(function()
            if not flag then callback(table.unpack(args, 1, args.n)) end
        end)
    end)
local __store_list; __store_list = LPH_NO_VIRTUALIZE(function(t, start, ...)
    for i = 1, select("#", ...) do
        t[start + i - 1] = (select(i, ...))
    end
end)
local v7 = (function()
    local tbl5 = {
        preset = "Normal",
        intensity = 1,
        flashes = true,
        smoke = true,
        glow = true,
        weaponVolume = 1,
        abilityVolume = 1,
        controls = {},
        mobile = {up = false, down = false, boost = false},
        mobileButtons = true,
        desktopButtons = false,
        mobileScale = 1,
    }

    local obj = setmetatable({}, {__mode = "k"})

    local function fn6(arg)
        local parent = arg

        for i = 1, 12 do
            if not parent then
                break
            end

            if parent.Name:find("CrackHub", 1, true) or parent.Name:find("Homelander", 1, true) then
                return true
            end
            parent = parent.Parent
        end

        return false
    end

    local function fn7(arg)
        local parent = arg

        for i = 1, 12 do
            if not parent then
                break
            end
            local name = parent.Name
            if name:find("AK", 1, true) or name:find("RPG", 1, true) or name:find("Grenade", 1, true) or name:find("Shahed", 1, true) or name:find("Drone", 1, true) then
                return true
            end
            parent = parent.Parent
        end

        return false
    end

    local function fn8(arg, arg2)
        local tbl6 = {}

        if arg:IsA("Sound") then
            local volume = arg2.base.Volume
            local weapon = arg2.weapon
            local weaponVolume = weapon and tbl5.weaponVolume or tbl5.abilityVolume
            tbl6.Volume = volume * weaponVolume
        elseif arg:IsA("ParticleEmitter") then
            tbl6.Rate = arg2.base.Rate * tbl5.intensity
            local enabled = arg2.base.Enabled
            local enabled2 = enabled and tbl5.intensity > 0

            if enabled2 then
                local smoke = tbl5.smoke
                enabled2 = smoke

                if not smoke then
                    if arg.Texture:find("smoke", 1, true) then
                        enabled2 = false
                    else
                        enabled2 = true
                    end
                end
            end

            tbl6.Enabled = enabled2
        elseif arg:IsA("Light") then
            local glow = tbl5.glow
            local brightness = glow and arg2.base.Brightness * tbl5.intensity or 0
            tbl6.Brightness = brightness
        elseif not arg:IsA("Beam") and not arg:IsA("Trail") then
            if arg:IsA("ColorCorrectionEffect") then
                local enabled = arg2.base.Enabled
                local flashes = enabled and tbl5.flashes
                tbl6.Enabled = flashes
            elseif arg:IsA("BasePart") then
                local flashes = tbl5.flashes
                local transparency = flashes and arg2.base.Transparency or 1
                tbl6.Transparency = transparency
            end
        else
            local enabled = arg2.base.Enabled
            local enabled2 = enabled

            if enabled then
                local glow = tbl5.glow
                enabled2 = glow

                if not glow then
                    if arg.Name:find("Glow", 1, true) then
                        enabled2 = false
                    else
                        enabled2 = true
                    end
                end
            end

            if enabled2 then
                enabled2 = tbl5.intensity > 0
            end

            tbl6.Enabled = enabled2
        end

        arg2.busy = true
        local v7, v8, v9 = pairs(tbl6)
        local v10, v11 = v7(v8, v9)

        if v10 ~= nil then
            local v12 = v10
            local v13 = v11
            local v14 = v10

            while true do
                arg2.applied[v12] = v13

                pcall(function()
                    arg[v12] = v13
                end)

                local v15, v16 = v7(v8, v14)
                if v15 == nil then
                    break
                end
                v12 = v15
                v13 = v16
                v14 = v15
            end
        end

        arg2.busy = false
    end

    tbl5.register = function(arg)
        if obj[arg] or not fn6(arg) then
            return
        end
        local tbl6 = nil

        if arg:IsA("Sound") then
            tbl6 = {"Volume"}
        elseif arg:IsA("ParticleEmitter") then
            tbl6 = {"Rate", "Enabled"}
        elseif arg:IsA("Light") then
            tbl6 = {"Brightness"}
        elseif not arg:IsA("Beam") and not arg:IsA("Trail") then
            if arg:IsA("ColorCorrectionEffect") and arg.Name:find("Flash", 1, true) then
                tbl6 = {"Enabled"}
            elseif arg:IsA("BasePart") and arg.Name:find("Flash", 1, true) then
                tbl6 = {"Transparency"}
            end
        else
            tbl6 = {"Enabled"}
        end

        if not tbl6 then
            return
        end
        local tbl7 = {base = {}, applied = {}, weapon = fn7(arg)}
        obj[arg] = tbl7

        for i, v7 in ipairs(tbl6) do
            tbl7.base[v7] = arg[v7]

            fn3(arg:GetPropertyChangedSignal(v7), function()
                local v8 = arg[v7]
                if tbl7.busy or v8 == tbl7.applied[v7] then
                    return
                end
                tbl7.base[v7] = v8
                fn8(arg, tbl7)
            end)
        end

        arg.Destroying:Once(function()
            obj[arg] = nil
        end)

        fn8(arg, tbl7)
    end

    tbl5.refresh = function()
        for k, v7 in pairs(obj) do
            if k.Parent then
                fn8(k, v7)
            end
        end
    end

    tbl5.restore = function()
        local v7, v8, v9 = pairs(obj)
        local v10 = v9
        local v11 = v7
        local v12 = v8

        while true do
            local v13, v14 = v11(v12, v10)
            if v13 == nil then
                break
            end
            v14.busy = true

            for k, v15 in pairs(v14.base) do
                pcall(function()
                    v13[k] = v15
                end)
            end

            v10 = v13
        end

        table.clear(obj)
    end

    return tbl5
end)()

    local fn6; fn6 = LPH_NO_VIRTUALIZE(function(className, properties)
        if flag then error("CrackHub weapons have been unloaded", 0) end
        local object = Instance.new(className)
        table.insert(created, object)
        local parent = properties.Parent
        for key, value in pairs(properties) do
            if key ~= "Parent" and key ~= "Localize" then object[key] = value end
        end
        object.Parent = parent
        v7.register(object)
        return object
    end)
local fn10; fn10 = LPH_NO_VIRTUALIZE(function(arg, arg2, arg3, arg4, arg5)
    local create = TweenService.Create
    local tweenInfo = TweenInfo.new
    local quad = arg5 or Enum.EasingStyle.Quad
    local out = arg4 or Enum.EasingDirection.Out
    local v8 = create(TweenService, arg, tweenInfo(arg2, quad, out), arg3)
    v8:Play()
    return v8
end)
    local obj3 = setmetatable({}, {__mode = "k"})
    local tbl18 = {}
    local tbl19 = {}
    local tbl20 = {}
    local v15 = nil
    local v16 = nil
    local v17 = nil
    local n7 = 0

    local fn48; fn48 = LPH_NO_VIRTUALIZE(function(arg, arg2)
        if arg2.applied and arg.Parent and not arg.CanCollide then
            pcall(LPH_NO_VIRTUALIZE(function()
                arg.CanCollide = arg2.collide
            end))
        end

        arg2.applied = false
    end)

    local function fn49(arg)
        local v18 = tbl19[arg]

        if v18 then
            for i, v19 in ipairs(v18) do
                v19:Disconnect()
            end

            tbl19[arg] = nil
        end

        for k, v19 in pairs(obj3) do
            if v19.character == arg then
                fn48(k, v19)
                obj3[k] = nil
            end
        end
    end

    local fn50; fn50 = LPH_NO_VIRTUALIZE(function(arg)
        local flag6 = arg == localPlayer.Character or arg == fn()
        return flag6
    end)

    local function fn51(arg, arg2)
        if not tbl17.antiFling or not arg:IsA("BasePart") or fn50(arg2) then
            return
        end
        local v18 = obj3[arg]
        local v19 = v18

        if not v18 then
            local tbl21 = {
                character = arg2,
                collide = arg.CanCollide,
                applied = false,
            }

            v19 = tbl21
            obj3[arg] = tbl21
        end

        if tbl.fling == 0 then
            if not v19.applied then
                v19.collide = arg.CanCollide
                v19.applied = true
            end

            arg.CanCollide = false
        end
    end

    local function fn52(arg)
        if not arg or fn50(arg) or tbl19[arg] then
            return
        end
        local tbl21 = {}
        tbl19[arg] = tbl21

        for i, descendant in ipairs(arg:GetDescendants()) do
            fn51(descendant, arg)
        end

        tbl21[#tbl21 + 1] = fn3(arg.DescendantAdded, function(arg2)
            fn51(arg2, arg)
        end)

        tbl21[#tbl21 + 1] = fn3(arg.DescendantRemoving, function(arg2)
            local v18 = obj3[arg2]

            if v18 then
                fn48(arg2, v18)
                obj3[arg2] = nil
            end
        end)

        tbl21[#tbl21 + 1] = fn3(arg.AncestryChanged, function(arg2, arg3)
            if not arg3 then
                fn49(arg)
            end
        end)
    end

    local function fn53(arg, character)
        if arg.character then
            fn49(arg.character)
        end

        arg.character = character

        if tbl17.antiFling then
            fn52(character)
        end
    end

    local function fn54(arg)
        if arg == localPlayer or tbl18[arg] then
            return
        end
        local tbl21 = {}
        tbl18[arg] = tbl21

        tbl21.added = fn3(arg.CharacterAdded, function(arg2)
            fn53(tbl21, arg2)
        end)

        tbl21.removing = fn3(arg.CharacterRemoving, function(arg2)
            if tbl21.character == arg2 then
                fn53(tbl21, nil)
            end
        end)

        fn53(tbl21, arg.Character)
    end

    local fn55; fn55 = LPH_NO_VIRTUALIZE(function()
        local v18 = fn()
        local humanoidRootPart = v18 and v18:FindFirstChild("HumanoidRootPart")
        local humanoid = v18 and v18:FindFirstChildOfClass("Humanoid")

        if humanoidRootPart ~= v17 then
            v17 = humanoidRootPart
            n7 = 0
        end

        if tbl17.antiFling and tbl.fling <= 0 and tbl.spoofRoot ~= humanoidRootPart and (not tbl.exempt or not tbl.exempt()) then
            if not humanoidRootPart or not humanoid or humanoid.Health <= 0 or humanoidRootPart.Anchored then
                return
            end
            local assemblyLinearVelocity = humanoidRootPart.AssemblyLinearVelocity
            local assemblyAngularVelocity = humanoidRootPart.AssemblyAngularVelocity
            local magnitude = Vector3.new(assemblyLinearVelocity.X, 0, assemblyLinearVelocity.Z).Magnitude
            local max = math.max
            local flyLimit = tbl17.flyLimit
            local n8 = flyLimit or 0
            local v19 = max(300, n8 * 2 + 40, humanoid.WalkSpeed * 2 + 80)
            local flag6 = v19 < magnitude

            if not flag6 then
                local n9 = math.abs(assemblyLinearVelocity.Y)
                flag6 = math.max(600, v19) < n9
            end

            if not flag6 then
                flag6 = assemblyAngularVelocity.Magnitude > 100
            end

            if flag6 then
                n7 = os.clock() + 0.15
            end

            if flag6 or os.clock() < n7 then
                local vector = Vector3.zero
                humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
                humanoidRootPart.AssemblyAngularVelocity = vector
            end

            return
        end

        n7 = 0
    end)

    local fn56; fn56 = LPH_NO_VIRTUALIZE(function()
        for k, v18 in pairs(obj3) do
            if k.Parent then
                if tbl.fling <= 0 and not fn50(v18.character) then
                    if not v18.applied then
                        v18.collide = k.CanCollide
                        v18.applied = true
                    end

                    if k.CanCollide then
                        k.CanCollide = false
                    end
                else
                    fn48(k, v18)
                end
            else
                obj3[k] = nil
            end
        end

        fn55()
    end)

    local function fn57()
        tbl17.antiFling = false

        if v15 then
            v15:Disconnect()
            v15 = nil
        end

        if v16 then
            v16:Disconnect()
            v16 = nil
        end

        for i, v18 in ipairs(tbl20) do
            v18:Disconnect()
        end

        table.clear(tbl20)

        for k, v18 in pairs(tbl18) do
            v18.added:Disconnect()
            v18.removing:Disconnect()
            tbl18[k] = nil
        end

        local tbl21 = {}

        for k in pairs(tbl19) do
            tbl21[#tbl21 + 1] = k
        end

        for i, v18 in ipairs(tbl21) do
            fn49(v18)
        end

        for k, v18 in pairs(obj3) do
            fn48(k, v18)
        end

        table.clear(obj3)
        v17 = nil
        n7 = 0
    end

    local function fn58()
        if flag then
            return
        end
        tbl17.antiFling = true
        if v15 then
            return
        end

        for i, player in ipairs(Players:GetPlayers()) do
            fn54(player)
        end

        for i, descendant in ipairs(workspace:GetDescendants()) do
            if descendant:IsA("Humanoid") and descendant.Parent:IsA("Model") then
                fn52(descendant.Parent)
            end
        end

        tbl20[#tbl20 + 1] = fn3(workspace.DescendantAdded, function(arg)
            if arg:IsA("Humanoid") and arg.Parent and arg.Parent:IsA("Model") then
                fn52(arg.Parent)
            end
        end)

        tbl20[#tbl20 + 1] = fn3(Players.PlayerAdded, fn54)

        tbl20[#tbl20 + 1] = fn3(Players.PlayerRemoving, function(arg)
            local v18 = tbl18[arg]
            if not v18 then
                return
            end
            fn53(v18, nil)
            v18.added:Disconnect()
            v18.removing:Disconnect()
            tbl18[arg] = nil
        end)

        v15 = fn3(RunService.PreSimulation, fn56)
        v16 = fn3(RunService.Heartbeat, fn55)
        fn56()
    end

    tbl.anti = {
        step = fn56,
        damp = fn55,
        enable = fn58,
        disable = fn57,
        parts = obj3,
    }

    -- A dedicated transparent layer keeps the original drone HUD independent
    -- of the menu's Visible state.
    local ScreenGui = fn6("ScreenGui", {
        Name = "CrackHubWeaponsHUD", ResetOnSpawn = false,
        IgnoreGuiInset = true, DisplayOrder = Window.Gui.DisplayOrder + 1,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling, Parent = Window.Gui.Parent,
    })
    pcall(function()
        ScreenGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
        ScreenGui.ClipToDeviceSafeArea = true
    end)
    local Weapons = {tab = FunTab, groups = {}, name = "Weapons"}
    local function fn39(group, label) return group.name .. "/" .. label end
    local function fn32(key, value)
        tbl7[key] = value
        local control = controls[key]
        if control then control.Set(value) end
    end
    local function fn28(parent, title, tabName)
        local group = {name = title, native = parent.tab:AddGroup(title, true)}
        parent.groups[tabName] = group.native
        function group:Button(label, description, callback)
            return self.native:AddButton({Name = label, ToolTip = description,
                Callback = function() if not flag then return callback() end end})
        end
        function group:Segmented(label, options, default, callback, validate)
            local key = fn39(self, label)
            local control, native = {}, nil
            local value = default
            local function set(nextValue)
                if flag or not table.find(options, nextValue) then return end
                if validate and not validate(nextValue) then
                    native:Set(value, true)
                    return
                end
                value, tbl7[key] = nextValue, nextValue
                native:Set(nextValue, true)
                callback(nextValue)
            end
            native = self.native:AddDropdown({Name = label, Options = options,
                Default = default, Flag = "CrackHubWeapons/" .. key, Callback = set})
            control.Get = function() return value end
            control.Set = set
            controls[key], tbl7[key] = control, default
            return control
        end
        function group:Slider(label, minimum, maximum, default, callback, format)
            return self.native:AddSlider({Name = label, Min = minimum, Max = maximum,
                Default = default, Increment = 1, Flag = "CrackHubWeapons/" .. fn39(self, label),
                Format = format,
                Callback = function(value) if not flag then callback(value) end end})
        end
        return group
    end
            fn70 = LPH_NO_VIRTUALIZE(function(arg, arg2)
                local character = arg and (arg == localPlayer and fn() or arg.Character)
                local backpack = arg and arg:FindFirstChildOfClass("Backpack")
                local v21 = character and character:FindFirstChild(arg2) or backpack and backpack:FindFirstChild(arg2)
                return v21
            end)

            fn71 = LPH_NO_VIRTUALIZE(function(arg)
                local character = arg and (arg == localPlayer and fn() or arg.Character)
                local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
                local humanoid = character and character:FindFirstChildOfClass("Humanoid")
                if humanoidRootPart and humanoid and humanoid.Health > 0 then
                    return humanoidRootPart, humanoid, character
                end
            end)

            local v21 = nil
            local v22 = nil
            local n13 = nil
            local v23 = nil

            fn72 = LPH_NO_VIRTUALIZE(function(arg)
                local now4 = os.clock()

                if not v23 or now4 - v23 > 1 or not v21 or not v21.Parent then
                    v23 = now4
                    local lobby = workspace:FindFirstChild("Lobby")
                    local regularLobby = lobby or workspace:FindFirstChild("RegularLobby")
                    v21 = regularLobby
                    v22 = nil
                    n13 = nil

                    if v21 then
                        local ok, result, result2 = pcall(v21.GetBoundingBox, v21)

                        if ok then
                            v22 = result
                            n13 = result2 / 2 + Vector3.new(10, 30, 10)
                        end
                    end
                end

                if not v22 then
                    return false
                end
                local v24 = v22:PointToObjectSpace(arg)
                local flag11 = math.abs(v24.X) <= n13.X and math.abs(v24.Y) <= n13.Y and math.abs(v24.Z) <= n13.Z
                return flag11
            end)

            tbl29 = {real = nil, pause = 0, on = false}

            fn73 = function(arg)
                if tbl.releaseFarm then
                    tbl.releaseFarm()
                end

                if tbl29.restoreInvisible then
                    tbl29.restoreInvisible()
                end

                if tbl29.real and arg and arg.Parent then
                    arg.CFrame = tbl29.real
                end

                tbl29.real = nil
                tbl29.pause = tbl29.pause + 1
            end

            fn74 = LPH_NO_VIRTUALIZE(function()
                tbl29.pause = math.max(0, tbl29.pause - 1)
            end)

    -- The donor's knife-impact backend, without its unrelated combat UI.
    -- No proxy-character mode is installed by this weapons-only transfer.
    local function fn83(callback) return callback() end
    local murder = (function()
    local localPlayer2, Players3 = localPlayer, Players
            local function fn113()
                local v28 = fn()

                if v28 then
                    local knife = v28:FindFirstChild("Knife")
                    if knife then
                        return knife, true
                    end
                end

                local backpack = localPlayer2:FindFirstChildOfClass("Backpack")

                if backpack then
                    local knife = backpack:FindFirstChild("Knife")
                    if knife then
                        return knife, false
                    end
                end

                return nil, false
            end

            local function fn114()
                local v28, v29 = fn113()
                if not v28 then
                    return nil
                end

                if v29 then
                    return v28
                end
                local v30 = fn()
                local humanoid = v30 and fn():FindFirstChildOfClass("Humanoid")

                if humanoid then
                    pcall(function()
                        humanoid:EquipTool(v28)
                    end)
                end

                return nil
            end

            local function fn115(arg)
                local events = arg:FindFirstChild("Events")
                local knifeStabbed = events and events:FindFirstChild("KnifeStabbed")

                if knifeStabbed then
                    pcall(function()
                        fn83(function()
                            knifeStabbed:FireServer()
                        end, nil, true)
                    end)
                end
            end

            local function fn116(arg, arg2)
                local events = arg:FindFirstChild("Events")
                local handleTouched = events and events:FindFirstChild("HandleTouched")

                if handleTouched then
                    pcall(function()
                        fn83(function()
                            handleTouched:FireServer(arg2)
                        end, arg2.CFrame, true)
                    end)
                end
            end

return {
                kill = function(arg)
                    local v28, v29 = fn113()
                    if not v28 then
                        fn75("Kill All", "you're not the murderer")
                        return false
                    end

                    if not v29 then
                        local v30 = fn46()

                        if v30 then
                            pcall(v30.EquipTool, v30, v28)
                        end
                    end

                    fn115(v28)
                    local v30 = ipairs
                    local players = arg or Players3:GetPlayers()

                    for k, player in v30(players) do
                        if player ~= localPlayer2 and player.Character then
                            local humanoid = player.Character:FindFirstChildOfClass("Humanoid")
                            local humanoidRootPart = player.Character:FindFirstChild("HumanoidRootPart")
                            local head = humanoidRootPart or player.Character:FindFirstChild("Head")

                            if humanoid and humanoid.Health > 0 and head then
                                fn116(v28, head)
                            end
                        end
                    end

                    return true
                end,

}
end)()
        fn69 = function(arg)
            if murder then
                murder.kill({arg})
            end
        end

        tbl28.killing = function()
            return false
        end

        tbl28.kill = function(arg, arg2)
            if not murder or arg2 and arg2() then
                return
            end
            local tbl48 = {}

            for i, v26 in ipairs(arg) do
                if v26.player and (v26.currentCharacter and v26.currentCharacter() or v26.player.Character) == v26.character then
                    tbl48[#tbl48 + 1] = v26.player
                end
            end

            murder.kill(tbl48)
        end
        do
            local tbl30 = {
                autoSheriff = false,
                busy = false,
                cancel = false,
                nextScan = 0,
                autoCharacter = nil,
                autoReadyAt = 0,
            }

            local obj4 = setmetatable({}, {__mode = "k"})

            local v21 = (function()
                local obj5 = setmetatable({}, {__mode = "k"})

                local tbl31 = {
                    get = function(arg, arg2)
                        local v21 = obj5[arg]
                        if not v21 or v21.character == arg2 then
                            return v21
                        end
                        obj5[arg] = nil
                        return nil
                    end,
                }

                tbl31.blocked = function(arg, arg2, arg3)
                    local v21 = tbl31.get(arg, arg2)
                    local flag7 = v21 ~= nil

                    if flag7 then
                        local now = arg3 or os.clock()
                        flag7 = now < v21.retryAt
                    end

                    return flag7
                end

                tbl31.result = function(arg, character, arg2, arg3, arg4)
                    if not arg2 then
                        if not arg3 then
                            return false
                        end
                        local v21 = tbl31.get(arg, character)
                        local v22 = v21

                        if not v21 then
                            local tbl32 = {}
                            v22 = tbl32
                            tbl32.character = character
                            tbl32.failures = 0
                        end

                        v22.failures = v22.failures + 1
                        local now = arg4 or os.clock()
                        local n9 = v22.failures >= 2 and 90 or 5
                        v22.retryAt = now + n9
                        local resisted = v22.failures >= 2
                        v22.resisted = resisted
                        obj5[arg] = v22
                        local flag7 = v22.failures == 2
                        return flag7
                    end

                    obj5[arg] = nil
                    return false
                end

                tbl31.forget = function(arg)
                    obj5[arg] = nil
                end

                tbl31.clear = function()
                    table.clear(obj5)
                end

                return tbl31
            end)()

            local tbl31 = {}
            local n9 = -math.huge
            local flag7 = false
            local v22 = nil

            local function fn92()
                local ReplicatedStorage = game:GetService("ReplicatedStorage")
                local modules = ReplicatedStorage:FindFirstChild("Modules")
                local currentRoundClient = modules and modules:FindFirstChild("CurrentRoundClient")

                local ok, result = pcall(function()
                    local module = currentRoundClient and require(currentRoundClient)
                    local playerData = type(module) == "table" and module.PlayerData or nil
                    return playerData
                end)

                local v23 = result

                if not ok or type(result) ~= "table" then
                    if os.clock() - n9 < 0.5 then
                        return
                    end
                    n9 = os.clock()
                    tbl31 = {}
                    flag7 = false
                    local getPlayerData = ReplicatedStorage:FindFirstChild("GetPlayerData", true)
                    if not getPlayerData or not getPlayerData:IsA("RemoteFunction") then
                        return
                    end
                    local ok2, result2 = pcall(getPlayerData.InvokeServer, getPlayerData)
                    v23 = result2
                    if not ok2 or type(result2) ~= "table" then
                        return
                    end
                end

                local tbl32 = {}

                for k, v24 in pairs(v23) do
                    if type(v24) == "table" and type(v24.Role) == "string" and not v24.Dead and not v24.Killed then
                        tbl32[k] = v24.Role
                    end
                end

                tbl31 = tbl32
                flag7 = true
            end

            local function fn93(arg, arg2)
                fn92()
                local v23 = tbl31[arg.Name]

                if not flag7 then
                    if arg2 == "Murderer" and fn70(arg, "Knife") then
                        return true
                    end

                    if arg2 == "Sheriff" and fn70(arg, "Gun") and not fn70(arg, "Knife") then
                        return true
                    end
                    return false
                end

                local flag8 = arg2 == "Murderer" and v23 == "Murderer" or arg2 == "Sheriff" and (v23 == "Sheriff" or v23 == "Hero")
                return flag8
            end

            local function fn94(arg)
                fn92()

                for i, player in ipairs(Players:GetPlayers()) do
                    if player ~= localPlayer and fn93(player, arg) then
                        local character = player.Character
                        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
                        local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
                        if humanoid and humanoid.Health > 0 and humanoidRootPart then
                            return player
                        end
                    end
                end
            end

            local function fn95(arg, arg2)
                local Part2 = fn6("Part", {
                    Name = "CrackHubFlingImpact",
                    Anchored = true,
                    CanCollide = false,
                    CanQuery = false,
                    CanTouch = false,
                    CastShadow = false,
                    Material = Enum.Material.Neon,
                    Color = arg2,
                    Transparency = 0.15,
                    Shape = Enum.PartType.Cylinder,
                    Size = Vector3.new(0.12, 1, 1),
                    CFrame = CFrame.new(arg) * CFrame.Angles(0, 0, math.pi / 2),
                    Parent = workspace,
                })

                fn10(Part2, 0.45, {Size = Vector3.new(0.12, 14, 14), Transparency = 1}, Enum.EasingDirection.Out, Enum.EasingStyle.Quint)
                game:GetService("Debris"):AddItem(Part2, 0.5)
            end

            local function fn96(arg, arg2, arg3, arg4)
                if not tbl30.busy then
                    local v23 = fn()
                    local humanoid = v23 and v23:FindFirstChildOfClass("Humanoid")
                    local humanoidRootPart = v23 and v23:FindFirstChild("HumanoidRootPart")
                    local character = arg and arg.Character
                    local humanoid2 = character and character:FindFirstChildOfClass("Humanoid")
                    local humanoidRootPart2 = character and character:FindFirstChild("HumanoidRootPart")

                    if humanoidRootPart and humanoid and humanoid.Health > 0 and humanoidRootPart2 and humanoid2 and humanoid2.Health > 0 then
                        if not humanoid2.Sit then
                            if arg4 and (arg4.cancelled and arg4.cancelled() or arg4.requireRole and not fn93(arg, arg4.requireRole)) then
                                return false
                            end

                            if not v21.blocked(arg, character) then
                                tbl30.busy = true
                                tbl30.cancel = false

                                if tbl.releaseFarm then
                                    tbl.releaseFarm()
                                end

                                local on = tbl29.on
                                local force = on or tbl29.force

                                if force then
                                    fn73(humanoidRootPart)
                                end

                                local pivot = v23:GetPivot()
                                local autoRotate = humanoid.AutoRotate
                                local fallenPartsDestroyHeight = workspace.FallenPartsDestroyHeight
                                local stateEnabled = humanoid:GetStateEnabled(Enum.HumanoidStateType.Seated)
                                local flag8 = false
                                local flag9 = false
                                local color12 = arg2 == "Sheriff" and Color3.fromRGB(70, 150, 255) or Color3.fromRGB(255, 70, 70)

                                local Highlight = fn6("Highlight", {
                                    Name = "CrackHubFlingTarget",
                                    Adornee = character,
                                    DepthMode = Enum.HighlightDepthMode.AlwaysOnTop,
                                    FillColor = color12,
                                    FillTransparency = 0.65,
                                    OutlineColor = color9,
                                    OutlineTransparency = 0,
                                    Parent = character,
                                })

                                local BillboardGui = fn6("BillboardGui", {
                                    Name = "CrackHubFlingMarker",
                                    Adornee = humanoidRootPart2,
                                    AlwaysOnTop = true,
                                    Size = UDim2.fromOffset(150, 30),
                                    StudsOffset = Vector3.new(0, 3.5, 0),
                                    Parent = ScreenGui,
                                })

                                fn6("TextLabel", {
                                    Text = "FLINGING  ↓",
                                    Font = Enum.Font.GothamBlack,
                                    TextSize = 14,
                                    TextColor3 = color12,
                                    TextStrokeColor3 = Color3.new(),
                                    TextStrokeTransparency = 0.25,
                                    BackgroundTransparency = 1,
                                    Size = UDim2.fromScale(1, 1),
                                    Parent = BillboardGui,
                                })

                                local BodyVelocity = fn6("BodyVelocity", {
                                    Velocity = Vector3.zero,
                                    MaxForce = Vector3.new(9000000000, 9000000000, 9000000000),
                                    Parent = humanoidRootPart,
                                })

                                local flag10 = false
                                local fn97

                                fn97 = function()
                                    if flag10 then
                                        return
                                    end
                                    flag10 = true

                                    for i, v24 in ipairs({BodyVelocity, Highlight, BillboardGui}) do
                                        if v24 and v24.Parent then
                                            v24:Destroy()
                                        end
                                    end

                                    pcall(humanoid.SetStateEnabled, humanoid, Enum.HumanoidStateType.Seated, stateEnabled)

                                    if fn() == v23 and humanoidRootPart.Parent and humanoid.Health > 0 then
                                        pcall(function()
                                            for i = 1, 6 do
                                                v23:PivotTo(pivot * CFrame.new(0, 0.5, 0))

                                                for i2, child in ipairs(v23:GetChildren()) do
                                                    if child:IsA("BasePart") then
                                                        child.AssemblyLinearVelocity = Vector3.zero
                                                        child.AssemblyAngularVelocity = Vector3.zero
                                                    end
                                                end

                                                if (humanoidRootPart.Position - pivot.Position).Magnitude < 25 then
                                                    break
                                                end
                                                RunService.Heartbeat:Wait()
                                            end

                                            humanoid.AutoRotate = autoRotate
                                            humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
                                        end)
                                    end

                                    if flag8 then
                                        pcall(function()
                                            workspace.FallenPartsDestroyHeight = fallenPartsDestroyHeight
                                        end)
                                    end

                                    if flag9 then
                                        tbl.fling = math.max(0, tbl.fling - 1)
                                        flag9 = false
                                    end

                                    if not flag and tbl17.antiFling then
                                        tbl.anti.step()
                                    end

                                    if force then
                                        fn74()
                                    end

                                    tbl30.busy = false
                                    fn97 = nil
                                end

                                tbl.fling = tbl.fling + 1
                                flag9 = true
                                tbl.anti.step()

                                if arg4 and arg4.onStarted then
                                    arg4.onStarted(fn97)
                                end

                                humanoid.AutoRotate = false

                                flag8 = pcall(function()
                                    workspace.FallenPartsDestroyHeight = (0 / 0)
                                end)

                                if not flag8 then
                                    fn97()

                                    if arg3 then
                                        fn75("Role Fling", "executor cannot disable FallenPartsDestroyHeight")
                                    end

                                    return false
                                end

                                pcall(humanoid.SetStateEnabled, humanoid, Enum.HumanoidStateType.Seated, false)

                                pcall(function()
                                    if sethiddenproperty then
                                        sethiddenproperty(localPlayer, "SimulationRadius", math.huge)
                                    end
                                end)

                                local now = os.clock()

                                local function fn98()
                                    local cancel = tbl30.cancel
                                    local flag11 = cancel or flag

                                    if not flag11 then
                                        flag11 = arg4

                                        if arg4 then
                                            local cancelled = arg4.cancelled
                                            flag11 = cancelled and arg4.cancelled()

                                            if not flag11 then
                                                local requireRole = arg4.requireRole
                                                flag11 = requireRole

                                                if requireRole then
                                                    flag11 = arg.Character ~= character

                                                    if not flag11 then
                                                        if fn93(arg, arg4.requireRole) then
                                                            flag11 = false
                                                        else
                                                            flag11 = true
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end

                                    return flag11
                                end

                                local position = humanoidRootPart2.Position
                                local v24 = position
                                local flag11 = false
                                local n10 = 0
                                local head = humanoidRootPart2 or character:FindFirstChild("Head") or character:FindFirstChildWhichIsA("BasePart")

                                local function fn99()
                                    if not head.Parent then
                                        return false
                                    end
                                    position = head.Position
                                    local magnitude = (position - v24).Magnitude
                                    local magnitude2 = head.AssemblyLinearVelocity.Magnitude
                                    local flag12 = position.Y <= fallenPartsDestroyHeight + 30 or magnitude > 350 or magnitude > 120 and magnitude2 > 200
                                    return flag12
                                end

                                local function fn100(arg5, arg6)
                                    local cFrame = CFrame.new(head.Position) * arg5 * arg6
                                    humanoidRootPart.CFrame = cFrame
                                    v23:PivotTo(cFrame)

                                    if (humanoidRootPart.Position - head.Position).Magnitude <= 12 then
                                        n10 = n10 + 1
                                    end

                                    humanoidRootPart.Velocity = Vector3.new(90000000, 900000000, 90000000)
                                    humanoidRootPart.RotVelocity = Vector3.new(900000000, 900000000, 900000000)
                                end

                                local ok, result = pcall(function()
                                    local n11 = 0

                                    while os.clock() - now < 2 and not fn98() and humanoidRootPart.Parent and humanoid.Health > 0 and head.Parent and humanoid2.Health > 0 do
                                        if not fn99() then
                                            local magnitude = head.AssemblyLinearVelocity.Magnitude
                                            local n12 = n11 + 100
                                            n11 = n12
                                            local tbl32

                                            if magnitude < 50 then
                                                local n13 = humanoid2.MoveDirection * magnitude / 1.25
                                                local cframe = CFrame.Angles(math.rad(n12), 0, 0)

                                                tbl32 = {
                                                    {CFrame.new(0, 1.5, 0) + n13, cframe},
                                                    {CFrame.new(0, -1.5, 0) + n13, cframe},
                                                    {CFrame.new(0, 1.5, 0) + n13, cframe},
                                                    {CFrame.new(0, -1.5, 0) + n13, cframe},
                                                    {CFrame.new(0, 1.5, 0) + humanoid2.MoveDirection, cframe},
                                                    {CFrame.new(0, -1.5, 0) + humanoid2.MoveDirection, cframe},
                                                }
                                            else
                                                local cframe = CFrame.new()
                                                local cframe2 = CFrame.Angles(math.rad(90), 0, 0)

                                                tbl32 = {
                                                    {CFrame.new(0, 1.5, humanoid2.WalkSpeed), cframe2},
                                                    {CFrame.new(0, -1.5, -humanoid2.WalkSpeed), cframe},
                                                    {CFrame.new(0, 1.5, humanoid2.WalkSpeed), cframe2},
                                                    {CFrame.new(0, -1.5, 0), cframe2},
                                                    {CFrame.new(0, -1.5, 0), cframe},
                                                    {CFrame.new(0, -1.5, 0), cframe2},
                                                    {CFrame.new(0, -1.5, 0), cframe},
                                                }
                                            end

                                            for i, v25 in ipairs(tbl32) do
                                                if fn98() then
                                                    break
                                                end
                                                fn100(v25[1], v25[2])
                                                task.wait()

                                                if fn98() or fn99() then
                                                    local flag12

                                                    if fn98() then
                                                        flag12 = false
                                                    else
                                                        flag12 = true
                                                    end

                                                    flag11 = flag12
                                                    break
                                                end
                                            end

                                            if flag11 then
                                                break
                                            end
                                            continue
                                        end

                                        flag11 = true
                                        break
                                    end
                                end)

                                local flag12 = ok

                                if ok then
                                    if fn98() then
                                        flag12 = false
                                    else
                                        flag12 = true
                                    end
                                end

                                if flag12 then
                                    if flag then
                                        flag12 = false
                                    else
                                        flag12 = true
                                    end
                                end

                                if flag12 then
                                    flag12 = humanoid.Health > 0
                                end

                                if flag12 then
                                    flag12 = arg.Character == character
                                end

                                if flag12 then
                                    flag12 = humanoid2.Health > 0
                                end

                                if flag12 then
                                    flag12 = head.Parent ~= nil
                                end

                                if flag12 then
                                    flag12 = os.clock() - now >= 0.75
                                end

                                if flag12 then
                                    flag12 = n10 >= 8
                                end

                                local result2 = v21.result
                                local v25 = ok and flag11
                                local v26 = result2(arg, character, v25, flag12)
                                fn97()

                                if v26 then
                                    fn75("Role Fling", "possible AntiFling - target skipped for 90 seconds")
                                end

                                if ok and flag11 and position then
                                    fn95(position, color12)
                                end

                                if arg3 then
                                    if ok and flag11 then
                                        fn75("Fling " .. arg2, arg.DisplayName .. " flung down")
                                    elseif ok then
                                        fn75("Role Fling", "target resisted the fling")
                                    else
                                        fn75("Role Fling", "failed: " .. tostring(result))
                                    end
                                end

                                local v27 = ok and flag11
                                return v27
                            end

                            if arg3 then
                                fn75("Role Fling", "target resists fling - temporarily skipped")
                            end

                            return false
                        end

                        if arg3 then
                            fn75("Role Fling", arg.DisplayName .. " is sitting")
                        end

                        return false
                    end

                    if arg3 then
                        fn75("Role Fling", arg2:lower() .. " is not available")
                    end

                    return false
                end

                if arg3 then
                    fn75("Role Fling", "another fling is already running")
                end

                return false
            end

            local function fn97(arg, arg2)
                local v23 = fn94(arg)
                if v23 then
                    return fn96(v23, arg, arg2, {requireRole = arg}), v23
                end

                if arg2 then
                    fn75("Role Fling", arg:lower() .. " not found")
                end

                return false
            end

            fn86 = function(arg, arg2)
                local sheriff = fn93(arg, "Sheriff")
                local str2 = sheriff and "Sheriff"

                if not str2 then
                    local murderer = fn93(arg, "Murderer")
                    str2 = murderer and "Murderer" or "Player"
                end

                local silent = arg2 and arg2.silent
                local flag8

                if silent then
                    flag8 = false
                else
                    flag8 = true
                end

                return fn96(arg, str2, flag8, arg2)
            end

            fn87 = function()
                tbl30.autoSheriff = false
                tbl30.cancel = true

                if v22 then
                    v22()
                end

                v21.clear()
                table.clear(obj4)
            end;

            (function()
                local fn98; fn98 = LPH_NO_VIRTUALIZE(function(arg, arg2)
                    for i, descendant in ipairs(arg:GetDescendants()) do
                        if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                            local localTransparencyModifier = arg2 and 1 or 0
                            descendant.LocalTransparencyModifier = localTransparencyModifier
                        end
                    end
                end)

                local function fn99(arg, arg2, arg3)
                    local v23 = ipairs
                    local tbl32 = arg3 or {}

                    for k, v24 in v23(tbl32) do
                        if fn69 then
                            fn69(v24)
                        end
                    end
                end

                local fn100; fn100 = LPH_NO_VIRTUALIZE(function(arg, arg2, arg3)
                    local tbl32 = {}

                    for i, player in ipairs(Players:GetPlayers()) do
                        if player ~= localPlayer then
                            local v23 = fn71(player)
                            local flag8 = fn70(player, "Gun") ~= nil

                            if v23 and (arg3 or not fn72(v23.Position)) and (not arg or flag8) then
                                tbl32[#tbl32 + 1] = {
                                    p = player,
                                    gun = flag8,
                                    d = (v23.Position - arg2).Magnitude,
                                }
                            end
                        end
                    end

                    table.sort(tbl32, LPH_NO_VIRTUALIZE(function(arg4, arg5)
                        local flag8 = arg4.d < arg5.d
                        return flag8
                    end))

                    return tbl32
                end)

                local tbl32 = {120141614672192, 111443745475294, 16531510943}
                local tbl33 = {[120141614672192] = -1}

                local tbl34 = {
                    engine = {106621472307027, 117678889994053, 86747216998490},
                    boom = {125127520917980, 7157159568, 9126102254},
                    rumble = {1843024924, 9846227426, 138432031406888},
                    static = {96891705634188, 83265726239905, 128865910652923},
                    fpv = {114037851906101, 78411105609654, 122096583027065},
                }

                local tbl35 = {124994246147928, 129274863429961, 79445961621887}
                local tbl36 = {}
                local str2 = "Shahed"
                local str3 = "Fling"
                local tbl37 = {}
                local v23 = nil
                local flag8 = nil
                local tbl38 = {}
                local flag9 = false
                local ContentProvider = game:GetService("ContentProvider")
                local SoundService = game:GetService("SoundService")

                local function fn101(arg)
                    local tbl39 = {}

                    for i, descendant in ipairs(arg:GetDescendants()) do
                        if descendant:IsA("BasePart") then
                            table.insert(tbl39, descendant)
                        end
                    end

                    return tbl39
                end

                local function createModel()
                    local model = Instance.new("Model")
                    local color12 = Color3.fromRGB(92, 96, 100)

                    local function fn102(arg, size, cFrame, arg2, shape)
                        local instance = Instance.new(arg)
                        instance.Size = size
                        instance.CFrame = cFrame
                        local v24 = arg2 or color12
                        instance.Color = v24
                        instance.Material = Enum.Material.SmoothPlastic

                        if shape then
                            instance.Shape = shape
                        end

                        instance.Parent = model
                        return instance
                    end

                    local cframe = CFrame.Angles(0, math.rad(90), 0)
                    fn102("Part", Vector3.new(9.6, 1.3, 1.3), CFrame.new(0, 0, 0.2) * cframe, nil, Enum.PartType.Cylinder)
                    fn102("Part", Vector3.new(1.3, 1.3, 1.3), CFrame.new(0, 0, -4.6), nil, Enum.PartType.Ball)
                    fn102("Part", Vector3.new(0.5, 0.9, 0.9), CFrame.new(0, 0, 5.2) * cframe, Color3.fromRGB(40, 40, 40), Enum.PartType.Cylinder)
                    fn102("Part", Vector3.new(0.12, 3.2, 0.3), CFrame.new(0, 0, 5.5), Color3.fromRGB(30, 30, 30)).Name = "Prop"
                    fn102("WedgePart", Vector3.new(0.25, 4.9, 7.5), CFrame.fromMatrix(Vector3.new(3.05, 0, 0.75), Vector3.new(0, -1, 0), Vector3.new(1, 0, 0), Vector3.new(0, 0, 1)))
                    fn102("WedgePart", Vector3.new(0.25, 4.9, 7.5), CFrame.fromMatrix(Vector3.new(-3.05, 0, 0.75), Vector3.new(0, 1, 0), Vector3.new(-1, 0, 0), Vector3.new(0, 0, 1)))
                    fn102("Part", Vector3.new(0.2, 1.8, 1.4), CFrame.new(5.45, 0.4, 3.9))
                    fn102("Part", Vector3.new(0.2, 1.8, 1.4), CFrame.new(-5.45, 0.4, 3.9))
                    model.WorldPivot = CFrame.new()
                    return model
                end

                local function fn102(arg, arg2, arg3)
                    local n10 = Vector3.one * math.huge
                    local n11 = -Vector3.one * math.huge
                    local tbl39 = {}

                    for i, v24 in ipairs(arg2) do
                        local cFrame = v24.CFrame
                        local n12 = v24.Size / 2
                        local vector = Vector3.new(math.abs(cFrame.RightVector.X) * n12.X + math.abs(cFrame.UpVector.X) * n12.Y + math.abs(cFrame.LookVector.X) * n12.Z, math.abs(cFrame.RightVector.Y) * n12.X + math.abs(cFrame.UpVector.Y) * n12.Y + math.abs(cFrame.LookVector.Y) * n12.Z, math.abs(cFrame.RightVector.Z) * n12.X + math.abs(cFrame.UpVector.Z) * n12.Y + math.abs(cFrame.LookVector.Z) * n12.Z)
                        n10 = n10:Min(cFrame.Position - vector)
                        n11 = n11:Max(cFrame.Position + vector)
                        table.insert(tbl39, {cFrame.Position, vector})
                    end

                    local n12 = n11 - n10
                    local n13 = (n10 + n11) / 2
                    local vector = Vector3.xAxis
                    local vector2 = Vector3.zAxis

                    if n12.X < n12.Z then
                        vector = Vector3.zAxis
                        vector2 = Vector3.xAxis
                    end

                    local n14 = 0

                    for i, v24 in ipairs(tbl39) do
                        local n15 = v24[2]:Dot(vector) * v24[2]:Dot(vector2)
                        n14 = n14 + (v24[1] - n13):Dot(vector) * n15
                    end

                    local n15 = n14 >= 0 and 1 or -1

                    if tbl33[arg3] then
                        n15 = tbl33[arg3]
                    end

                    arg.WorldPivot = CFrame.lookAt(n13, n13 - vector * n15)
                    return math.max(n12.X, n12.Z)
                end

                local function createModel2()
                    local model = Instance.new("Model")

                    local function createPart(size, cFrame, color12, shape, arg)
                        local part = Instance.new("Part")
                        part.Size = size
                        part.CFrame = cFrame
                        part.Color = color12
                        local smoothPlastic = arg or Enum.Material.SmoothPlastic
                        part.Material = smoothPlastic

                        if shape then
                            part.Shape = shape
                        end

                        part.Parent = model
                        return part
                    end

                    local color12 = Color3.fromRGB(28, 28, 30)
                    createPart(Vector3.new(0.9, 0.25, 1.5), CFrame.new(), color12)

                    for i, v24 in ipairs({45, 135, 225, 315}) do
                        local v25 = math.rad(v24)
                        local vector = Vector3.new(math.sin(v25) * 1.45, 0, math.cos(v25) * 1.45)
                        createPart(Vector3.new(0.18, 0.1, 2.9), CFrame.lookAt(Vector3.zero, vector) * CFrame.new(0, 0, -1.45), color12)
                        createPart(Vector3.new(0.3, 0.32, 0.32), CFrame.new(vector + Vector3.new(0, 0.18, 0)) * CFrame.Angles(0, 0, math.rad(90)), Color3.fromRGB(60, 120, 70), Enum.PartType.Cylinder, Enum.Material.Metal)
                        local v26 = createPart(Vector3.new(0.04, 1.3, 1.3), CFrame.new(vector + Vector3.new(0, 0.36, 0)) * CFrame.Angles(0, 0, math.rad(90)), Color3.fromRGB(20, 20, 20), Enum.PartType.Cylinder)
                        v26.Transparency = 0.55
                        v26.Name = "Prop"
                    end

                    createPart(Vector3.new(0.6, 0.45, 1.1), CFrame.new(0, 0.38, 0.1), Color3.fromRGB(40, 90, 170))
                    createPart(Vector3.new(0.35, 0.3, 0.3), CFrame.new(0, 0.25, -0.75), Color3.fromRGB(15, 15, 15))
                    createPart(Vector3.new(2.2, 0.55, 0.55), CFrame.new(0, -0.4, -0.7) * CFrame.Angles(0, math.rad(90), 0), Color3.fromRGB(110, 90, 55), Enum.PartType.Cylinder, Enum.Material.Metal)
                    createPart(Vector3.new(0.5, 0.5, 0.5), CFrame.new(0, -0.4, -1.8), Color3.fromRGB(200, 200, 190), Enum.PartType.Ball)
                    model.WorldPivot = CFrame.new()
                    return model
                end

                local function fn103(arg, arg2, arg3)
                    local n10 = Vector3.one * math.huge
                    local n11 = -Vector3.one * math.huge

                    for i, v24 in ipairs(arg2) do
                        local cFrame = v24.CFrame
                        local n12 = v24.Size / 2
                        local vector = Vector3.new(math.abs(cFrame.RightVector.X) * n12.X + math.abs(cFrame.UpVector.X) * n12.Y + math.abs(cFrame.LookVector.X) * n12.Z, math.abs(cFrame.RightVector.Y) * n12.X + math.abs(cFrame.UpVector.Y) * n12.Y + math.abs(cFrame.LookVector.Y) * n12.Z, math.abs(cFrame.RightVector.Z) * n12.X + math.abs(cFrame.UpVector.Z) * n12.Y + math.abs(cFrame.LookVector.Z) * n12.Z)
                        n10 = n10:Min(cFrame.Position - vector)
                        n11 = n11:Max(cFrame.Position + vector)
                    end

                    local n12 = n11 - n10
                    local n13 = (n10 + n11) / 2
                    local v24 = nil
                    local n14 = 0
                    local vector = Vector3.zAxis

                    for i, v25 in ipairs(arg2) do
                        local size = v25.Size
                        local n15 = math.max(size.X, size.Y, size.Z)
                        local n16 = math.min(size.X, size.Y, size.Z)
                        local n17 = n15 * n15 * n16 / math.max(n16, 0.05)

                        if n15 / math.max(n16, 0.05) > 2.2 and n14 < n17 then
                            local cFrame = v25.CFrame
                            local rightVector = size.X == n15 and cFrame.RightVector or size.Y == n15 and cFrame.UpVector or cFrame.LookVector

                            if math.abs(rightVector.Y) < 0.5 then
                                v24 = v25
                                n14 = n17
                            end
                        end
                    end

                    local n15 = 1

                    if v24 then
                        local size = v24.Size
                        local cFrame = v24.CFrame
                        local rightVector = size.X == math.max(size.X, size.Y, size.Z) and cFrame.RightVector or size.Y == math.max(size.X, size.Y, size.Z) and cFrame.UpVector or cFrame.LookVector
                        local n16 = math.abs(rightVector.X)
                        local vector2 = math.abs(rightVector.Z) < n16 and Vector3.xAxis or Vector3.zAxis
                        vector = vector2
                        local n17 = math.max(size.X, size.Y, size.Z) / 2
                        local v25 = (cFrame.Position - n13):Dot(vector)
                        local n18 = v25 + n17 * math.abs(rightVector:Dot(vector))
                        local n19 = v25 - n17 * math.abs(rightVector:Dot(vector))
                        local n20 = math.abs(n18)
                        local n21 = math.abs(n19) <= n20 and -1 or 1
                        n15 = n21
                    end

                    if tbl36[arg3] then
                        n15 = tbl36[arg3]
                    end

                    arg.WorldPivot = CFrame.lookAt(n13, n13 - vector * n15)
                    return math.max(n12.X, n12.Z)
                end

                local fn104; fn104 = LPH_NO_VIRTUALIZE(function(arg)
                    for i, v24 in ipairs(arg) do
                        local sound = Instance.new("Sound")
                        sound.SoundId = "rbxassetid://" .. v24
                        sound.Volume = 0
                        sound.Parent = SoundService
                        local flag10 = false

                        local ok = pcall(LPH_NO_VIRTUALIZE(function()
                            ContentProvider:PreloadAsync({sound}, function(arg2, arg3)
                                local flag11 = arg3 == Enum.AssetFetchStatus.Success
                                flag10 = flag11
                            end)
                        end))

                        sound:Destroy()
                        if ok and flag10 then
                            return "rbxassetid://" .. v24
                        end
                    end

                    return "rbxassetid://" .. arg[1]
                end)

                local fn105; fn105 = LPH_NO_VIRTUALIZE(function()
                    while flag9 do
                        task.wait()
                    end

                    for k in pairs(tbl34) do
                        if not tbl38[k] then
                            flag9 = true

                            for k2, v24 in pairs(tbl34) do
                                if not tbl38[k2] then
                                    tbl38[k2] = fn104(v24)
                                end
                            end

                            flag9 = false
                            break
                        end
                    end
                end)

                local function fn106(arg)
                    while flag8 do
                        task.wait(0.1)
                    end

                    local v24 = arg or str2
                    fn105()

                    if not tbl37[v24] then
                        flag8 = true
                        local flag10 = v24 == "FPV"
                        local model = nil
                        local v25 = nil
                        local v26 = ipairs
                        local v27 = flag10 and tbl35 or tbl32
                        local v28, v29, v30 = v26(v27)
                        local v31 = v30
                        local v32 = v28
                        local v33 = v29

                        while true do
                            local v34, v35 = v32(v33, v31)
                            if v34 == nil then
                                break
                            end
                            v31 = v34
                            v25 = v35

                            local ok, result = pcall(function()
                                return game:GetObjects("rbxassetid://" .. v35)
                            end)

                            if ok and result and #result > 0 then
                                model = Instance.new("Model")

                                for i, v36 in ipairs(result) do
                                    v36.Parent = model
                                end

                                for i, descendant in ipairs(model:GetDescendants()) do
                                    if descendant:IsA("LuaSourceContainer") or descendant:IsA("Sound") or descendant:IsA("ClickDetector") or descendant:IsA("ProximityPrompt") or descendant:IsA("Humanoid") or descendant:IsA("BillboardGui") then
                                        descendant:Destroy()
                                    end
                                end

                                v31 = v34
                                if model:FindFirstChildWhichIsA("BasePart", true) then
                                    break
                                end
                                model:Destroy()
                                model = nil
                            end
                        end

                        local n10

                        if model then
                            local v34 = flag10 and fn103 or fn102
                            n10 = v34(model, fn101(model), v25)
                        elseif flag10 then
                            model = createModel2()
                            n10 = 4
                        else
                            model = createModel()
                            n10 = 11
                        end

                        pcall(function()
                            local v34 = model
                            local scaleTo = v34.ScaleTo
                            local scale3 = model:GetScale()
                            local n11 = flag10 and 3 or 5
                            scaleTo(v34, scale3 * n11 / math.max(n10, 0.1))
                        end)

                        model.Archivable = true

                        for i, descendant in ipairs(model:GetDescendants()) do
                            descendant.Archivable = true
                        end

                        for i, v34 in ipairs(fn101(model)) do
                            v34.Anchored = true
                            v34.CanCollide = false
                            v34.CanQuery = false
                            v34.CanTouch = false
                        end

                        model.Name = "CrackHubShahed"
                        tbl37[v24] = model
                        v23 = tbl37[str2]
                        flag8 = false
                        return model
                    end

                    v23 = tbl37[v24]
                    return v23
                end

                local createSound; createSound = LPH_NO_VIRTUALIZE(function(arg, parent, arg2)
                    local v24 = tbl38[arg]
                    if not v24 then
                        return
                    end
                    local sound = Instance.new("Sound")
                    sound.SoundId = v24

                    for k, v25 in pairs(arg2) do
                        sound[k] = v25
                    end

                    sound.Parent = parent
                    sound:Play()

                    if not sound.IsLoaded then
                        task.spawn(function()
                            local n10 = os.clock() + 3

                            while sound.Parent and not sound.IsLoaded and os.clock() < n10 do
                                task.wait(0.05)
                            end

                            if sound.Parent and not sound.IsPlaying then
                                sound:Play()
                            end
                        end)
                    end

                    return sound
                end)

                local fn107; fn107 = LPH_NO_VIRTUALIZE(function(arg, arg2)
                    local str4 = "CrackHubShahedShake" .. math.random(1000000)
                    local now = os.clock()
                    local cframe = CFrame.new()

                    RunService:BindToRenderStep(str4, Enum.RenderPriority.Camera.Value + 1, LPH_NO_VIRTUALIZE(function()
                        local currentCamera = workspace.CurrentCamera
                        local n10 = 1 - (os.clock() - now) / arg2

                        if n10 <= 0 then
                            currentCamera.CFrame = currentCamera.CFrame * cframe:Inverse()
                            RunService:UnbindFromRenderStep(str4)
                            return
                        end

                        local n11 = arg * n10 * n10
                        local cframe2 = CFrame.Angles((math.random() - 0.5) * n11, (math.random() - 0.5) * n11, (math.random() - 0.5) * n11 * 0.5)
                        currentCamera.CFrame = currentCamera.CFrame * cframe:Inverse() * cframe2
                        cframe = cframe2
                    end))
                end)

                local fn108; fn108 = LPH_NO_VIRTUALIZE(function(position)
                    local part = Instance.new("Part")
                    part.Anchored = true
                    part.CanCollide = false
                    part.CanQuery = false
                    part.CanTouch = false
                    local vector = Vector3.one
                    part.Transparency = 1
                    part.Size = vector
                    part.Position = position
                    part.Parent = workspace.CurrentCamera
                    local explosion = Instance.new("Explosion")
                    explosion.Position = position
                    explosion.BlastPressure = 0
                    explosion.BlastRadius = 0
                    explosion.DestroyJointRadiusPercent = 0
                    explosion.ExplosionType = Enum.ExplosionType.NoCraters
                    explosion.Parent = workspace

                    local fn109; fn109 = LPH_NO_VIRTUALIZE(function(arg, arg2)
                        local particleEmitter = Instance.new("ParticleEmitter")
                        particleEmitter.Enabled = false

                        for k, v24 in pairs(arg) do
                            particleEmitter[k] = v24
                        end

                        particleEmitter.Parent = part
                        particleEmitter:Emit(arg2)
                    end)

                    fn109({
                        Texture = "rbxasset://textures/particles/fire_main.dds",
                        Color = ColorSequence.new(Color3.fromRGB(255, 220, 120), Color3.fromRGB(255, 80, 20)),
                        LightEmission = 1,
                        Lifetime = NumberRange.new(0.35, 0.7),
                        Speed = NumberRange.new(25, 55),
                        SpreadAngle = Vector2.new(180, 180),
                        Drag = 6,
                        Size = NumberSequence.new({
                            NumberSequenceKeypoint.new(0, 6),
                            NumberSequenceKeypoint.new(1, 14),
                        }),
                        Transparency = NumberSequence.new(0.1, 1),
                    }, 60)

                    fn109({
                        Texture = "rbxasset://textures/particles/smoke_main.dds",
                        Color = ColorSequence.new(Color3.fromRGB(60, 55, 50), Color3.fromRGB(25, 25, 25)),
                        Lifetime = NumberRange.new(2.5, 4.5),
                        Speed = NumberRange.new(8, 22),
                        SpreadAngle = Vector2.new(180, 180),
                        Drag = 2,
                        Acceleration = Vector3.new(0, 6, 0),
                        Size = NumberSequence.new({
                            NumberSequenceKeypoint.new(0, 8),
                            NumberSequenceKeypoint.new(1, 22),
                        }),
                        Transparency = NumberSequence.new({
                            NumberSequenceKeypoint.new(0, 0.2),
                            NumberSequenceKeypoint.new(1, 1),
                        }),
                        RotSpeed = NumberRange.new(-40, 40),
                        Rotation = NumberRange.new(0, 360),
                    }, 35)

                    fn109({
                        Texture = "rbxasset://textures/particles/sparkles_main.dds",
                        Color = ColorSequence.new(Color3.fromRGB(255, 190, 90)),
                        LightEmission = 1,
                        Lifetime = NumberRange.new(0.6, 1.4),
                        Speed = NumberRange.new(60, 110),
                        SpreadAngle = Vector2.new(180, 180),
                        Acceleration = Vector3.new(0, -60, 0),
                        Size = NumberSequence.new(0.6, 0),
                    }, 80)

                    local pointLight = Instance.new("PointLight")
                    pointLight.Color = Color3.fromRGB(255, 160, 70)
                    pointLight.Brightness = 10
                    pointLight.Range = 60
                    pointLight.Parent = part
                    game:GetService("TweenService"):Create(pointLight, TweenInfo.new(0.8), {Brightness = 0}):Play()

                    createSound("boom", part, {
                        Volume = 2,
                        RollOffMinDistance = 20,
                        RollOffMaxDistance = 1500,
                    })

                    createSound("rumble", part, {
                        Volume = 1.2,
                        RollOffMinDistance = 60,
                        RollOffMaxDistance = 3000,
                    })

                    local magnitude = (workspace.CurrentCamera.CFrame.Position - position).Magnitude

                    if magnitude < 200 then
                        fn107(0.06 * (1 - magnitude / 200) + 0.01, 0.7)
                    end

                    game:GetService("Debris"):AddItem(part, 7)
                    game:GetService("Debris"):AddItem(explosion, 3)
                end)

                local fn109; fn109 = LPH_NO_VIRTUALIZE(function(arg, arg2)
                    local code = Enum.Font.Code

                    local CanvasGroup = fn6("CanvasGroup", {
                        Name = "CrackHubSignalLost",
                        Position = UDim2.fromOffset(0, -100),
                        Size = UDim2.new(1, 0, 1, 200),
                        BackgroundColor3 = Color3.new(1, 1, 1),
                        BackgroundTransparency = 0,
                        BorderSizePixel = 0,
                        ZIndex = 50,
                        Parent = ScreenGui,
                    })

                    local Frame12 = fn6("Frame", {
                        Position = UDim2.fromOffset(0, 100),
                        Size = UDim2.new(1, 0, 1, -200),
                        BackgroundTransparency = 1,
                        ZIndex = 52,
                        Parent = CanvasGroup,
                    })

                    local fn110; fn110 = LPH_NO_VIRTUALIZE(function(arg3)
                        local tbl39 = {
                            [63741] = {
                                function()
                                    return arg3
                                end,
                                "BackgroundTransparency",
                                function()
                                    return 1
                                end,
                            },
                            [49931] = {
                                function()
                                    return arg3
                                end,
                                "Parent",
                                function()
                                    local parent = arg3.Parent
                                    local v24 = parent or Frame12
                                    return v24
                                end,
                            },
                            [17390] = {
                                function()
                                    return arg3
                                end,
                                "TextColor3",
                                function()
                                    local textColor3 = arg3.TextColor3
                                    local color12 = textColor3 or Color3.fromRGB(235, 235, 235)
                                    return color12
                                end,
                            },
                            [59406] = {
                                function()
                                    return arg3
                                end,
                                "Font",
                                function()
                                    local font = arg3.Font
                                    local v24 = font or code
                                    return v24
                                end,
                            },
                            [4207] = {
                                function()
                                    return arg3
                                end,
                                "ZIndex",
                                function()
                                    return 53
                                end,
                            },
                        }

                        local tbl40 = {63741, 59406, 17390, 4207, 49931}

                        for i = 1, #tbl40 do
                            local v24 = tbl39[tbl40[i]]
                            v24[1]()[v24[2]] = v24[3]()
                        end

                        return fn6("TextLabel", arg3)
                    end)

                    local tbl39 = {}

                    for i = 1, 42 do
                        tbl39[i] = fn6("Frame", {
                            Position = UDim2.new(0, 0, (i - 1) / 42, 0),
                            Size = UDim2.new(1.3, 0, 0.023809523809523808, 1),
                            BorderSizePixel = 0,
                            ZIndex = 51,
                            Visible = false,
                            Parent = CanvasGroup,
                        })
                    end

                    for i = 0, 59 do
                        fn6("Frame", {
                            Position = UDim2.new(0, 0, i / 60, 0),
                            Size = UDim2.new(1, 0, 0, 1),
                            BackgroundColor3 = Color3.new(0, 0, 0),
                            BackgroundTransparency = 0.75,
                            BorderSizePixel = 0,
                            ZIndex = 55,
                            Parent = CanvasGroup,
                        })
                    end

                    local Frame13 = fn6("Frame", {
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.fromScale(0.5, 0.5),
                        Size = UDim2.fromOffset(380, 92),
                        BackgroundTransparency = 1,
                        Visible = false,
                        ZIndex = 53,
                        Parent = Frame12,
                    })

                    fn6("UIStroke", {
                        Color = Color3.fromRGB(255, 255, 255),
                        Thickness = 2,
                        Parent = Frame13,
                    })

                    local v24 = fn110({
                        Size = UDim2.fromScale(1, 1),
                        Text = "SIGNAL LOST",
                        TextSize = 46,
                        Parent = Frame13,
                    })

                    local v25 = fn110({
                        AnchorPoint = Vector2.new(0.5, 1),
                        Position = UDim2.new(0.5, 0, 0.5, -58),
                        Size = UDim2.fromOffset(300, 20),
                        Text = "/!\\  NO VIDEO",
                        TextSize = 16,
                        TextColor3 = Color3.fromRGB(255, 60, 50),
                        Visible = false,
                    })

                    local tbl40 = {
                        AnchorPoint = Vector2.new(0.5, 0),
                        Position = UDim2.new(0.5, 0, 0.5, 58),
                        Size = UDim2.fromOffset(500, 20),
                        TextSize = 15,
                        Visible = false,
                    }

                    local text = arg and "TARGET  " .. arg:upper() .. "  -  HIT" or "NO TARGET"
                    tbl40.Text = text
                    local color12 = arg and Color3.fromRGB(120, 255, 140) or Color3.fromRGB(170, 170, 170)
                    tbl40.TextColor3 = color12
                    local v26 = fn110(tbl40)
                    local n10 = math.floor(arg2)
                    local tbl41 = {}

                    local tbl42 = {
                        Position = UDim2.fromOffset(28, 22),
                        Size = UDim2.fromOffset(300, 18),
                        TextSize = 15,
                        TextXAlignment = Enum.TextXAlignment.Left,
                    }

                    local text2 = str2 == "FPV" and "FPV KAMIKAZE   CAM 1" or "SHAHED-136   CAM 1"
                    tbl42.Text = text2
                    local v27 = fn110(tbl42)

                    local v28 = fn110({
                        AnchorPoint = Vector2.new(1, 0),
                        Position = UDim2.new(1, -28, 0, 22),
                        Size = UDim2.fromOffset(300, 18),
                        TextSize = 15,
                        TextXAlignment = Enum.TextXAlignment.Right,
                        Text = string.format("REC  00:%02d:%02d", n10 // 60, n10 % 60),
                        TextColor3 = Color3.fromRGB(255, 60, 50),
                    })

                    local v29 = fn110({
                        Position = UDim2.new(0, 28, 1, -40),
                        Size = UDim2.fromOffset(300, 18),
                        TextSize = 15,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        Text = "CH 5.8G   RSSI  0%",
                    })

                    local v30 = table.pack(fn110({
                        AnchorPoint = Vector2.new(1, 0),
                        Position = UDim2.new(1, -28, 1, -40),
                        Size = UDim2.fromOffset(300, 18),
                        TextSize = 15,
                        TextXAlignment = Enum.TextXAlignment.Right,
                        Text = "LINK  --.-  dB",
                    }))

                    tbl41[1] = v27
                    tbl41[2] = v28
                    tbl41[3] = v29
                    __store_list(tbl41, 4, table.unpack(v30, 1, v30.n))

                    for i, v31 in ipairs(tbl41) do
                        v31.Visible = false
                    end

                    local static = createSound("static", workspace.CurrentCamera, {Volume = 0.8})
                    local now = os.clock()

                    local v31 = fn3(RunService.RenderStepped, LPH_NO_VIRTUALIZE(function()
                        local n11 = os.clock() - now
                        if n11 < 0.07 then
                            return
                        end

                        if n11 < 0.6 then
                            CanvasGroup.BackgroundColor3 = Color3.new(0, 0, 0)

                            for i, v31 in ipairs(tbl39) do
                                local n12 = math.random()
                                v31.Visible = true
                                v31.BackgroundColor3 = Color3.new(n12, n12, n12)
                                v31.BackgroundTransparency = math.random() * 0.35
                                v31.Position = UDim2.new(-math.random() * 0.3, 0, v31.Position.Y.Scale, 0)
                            end
                        else
                            if static and static.IsPlaying then
                                static:Stop()
                            end

                            Frame13.Visible = true
                            v25.Visible = true
                            v26.Visible = true

                            for i, v31 in ipairs(tbl41) do
                                v31.Visible = true
                            end

                            for i, v31 in ipairs(tbl39) do
                                local visible = math.random() < 0.03
                                v31.Visible = visible

                                if v31.Visible then
                                    local n12 = math.random() * 0.5
                                    v31.BackgroundColor3 = Color3.new(n12, n12, n12)
                                    v31.BackgroundTransparency = 0.6
                                end
                            end

                            local flag10 = n11 * 2.2 % 1 < 0.62
                            local textTransparency = flag10 and 0 or 0.85
                            v24.TextTransparency = textTransparency
                            local textTransparency2 = flag10 and 0 or 0.6
                            v25.TextTransparency = textTransparency2
                            local udim2 = UDim2.new
                            local n12 = math.random() < 0.06 and math.random(-6, 6) or 0
                            Frame13.Position = udim2(0.5, n12, 0.5, 0)
                        end
                    end))

                    task.delay(2.15, function()
                        TweenService:Create(CanvasGroup, TweenInfo.new(0.3), {GroupTransparency = 1}):Play()
                        task.wait(0.32)
                        v31:Disconnect()
                        CanvasGroup:Destroy()

                        if static then
                            static:Destroy()
                        end
                    end)
                end)

                local function fn110(arg)
                    os.clock()

                    if fn71(arg) then
                        fn99(false, true, {arg})
                    end
                end

                local flag10 = false
                local flag11 = false

                local function fn111()
                    if flag10 then
                        return
                    end
                    local v24, v25, v26 = fn71(localPlayer)
                    if not v24 then
                        return
                    end
                    local v27 = str3
                    if v27 == "Kill" and not fn70(localPlayer, "Knife") then
                        fn75("Drone", "Kill impact requires the murderer knife")
                        return
                    end

                    if not v23 then
                        fn75("Shahed", "loading the drone...")
                        fn106()
                    end

                    if not fn71(localPlayer) then
                        return
                    end
                    flag10 = true

                    pcall(function()
                        v25:UnequipTools()
                    end)

                    local v28 = nil

                    task.spawn(function()
                        pcall(function()
                            local controls = require(localPlayer.PlayerScripts:WaitForChild("PlayerModule", 1)):GetControls()
                            controls:Disable()
                            v28 = controls
                        end)
                    end)

                    local walkSpeed = v25.WalkSpeed
                    local jumpPower = v25.JumpPower
                    v25.WalkSpeed = 0
                    v25.JumpPower = 0
                    local currentCamera = workspace.CurrentCamera
                    local cameraType = currentCamera.CameraType
                    currentCamera.CameraType = Enum.CameraType.Scriptable
                    local mouseBehavior = UserInputService.MouseBehavior
                    local mouseIconEnabled = UserInputService.MouseIconEnabled
                    local raycastParams = RaycastParams.new()
                    raycastParams.FilterType = Enum.RaycastFilterType.Exclude
                    raycastParams.IgnoreWater = true
                    local filterDescendantsInstances = {currentCamera, v26}
                    raycastParams.FilterDescendantsInstances = filterDescendantsInstances
                    local lookVector = currentCamera.CFrame.LookVector
                    local n10 = math.atan2(-lookVector.X, -lookVector.Z)
                    local n11 = 0.12
                    fn73(v24)
                    flag11 = true
                    local n12 = v24.Position + Vector3.new(0, 1.5, 0)
                    fn98(v26, true)
                    local n13 = 0
                    local now = os.clock()
                    local flag12 = str2 == "FPV"
                    local clone = v23:Clone()
                    local basePart = clone:FindFirstChildWhichIsA("BasePart", true)
                    clone.Parent = currentCamera
                    local tbl39 = {}

                    for i, descendant in ipairs(clone:GetDescendants()) do
                        if descendant:IsA("BasePart") then
                            local str4 = descendant.Name:lower()

                            if str4:find("prop") or str4:find("blade") then
                                table.insert(tbl39, descendant)
                            end
                        end
                    end

                    local str4 = flag12 and "fpv" or "engine"

                    local v29 = createSound(str4, basePart, {
                        Looped = true,
                        Volume = 1,
                        RollOffMinDistance = 15,
                        RollOffMaxDistance = 700,
                    })

                    local Frame12 = nil
                    local tbl40 = nil

                    if flag12 then
                        Frame12 = fn6("Frame", {
                            Name = "CrackHubShahedOsd",
                            Size = UDim2.fromScale(1, 1),
                            BackgroundTransparency = 1,
                            Parent = ScreenGui,
                        })

                        tbl40 = {}

                        local function fn112(arg, arg2, arg3, arg4)
                            local TextLabel4 = fn6("TextLabel", {
                                AnchorPoint = arg2,
                                Position = arg3,
                                Size = UDim2.fromOffset(200, 18),
                                BackgroundTransparency = 1,
                                Font = Enum.Font.Code,
                                TextSize = 16,
                                TextColor3 = Color3.fromRGB(255, 255, 255),
                                TextStrokeTransparency = 0.3,
                                TextXAlignment = arg4,
                                Text = "",
                                Parent = Frame12,
                            })

                            tbl40[arg] = TextLabel4
                        end

                        fn112("bat", Vector2.new(0, 0), UDim2.fromOffset(30, 70), Enum.TextXAlignment.Left)
                        fn112("time", Vector2.new(1, 0), UDim2.new(1, -30, 0, 70), Enum.TextXAlignment.Right)
                        fn112("alt", Vector2.new(0, 1), UDim2.new(0, 30, 1, -80), Enum.TextXAlignment.Left)
                        fn112("spd", Vector2.new(1, 1), UDim2.new(1, -30, 1, -80), Enum.TextXAlignment.Right)
                        fn112("mode", Vector2.new(0.5, 0), UDim2.new(0.5, 0, 0, 70), Enum.TextXAlignment.Center)
                        tbl40.mode.Text = v27:upper() .. "   ACRO"
                        local mode = tbl40.mode
                        local color12 = v27 == "Kill" and Color3.fromRGB(255, 80, 70) or Color3.fromRGB(110, 190, 255)
                        mode.TextColor3 = color12
                    end

                    local Frame13 = fn6("Frame", {
                        Name = "CrackHubShahedHud",
                        AnchorPoint = Vector2.new(0.5, 1),
                        Position = UDim2.new(0.5, 0, 1, -24),
                        Size = UDim2.fromOffset(0, 30),
                        AutomaticSize = Enum.AutomaticSize.X,
                        BackgroundColor3 = Color3.fromRGB(14, 14, 18),
                        BackgroundTransparency = 0.25,
                        Parent = ScreenGui,
                    })

                    fn6("UICorner", {CornerRadius = UDim.new(1, 0), Parent = Frame13})

                    fn6("UIPadding", {
                        PaddingLeft = UDim.new(0, 14),
                        PaddingRight = UDim.new(0, 14),
                        Parent = Frame13,
                    })

                    local TextLabel4 = fn6("TextLabel", {
                        Size = UDim2.fromScale(0, 1),
                        AutomaticSize = Enum.AutomaticSize.X,
                        BackgroundTransparency = 1,
                        Font = Enum.Font.GothamMedium,
                        TextSize = 13,
                        TextColor3 = Color3.fromRGB(235, 235, 240),
                        Text = "",
                        Parent = Frame13,
                    })

                    local Frame14 = fn6("Frame", {
                        Name = "CrackHubShahedCross",
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.fromScale(0.5, 0.5),
                        Size = UDim2.fromOffset(6, 6),
                        BackgroundColor3 = Color3.fromRGB(255, 70, 60),
                        Parent = ScreenGui,
                    })

                    fn6("UICorner", {CornerRadius = UDim.new(1, 0), Parent = Frame14})
                    local tbl41 = nil
                    local flag13 = false

                    pcall(function()
                        local flag14 = UserInputService.PreferredInput == Enum.PreferredInput.Touch
                        flag13 = flag14
                    end)

                    local touchEnabled = UserInputService.TouchEnabled
                    local flag14 = touchEnabled

                    if touchEnabled then
                        flag14 = flag13

                        if not flag14 then
                            if UserInputService.KeyboardEnabled then
                                flag14 = false
                            else
                                flag14 = true
                            end
                        end
                    end

                    local tbl42 = {
                        throttle = 0,
                        yaw = 0,
                        lookDelta = Vector2.zero,
                        boost = false,
                        up = false,
                        down = false,
                    }

                    local Frame15 = nil
                    local flag15 = false
                    local flag16 = false

                    local fn112; fn112 = LPH_NO_VIRTUALIZE(function()
                        if not tbl41 then
                            return
                        end
                        tbl41.frame:Destroy()

                        if tbl41.rec then
                            tbl41.rec:Destroy()
                        end

                        tbl41 = nil
                    end)

                    local fn113; fn113 = LPH_NO_VIRTUALIZE(function(arg)
                        local archivable = arg.Archivable
                        arg.Archivable = true

                        local ok, result = pcall(LPH_NO_VIRTUALIZE(function()
                            return arg:Clone()
                        end))

                        arg.Archivable = archivable
                        local v30 = ok and result or nil
                        return v30
                    end)

                    local fn114; fn114 = LPH_NO_VIRTUALIZE(function(arg)
                        fn112()
                        local v30, v31, v32 = fn71(arg)
                        if not v30 then
                            return
                        end

                        local Frame16 = fn6("Frame", {
                            Name = "CrackHubShahedPip",
                            AnchorPoint = Vector2.new(1, 1),
                            Position = UDim2.new(1, -20, 1, -20),
                            Size = UDim2.fromOffset(300, 190),
                            BackgroundColor3 = Color3.fromRGB(10, 10, 12),
                            BorderSizePixel = 0,
                            Visible = false,
                            Parent = ScreenGui,
                        })

                        fn6("UICorner", {CornerRadius = UDim.new(0, 8), Parent = Frame16})

                        fn6("UIStroke", {
                            Color = Color3.fromRGB(255, 70, 60),
                            Thickness = 1.5,
                            Transparency = 0.2,
                            Parent = Frame16,
                        })

                        local ViewportFrame = fn6("ViewportFrame", {
                            Position = UDim2.fromOffset(4, 4),
                            Size = UDim2.new(1, -8, 1, -8),
                            BackgroundColor3 = Color3.fromRGB(28, 32, 40),
                            BorderSizePixel = 0,
                            Ambient = Color3.fromRGB(150, 150, 155),
                            LightColor = Color3.fromRGB(255, 250, 240),
                            LightDirection = Vector3.new(-0.6, -1, -0.4),
                            Parent = Frame16,
                        })

                        fn6("UICorner", {CornerRadius = UDim.new(0, 6), Parent = ViewportFrame})
                        local Camera = fn6("Camera", {FieldOfView = 62, Parent = ViewportFrame})
                        ViewportFrame.CurrentCamera = Camera

                        local fn115; fn115 = LPH_NO_VIRTUALIZE(function(arg2)
                            local tbl43 = {
                                [5924] = {
                                    function()
                                        return arg2
                                    end,
                                    "Parent",
                                    function()
                                        local parent = arg2.Parent
                                        local v33 = parent or Frame16
                                        return v33
                                    end,
                                },
                                [33396] = {
                                    function()
                                        return arg2
                                    end,
                                    "TextSize",
                                    function()
                                        local textSize = arg2.TextSize
                                        local n14 = textSize or 13
                                        return n14
                                    end,
                                },
                                [27460] = {
                                    function()
                                        return arg2
                                    end,
                                    "Font",
                                    function()
                                        return Enum.Font.Code
                                    end,
                                },
                                [46500] = {
                                    function()
                                        return arg2
                                    end,
                                    "BackgroundTransparency",
                                    function()
                                        return 1
                                    end,
                                },
                                [31679] = {
                                    function()
                                        return arg2
                                    end,
                                    "TextStrokeTransparency",
                                    function()
                                        return 0.4
                                    end,
                                },
                                [59609] = {
                                    function()
                                        return arg2
                                    end,
                                    "ZIndex",
                                    function()
                                        return 4
                                    end,
                                },
                            }

                            local tbl44 = {46500, 27460, 33396, 31679, 59609, 5924}

                            for i = 1, #tbl44 do
                                local v33 = tbl43[tbl44[i]]
                                v33[1]()[v33[2]] = v33[3]()
                            end

                            return fn6("TextLabel", arg2)
                        end)

                        fn115({
                            Position = UDim2.fromOffset(12, 9),
                            Size = UDim2.new(1, -24, 0, 14),
                            TextXAlignment = Enum.TextXAlignment.Left,
                            TextColor3 = Color3.fromRGB(255, 255, 255),
                            Text = "TARGET CAM  " .. arg.DisplayName:upper(),
                        })

                        local v33 = fn115({
                            AnchorPoint = Vector2.new(0, 1),
                            Position = UDim2.new(0, 12, 1, -8),
                            Size = UDim2.new(1, -24, 0, 14),
                            TextXAlignment = Enum.TextXAlignment.Left,
                            TextColor3 = Color3.fromRGB(255, 80, 70),
                            Text = "",
                        })

                        local Frame17 = fn6("Frame", {
                            Size = UDim2.fromScale(1, 1),
                            BackgroundColor3 = Color3.new(1, 1, 1),
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                            ZIndex = 3,
                            Parent = Frame16,
                        })

                        fn6("UICorner", {CornerRadius = UDim.new(0, 8), Parent = Frame17})

                        local v34 = fn115({
                            Size = UDim2.fromScale(1, 1),
                            TextSize = 22,
                            TextColor3 = Color3.fromRGB(235, 235, 235),
                            BackgroundColor3 = Color3.new(0, 0, 0),
                            Text = "SIGNAL LOST",
                            Visible = false,
                        })

                        v34.BackgroundTransparency = 0
                        fn6("UICorner", {CornerRadius = UDim.new(0, 8), Parent = v34})
                        local model = Instance.new("Model")
                        local overlapParams = OverlapParams.new()
                        overlapParams.FilterType = Enum.RaycastFilterType.Exclude
                        local filterDescendantsInstances2 = {currentCamera}

                        for i, player in ipairs(Players:GetPlayers()) do
                            if player.Character then
                                table.insert(filterDescendantsInstances2, player.Character)
                            end
                        end

                        overlapParams.FilterDescendantsInstances = filterDescendantsInstances2
                        local n14 = 0
                        local v35, v36, v37 = ipairs(workspace:GetPartBoundsInRadius(v30.Position, 80, overlapParams))
                        local v38 = v37
                        local v39 = v35
                        local v40 = v36

                        while true do
                            local v41, v42 = v39(v40, v38)
                            if v41 == nil then
                                break
                            end
                            v38 = v41
                            if n14 >= 600 then
                                break
                            end

                            if v42.Transparency < 0.95 and not v42:IsA("Terrain") then
                                local v43 = fn113(v42)

                                if v43 then
                                    for i, descendant in ipairs(v43:GetDescendants()) do
                                        if not descendant:IsA("Decal") and not descendant:IsA("Texture") and not descendant:IsA("SpecialMesh") and not descendant:IsA("SurfaceAppearance") then
                                            descendant:Destroy()
                                        end
                                    end

                                    v38 = v41
                                    v43.Anchored = true
                                    v43.Parent = model
                                    n14 = n14 + 1
                                end
                            end
                        end

                        model.Parent = ViewportFrame
                        local tbl43 = {}
                        local v41 = fn113(v32)

                        if v41 then
                            for i, descendant in ipairs(v41:GetDescendants()) do
                                if not descendant:IsA("LuaSourceContainer") and not descendant:IsA("Sound") then
                                    if descendant:IsA("BasePart") then
                                        descendant.Anchored = true
                                    end
                                else
                                    descendant:Destroy()
                                end
                            end

                            local fn116

                            fn116 = LPH_NO_VIRTUALIZE(function(arg2, arg3)
                                for i, child in ipairs(arg2:GetChildren()) do
                                    local v42 = arg3:FindFirstChild(child.Name)

                                    if v42 then
                                        if child:IsA("BasePart") and v42:IsA("BasePart") then
                                            table.insert(tbl43, {child, v42})
                                        end

                                        fn116(child, v42)
                                    end
                                end
                            end)

                            fn116(v32, v41)
                            v41.Parent = ViewportFrame
                        end

                        local clone2 = v23:Clone()
                        clone2.Parent = ViewportFrame

                        tbl41 = {
                            frame = Frame16,
                            vf = ViewportFrame,
                            p = arg,
                            hrp = v30,
                            vcam = Camera,
                            links = tbl43,
                            drone = clone2,
                            stamp = v33,
                            flash = Frame17,
                            lost = v34,
                            rec = fn6("TextLabel", {
                                Name = "CrackHubShahedRec",
                                AnchorPoint = Vector2.new(0.5, 0),
                                Position = UDim2.new(0.5, 0, 0, 14),
                                Size = UDim2.fromOffset(220, 18),
                                BackgroundTransparency = 1,
                                Font = Enum.Font.Code,
                                TextSize = 15,
                                TextColor3 = Color3.fromRGB(255, 70, 60),
                                TextStrokeTransparency = 0.5,
                                Text = "● REC  TARGET CAM",
                                Parent = ScreenGui,
                            }),
                            frames = {},
                        }
                    end)

                    local fn115; fn115 = LPH_NO_VIRTUALIZE(function(arg)
                        if not tbl41 then
                            return
                        end

                        if not fn71(tbl41.p) then
                            fn112()
                            return
                        end
                        local now2 = os.clock()
                        local v30 = table.create(#tbl41.links)

                        for i, link in ipairs(tbl41.links) do
                            v30[i] = link[1].CFrame
                        end

                        table.insert(tbl41.frames, {
                            t = now2,
                            drone = arg,
                            cfs = v30,
                            tp = tbl41.hrp.Position,
                        })

                        while #tbl41.frames > 2 and now2 - tbl41.frames[1].t > 3.2 do
                            table.remove(tbl41.frames, 1)
                        end

                        local rec = tbl41.rec
                        local textTransparency = now2 * 2 % 1 < 0.6 and 0 or 0.7
                        rec.TextTransparency = textTransparency
                    end)

                    local fn116; fn116 = LPH_NO_VIRTUALIZE(function(arg)
                        if arg.rec then
                            arg.rec:Destroy()
                        end

                        local frames = arg.frames
                        if #frames < 2 then
                            arg.frame:Destroy()
                            return
                        end

                        local fn117; fn117 = LPH_NO_VIRTUALIZE(function(arg2)
                            for i, link in ipairs(arg.links) do
                                if arg2.cfs[i] then
                                    link[2].CFrame = arg2.cfs[i]
                                end
                            end

                            arg.drone:PivotTo(arg2.drone)
                            local n14 = arg2.drone.Position - arg2.tp
                            local vector = Vector3.new(n14.X, 0, n14.Z)
                            local unit = vector.Magnitude > 0.1 and vector.Unit or Vector3.zAxis
                            local v30 = unit
                            local n15 = arg2.tp - v30 * 11 + Vector3.new(0, 5, 0)
                            return CFrame.lookAt(n15, arg2.tp + n14.Unit * 6 + Vector3.new(0, 1, 0))
                        end)

                        local frame = arg.frame
                        frame.Visible = true
                        frame.Size = UDim2.fromOffset(0, 0)
                        TweenService:Create(frame, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = UDim2.fromOffset(300, 190)}):Play()
                        local t = frames[1].t
                        local n14 = frames[#frames].t - frames[1].t
                        local v30 = nil
                        local n15 = 1
                        local now2 = os.clock()

                        while true do
                            local n16 = os.clock() - now2
                            if n14 < n16 then
                                break
                            end

                            while n15 < #frames and frames[n15 + 1].t - t <= n16 do
                                n15 = n15 + 1
                            end

                            local v31 = fn117(frames[n15])
                            local v32 = v30 and v30:Lerp(v31, 0.25) or v31
                            v30 = v32
                            arg.vcam.CFrame = v30
                            arg.stamp.Text = string.format("● REC  00:00:%05.2f   REPLAY", n16)
                            RunService.RenderStepped:Wait()
                        end

                        local v31 = frames[#frames]
                        arg.drone:Destroy()

                        local Part2 = fn6("Part", {
                            Shape = Enum.PartType.Ball,
                            Size = Vector3.one * 2,
                            Anchored = true,
                            Material = Enum.Material.Neon,
                            Color = Color3.fromRGB(255, 150, 50),
                            CFrame = CFrame.new(v31.drone.Position),
                            Parent = arg.vf,
                        })

                        arg.flash.BackgroundTransparency = 0
                        TweenService:Create(arg.flash, TweenInfo.new(0.5), {BackgroundTransparency = 1}):Play()

                        TweenService:Create(Part2, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Size = Vector3.one * 22,
                            Color = Color3.fromRGB(70, 60, 55),
                            Transparency = 0.4,
                        }):Play()

                        local now3 = os.clock()

                        while os.clock() - now3 < 0.6 do
                            local n16 = 1 - (os.clock() - now3) / 0.6
                            arg.vcam.CFrame = v30 * CFrame.Angles((math.random() - 0.5) * 0.08 * n16, (math.random() - 0.5) * 0.08 * n16, 0)
                            RunService.RenderStepped:Wait()
                        end

                        arg.lost.Visible = true
                        task.wait(0.9)
                        TweenService:Create(frame, TweenInfo.new(0.2), {Size = UDim2.fromOffset(0, 0)}):Play()
                        task.wait(0.22)
                        frame:Destroy()
                    end)

                    local tbl43 = {}
                    local flag17 = false
                    local tbl44 = {}
                    local flag18 = false

                    local fn117; fn117 = LPH_NO_VIRTUALIZE(function(arg)
                        if flag18 then
                            return
                        end
                        flag18 = true

                        for i, v30 in ipairs(tbl44) do
                            v30:Disconnect()
                        end

                        RunService:UnbindFromRenderStep("CrackHubShahedPilot")

                        if v29 then
                            v29:Stop()
                        end

                        clone:Destroy()
                        Frame13:Destroy()

                        if Frame15 then
                            Frame15:Destroy()
                        end

                        fn112()
                        Frame14:Destroy()

                        if Frame12 then
                            Frame12:Destroy()
                        end

                        UserInputService.MouseBehavior = mouseBehavior
                        UserInputService.MouseIconEnabled = mouseIconEnabled
                        local now2 = os.clock()

                        while not flag and arg and os.clock() - now2 < 2.45 do
                            if v26.Parent then
                                fn98(v26, true)
                            end

                            RunService.Heartbeat:Wait()
                        end

                        if v26.Parent then
                            fn98(v26, false)
                        end

                        if v28 then
                            task.spawn(pcall, function()
                                v28:Enable()
                            end)
                        end

                        v25.WalkSpeed = walkSpeed
                        v25.JumpPower = jumpPower

                        if flag11 then
                            flag11 = false
                            fn74()
                        end

                        local custom = cameraType == Enum.CameraType.Scriptable and Enum.CameraType.Custom or cameraType
                        currentCamera.CameraType = custom

                        if v25.Parent then
                            currentCamera.CameraSubject = v25
                        end

                        flag10 = false
                    end)

                    local fn118; fn118 = LPH_NO_VIRTUALIZE(function(arg)
                        if flag17 then
                            return
                        end
                        flag17 = true
                        local p = nil
                        local n14 = 16

                        for i, v30 in ipairs(fn100(false, arg, true)) do
                            local v31 = fn71(v30.p)
                            local magnitude = v31 and (v31.Position - arg).Magnitude

                            if magnitude and magnitude < n14 then
                                p = v30.p
                                n14 = magnitude
                            end
                        end

                        if tbl41 and tbl41.p == p and p then
                            local v30 = tbl41
                            tbl41 = nil
                            local insert = table.insert
                            local frames = v30.frames
                            local tbl45 = {t = os.clock(), drone = CFrame.new(arg)}
                            local v31 = v30.frames[#v30.frames]
                            local cfs = v31 and v30.frames[#v30.frames].cfs or {}
                            tbl45.cfs = cfs
                            tbl45.tp = v30.hrp.Position
                            insert(frames, tbl45)
                            task.delay(2.5, fn116, v30)
                        end

                        if p and v27 == "Kill" then
                            task.spawn(fn110, p)
                        end

                        local displayName = p and p.DisplayName
                        fn109(displayName, os.clock() - now)
                        fn108(arg)

                        if p and v27 == "Fling" and fn86 then
                            fn117(false)
                            task.spawn(fn86, p)
                        else
                            task.spawn(fn117, true)
                        end
                    end)

                    local function fn119()
                        if flag17 then
                            return
                        end
                        flag17 = true
                        task.spawn(fn117, false)
                    end

                    table.insert(tbl2, {
                        Disconnect = function()
                            flag17 = true
                            fn117(false)
                        end,
                    })

                    if flag14 then
                        Frame15 = fn6("Frame", {
                            Name = "CrackHubDroneMobile",
                            Size = UDim2.fromScale(1, 1),
                            BackgroundTransparency = 1,
                            Parent = ScreenGui,
                        })

                        local Frame16 = fn6("Frame", {
                            AnchorPoint = Vector2.new(0, 1),
                            Position = UDim2.new(0, 24, 1, -28),
                            Size = UDim2.fromOffset(136, 136),
                            BackgroundColor3 = Color3.fromRGB(14, 14, 18),
                            BackgroundTransparency = 0.28,
                            Active = true,
                            ZIndex = 20,
                            Parent = Frame15,
                        })

                        fn6("UICorner", {CornerRadius = UDim.new(1, 0), Parent = Frame16})

                        fn6("UIStroke", {
                            Color = color9,
                            Thickness = 2,
                            Transparency = 0.35,
                            Parent = Frame16,
                        })

                        local Frame17 = fn6("Frame", {
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Position = UDim2.fromScale(0.5, 0.5),
                            Size = UDim2.fromOffset(54, 54),
                            BackgroundColor3 = color9,
                            BackgroundTransparency = 0.08,
                            ZIndex = 21,
                            Parent = Frame16,
                        })

                        fn6("UICorner", {CornerRadius = UDim.new(1, 0), Parent = Frame17})
                        local v30 = nil

                        local function fn120()
                            v30 = nil
                            tbl42.throttle = 0
                            tbl42.yaw = 0
                            Frame17.Position = UDim2.fromScale(0.5, 0.5)
                        end

                        local function fn121(arg)
                            local n14 = Frame16.AbsolutePosition + Frame16.AbsoluteSize / 2
                            local n15 = Vector2.new(arg.Position.X, arg.Position.Y) - n14
                            local n16 = n15
                            local n17 = Frame16.AbsoluteSize.X * 0.36

                            if n17 < n15.Magnitude then
                                n16 = n15.Unit * n17
                            end

                            tbl42.yaw = math.clamp(n16.X / n17, -1, 1)
                            tbl42.throttle = math.clamp(-n16.Y / n17, -1, 1)
                            Frame17.Position = UDim2.new(0.5, n16.X, 0.5, n16.Y)
                        end

                        table.insert(tbl44, Frame16.InputBegan:Connect(function(input)
                            if not v30 and input.UserInputType == Enum.UserInputType.Touch then
                                v30 = input
                                fn121(input)
                            end
                        end))

                        table.insert(tbl44, UserInputService.InputChanged:Connect(function(input)
                            if input == v30 then
                                fn121(input)
                            end
                        end))

                        table.insert(tbl44, UserInputService.InputEnded:Connect(function(input)
                            if input == v30 then
                                fn120()
                            end
                        end))

                        local Frame18 = fn6("Frame", {
                            Position = UDim2.fromScale(0.38, 0),
                            Size = UDim2.new(0.62, 0, 1, -190),
                            BackgroundTransparency = 1,
                            Active = true,
                            ZIndex = 19,
                            Parent = Frame15,
                        })

                        fn6("TextLabel", {
                            AnchorPoint = Vector2.new(1, 0),
                            Position = UDim2.new(1, -18, 0, 18),
                            Size = UDim2.fromOffset(130, 22),
                            BackgroundTransparency = 1,
                            Font = Enum.Font.GothamBold,
                            Text = "DRAG TO AIM",
                            TextSize = 12,
                            TextColor3 = Color3.fromRGB(225, 225, 230),
                            TextTransparency = 0.35,
                            ZIndex = 20,
                            Parent = Frame18,
                        })

                        local v31 = nil

                        table.insert(tbl44, Frame18.InputBegan:Connect(function(input)
                            if not v31 and input.UserInputType == Enum.UserInputType.Touch then
                                v31 = input
                            end
                        end))

                        table.insert(tbl44, UserInputService.InputChanged:Connect(function(input)
                            if input == v31 then
                                tbl42.lookDelta = tbl42.lookDelta + Vector2.new(input.Delta.X, input.Delta.Y)
                            end
                        end))

                        table.insert(tbl44, UserInputService.InputEnded:Connect(function(input)
                            if input == v31 then
                                v31 = nil
                            end
                        end))

                        local function fn122(arg, arg2, arg3, arg4, arg5)
                            local TextButton3 = fn6("TextButton", {
                                AnchorPoint = Vector2.new(1, 1),
                                Position = UDim2.new(1, arg2, 1, arg3),
                                Size = UDim2.fromOffset(82, 54),
                                BackgroundColor3 = Color3.fromRGB(18, 18, 23),
                                BackgroundTransparency = 0.16,
                                AutoButtonColor = false,
                                Font = Enum.Font.GothamBold,
                                Text = arg,
                                TextSize = 12,
                                TextColor3 = Color3.fromRGB(245, 245, 248),
                                ZIndex = 22,
                                Parent = Frame15,
                            })

                            fn6("UICorner", {CornerRadius = UDim.new(0, 12), Parent = TextButton3})
                            local tbl45 = {}
                            local color12 = arg == "BOOM" and Color3.fromRGB(255, 75, 60) or color9
                            tbl45.Color = color12
                            tbl45.Thickness = 1.5
                            tbl45.Transparency = 0.3
                            tbl45.Parent = TextButton3
                            fn6("UIStroke", tbl45)

                            if arg5 then
                                local v32 = nil

                                table.insert(tbl44, TextButton3.InputBegan:Connect(function(input)
                                    if input.UserInputType == Enum.UserInputType.Touch then
                                        v32 = input
                                        tbl42[arg5] = true
                                        TextButton3.BackgroundColor3 = color9
                                    end
                                end))

                                table.insert(tbl44, UserInputService.InputEnded:Connect(function(input)
                                    if input == v32 then
                                        v32 = nil
                                        tbl42[arg5] = false
                                        TextButton3.BackgroundColor3 = Color3.fromRGB(18, 18, 23)
                                    end
                                end))
                            else
                                table.insert(tbl44, TextButton3.Activated:Connect(arg4))
                            end
                        end

                        fn122("BOOST", -212, -92, nil, "boost")
                        fn122("UP", -122, -92, nil, "up")
                        fn122("DOWN", -32, -92, nil, "down")

                        fn122("VIEW", -212, -28, function()
                            local flag19

                            if flag15 then
                                flag19 = false
                            else
                                flag19 = true
                            end

                            flag15 = flag19
                        end)

                        fn122("BOOM", -122, -28, function()
                            if os.clock() - now > 0.5 then
                                fn118(n12)
                            end
                        end)

                        fn122("EXIT", -32, -28, fn119)
                    end

                    table.insert(tbl44, UserInputService.InputBegan:Connect(function(input, gameProcessed)
                        if input.UserInputType == Enum.UserInputType.MouseButton1 then
                            if not gameProcessed and os.clock() - now > 0.5 then
                                fn118(n12)
                            end
                        elseif input.KeyCode == Enum.KeyCode.X then
                            fn119()
                        elseif not gameProcessed then
                            tbl43[input.KeyCode] = true
                        end
                    end))

                    table.insert(tbl44, UserInputService.InputEnded:Connect(function(input)
                        tbl43[input.KeyCode] = nil
                    end))

                    table.insert(tbl44, v25.Died:Connect(fn119))
                    local vector = Vector3.zero

                    local fn120; fn120 = LPH_NO_VIRTUALIZE(function(arg)
                        local v30 = workspace:Spherecast(n12, 1.4, arg, raycastParams)

                        for i = 1, 8 do
                            if not v30 then
                                break
                            end
                            local instance = v30.Instance
                            local model = instance:FindFirstAncestorOfClass("Model")
                            local humanoid = model and model:FindFirstChildOfClass("Humanoid")
                            if instance.Transparency < 0.9 and instance.CanCollide and not humanoid then
                                break
                            end
                            local insert = table.insert
                            local v31 = humanoid and model or instance
                            insert(filterDescendantsInstances, v31)
                            raycastParams.FilterDescendantsInstances = filterDescendantsInstances
                            v30 = workspace:Spherecast(n12, 1.4, arg, raycastParams)
                        end

                        return v30
                    end)

                    local fn121; fn121 = LPH_NO_VIRTUALIZE(function(arg)
                        local n14 = arg

                        for i = 1, 3 do
                            if n14.Magnitude < 0.001 then
                                return
                            end
                            local v30 = fn120(n14)
                            if not v30 then
                                n12 = n12 + n14
                                return
                            end
                            local normal = v30.Normal
                            local n15 = math.max(v30.Distance - 0.05, 0)
                            n12 = n12 + (n14.Unit * n15 + normal * 0.02)
                            local n16 = n14 - n14.Unit * n15
                            n14 = n16 - normal * n16:Dot(normal)
                            vector = vector - normal * math.min(vector:Dot(normal), 0)
                        end
                    end)

                    local raycastParams2 = RaycastParams.new()
                    raycastParams2.FilterType = Enum.RaycastFilterType.Exclude
                    raycastParams2.FilterDescendantsInstances = {currentCamera, v26}
                    local cFrame = currentCamera.CFrame

                    local fn122; fn122 = LPH_NO_VIRTUALIZE(function(arg)
                        return UserInputService:IsKeyDown(arg)
                    end)

                    RunService:BindToRenderStep("CrackHubShahedPilot", Enum.RenderPriority.Last.Value + 5, LPH_NO_VIRTUALIZE(function(arg)
                        if flag17 then
                            return
                        end
                        local n14 = math.min(arg, 0.05)

                        if not flag14 then
                            UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
                            UserInputService.MouseIconEnabled = false
                        end

                        currentCamera.CameraType = Enum.CameraType.Scriptable
                        local lookDelta = flag14 and tbl42.lookDelta or UserInputService:GetMouseDelta()
                        tbl42.lookDelta = Vector2.zero
                        local n15 = 0

                        if fn122(Enum.KeyCode.A) then
                            n15 = 1
                        end

                        if fn122(Enum.KeyCode.D) then
                            n15 = n15 - 1
                        end

                        local n16 = n15 - tbl42.yaw
                        local n17 = -lookDelta.X
                        local n18 = flag14 and 0.0045 or 0.0035
                        local n19 = n17 * n18 + n16 * 1.8 * n14
                        n10 = n10 + n19
                        local clamp = math.clamp
                        local v30 = n11
                        local y = lookDelta.Y
                        local n20 = flag14 and 0.0045 or 0.0035
                        n11 = clamp(v30 - y * n20, -1.45, 1.3)
                        local v31 = fn122(Enum.KeyCode.V)

                        if v31 and not flag16 then
                            local flag19

                            if flag15 then
                                flag19 = false
                            else
                                flag19 = true
                            end

                            flag15 = flag19
                        end

                        flag16 = v31
                        local n21 = CFrame.Angles(0, n10, 0) * CFrame.Angles(n11, 0, 0)
                        local lookVector2 = n21.LookVector
                        local n22 = 0

                        if fn122(Enum.KeyCode.W) then
                            local n23 = flag12

                            if flag12 then
                                local v32 = fn122(Enum.KeyCode.LeftShift)
                                n23 = v32 and 150 or 90
                            end

                            if not n23 then
                                local v32 = fn122(Enum.KeyCode.LeftShift)
                                n23 = v32 and 110 or 60
                            end

                            n22 = n23
                        end

                        if fn122(Enum.KeyCode.S) then
                            local n23 = flag12 and -30 or -25
                            n22 = n23
                        end

                        if flag14 and math.abs(tbl42.throttle) > 0.04 then
                            if tbl42.throttle > 0 then
                                local throttle = tbl42.throttle
                                local n23 = flag12

                                if flag12 then
                                    local boost = tbl42.boost
                                    n23 = boost and 150 or 90
                                end

                                if not n23 then
                                    local boost = tbl42.boost
                                    n23 = boost and 110 or 60
                                end

                                n22 = throttle * n23
                            else
                                local throttle = tbl42.throttle
                                local n23 = flag12 and 30 or 25
                                n22 = throttle * n23
                            end
                        end

                        local n23 = 0
                        local n24 = flag12 and 40 or 28

                        if fn122(Enum.KeyCode.Space) or tbl42.up then
                            n23 = 0 + n24
                        end

                        if fn122(Enum.KeyCode.LeftControl) or fn122(Enum.KeyCode.Q) or tbl42.down then
                            n23 = n23 - n24
                        end

                        local v32 = vector
                        local lerp = v32.Lerp
                        local n25 = lookVector2 * n22 + Vector3.yAxis * n23
                        local min = math.min
                        local n26 = flag12 and 4.5 or 3
                        vector = lerp(v32, n25, min(n14 * n26, 1))
                        n13 = n13 + (math.clamp(n19 / math.max(n14, 0.001) * 0.35, -0.9, 0.9) - n13) * math.min(n14 * 5, 1)
                        local n27 = vector * n14

                        for i, v33 in ipairs(fn100(false, n12, true)) do
                            local v34 = fn71(v33.p)
                            if v34 and (v34.Position - n12).Magnitude < 6 then
                                fn118(v34.Position)
                                return
                            end
                        end

                        fn121(n27)
                        local n28 = CFrame.new(n12) * n21
                        local n29 = flag12 and -math.clamp(vector:Dot(lookVector2) / 150, -0.4, 1) * 0.45 or 0
                        local cframe = CFrame.Angles
                        local v33 = n13
                        local n30 = flag12 and 1.2 or 1
                        local n31 = n28 * cframe(n29, 0, v33 * n30)
                        clone:PivotTo(n31)
                        local upVector = flag12 and n31.UpVector or n31.LookVector

                        for i, v34 in ipairs(tbl39) do
                            v34.CFrame = CFrame.new(v34.Position) * CFrame.fromAxisAngle(upVector, n14 * 45) * (v34.CFrame - v34.Position)
                        end

                        if v29 and flag12 then
                            v29.PlaybackSpeed = 0.9 + vector.Magnitude / 170
                        end

                        local v34

                        if flag15 then
                            local n32 = flag12 and n28 * CFrame.new(0, 0.45, -0.9) * CFrame.Angles(0.1, 0, n13 * 0.6) or n28 * CFrame.new(0, 0.3, -3) * CFrame.Angles(0, 0, n13 * 0.5)
                            v34 = n32
                        else
                            local n32 = flag12 and n28 * CFrame.new(0, 0.8, 2.8) * CFrame.Angles(-0.1, 0, 0) or n28 * CFrame.new(0, 1.1, 4) * CFrame.Angles(-0.08, 0, 0)
                            v34 = n32
                        end

                        if tbl40 then
                            local n32 = os.clock() - now
                            local hit = workspace:Raycast(n12, Vector3.new(0, -400, 0), raycastParams2)
                            tbl40.bat.Text = string.format("BAT %.1fV", 16.8 - n32 * 0.05)
                            tbl40.time.Text = string.format("%02d:%02d", math.floor(n32 / 60), math.floor(n32 % 60))
                            local alt = tbl40.alt
                            local n33 = hit and math.floor(hit.Distance * 0.28) or 99
                            alt.Text = string.format("ALT %dm", n33)
                            tbl40.spd.Text = string.format("%d km/h", math.floor(vector.Magnitude * 0.28 * 3.6))
                        end

                        local v35 = cFrame
                        local lerp2 = v35.Lerp
                        local min2 = math.min
                        local v36 = flag15
                        local n32 = v36 and 25 or 12
                        cFrame = lerp2(v35, v34, min2(n14 * n32, 1))
                        currentCamera.CFrame = cFrame
                        local p = nil
                        local v37 = nil

                        for i, v38 in ipairs(fn100(false, n12, true)) do
                            local v39 = fn71(v38.p)

                            if v39 then
                                local n33 = v39.Position - n12
                                local n34 = n33.Magnitude > 0.1 and vector:Dot(n33.Unit) or 0

                                if n34 > 4 then
                                    local n35 = n33.Magnitude / n34

                                    if not v37 or n35 < v37 then
                                        p = v38.p
                                        v37 = n35
                                    end
                                end
                            end
                        end

                        if tbl41 and (tbl41.p ~= p or v37 > 4.5) then
                            fn112()
                        end

                        if not tbl41 and p and v37 < 3 then
                            fn114(p)
                        end

                        if tbl41 then
                            fn115(n31)
                        end

                        local n33 = 45 - (os.clock() - now)

                        if flag14 then
                            TextLabel4.Text = string.format("stick - fly  ·  drag - aim  ·  buttons - actions  ·  %ds", math.max(0, math.ceil(n33)))
                        else
                            TextLabel4.Text = string.format("mouse - aim  ·  W fly  ·  Shift fast  ·  S back  ·  Space/Ctrl up/down  ·  V view  ·  LMB boom  ·  X exit  ·  %ds", math.max(0, math.ceil(n33)))
                        end

                        if n33 <= 0 then
                            fn118(n12)
                        end
                    end))
                end

                local function fn112()
                    local ok, result = xpcall(fn111, debug.traceback)
                    if ok then
                        return
                    end
                    warn("[CrackHub] Shahed: " .. tostring(result))
                    fn75("Shahed error", tostring(result):match("^[^\n]*"):sub(-110))
                    flag10 = false
                    flag8 = false

                    if flag11 then
                        flag11 = false
                        fn74()
                    end

                    pcall(function()
                        RunService:UnbindFromRenderStep("CrackHubShahedPilot")
                    end)

                    for i, v24 in ipairs({
                        "CrackHubShahedHud",
                        "CrackHubShahedCross",
                        "CrackHubShahedOsd",
                        "CrackHubShahedRec",
                        "CrackHubDroneMobile",
                    }) do
                        local v25 = ScreenGui:FindFirstChild(v24)

                        if v25 then
                            v25:Destroy()
                        end
                    end

                    for i, child in ipairs(workspace.CurrentCamera:GetChildren()) do
                        if child.Name == "CrackHubShahed" then
                            child:Destroy()
                        end
                    end

                    UserInputService.MouseBehavior = Enum.MouseBehavior.Default
                    UserInputService.MouseIconEnabled = true

                    task.spawn(pcall, function()
                        require(localPlayer.PlayerScripts.PlayerModule):GetControls():Enable()
                    end)

                    local v24 = fn()
                    local humanoid = v24 and v24:FindFirstChildOfClass("Humanoid")

                    if v24 then
                        fn98(v24, false)
                    end

                    if humanoid and humanoid.WalkSpeed == 0 then
                        humanoid.WalkSpeed = 16
                        humanoid.JumpPower = 50
                    end

                    local currentCamera = workspace.CurrentCamera
                    currentCamera.CameraType = Enum.CameraType.Custom

                    if humanoid then
                        currentCamera.CameraSubject = humanoid
                    end
                end

                local drone = fn28(Weapons, "Drone", "Drone")

                drone:Segmented("Type", {"Shahed", "FPV"}, str2, function(arg)
                    str2 = arg
                    v23 = tbl37[arg]
                end)

                drone:Segmented("Impact", {"Kill", "Fling"}, str3, function(arg)
                    str3 = arg
                end)

                drone:Button("Launch Drone", "Kill needs the knife; Fling works for every role", function()
                    task.spawn(fn112)
                end)
            end)()
    local function stop()
        if flag then return end
        flag = true
        for _, cleanup in ipairs({fn87, fn89, fn90, fn91}) do
            local ok, err = pcall(cleanup)
            if not ok then warn("[CrackHub Weapons cleanup] " .. tostring(err)) end
        end
        for index = #tbl2, 1, -1 do
            pcall(function() tbl2[index]:Disconnect() end)
        end
        v7.restore()
        fn57()
        for index = #created, 1, -1 do pcall(function() created[index]:Destroy() end) end
        table.clear(tbl2)
        table.clear(created)
    end
    table.insert(tbl2, Window.Gui.Destroying:Connect(stop))
    return {Stop = stop, Groups = Weapons.groups}
end

	local weaponsGui = Instance.new("ScreenGui")
	weaponsGui.Name = "LurimaWeaponsRoot"
	weaponsGui.ResetOnSpawn = false
	weaponsGui.DisplayOrder = 900
	pcall(function() weaponsGui.Parent = (gethui and gethui()) or game:GetService("CoreGui") end)
	if not weaponsGui.Parent then weaponsGui.Parent = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui") end
	local funTab = { AddGroup = function(_, title)
		return LurimaLib.tabs["Visual"]._tab:AddGroup(title, "Right")
	end }
	local window = { Gui = weaponsGui }
	local ok, err = pcall(CrackHub.InstallWeapons, window, funTab)
	if not ok then warn("[Lurima] drone: " .. tostring(err)) end
end

end)
if not __ok3 then warn("[Lurima] Crack Hub features: " .. tostring(__err3)) end


LurimaMobileButton(function()
	local w = LurimaLib._win
	if w then w:SetVisible(not w.Visible) end
end)
LurimaLib:notify({ title = "Lurima", text = "Loaded. Press Insert to open the menu.", life = 4 })
