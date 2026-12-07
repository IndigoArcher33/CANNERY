-- [yue]: darkrp_modules\menu\cl_pausemenu.yue
if SERVER then -- 1
	return -- 2
end -- 1
local PAUSE_TITLE = "PAUSED" -- 5
local DISCORD_URL = "https://discord.gg/9NYaMUCUyK" -- 6
local NO_GOAL_TEXT = "You have no goal. Work hard and await instruction from the Kommission." -- 7
surface.CreateFont("PM_Title", { -- 10
	font = "HorrorScribbles", -- 10
	size = ScreenScale(28), -- 10
	weight = 800 -- 10
}) -- 10
surface.CreateFont("PM_Button", { -- 11
	font = "Smash Regular", -- 11
	size = ScreenScale(11), -- 11
	weight = 600 -- 11
}) -- 11
surface.CreateFont("PM_Header", { -- 12
	font = "Smash Regular", -- 12
	size = ScreenScale(14), -- 12
	weight = 700 -- 12
}) -- 12
surface.CreateFont("PM_Body", { -- 13
	font = "Smash Regular", -- 13
	size = ScreenScale(8), -- 13
	weight = 400 -- 13
}) -- 13
local BUTTON_SHAKE = ScreenScale(0.6) -- 15
local MAX_LABEL_BYTES = 900 -- 17
local AddBodyText -- 19
AddBodyText = function(parent, body, font) -- 19
	body = body:gsub("%s+$", "") -- 20
	local _list_0 = string.Explode("\n", body) -- 21
	for _index_0 = 1, #_list_0 do -- 21
		local line = _list_0[_index_0] -- 21
		if line == "" then -- 22
			line = " " -- 22
		end -- 22
		while #line > 0 do -- 23
			local cut = #line -- 24
			if cut > MAX_LABEL_BYTES then -- 25
				cut = MAX_LABEL_BYTES -- 26
				while cut > 1 and line:sub(cut, cut) ~= " " do -- 27
					cut = cut - 1 -- 28
				end -- 28
				if cut <= 1 then -- 29
					cut = MAX_LABEL_BYTES -- 29
				end -- 29
			end -- 25
			local chunk = line:sub(1, cut) -- 30
			line = line:sub(cut + 1) -- 31
			do -- 32
				local _with_0 = vgui.Create("DLabel", parent) -- 32
				_with_0:Dock(TOP) -- 33
				_with_0:SetFont(font) -- 34
				_with_0:SetText(chunk) -- 35
				_with_0:SetTextColor(color_white) -- 36
				_with_0:SetWrap(true) -- 37
				_with_0:SetAutoStretchVertical(true) -- 38
			end -- 32
		end -- 38
	end -- 38
	return -- 39
end -- 19
local pauseFrame -- 41
local skipPauseHook -- 42
local MakeButton -- 44
MakeButton = function(parent, text, onClick, hoverMat) -- 44
	if isstring(hoverMat) then -- 45
		hoverMat = Material(hoverMat, "smooth mips") -- 46
	end -- 45
	local _with_0 = vgui.Create("DButton", parent) -- 48
	_with_0:SetText("") -- 49
	_with_0:Dock(TOP) -- 50
	_with_0:SetTall(ScrH() * 0.07) -- 51
	_with_0:DockMargin(0, 0, 0, ScrH() * 0.015) -- 52
	_with_0.hoverAlpha = 0 -- 54
	_with_0.Paint = function(self, w, h) -- 55
		local target = self:IsHovered() and 1 or 0 -- 56
		self.hoverAlpha = Lerp(FrameTime() * 12, self.hoverAlpha, target) -- 57
		draw.RoundedBox(6, 0, 0, w, h, Color(20, 20, 20, 200)) -- 59
		draw.RoundedBox(6, 0, 0, w * (0.02 + 0.98 * self.hoverAlpha), h, Color(65, 158, 89, 120 + 100 * self.hoverAlpha)) -- 60
		if hoverMat and not hoverMat:IsError() and self.hoverAlpha > 0.01 then -- 63
			local size = h * 0.8 -- 64
			surface.SetMaterial(hoverMat) -- 65
			surface.SetDrawColor(255, 255, 255, 255 * self.hoverAlpha) -- 66
			surface.DrawTexturedRect(w - size - h * 0.1, (h - size) / 2, size, size) -- 67
		end -- 63
		local shake = BUTTON_SHAKE * self.hoverAlpha -- 69
		local ox, oy = math.Rand(-shake, shake), math.Rand(-shake, shake) -- 70
		draw.SimpleText(text, "PM_Button", w * 0.08 + ox, h / 2 + oy, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER) -- 71
		return -- 73
	end -- 55
	_with_0.OnCursorEntered = function() -- 75
		surface.PlaySound("cannery/ui/interactor_hoverover.ogg") -- 76
		return -- 77
	end -- 75
	_with_0.DoClick = function() -- 79
		surface.PlaySound("cannery/ui/interactor_scrolldown.ogg") -- 80
		onClick() -- 81
		return -- 82
	end -- 79
	return _with_0 -- 48
