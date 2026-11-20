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
- added cannery (bugs, rats, and mystery meat)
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
local BUTTON_SHAKE = ScreenScale(0.6) -- 28
local MakeButton -- 30
MakeButton = function(parent, text, onClick, hoverMat) -- 30
	if isstring(hoverMat) then -- 31
		hoverMat = Material(hoverMat, "smooth mips") -- 32
	end -- 31
	local _with_0 = vgui.Create("DButton", parent) -- 34
	_with_0:SetText("") -- 35
	_with_0:Dock(TOP) -- 36
	_with_0:SetTall(ScrH() * 0.07) -- 37
	_with_0:DockMargin(0, 0, 0, ScrH() * 0.015) -- 38
	_with_0.hoverAlpha = 0 -- 40
	_with_0.Paint = function(self, w, h) -- 41
		local target = self:IsHovered() and 1 or 0 -- 42
		self.hoverAlpha = Lerp(FrameTime() * 12, self.hoverAlpha, target) -- 43
		draw.RoundedBox(6, 0, 0, w, h, Color(20, 20, 20, 200)) -- 45
		draw.RoundedBox(6, 0, 0, w * (0.02 + 0.98 * self.hoverAlpha), h, Color(65, 158, 89, 120 + 100 * self.hoverAlpha)) -- 46
		if hoverMat and not hoverMat:IsError() and self.hoverAlpha > 0.01 then -- 49
			local size = h * 0.8 -- 50
			surface.SetMaterial(hoverMat) -- 51
			surface.SetDrawColor(255, 255, 255, 255 * self.hoverAlpha) -- 52
			surface.DrawTexturedRect(w - size - h * 0.1, (h - size) / 2, size, size) -- 53
		end -- 49
		local shake = BUTTON_SHAKE * self.hoverAlpha -- 55
		local ox, oy = math.Rand(-shake, shake), math.Rand(-shake, shake) -- 56
		draw.SimpleText(text, "MM_Button", w * 0.08 + ox, h / 2 + oy, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER) -- 57
		return -- 59
	end -- 41
	_with_0.OnCursorEntered = function() -- 61
		surface.PlaySound("cannery/ui/interactor_hoverover.ogg") -- 62
		return -- 63
	end -- 61
	_with_0.DoClick = function() -- 65
		surface.PlaySound("cannery/ui/interactor_scrolldown.ogg") -- 66
		onClick() -- 67
		return -- 68
	end -- 65
	return _with_0 -- 34
end -- 30
local OpenMainMenu -- 71
OpenMainMenu = function() -- 71
	if IsValid(menuFrame) then -- 72
		menuFrame:Remove() -- 73
	end -- 72
	LocalPlayer().InMainMenu = true -- 75
	local sw, sh = ScrW(), ScrH() -- 77
	local menuFrame = vgui.Create("DFrame") -- 79
	menuFrame:SetSize(sw, sh) -- 80
	menuFrame:SetPos(0, 0) -- 81
	menuFrame:SetTitle("") -- 82
	menuFrame:ShowCloseButton(false) -- 83
	menuFrame:SetDraggable(false) -- 84
	menuFrame:MakePopup() -- 85
	menuFrame:SetKeyboardInputEnabled(false) -- 86
	menuFrame.Paint = function(self, w, h) -- 87
		surface.SetDrawColor(49, 74, 56, 240) -- 88
		surface.DrawRect(0, 0, w, h) -- 89
		draw.SimpleText(GAME_TITLE, "MM_Title", w * 0.06, h * 0.12, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER) -- 90
		return -- 92
	end -- 87
	local buttonPanel = vgui.Create("DPanel", menuFrame) -- 95
	buttonPanel:SetPos(sw * 0.06, sh * 0.25) -- 96
	buttonPanel:SetSize(sw * 0.25, sh * 0.5) -- 97
	buttonPanel.Paint = nil -- 98
	local content = vgui.Create("DPanel", menuFrame) -- 101
	content:SetPos(sw * 0.38, sh * 0.2) -- 102
	content:SetSize(sw * 0.55, sh * 0.65) -- 103
	content:SetVisible(false) -- 104
	content.Paint = function(self, w, h) -- 105
		draw.RoundedBox(8, 0, 0, w, h, Color(0, 0, 0, 190)) -- 106
		return -- 107
	end -- 105
	local currentTab = nil -- 109
	local ShowText -- 110
	ShowText = function(tabName, title, body) -- 110
		if currentTab == tabName and content:IsVisible() then -- 112
			content:SetVisible(false) -- 113
			currentTab = nil -- 114
			return -- 115
		end -- 112
		currentTab = tabName -- 116
		content:Clear() -- 118
		content:SetVisible(true) -- 119
		local header = vgui.Create("DLabel", content) -- 121
		header:Dock(TOP) -- 122
		header:DockMargin(24, 20, 24, 10) -- 123
		header:SetFont("MM_Header") -- 124
		header:SetText(title) -- 125
		header:SetTextColor(Color(220, 60, 60)) -- 126
		header:SizeToContents() -- 127
		local scroll = vgui.Create("DScrollPanel", content) -- 129
		scroll:Dock(FILL) -- 130
		scroll:DockMargin(24, 0, 24, 20) -- 131
		local label = vgui.Create("DLabel", scroll) -- 133
		label:Dock(TOP) -- 134
		label:SetFont("MM_Body") -- 135
		label:SetText(body) -- 136
		label:SetTextColor(color_white) -- 137
		label:SetWrap(true) -- 138
		return label:SetAutoStretchVertical(true) -- 139
	end -- 110
	local onConviction -- 141
	onConviction = function() -- 141
		net.Start("MainMenu_RequestSpawn") -- 142
		net.SendToServer() -- 143
		LocalPlayer().InMainMenu = false -- 144
		if MUSIC then -- 145
			MUSIC:Reset() -- 145
		end -- 145
		return menuFrame:AlphaTo(0, 0.4, 0, function() -- 146
			if IsValid(menuFrame) then -- 147
				return menuFrame:Remove() -- 148
			end -- 147
		end) -- 148
	end -- 141
	MakeButton(buttonPanel, "CONVICTION", onConviction, "skeleton/icons/status/pain.png") -- 150
	MakeButton(buttonPanel, "SENTENCE", (function() -- 151
		return ShowText("lore", LORE_TITLE, LORE_TEXT) -- 151
	end), "skeleton/icons/status/unbalance.png") -- 151
	return MakeButton(buttonPanel, "UPDATE", (function() -- 152
		return ShowText("update", UPDATE_TITLE, UPDATE_TEXT) -- 152
	end), "skeleton/icons/status/radiation.png") -- 152
end -- 71
hook.Add("InitPostEntity", "MainMenu_Open", OpenMainMenu) -- 155
return concommand.Add("mainmenu_open", OpenMainMenu) -- 158
