-- [yue]: darkrp_modules\mainmenu\cl_mainmenu.yue
if SERVER then -- 1
	return -- 2
end -- 1
local GAME_TITLE = "CANNERY" -- 5
local LORE_TITLE = "YOUR SENTENCE." -- 7
local LORE_TEXT = [[Welcome to Kant Station.

You are an EMPLOYEE of the Kommission. Due to your transgressions against the Kommission, you have been incarcerated and deemed a KONVICT.
To leave, you must purchase your freedom. Allocate your skills where they will be best utilized and work hard.
]] -- 8
local UPDATE_TITLE = "Update 0.0.1" -- 15
local UPDATE_TEXT = [[- added recycling plant
- added cannery
- begun playtest
]] -- 16
surface.CreateFont("MM_Title", { -- 23
	font = "HorrorScribbles", -- 23
	size = ScreenScale(28), -- 23
	weight = 800 -- 23
}) -- 23
surface.CreateFont("MM_Button", { -- 24
	font = "Smash Regular", -- 24
	size = ScreenScale(11), -- 24
	weight = 600 -- 24
}) -- 24
surface.CreateFont("MM_Header", { -- 25
	font = "Smash Regular", -- 25
	size = ScreenScale(14), -- 25
	weight = 700 -- 25
}) -- 25
surface.CreateFont("MM_Body", { -- 26
	font = "Smash Regular", -- 26
	size = ScreenScale(8), -- 26
	weight = 400 -- 26
}) -- 26
local BUTTON_SHAKE = ScreenScale(0.6) -- 29
local MakeButton -- 34
MakeButton = function(parent, text, onClick, hoverMat) -- 34
	if isstring(hoverMat) then -- 35
		hoverMat = Material(hoverMat, "smooth mips") -- 36
	end -- 35
	local _with_0 = vgui.Create("DButton", parent) -- 38
	_with_0:SetText("") -- 39
	_with_0:Dock(TOP) -- 40
	_with_0:SetTall(ScrH() * 0.07) -- 41
	_with_0:DockMargin(0, 0, 0, ScrH() * 0.015) -- 42
	_with_0.hoverAlpha = 0 -- 44
	_with_0.Paint = function(self, w, h) -- 45
		local target = self:IsHovered() and 1 or 0 -- 46
		self.hoverAlpha = Lerp(FrameTime() * 12, self.hoverAlpha, target) -- 47
		draw.RoundedBox(6, 0, 0, w, h, Color(20, 20, 20, 200)) -- 49
		draw.RoundedBox(6, 0, 0, w * (0.02 + 0.98 * self.hoverAlpha), h, Color(65, 158, 89, 120 + 100 * self.hoverAlpha)) -- 50
		if hoverMat and not hoverMat:IsError() and self.hoverAlpha > 0.01 then -- 53
			local size = h * 0.8 -- 54
			surface.SetMaterial(hoverMat) -- 55
			surface.SetDrawColor(255, 255, 255, 255 * self.hoverAlpha) -- 56
			surface.DrawTexturedRect(w - size - h * 0.1, (h - size) / 2, size, size) -- 57
		end -- 53
		local shake = BUTTON_SHAKE * self.hoverAlpha -- 59
		local ox, oy = math.Rand(-shake, shake), math.Rand(-shake, shake) -- 60
		draw.SimpleText(text, "MM_Button", w * 0.08 + ox, h / 2 + oy, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER) -- 61
		return -- 63
	end -- 45
	_with_0.OnCursorEntered = function() -- 65
		surface.PlaySound("placenta/ui/menu_hover.wav") -- 66
		return -- 67
	end -- 65
	_with_0.DoClick = function() -- 69
		surface.PlaySound("placenta/ui/menu_open.wav") -- 70
		onClick() -- 71
		return -- 72
	end -- 69
	return _with_0 -- 38
