-- [yue]: darkrp_modules\menu\cl_mainmenu.yue
if SERVER then -- 1
	return -- 2
end -- 1
local GAME_TITLE = "CANNERY" -- 5
local LORE_TITLE = "YOUR SENTENCE." -- 7
local LORE_TEXT = [[Welcome to Kant Station.

Very far into the future, humanity has spread out far across the galaxy, and left Earth in a state of decay. Those who remained on Earth lived in only a few controlled territories due to global warming causing all of Earth’s ice to melt. Soon, the leaders who remained on Earth were given a deal by a collection of oligarchs and businessmen. 
The Earth will be made into a hub for manufacturing, the factories left by those who departed will be operational again, and the profits will be large. Those who are left will be employed, free to leave if they can afford it, and those who come will either be employed or become investors. After this deal was made the Earth metamorphosed into something unrecognizable. An industrial hub that was oiled by the blood of those who worked there. 
Eventually people stopped coming, stopped repopulating, and stopped working. The Earth and the Kommission would fall if this persisted, they needed a way to gain a constant stream of employment. They took prisoners from all across the territories and began running trials.
]] -- 8
local UPDATE_TITLE = "Trial 2" -- 16
local UPDATE_TEXT = [[- regurgitator
- goals and rewards
- urchin imports
- guilt
- pause menu
- sweatshop
- 2 gas masks
- 4 hats
- 6 jackets
- suit and sunglasses
- air exchange
]] -- 17
local DISCORD_URL = "https://discord.gg/9NYaMUCUyK" -- 31
surface.CreateFont("MM_Title", { -- 34
	font = "HorrorScribbles", -- 34
	size = ScreenScale(28), -- 34
	weight = 800 -- 34
}) -- 34
surface.CreateFont("MM_Button", { -- 35
	font = "Smash Regular", -- 35
	size = ScreenScale(11), -- 35
	weight = 600 -- 35
}) -- 35
surface.CreateFont("MM_Header", { -- 36
	font = "Smash Regular", -- 36
	size = ScreenScale(14), -- 36
	weight = 700 -- 36
}) -- 36
surface.CreateFont("MM_Body", { -- 37
	font = "Smash Regular", -- 37
	size = ScreenScale(8), -- 37
	weight = 400 -- 37
}) -- 37
local BUTTON_SHAKE = ScreenScale(0.6) -- 39
local MAX_LABEL_BYTES = 900 -- 41
local AddBodyText -- 43
AddBodyText = function(parent, body, font) -- 43
	body = body:gsub("%s+$", "") -- 44
	local _list_0 = string.Explode("\n", body) -- 45
	for _index_0 = 1, #_list_0 do -- 45
		local line = _list_0[_index_0] -- 45
		if line == "" then -- 46
			line = " " -- 46
		end -- 46
		while #line > 0 do -- 47
			local cut = #line -- 48
			if cut > MAX_LABEL_BYTES then -- 49
				cut = MAX_LABEL_BYTES -- 50
				while cut > 1 and line:sub(cut, cut) ~= " " do -- 51
					cut = cut - 1 -- 52
				end -- 52
				if cut <= 1 then -- 53
					cut = MAX_LABEL_BYTES -- 53
				end -- 53
			end -- 49
			local chunk = line:sub(1, cut) -- 54
			line = line:sub(cut + 1) -- 55
			do -- 56
				local _with_0 = vgui.Create("DLabel", parent) -- 56
				_with_0:Dock(TOP) -- 57
				_with_0:SetFont(font) -- 58
				_with_0:SetText(chunk) -- 59
				_with_0:SetTextColor(color_white) -- 60
				_with_0:SetWrap(true) -- 61
				_with_0:SetAutoStretchVertical(true) -- 62
			end -- 56
		end -- 62
	end -- 62
	return -- 63
end -- 43
local MakeButton -- 65
MakeButton = function(parent, text, onClick, hoverMat) -- 65
	if isstring(hoverMat) then -- 66
		hoverMat = Material(hoverMat, "smooth mips") -- 67
	end -- 66
	local _with_0 = vgui.Create("DButton", parent) -- 69
	_with_0:SetText("") -- 70
	_with_0:Dock(TOP) -- 71
	_with_0:SetTall(ScrH() * 0.07) -- 72
	_with_0:DockMargin(0, 0, 0, ScrH() * 0.015) -- 73
	_with_0.hoverAlpha = 0 -- 75
	_with_0.Paint = function(self, w, h) -- 76
		local target = self:IsHovered() and 1 or 0 -- 77
		self.hoverAlpha = Lerp(FrameTime() * 12, self.hoverAlpha, target) -- 78
		draw.RoundedBox(6, 0, 0, w, h, Color(20, 20, 20, 200)) -- 80
		draw.RoundedBox(6, 0, 0, w * (0.02 + 0.98 * self.hoverAlpha), h, Color(65, 158, 89, 120 + 100 * self.hoverAlpha)) -- 81
		if hoverMat and not hoverMat:IsError() and self.hoverAlpha > 0.01 then -- 84
			local size = h * 0.8 -- 85
			surface.SetMaterial(hoverMat) -- 86
			surface.SetDrawColor(255, 255, 255, 255 * self.hoverAlpha) -- 87
			surface.DrawTexturedRect(w - size - h * 0.1, (h - size) / 2, size, size) -- 88
		end -- 84
		local shake = BUTTON_SHAKE * self.hoverAlpha -- 90
		local ox, oy = math.Rand(-shake, shake), math.Rand(-shake, shake) -- 91
		draw.SimpleText(text, "MM_Button", w * 0.08 + ox, h / 2 + oy, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER) -- 92
		return -- 94
	end -- 76
	_with_0.OnCursorEntered = function() -- 96
		surface.PlaySound("cannery/ui/interactor_hoverover.ogg") -- 97
		return -- 98
	end -- 96
	_with_0.DoClick = function() -- 100
		surface.PlaySound("cannery/ui/interactor_scrolldown.ogg") -- 101
		onClick() -- 102
		return -- 103
	end -- 100
	return _with_0 -- 69
