-- [yue]: darkrp_modules\playermenu\cl_playermenu.yue
if not ECP then -- 2
	ECP = { } -- 2
end -- 2
local handframe = 1 -- 4
local next_handframe = CurTime() -- 5
local hand_animation = false -- 6
local handframes = { -- 9
	Material("dysphoria/ui/icons/hand_open/1.png"), -- 9
	Material("dysphoria/ui/icons/hand_open/2.png"), -- 10
	Material("dysphoria/ui/icons/hand_open/7.png"), -- 11
	Material("dysphoria/ui/icons/hand_open/8.png") -- 12
} -- 8
local moused = false -- 15
get_handframe = function() -- 17
	local ct = CurTime() -- 18
	if ct > next_handframe then -- 19
		if not hand_animation then -- 20
			if handframe > 1 then -- 21
				next_handframe = ct + .2 -- 22
				handframe = math.min(handframe + 1, #handframes) -- 23
				if handframe >= #handframes then -- 24
					handframe = 1 -- 24
				end -- 24
			end -- 21
		else -- 26
			next_handframe = ct + .2 -- 26
			handframe = math.min(handframe + 1, #handframes) -- 27
			if handframe >= #handframes then -- 28
				handframe = 1 -- 28
			end -- 28
		end -- 20
	end -- 19
	return handframes[handframe] -- 29
end -- 17
local WORN_ICON_ORDER = { -- 32
	"head", -- 32
	"mask", -- 32
	"eyes", -- 32
	"torso" -- 32
} -- 32
local equip_icon_frames = { -- 35
	head = (function() -- 35
		local _accum_0 = { } -- 35
		local _len_0 = 1 -- 35
		for i = 1, 4 do -- 35
			_accum_0[_len_0] = Material("dysphoria/ui/icons/eq_cranium/b/" .. tostring(i) .. ".png") -- 35
			_len_0 = _len_0 + 1 -- 35
		end -- 35
		return _accum_0 -- 35
	end)(), -- 35
	mask = (function() -- 36
		local _accum_0 = { } -- 36
		local _len_0 = 1 -- 36
		for i = 1, 4 do -- 36
			_accum_0[_len_0] = Material("dysphoria/ui/icons/eq_face/b/" .. tostring(i) .. ".png") -- 36
			_len_0 = _len_0 + 1 -- 36
		end -- 36
		return _accum_0 -- 36
	end)(), -- 36
	eyes = (function() -- 37
		local _accum_0 = { } -- 37
		local _len_0 = 1 -- 37
		for i = 1, 4 do -- 37
			_accum_0[_len_0] = Material("dysphoria/ui/icons/eq_eyes/b/" .. tostring(i) .. ".png") -- 37
			_len_0 = _len_0 + 1 -- 37
		end -- 37
		return _accum_0 -- 37
	end)(), -- 37
	torso = (function() -- 38
		local _accum_0 = { } -- 38
		local _len_0 = 1 -- 38
		for i = 1, 4 do -- 38
			_accum_0[_len_0] = Material("dysphoria/ui/icons/eq_exo/b/" .. tostring(i) .. ".png") -- 38
			_len_0 = _len_0 + 1 -- 38
		end -- 38
		return _accum_0 -- 38
	end)() -- 38
} -- 34
local worn_key -- 42
worn_key = function(ply) -- 42
	return table.concat((function() -- 43
		local _accum_0 = { } -- 43
		local _len_0 = 1 -- 43
		local _list_0 = EQUIP_SLOTS -- 43
		for _index_0 = 1, #_list_0 do -- 43
			local slot = _list_0[_index_0] -- 43
			_accum_0[_len_0] = EQUIPMENT:GetEquippedClass(ply, slot) or "" -- 43
			_len_0 = _len_0 + 1 -- 43
		end -- 43
		return _accum_0 -- 43
	end)(), ",") -- 43
end -- 42
GAMEMODE.CreatePlayerMenu = function(self) -- 45
	local lp = LocalPlayer() -- 46
	lp:EmitSound("cannery/ui/radmenu_open.ogg") -- 47
	ECP.pmenu = vgui.Create("DFrame") -- 49
	local sw = ScrW() -- 50
	local sh = ScrH() -- 51
	do -- 52
		local _with_0 = ECP.pmenu -- 52
		_with_0:SetSize(ScrW(), ScrH()) -- 53
		_with_0:Center() -- 54
		_with_0:SetTitle("") -- 55
		_with_0.lblTitle:SetFont("Spleen_Label") -- 56
		_with_0:MakePopup() -- 57
		_with_0.PerformLayout = evilrp_perform_layout -- 58
		_with_0:PerformLayout() -- 59
		_with_0:ShowCloseButton(false) -- 60
		_with_0:SetCursor("blank") -- 61
	end -- 52
	ECP.pmenu.OnClose = function(self) -- 63
		return lp:EmitSound("cannery/ui/radmenu_cancel.ogg") -- 63
	end -- 63
	ECP.pmenu.content_pane = vgui.Create("DPanel", ECP.pmenu) -- 65
	do -- 66
		local _with_0 = ECP.pmenu.content_pane -- 66
		_with_0:SetPos(0, 0) -- 67
		_with_0:SetSize(sw, sh) -- 68
		_with_0:SetCursor("blank") -- 69
	end -- 66
	ECP.pmenu.content_pane.Paint = function(self) -- 70
		local hf = get_handframe() -- 71
		return draw.CustomCursor(self, hf) -- 72
	end -- 70
	ECP.pmenu.content_pane.PaintOver = function(self) -- 73
		moused = false -- 74
		if not self.menu_hover then -- 75
			self.menu_hover = { -- 77
				alpha = 0, -- 77
				text = "" -- 78
			} -- 76
		end -- 75
		local x, y = self:CursorPos() -- 80
		if ECP.pmenu.icons then -- 81
			local _list_0 = ECP.pmenu.icons -- 82
			for _index_0 = 1, #_list_0 do -- 82
				local i = _list_0[_index_0] -- 82
				if i:IsHovered() then -- 83
					moused = true -- 84
					hand_animation = true -- 85
					local sent = scripted_ents.Get(i.item.class) -- 86
					self.menu_hover.text = sent.PMRender(i.item) -- 87
					self.menu_hover.alpha = Lerp(0.05, self.menu_hover.alpha, 1) -- 88
					y = y + 32 -- 89
				end -- 83
			end -- 89
		end -- 81
		if ECP.pmenu.worn_icons then -- 90
			local _list_0 = ECP.pmenu.worn_icons -- 91
			for _index_0 = 1, #_list_0 do -- 91
				local i = _list_0[_index_0] -- 91
				if IsValid(i) and i:IsHovered() then -- 92
					moused = true -- 93
					hand_animation = true -- 94
					self.menu_hover.text = i.hover_text -- 95
					self.menu_hover.alpha = Lerp(0.05, self.menu_hover.alpha, 1) -- 96
					y = y + 32 -- 97
				end -- 92
			end -- 97
		end -- 90
		local desp = (lp:GetDespair() * 0.01) -- 98
		local _list_0 = self.menu_hover.text -- 99
		for _index_0 = 1, #_list_0 do -- 99
			local t = _list_0[_index_0] -- 99
			if type(t) == "string" then -- 100
				local font = "Spleen_Label" -- 101
				local txt -- 103
				if not MUTATORS[MUTATOR_CHROMOPHOBIA].active then -- 103
					txt = "<rgb=1,1,30>" .. tostring(t) -- 103
				end -- 103
				local txt_obj = scribe.Parse("<stutter><wiggle=" .. tostring(5 * desp) .. "," .. tostring(10 * desp) .. "><f=" .. tostring(font) .. "><wave=" .. tostring(6 * desp) .. "," .. tostring(0.38 * desp) .. ",2><ol=2>" .. tostring(txt), nil) -- 104
				local txt_w = txt_obj:GetWide() -- 105
				local txt_h = txt_obj:GetTall() -- 106
				txt_obj:Draw(x, y, self.menu_hover.alpha, TEXT_ALIGN_CENTER) -- 108
				y = y + (txt_h) -- 110
			else -- 112
				local font = t.font or "Spleen_Label" -- 112
				local txt = t.text -- 113
				if not MUTATORS[MUTATOR_CHROMOPHOBIA].active then -- 115
					txt = "<rgb=1,1,30>" .. tostring(txt) -- 115
				end -- 115
				local txt_obj = scribe.Parse("<stutter><wiggle=" .. tostring(5 * desp) .. "," .. tostring(10 * desp) .. "><f=" .. tostring(font) .. "><wave=" .. tostring(6 * desp) .. "," .. tostring(0.38 * desp) .. ",2><ol=2>" .. tostring(txt), nil) -- 116
				local txt_w = txt_obj:GetWide() -- 117
				local txt_h = txt_obj:GetTall() -- 118
				txt_obj:Draw(x, y, cross_text_alpha, TEXT_ALIGN_CENTER) -- 120
				y = y + txt_h -- 122
				local bg = Color(0, 0, 0, self.menu_hover.alpha * 255) -- 123
			end -- 100
		end -- 123
		if not moused and self.menu_hover.alpha and self.menu_hover.alpha > 0 then -- 124
			self.menu_hover.alpha = Lerp(0.05, self.menu_hover.alpha, 0) -- 125
		end -- 124
	end -- 73
	ECP.pmenu.char_model = vgui.Create("DModelPanel", ECP.pmenu.content_pane) -- 127
	do -- 128
		local _with_0 = ECP.pmenu.char_model -- 128
		_with_0:SetModel(lp:GetModel()) -- 129
		_with_0.EntReady = false -- 130
		_with_0.DoClick = function(self) -- 131
			local punches = { -- 133
				"npc/vort/foot_hit.wav", -- 133
				"weapons/crossbow/hitbod1.wav", -- 134
				"weapons/crossbow/hitbod2.wav" -- 135
			} -- 132
			surface.PlaySound(punches[math.random(1, #punches)]) -- 137
			local ct = CurTime() -- 138
			self.next_grunt = self.next_grunt or ct -- 139
			local hurt_sounds -- 140
			do -- 140
				local _obj_0 = lp:getJobTable() -- 140
				hurt_sounds = _obj_0.hurt_sounds -- 140
			end -- 140
			if not (hurt_sounds and #hurt_sounds > 0) then -- 141
				return -- 141
			end -- 141
			if ct >= self.next_grunt then -- 142
				self.next_grunt = ct + math.Rand(0.5, 2.0) -- 143
				timer.Simple(FrameTime() * 3, function() -- 144
					local snd = hurt_sounds[math.random(1, #hurt_sounds)] -- 145
					return lp:EmitSound(snd, 80, math.random(95, 110)) -- 146
				end) -- 144
			end -- 142
			self.FOV = 40 -- 147
		end -- 131
		_with_0.DoRightClick = function(self) -- 148
			local equip_dmenu = DermaMenu() -- 149
			local any = false -- 150
			local _list_0 = EQUIP_SLOTS -- 151
			for _index_0 = 1, #_list_0 do -- 151
				local slot = _list_0[_index_0] -- 151
				local _continue_0 = false -- 152
				repeat -- 152
					local cls = EQUIPMENT:GetEquippedClass(lp, slot) -- 152
					if not cls then -- 153
						_continue_0 = true -- 153
						break -- 153
					end -- 153
					any = true -- 154
					local sent = scripted_ents.Get(cls) -- 155
					local name = sent and sent.PrintName or cls -- 156
					local opt = equip_dmenu:AddOption(name, function() -- 157
						return EQUIPMENT:RequestUnequip(slot) -- 157
					end) -- 157
					opt:SetIcon("icon16/disconnect.png") -- 158
					_continue_0 = true -- 152
				until true -- 158
				if not _continue_0 then -- 158
					break -- 158
				end -- 158
			end -- 158
			if not any then -- 159
				equip_dmenu:AddOption("No removable equipment!") -- 159
			end -- 159
			return equip_dmenu:Open() -- 160
		end -- 148
		_with_0.PaintOver = function(self) -- 161
			return draw.CustomCursor(self, get_handframe()) -- 161
		end -- 161
		_with_0.Think = function(self) -- 162
			if not self.FOV then -- 163
				self.FOV = 35 -- 163
			end -- 163
			if self:IsHovered() then -- 164
				hand_animation = true -- 164
			end -- 164
			self:SetColor(Color(255, 255, 255, 255)) -- 165
			self.FOV = Lerp(0.1, self.FOV, 35) -- 166
			self:SetFOV(self.FOV) -- 167
			local ent = self.Entity -- 169
			if IsValid(ent) then -- 170
				if ent:GetSkin() ~= lp:GetSkin() then -- 171
					ent:SetSkin(lp:GetSkin()) -- 171
				end -- 171
				for i = 1, 20 do -- 172
					local bg = lp:GetBodygroup(i) -- 173
					if ent:GetBodygroup(i) ~= bg then -- 174
						ent:SetBodygroup(i, bg) -- 174
					end -- 174
				end -- 174
			end -- 170
		end -- 162
		_with_0.PostDrawModel = function(self, ent) -- 175
			local outfits = part.Get(ent) -- 176
			if outfits then -- 177
				for k, v in pairs(outfits) do -- 178
					v:Draw() -- 178
				end -- 178
			end -- 177
		end -- 175
		_with_0.Entity.GetPlayerColor = function(self) -- 179
			lp = LocalPlayer() -- 180
			if (not lp) or (not lp:IsValid()) then -- 181
				return Vector(1, 1, 1) -- 181
			end -- 181
			local rainbow = lp:GetInfoNum("lfr_rainbow_playermodel", 1) == 1 -- 182
			return lp:GetPlayerColor() -- 183
		end -- 179
		_with_0:SetColor(Color(255, 255, 255, 0)) -- 185
		lp = LocalPlayer() -- 186
		local ent = _with_0.Entity -- 187
		ent:SetSkin(lp:GetSkin()) -- 188
		for i = 1, 20 do -- 189
			ent:SetBodygroup(i, lp:GetBodygroup(i)) -- 189
		end -- 189
		for i = 1, 20 do -- 190
			ent:SetSubMaterial(i, lp:GetSubMaterial(i)) -- 190
		end -- 190
		local outfits = part.Get(lp) -- 192
		local appearance = outfits and outfits.appearance or nil -- 193
		if appearance then -- 194
			part.Add(ent, "appearance", appearance.Data) -- 195
		end -- 194
		_with_0:SetSize(200, 500) -- 197
		_with_0:SetPos((ECP.pmenu:GetWide() / 2 - _with_0:GetWide() / 2), ECP.pmenu:GetTall() / 5) -- 198
		_with_0:SetFOV(25) -- 199
		_with_0:SetCamPos(Vector(50, 0, 60)) -- 201
		_with_0:SetLookAt(Vector(-80, 0, 10)) -- 202
		_with_0:SetCursor("blank") -- 203
	end -- 128
	ECP.pmenu.BuildWornIcons = function(self) -- 206
		if self.worn_icons then -- 207
			local _list_0 = self.worn_icons -- 208
			for _index_0 = 1, #_list_0 do -- 208
				local i = _list_0[_index_0] -- 208
				if IsValid(i) then -- 209
					i:Remove() -- 209
				end -- 209
			end -- 209
		end -- 207
		self.worn_icons = { } -- 210
		self.worn_key = worn_key(lp) -- 211
		local x = self:GetWide() / 2 + 120 -- 212
		local y = self:GetTall() / 5 + 40 -- 213
		for _index_0 = 1, #WORN_ICON_ORDER do -- 214
			local slot = WORN_ICON_ORDER[_index_0] -- 214
			local _continue_0 = false -- 215
			repeat -- 215
				local cls = EQUIPMENT:GetEquippedClass(lp, slot) -- 215
				if not cls then -- 216
					_continue_0 = true -- 216
					break -- 216
				end -- 216
				local sent = scripted_ents.Get(cls) -- 217
				if not sent then -- 218
					_continue_0 = true -- 218
					break -- 218
				end -- 218
				local frames = equip_icon_frames[slot] -- 219
				if not frames then -- 220
					_continue_0 = true -- 220
					break -- 220
				end -- 220
				local icon = vgui.Create("DButton", self.content_pane) -- 221
				icon:SetText("") -- 223
				icon:SetCursor("blank") -- 224
				icon:SetSize(64, 64) -- 225
				icon:SetPos(x, y) -- 226
				icon:SetDrawOnTop(true) -- 227
				icon.frame = 1 -- 228
				icon.next_frame = 0 -- 229
				icon.Paint = function(self, w, h) -- 230
					local ct = CurTime() -- 232
					if self:IsHovered() then -- 233
						if ct >= self.next_frame then -- 234
							self.next_frame = ct + .2 -- 235
							self.frame = (self.frame % #frames) + 1 -- 236
						end -- 234
					else -- 238
						self.frame = 1 -- 238
					end -- 233
					surface.SetMaterial(frames[self.frame]) -- 239
					surface.SetDrawColor(255, 255, 255, 255) -- 240
					surface.DrawTexturedRect(0, 0, w, h) -- 241
					return true -- 242
				end -- 230
				icon.hover_text = { -- 244
					tostring(sent.PrintName or cls), -- 244
					{ -- 245
						text = "Worn. Click to take it off.", -- 245
						font = "Spleen_Label_Small" -- 245
					} -- 245
				} -- 243
				icon.DoClick = function(self) -- 247
					return EQUIPMENT:RequestUnequip(slot) -- 247
				end -- 247
				icon.PaintOver = function(self) -- 248
					return draw.CustomCursor(self, get_handframe()) -- 248
				end -- 248
				do -- 249
					local _obj_0 = self.worn_icons -- 249
					_obj_0[#_obj_0 + 1] = icon -- 249
				end -- 249
				y = y + 72 -- 250
				_continue_0 = true -- 215
			until true -- 250
			if not _continue_0 then -- 250
				break -- 250
			end -- 250
		end -- 250
	end -- 206
	ECP.pmenu:BuildWornIcons() -- 251
	ECP.pmenu.Paint = function(self) -- 253
		local ct = CurTime() -- 254
		local font = "Spleen_Label" -- 255
		local desp = (lp:GetDespair() * 0.01) -- 256
		local alpha = 0.5 + (math.abs(math.sin(ct) * 0.5)) -- 257
		local x = (self:GetWide() / 2) + (30 * math.sin(ct)) -- 258
		local y = self:GetTall() * .125 -- 259
		surface.SetFont(font) -- 260
		local name = lp:Name() -- 262
		local txt = "<rgb=1,10,60>" .. tostring(name) -- 263
		local txt_obj = scribe.Parse("<stutter><wiggle=" .. tostring(5 * desp) .. "," .. tostring(10 * desp) .. "><f=" .. tostring(font) .. "><wave=" .. tostring(6 * desp) .. "," .. tostring(0.38 * desp) .. ",2><ol=2>" .. tostring(txt), nil) -- 265
		local txt_w = txt_obj:GetWide() -- 266
		local txt_h = txt_obj:GetTall() -- 267
		txt_obj:Draw(x, y, alpha, TEXT_ALIGN_CENTER) -- 269
		x = (self:GetWide() / 4) * 3.25 -- 272
		y = (self:GetTall() * .2) + (12 * math.cos(ct)) -- 273
		local list = lp:OddityList() -- 274
		if #list > 0 then -- 275
			txt = "i have problems such as" -- 276
			txt_obj = scribe.Parse("<stutter><rgb=0,10><wiggle=" .. tostring(5 * desp) .. "," .. tostring(10 * desp) .. "><f=" .. tostring(font) .. "><wave=" .. tostring(6 * desp) .. "," .. tostring(0.38 * desp) .. ",2><ol=2>" .. tostring(txt), nil) -- 277
			txt_obj:Draw(x, y, alpha, TEXT_ALIGN_CENTER) -- 278
			txt_h = txt_obj:GetTall() -- 279
			y = y + txt_h -- 280
			local idx = 0 -- 281
			for _index_0 = 1, #list do -- 282
				local oddity = list[_index_0] -- 282
				idx = idx + 1 -- 283
				txt = oddity.name -- 284
				txt_obj = scribe.Parse("<stutter><rgb=0," .. tostring(15 * idx) .. "><wiggle=" .. tostring(5 * desp) .. "," .. tostring(10 * desp) .. "><f=" .. tostring(font) .. "><wave=" .. tostring(6 * desp) .. "," .. tostring(0.38 * desp) .. ",2><ol=2>" .. tostring(txt), nil) -- 285
				txt_obj:Draw(x, y, alpha, TEXT_ALIGN_CENTER) -- 286
				txt_h = txt_obj:GetTall() -- 287
				y = y + txt_h -- 288
			end -- 288
		end -- 275
		local personas = lp:PersonaList() -- 290
		if #personas > 0 then -- 291
			y = y + (txt_h or 0) -- 292
			txt = "my persona is" -- 293
			txt_obj = scribe.Parse("<stutter><rgb=0,10><wiggle=" .. tostring(5 * desp) .. "," .. tostring(10 * desp) .. "><f=" .. tostring(font) .. "><wave=" .. tostring(6 * desp) .. "," .. tostring(0.38 * desp) .. ",2><ol=2>" .. tostring(txt), nil) -- 294
			txt_obj:Draw(x, y, alpha, TEXT_ALIGN_CENTER) -- 295
			txt_h = txt_obj:GetTall() -- 296
			y = y + txt_h -- 297
			local idx = 0 -- 298
			for _index_0 = 1, #personas do -- 299
				local persona = personas[_index_0] -- 299
				idx = idx + 1 -- 300
				txt = persona.name -- 301
				txt_obj = scribe.Parse("<stutter><rgb=0," .. tostring(15 * idx) .. "><wiggle=" .. tostring(5 * desp) .. "," .. tostring(10 * desp) .. "><f=" .. tostring(font) .. "><wave=" .. tostring(6 * desp) .. "," .. tostring(0.38 * desp) .. ",2><ol=2>" .. tostring(txt), nil) -- 302
				txt_obj:Draw(x, y, alpha, TEXT_ALIGN_CENTER) -- 303
				txt_h = txt_obj:GetTall() -- 304
				y = y + txt_h -- 305
			end -- 305
		end -- 291
		local money = lp:getDarkRPVar("money") -- 307
		txt = "i have " .. tostring(money) .. " Krona in my body" -- 308
		txt_obj = scribe.Parse("<stutter><col=0,200,0><wiggle=" .. tostring(5 * desp) .. "," .. tostring(10 * desp) .. "><f=" .. tostring(font) .. "><wave=" .. tostring(6 * desp) .. "," .. tostring(0.38 * desp) .. ",2><ol=2>" .. tostring(txt), nil) -- 310
		txt_w = txt_obj:GetWide() -- 311
		txt_h = txt_obj:GetTall() -- 312
		x = (self:GetWide() / 2) + (30 * math.cos(ct)) -- 314
		y = self:GetTall() * .725 -- 315
		txt_obj:Draw(x, y, alpha, TEXT_ALIGN_CENTER) -- 316
		local cells = lp:GetStemCells() -- 318
		txt = "i have " .. tostring(cells) .. " Stem Cells in my brain" -- 319
		txt_obj = scribe.Parse("<stutter><col=0,200,0><wiggle=" .. tostring(5 * desp) .. "," .. tostring(10 * desp) .. "><f=" .. tostring(font) .. "><wave=" .. tostring(6 * desp) .. "," .. tostring(0.38 * desp) .. ",2><ol=2>" .. tostring(txt), nil) -- 321
		txt_w = txt_obj:GetWide() -- 322
		txt_h = txt_obj:GetTall() -- 323
		x = (self:GetWide() / 2) + (30 * math.cos(ct)) -- 325
		y = self:GetTall() * .75 -- 326
		return txt_obj:Draw(x, y, alpha, TEXT_ALIGN_CENTER) -- 327
	end -- 253
	ECP.pmenu.KILL = function(self) -- 329
		self:Remove() -- 330
		self:OnClose() -- 331
		self = nil -- 332
		return gui.HideGameUI() -- 333
	end -- 329
	local rotspeed = 0.25 -- 335
	local rotating = true -- 336
	local rotime = 0 -- 337
	ECP.pmenu.Think = function(self) -- 339
		if not moused then -- 340
			rotime = rotime + FrameTime() -- 340
		end -- 340
		if self.icons then -- 341
			local angle = rotime * rotspeed % (2 * math.pi) -- 342
			local offset = ((2 * math.pi) / #table.GetKeys(self.icons)) -- 343
			local idx = 0 -- 344
			for k, v in pairs(self.icons) do -- 345
				local offset_angle = angle + (offset * (k - 1)) -- 346
				local hx = math.cos(offset_angle) * (ScrW() * 0.2) -- 347
				local hy = math.sin(offset_angle) * (ScrH() * 0.35) -- 348
				local item = v.item -- 349
				if not moused then -- 350
					v:SetPos((self:GetWide() / 2.05) - hx, (self:GetTall() / 2.15) - hy) -- 351
				end -- 350
			end -- 351
		end -- 341
		if self.worn_key ~= worn_key(lp) then -- 353
			self:BuildWornIcons() -- 353
		end -- 353
		local ct = CurTime() -- 354
		if not self.TryClose then -- 355
			self.TryClose = ct + 0.2 -- 355
		end -- 355
		if ct >= self.TryClose then -- 356
			if not lp:Alive() then -- 357
				self:KILL() -- 357
			end -- 357
			if input.IsKeyDown(KEY_ESCAPE) then -- 358
				self:KILL() -- 358
			end -- 358
			if input.IsKeyDown(KEY_F3) then -- 359
				self:KILL() -- 359
			end -- 359
			if input.IsKeyDown(KEY_R) then -- 360
				self:KILL() -- 360
			end -- 360
			local gx = gui.MouseX() -- 361
			local gy = gui.MouseY() -- 362
			sw = ScrW() -- 363
			sh = ScrH() -- 364
			if gx < (sw * .2) then -- 365
				self:KILL() -- 365
			end -- 365
			if gy < (sh * .1) then -- 366
				self:KILL() -- 366
			end -- 366
			if gx > (sw * .8) then -- 367
				self:KILL() -- 367
			end -- 367
			if gy > (sh * .9) then -- 368
				return self:KILL() -- 368
			end -- 368
		end -- 356
	end -- 339
	return self:PMUpdateInventory() -- 369
end -- 45
hook.Add("HUDPaint", "evilrp_blur_playermenu", function() -- 371
	if ECP.pmenu and ECP.pmenu:IsValid() then -- 372
		draw.DrawBackgroundBlur(1) -- 373
	end -- 372
	return -- 374
end) -- 371
GAMEMODE.CreateEquipmentMenu = function(self) -- 376
	local lp = LocalPlayer() -- 377
	local frame = vgui.Create("DFrame") -- 378
	frame:SetSize(400, 200) -- 380
	frame:Center() -- 381
	frame:SetTitle("Yeah, take 'em off") -- 382
	frame:MakePopup() -- 383
	frame:SetSkin("EvilRP") -- 384
	for i = 1, 4 do -- 385
		local checkbox = vgui.Create("DCheckBox", frame) -- 386
		checkbox:SetPos(8, 16 + i * 24) -- 388
	end -- 388
end -- 376