end -- 34
local OpenMainMenu -- 76
OpenMainMenu = function() -- 76
	if IsValid(menuFrame) then -- 77
		menuFrame:Remove() -- 78
	end -- 77
	LocalPlayer().InMainMenu = true -- 80
	local sw, sh = ScrW(), ScrH() -- 82
	local menuFrame = vgui.Create("DFrame") -- 84
	menuFrame:SetSize(sw, sh) -- 85
	menuFrame:SetPos(0, 0) -- 86
	menuFrame:SetTitle("") -- 87
	menuFrame:ShowCloseButton(false) -- 88
	menuFrame:SetDraggable(false) -- 89
	menuFrame:MakePopup() -- 90
	menuFrame:SetKeyboardInputEnabled(false) -- 91
	menuFrame.Paint = function(self, w, h) -- 92
		surface.SetDrawColor(49, 74, 56, 240) -- 93
		surface.DrawRect(0, 0, w, h) -- 94
		draw.SimpleText(GAME_TITLE, "MM_Title", w * 0.06, h * 0.12, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER) -- 95
		return -- 97
	end -- 92
	local buttonPanel = vgui.Create("DPanel", menuFrame) -- 100
	buttonPanel:SetPos(sw * 0.06, sh * 0.25) -- 101
	buttonPanel:SetSize(sw * 0.25, sh * 0.5) -- 102
	buttonPanel.Paint = nil -- 103
	local content = vgui.Create("DPanel", menuFrame) -- 106
	content:SetPos(sw * 0.38, sh * 0.2) -- 107
	content:SetSize(sw * 0.55, sh * 0.65) -- 108
	content:SetVisible(false) -- 109
	content.Paint = function(self, w, h) -- 110
		draw.RoundedBox(8, 0, 0, w, h, Color(0, 0, 0, 190)) -- 111
		return -- 112
	end -- 110
	local currentTab = nil -- 114
	local ShowText -- 115
	ShowText = function(tabName, title, body) -- 115
		if currentTab == tabName and content:IsVisible() then -- 117
			content:SetVisible(false) -- 118
			currentTab = nil -- 119
			return -- 120
		end -- 117
		currentTab = tabName -- 121
		content:Clear() -- 123
		content:SetVisible(true) -- 124
		local header = vgui.Create("DLabel", content) -- 126
		header:Dock(TOP) -- 127
		header:DockMargin(24, 20, 24, 10) -- 128
		header:SetFont("MM_Header") -- 129
		header:SetText(title) -- 130
		header:SetTextColor(Color(220, 60, 60)) -- 131
		header:SizeToContents() -- 132
		local scroll = vgui.Create("DScrollPanel", content) -- 134
		scroll:Dock(FILL) -- 135
		scroll:DockMargin(24, 0, 24, 20) -- 136
		local label = vgui.Create("DLabel", scroll) -- 138
		label:Dock(TOP) -- 139
		label:SetFont("MM_Body") -- 140
		label:SetText(body) -- 141
		label:SetTextColor(color_white) -- 142
		label:SetWrap(true) -- 143
		return label:SetAutoStretchVertical(true) -- 144
	end -- 115
	local onConviction -- 146
	onConviction = function() -- 146
		net.Start("MainMenu_RequestSpawn") -- 147
		net.SendToServer() -- 148
		LocalPlayer().InMainMenu = false -- 149
		if MUSIC then -- 150
			MUSIC:Reset() -- 150
		end -- 150
		return menuFrame:AlphaTo(0, 0.4, 0, function() -- 151
			if IsValid(menuFrame) then -- 152
				return menuFrame:Remove() -- 153
			end -- 152
		end) -- 153
	end -- 146
	MakeButton(buttonPanel, "CONVICTION", onConviction, "gamepadui/achievements/hl2_escape_apartmentraid") -- 155
	MakeButton(buttonPanel, "SENTENCE", (function() -- 156
		return ShowText("lore", LORE_TITLE, LORE_TEXT) -- 156
	end), "gamepadui/achievements/hl2_beat_plazastandoff") -- 156
	return MakeButton(buttonPanel, "UPDATE", (function() -- 157
		return ShowText("update", UPDATE_TITLE, UPDATE_TEXT) -- 157
	end), "gamepadui/achievements/hl2_break_miniteleporter") -- 157
end -- 76
hook.Add("InitPostEntity", "MainMenu_Open", OpenMainMenu) -- 160
return concommand.Add("mainmenu_open", OpenMainMenu) -- 163
