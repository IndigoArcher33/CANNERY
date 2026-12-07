-- [yue]: darkrp_modules\actionmenu\cl_actionmenu.yue
GAMEMODE.action_menu = { -- 5
	on = false, -- 5
	target = nil, -- 6
	where = Vector(0, 0, 0), -- 7
	options = { }, -- 8
	create_time = 0, -- 10
	choice_idx = -1, -- 11
	cursor = true, -- 13
	width = 0 -- 15
} -- 4
local get_intrinsic_actions -- 18
get_intrinsic_actions = function() -- 18
	local actions = { } -- 19
	local wep = lp:GetActiveWeapon() -- 20
	if wep:IsValid() and wep:GetModel() ~= "" then -- 21
		actions[#actions + 1] = { -- 22
			desc = "Drop " .. tostring(wep.PrintName), -- 22
			func = (function() -- 22
				return netstream.Send("DropWeapon") -- 22
			end) -- 22
		} -- 22
	end -- 21
	local door = GAMEMODE.action_menu.target -- 23
	if IsValid(door) and door:isDoor() and door:isKeysOwnedBy(lp) then -- 24
		local desc = door:GetNWBool("evilrp_locked") and "Unlock" or "Lock" -- 25
		actions[#actions + 1] = { -- 26
			desc = desc, -- 26
			func = (function() -- 26
				return netstream.Send("ToggleDoorLock", door) -- 26
			end) -- 26
		} -- 26
	end -- 24
	actions[#actions + 1] = { -- 27
		desc = "Payment", -- 27
		func = (function() -- 27
			return netstream.Send("BeginPaying") -- 27
		end) -- 27
	} -- 27
	if lp:CanBuild() then -- 28
		actions[#actions + 1] = { -- 29
			desc = "Build", -- 29
			func = (function() -- 29
				return netstream.Send("BeginBuild") -- 29
			end) -- 29
		} -- 29
	end -- 28
	if lp:CanSell() then -- 30
		actions[#actions + 1] = { -- 31
			desc = "Sell", -- 31
			func = (function() -- 31
				return netstream.Send("BeginSelling") -- 31
			end) -- 31
		} -- 31
	end -- 30
	return actions -- 32