end -- 44
local GOAL_COLOR = Color(220, 60, 60) -- 85
local GOAL_DONE_COLOR = Color(65, 200, 89) -- 86
local GoalBody -- 89
GoalBody = function(ply, goal) -- 89
	local desc = goal.GetDesc and goal:GetDesc(ply) or goal.desc -- 90
	if ply.HasCompletedGoal and ply:HasCompletedGoal(goal.index) then -- 91
		local cells = GOAL_TICKET_STEM_CELLS or 5 -- 92
		return tostring(desc) .. "\n\nGOAL COMPLETE. Your ticket will now grant " .. tostring(cells) .. " stem cells." -- 93
	end -- 91
	local progress = goal.GetProgressText and goal:GetProgressText(ply) -- 94
	return progress and tostring(desc) .. "\n\n" .. tostring(progress) or desc -- 95
end -- 89
local GetGoalText -- 98
GetGoalText = function(ply) -- 98
	local goals = (GOALS and ply.GoalList) and ply:GoalList() or { } -- 99
	if #goals == 0 then -- 100
		return "NO GOAL.", NO_GOAL_TEXT, GOAL_COLOR -- 101
	end -- 100
	local done = ply.HasCompletedAnyGoal and ply:HasCompletedAnyGoal() -- 103
	local color = done and GOAL_DONE_COLOR or GOAL_COLOR -- 104
	if #goals == 1 then -- 106
		local goal = goals[1] -- 107
		return string.upper(goal.name), GoalBody(ply, goal), color -- 108
	end -- 106
	local lines -- 110
	do -- 110
		local _accum_0 = { } -- 110
		local _len_0 = 1 -- 110
		for _index_0 = 1, #goals do -- 110
			local goal = goals[_index_0] -- 110
			_accum_0[_len_0] = tostring(string.upper(goal.name)) .. "\n" .. tostring(GoalBody(ply, goal)) -- 111
			_len_0 = _len_0 + 1 -- 111
		end -- 111
		lines = _accum_0 -- 110
	end -- 111
	return "YOUR GOALS.", table.concat(lines, "\n\n"), color -- 112