end -- 65
local OpenMainMenu -- 106
OpenMainMenu = function() -- 106
	if IsValid(menuFrame) then -- 107
		menuFrame:Remove() -- 108
	end -- 107
	LocalPlayer().InMainMenu = true -- 110
	local sw, sh = ScrW(), ScrH() -- 112
	local menuFrame = vgui.Create("DFrame") -- 114
	menuFrame:SetSize(sw, sh) -- 115
	menuFrame:SetPos(0, 0) -- 116
	menuFrame:SetTitle("") -- 117
	menuFrame:ShowCloseButton(false) -- 118
	menuFrame:SetDraggable(false) -- 119
	menuFrame:MakePopup() -- 120
	menuFrame:SetKeyboardInputEnabled(false) -- 121
	menuFrame.Paint = function(self, w, h) -- 122
		surface.SetDrawColor(49, 74, 56, 240) -- 123
		surface.DrawRect(0, 0, w, h) -- 124
		draw.SimpleText(GAME_TITLE, "MM_Title", w * 0.06, h * 0.12, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER) -- 125
		return -- 127
	end -- 122
	local buttonPanel = vgui.Create("DPanel", menuFrame) -- 130
	buttonPanel:SetPos(sw * 0.06, sh * 0.25) -- 131
	buttonPanel:SetSize(sw * 0.25, sh * 0.5) -- 132
	buttonPanel.Paint = nil -- 133
	local content = vgui.Create("DPanel", menuFrame) -- 136
	content:SetPos(sw * 0.38, sh * 0.2) -- 137
	content:SetSize(sw * 0.55, sh * 0.65) -- 138
	content:SetVisible(false) -- 139
	content.Paint = function(self, w, h) -- 140
		draw.RoundedBox(8, 0, 0, w, h, Color(0, 0, 0, 190)) -- 141
		return -- 142
	end -- 140
	local currentTab = nil -- 144
	local ShowText -- 145
	ShowText = function(tabName, title, body) -- 145
		if currentTab == tabName and content:IsVisible() then -- 147
			content:SetVisible(false) -- 148
			currentTab = nil -- 149
			return -- 150
		end -- 147
		currentTab = tabName -- 151
		content:Clear() -- 153
		content:SetVisible(true) -- 154
		local header = vgui.Create("DLabel", content) -- 156
		header:Dock(TOP) -- 157
		header:DockMargin(24, 20, 24, 10) -- 158
		header:SetFont("MM_Header") -- 159
		header:SetText(title) -- 160
		header:SetTextColor(Color(220, 60, 60)) -- 161
		header:SizeToContents() -- 162
		local scroll = vgui.Create("DScrollPanel", content) -- 164
		scroll:Dock(FILL) -- 165
		scroll:DockMargin(24, 0, 24, 20) -- 166
		return AddBodyText(scroll, body, "MM_Body") -- 168
	end -- 145
	local onConviction -- 170
	onConviction = function() -- 170
		net.Start("MainMenu_RequestSpawn") -- 171
		net.SendToServer() -- 172
		LocalPlayer().InMainMenu = false -- 173
		if MUSIC then -- 174
			MUSIC:Reset() -- 174
		end -- 174
		return menuFrame:AlphaTo(0, 0.4, 0, function() -- 175
			if IsValid(menuFrame) then -- 176
				return menuFrame:Remove() -- 177
			end -- 176
		end) -- 177
	end -- 170
	MakeButton(buttonPanel, "CONVICTION", onConviction, "skeleton/icons/status/pain.png") -- 179
	MakeButton(buttonPanel, "SENTENCE", (function() -- 180
		return ShowText("lore", LORE_TITLE, LORE_TEXT) -- 180
	end), "skeleton/icons/status/unbalance.png") -- 180
	MakeButton(buttonPanel, "UPDATE", (function() -- 181
		return ShowText("update", UPDATE_TITLE, UPDATE_TEXT) -- 181
	end), "skeleton/icons/status/radiation.png") -- 181
	return MakeButton(buttonPanel, "DISCORD", (function() -- 182
		return gui.OpenURL(DISCORD_URL) -- 182
	end), "skeleton/icons/prompt/message.png") -- 182
end -- 106
hook.Add("InitPostEntity", "MainMenu_Open", OpenMainMenu) -- 185
return concommand.Add("mainmenu_open", OpenMainMenu) -- 188