end -- 18
local render_action_menu -- 34
render_action_menu = function() -- 34
	local menu = GAMEMODE.action_menu -- 35
	if not (menu.on and menu.where) then -- 36
		return -- 36
	end -- 36
	local dist = lp:EyePos():DistToSqr(menu.where) -- 37
	if not (dist <= 120 ^ 2) then -- 38
		GAMEMODE:CloseActionMenu() -- 39
		return -- 40
	end -- 38
	local target = menu.target -- 41
	local actions = { } -- 42
	if target and IsValid(target) and target.Interactions then -- 43
		actions = target.Interactions -- 44
		if isfunction(actions) then -- 45
			actions = actions(target, lp) -- 45
		end -- 45
	end -- 43
	if #actions <= 0 then -- 46
		actions = get_intrinsic_actions() -- 47
	end -- 46
	menu.options = actions -- 48
	surface.SetFont("Spleen_Label") -- 49
	local _list_0 = menu.options -- 50
	for _index_0 = 1, #_list_0 do -- 50
		local o = _list_0[_index_0] -- 50
		local width = surface.GetTextSize(o.desc) -- 51
		if (width + 10) > menu.width then -- 52
			menu.width = width + 10 -- 52
		end -- 52
	end -- 52
	if #menu.options == 0 then -- 53
		GAMEMODE:CloseActionMenu() -- 53
	end -- 53
	local mx = ScrW() / 2 -- 55
	local my = ScrH() / 2 -- 56
	local ct = CurTime() -- 57
	local a = 255 * (1 - (dist / 120 ^ 2)) -- 59
	local orix -- 61
	local oriy -- 62
	local w -- 63
	local h -- 64
	local where = menu.where -- 66
	local vec = where:ToScreen() -- 67
	orix = vec.x - (menu.width / 2) -- 68
	oriy = vec.y - 16 -- 69
	w = 150 -- 71
	h = 30 + (#menu.options * 30) -- 72
	local font = "Spleen_Label" -- 74
	draw.RoundedBox(4, orix, oriy, menu.width, h, Color(60, 60, 60, math.Clamp(a, 0, 180))) -- 76
	local txt_obj = scribe.Parse("<f=" .. tostring(font) .. "><ol=2>Actions", menu.width) -- 78
	local txt_h = txt_obj:GetTall() -- 79
	txt_obj:Draw(orix + (menu.width / 2), vec.y - txt_h / 2, a / 255, TEXT_ALIGN_CENTER) -- 80
	local chose = false -- 83
	for n = 1, #menu.options do -- 85
		local o = menu.options[n] -- 86
		local desc = o.desc -- 87
		local curx = orix + 5 -- 88
		local cury = oriy + 30 + (30 * (n - 1)) -- 89
		local curw = 142 -- 90
		local curh = 25 -- 91
		local color = Color(0, 0, 0, math.Clamp(a, 0, 180)) -- 93
		if (my >= cury) and (my <= cury + curh) then -- 95
			if (mx >= curx) and (mx <= curx + curw) then -- 96
				color = Color(0, 0, 150, math.Clamp(a, 0, 180)) -- 97
				menu.choice_idx = n -- 98
				chose = true -- 99
			end -- 96
		end -- 95
		draw.RoundedBox(4, curx, cury, menu.width - 10, curh, color) -- 100
		draw.DrawText(desc, "Spleen_Label", orix + 6, oriy + 30 + (30 * (n - 1)), Color(255, 255, 255, a)) -- 101
	end -- 102
	if not chose then -- 103
		menu.choice_idx = -1 -- 103
	end -- 103
	menu.cursor = false -- 104
	if (my >= oriy) and (my <= oriy + h) then -- 106
		if (mx >= orix) and (mx <= orix + w) then -- 107
			menu.cursor = true -- 109
		end -- 107
	end -- 106
end -- 34
hook.Add("HUDPaint", "evilrp_action_menu", render_action_menu) -- 111
GAMEMODE.OpenActionMenu = function(self, pos, ent) -- 113
	local menu = self.action_menu -- 114
	if menu.on and menu.cursor then -- 115
		return self:CloseActionMenu() -- 116
	end -- 115
	menu.where = pos -- 117
	surface.SetFont("Spleen_Label") -- 118
	local width = surface.GetTextSize("Actions") -- 119
	menu.width = width + 10 -- 120
	local alpha = 0 -- 121
	menu.on = true -- 122
	menu.closing = false -- 123
	if ent and IsValid(ent) then -- 124
		menu.target = ent -- 125
	else -- 127
		menu.target = nil -- 127
	end -- 124
end -- 113
GAMEMODE.CloseActionMenu = function(self) -- 129
	local menu = self.action_menu -- 130
	menu.closing = true -- 131
	menu.on = false -- 132
	menu.choice_idx = -1 -- 133
end -- 129
local action_menu_usage -- 135
action_menu_usage = function(ply, bind, pressed) -- 135
	local menu = GAMEMODE.action_menu -- 136
	if menu.on and menu.cursor then -- 137
		local target = menu.target -- 138
		local actions = { } -- 139
		if target and IsValid(target) and target.Interactions then -- 140
			actions = target.Interactions -- 141
			if isfunction(actions) then -- 142
				actions = actions(target, lp) -- 142
			end -- 142
		end -- 140
		if #actions > 0 then -- 143
			do -- 144
				local _tab_0 = { } -- 144
				local _idx_0 = 1 -- 144
				for _key_0, _value_0 in pairs(actions) do -- 144
					if _idx_0 == _key_0 then -- 144
						_tab_0[#_tab_0 + 1] = _value_0 -- 144
						_idx_0 = _idx_0 + 1 -- 144
					else -- 144
						_tab_0[_key_0] = _value_0 -- 144
					end -- 144
				end -- 144
				local _obj_0 = get_intrinsic_actions() -- 144
				local _idx_1 = 1 -- 144
				for _key_0, _value_0 in pairs(_obj_0) do -- 144
					if _idx_1 == _key_0 then -- 144
						_tab_0[#_tab_0 + 1] = _value_0 -- 144
						_idx_1 = _idx_1 + 1 -- 144
					else -- 144
						_tab_0[_key_0] = _value_0 -- 144
					end -- 144
				end -- 144
				actions = _tab_0 -- 144
			end -- 144
		else -- 146
			actions = get_intrinsic_actions() -- 146
		end -- 143
		if bind:find("+attack") and menu.choice_idx > 0 then -- 147
			actions[menu.choice_idx].func(ply) -- 148
			GAMEMODE:CloseActionMenu() -- 149
			return true -- 150
		end -- 147
	end -- 137
	return -- 151
end -- 135
hook.Add("PlayerBindPress", "evilrp_action_menu", action_menu_usage) -- 153
local open_action_menu -- 155
open_action_menu = function(ply, bind, down) -- 155
	return -- 160
end -- 155
return hook.Add("PlayerBindPress", "evilrp_open_action_menu", open_action_menu) -- 162