end -- 98
local GoalStateKey -- 115
GoalStateKey = function(ply) -- 115
	if not (GOALS and ply.GoalProgress) then -- 116
		return "" -- 116
	end -- 116
	local parts = { -- 117
		ply:Goals(), -- 117
		ply:GoalsCompleted() -- 117
	} -- 117
	local _list_0 = ply:GoalList() -- 118
	for _index_0 = 1, #_list_0 do -- 118
		local goal = _list_0[_index_0] -- 118
		parts[#parts + 1] = ply:GoalProgress(goal.index) -- 118
	end -- 118
	return table.concat(parts, ",") -- 119
end -- 115
local GetJobText -- 123
GetJobText = function(ply) -- 123
	local job = RPExtraTeams and RPExtraTeams[ply:Team()] -- 124
	if not job then -- 125
		return string.upper(team.GetName(ply:Team())), "", team.GetColor(ply:Team()) -- 126
	end -- 125
	local lines = { } -- 128
	if job.description and job.description ~= "" then -- 129
		lines[#lines + 1] = job.description -- 129
	end -- 129
	if job.Reflection and job.Reflection ~= "" then -- 130
		if #lines > 0 then -- 131
			lines[#lines + 1] = "" -- 131
		end -- 131
		lines[#lines + 1] = "\"" .. tostring(job.Reflection) .. "\"" -- 132
	end -- 130
	return string.upper(job.name), table.concat(lines, "\n"), job.color -- 133
end -- 123
local ClosePauseMenu -- 136
ClosePauseMenu = function() -- 136
	if IsValid(pauseFrame) then -- 137
		pauseFrame:Remove() -- 138
	end -- 137
	pauseFrame = nil -- 139
end -- 136
local OpenPauseMenu -- 142
OpenPauseMenu = function() -- 142
	ClosePauseMenu() -- 143
	local sw, sh = ScrW(), ScrH() -- 145
	pauseFrame = vgui.Create("DFrame") -- 147
	pauseFrame:SetSize(sw, sh) -- 148
	pauseFrame:SetPos(0, 0) -- 149
	pauseFrame:SetTitle("") -- 150
	pauseFrame:ShowCloseButton(false) -- 151
	pauseFrame:SetDraggable(false) -- 152
	pauseFrame:MakePopup() -- 153
	pauseFrame:SetKeyboardInputEnabled(false) -- 154
	pauseFrame.Paint = function(self, w, h) -- 155
		surface.SetDrawColor(49, 74, 56, 240) -- 156
		surface.DrawRect(0, 0, w, h) -- 157
		draw.SimpleText(PAUSE_TITLE, "PM_Title", w * 0.06, h * 0.12, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER) -- 158
		return -- 160
	end -- 155
	local buttonPanel = vgui.Create("DPanel", pauseFrame) -- 163
	buttonPanel:SetPos(sw * 0.06, sh * 0.25) -- 164
	buttonPanel:SetSize(sw * 0.25, sh * 0.6) -- 165
	buttonPanel.Paint = nil -- 166
	local content = vgui.Create("DPanel", pauseFrame) -- 169
	content:SetPos(sw * 0.38, sh * 0.2) -- 170
	content:SetSize(sw * 0.55, sh * 0.65) -- 171
	content:SetVisible(false) -- 172
	content.Paint = function(self, w, h) -- 173
		draw.RoundedBox(8, 0, 0, w, h, Color(0, 0, 0, 190)) -- 174
		return -- 175
	end -- 173
	local currentTab = nil -- 177
	local ShowText -- 178
	ShowText = function(tabName, title, body, titleColor, refresh) -- 178
		if titleColor == nil then -- 178
			titleColor = Color(220, 60, 60) -- 178
		end -- 178
		if not refresh and currentTab == tabName and content:IsVisible() then -- 180
			content:SetVisible(false) -- 181
			currentTab = nil -- 182
			return -- 183
		end -- 180
		currentTab = tabName -- 184
		content:Clear() -- 186
		content:SetVisible(true) -- 187
		local header = vgui.Create("DLabel", content) -- 189
		header:Dock(TOP) -- 190
		header:DockMargin(24, 20, 24, 10) -- 191
		header:SetFont("PM_Header") -- 192
		header:SetText(title) -- 193
		header:SetTextColor(titleColor) -- 194
		header:SizeToContents() -- 195
		local scroll = vgui.Create("DScrollPanel", content) -- 197
		scroll:Dock(FILL) -- 198
		scroll:DockMargin(24, 0, 24, 20) -- 199
		return AddBodyText(scroll, body, "PM_Body") -- 201
	end -- 178
	local goalState = nil -- 203
	local showGoal -- 204
	showGoal = function(refresh) -- 204
		local lp = LocalPlayer() -- 205
		goalState = GoalStateKey(lp) -- 206
		local title, body, color = GetGoalText(lp) -- 207
		return ShowText("goal", title, body, color, refresh) -- 208
	end -- 204
	pauseFrame.Think = function(self) -- 210
		vgui.GetControlTable("DFrame").Think(self) -- 211
		if not (currentTab == "goal" and content:IsVisible()) then -- 212
			return -- 212
		end -- 212
		if GoalStateKey(LocalPlayer()) ~= goalState then -- 213
			return showGoal(true) -- 213
		end -- 213
	end -- 210
	local showJob -- 215
	showJob = function() -- 215
		local title, body, color = GetJobText(LocalPlayer()) -- 216
		return ShowText("job", title, body, color) -- 217
	end -- 215
	local openGameMenu -- 219
	openGameMenu = function() -- 219
		ClosePauseMenu() -- 220
		skipPauseHook = true -- 221
		gui.ActivateGameUI() -- 222
		return timer.Simple(0, function() -- 223
			skipPauseHook = nil -- 223
		end) -- 223
	end -- 219
	MakeButton(buttonPanel, "RESUME", ClosePauseMenu, "skeleton/icons/status/pain.png") -- 225
	MakeButton(buttonPanel, "GOAL", (function() -- 226
		return showGoal() -- 226
	end), "skeleton/icons/prompt/lightbulb-on.png") -- 226
	MakeButton(buttonPanel, "JOB", showJob, "skeleton/icons/prompt/badge-account-horizontal.png") -- 227
	MakeButton(buttonPanel, "OPTIONS", openGameMenu, "skeleton/icons/status/radiation.png") -- 228
	MakeButton(buttonPanel, "DISCORD", (function() -- 229
		return gui.OpenURL(DISCORD_URL) -- 229
	end), "skeleton/icons/prompt/message.png") -- 229
	return showGoal() -- 232
end -- 142
hook.Add("OnPauseMenuShow", "PauseMenu_Open", function() -- 236
	if skipPauseHook then -- 237
		return -- 237
	end -- 237
	if IsValid(pauseFrame) then -- 239
		ClosePauseMenu() -- 240
		return false -- 241
	end -- 239
	local lp = LocalPlayer() -- 243
	if not IsValid(lp) or lp.InMainMenu then -- 245
		return -- 245
	end -- 245
	local focus = vgui.GetKeyboardFocus() -- 246
	if IsValid(focus) then -- 247
		return -- 247
	end -- 247
	OpenPauseMenu() -- 249
	return false -- 250
end) -- 236
return concommand.Add("pausemenu_open", OpenPauseMenu) -- 252
