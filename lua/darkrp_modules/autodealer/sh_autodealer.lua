-- [yue]: darkrp_modules\autodealer\sh_autodealer.yue
local pos = Vector(13.5, -9, 19) -- 1
local ang = Angle(0, 90, 90) -- 2
local noise = Material("effects/tvscreen_noise001a") -- 3
local page = 0 -- 4
if CLIENT then -- 6
	net.Receive("evilrp_receive_stocks", function() -- 7
		local stocks = net.ReadTable() -- 8
		GAMEMODE.Stocks = stocks -- 9
	end) -- 7
elseif SERVER then -- 10
	util.AddNetworkString("evilrp_receive_stocks") -- 11
	util.AddNetworkString("evilrp_purchase_stock") -- 12
	util.AddNetworkString("evilrp_purchase_ammo") -- 13
	net.Receive("evilrp_purchase_ammo", function(len, ply) -- 15
		local mach = net.ReadEntity() -- 16
		if not (mach and IsValid(mach) and mach:GetKits() > 0) then -- 17
			return -- 17
		end -- 17
		local wep = ply:GetActiveWeapon() -- 18
		if not IsValid(wep) then -- 19
			return -- 19
		end -- 19
		if not string.find(wep:GetClass(), "evilrp_weapon/") then -- 20
			return -- 20
		end -- 20
		local mag_max = wep.Primary.ClipSize * 4 -- 21
		local ammo = wep:Ammo1() -- 22
		if ammo >= mag_max then -- 23
			ply:Notify("<c=200,0,0>You're full.") -- 24
			ply:EmitSound("buttons/weapon_cant_buy.wav") -- 25
			return -- 26
		end -- 23
		local ct = CurTime() -- 27
		if ct < mach:GetCantPurchaseUntil() then -- 28
			return -- 28
		end -- 28
		mach:SetCantPurchaseUntil(ct + 3) -- 29
		local avail = mach:GetKits() -- 30
		local cost = mach:GetAmmoCost() -- 31
		local taxed = math.floor(cost - mach.AmmoCost) -- 32
		local money = ply:getDarkRPVar("money") -- 33
		if not avail then -- 34
			return -- 34
		end -- 34
		if avail < 1 then -- 35
			return -- 35
		end -- 35
		if money < cost then -- 36
			net.Start("evilrp_machine_fail") -- 37
			net.WriteString("You don't have enough money. Ha!") -- 38
			net.Send(ply) -- 39
			mach:EmitSound("Autodealer_Squeal_Bad") -- 40
			mach:SetThanksText(mach.HateTexts[math.random(1, #mach.HateTexts)]) -- 41
			ply:ConCommand("say /me grimaces.") -- 42
			ply:AddDespair(10) -- 43
			return -- 44
		end -- 36
		ply:ConCommand("say /me " .. tostring(mach.UseText[math.random(1, #mach.UseText)])) -- 45
		mach:SetThanksText(mach.ThanksTexts[math.random(1, #mach.ThanksTexts)]) -- 46
		mach:EmitSound("Autodealer_Squeal") -- 47
		ply:AddMoney(-cost, "Autocommerce") -- 48
		local _obj_0 = GAMEMODE.taxes_stored -- 49
		_obj_0.sales = _obj_0.sales + taxed -- 49
		mach:SetKits(math.max(0, avail - 1)) -- 50
		ply:EmitSound("buttons/weapon_confirm.wav") -- 51
		local amt = wep.Primary.ClipSize -- 52
		if ((ammo + amt) > mag_max) then -- 53
			local rem = ammo + amt -- 54
			rem = rem - mag_max -- 55
			amt = amt - rem -- 56
		end -- 53
		return ply:GiveAmmo(amt, wep.Primary.Ammo) -- 57
	end) -- 15
	net.Receive("evilrp_purchase_stock", function(len, ply) -- 59
		local ct = CurTime() -- 60
		local mach = net.ReadEntity() -- 61
		local item = net.ReadString() -- 62
		if ct < mach:GetCantPurchaseUntil() then -- 63
			return -- 63
		end -- 63
		mach:SetCantPurchaseUntil(ct + 3) -- 64
		local avail = GAMEMODE.Stocks[item] -- 65
		local weapon = false -- 66
		local etab = scripted_ents.Get(item) -- 67
		if not etab then -- 68
			etab = weapons.Get(item) -- 70
			weapon = true -- 71
		end -- 68
		local cost = (etab.Price * 1.5) or 100 -- 72
		if ply:Team() == TEAM_URCHIN then -- 73
			cost = math.floor(cost * 0.7) -- 74
		end -- 73
		local taxed = math.floor(cost * (GetGlobalInt("tax_sales") / 100)) -- 75
		local money = ply:getDarkRPVar("money") -- 76
		if not avail then -- 77
			return -- 77
		end -- 77
		if avail < 1 then -- 78
			return -- 78
		end -- 78
		if money < cost then -- 79
			net.Start("evilrp_machine_fail") -- 80
			net.WriteString("You don't have enough money. Ha!") -- 81
			net.Send(ply) -- 82
			mach:EmitSound("Autodealer_Squeal_Bad") -- 83
			mach:SetThanksText(mach.HateTexts[math.random(1, #mach.HateTexts)]) -- 84
			ply:ConCommand("say /me grimaces.") -- 85
			ply:AddDespair(10) -- 86
			return -- 87
		end -- 79
		ply:ConCommand("say /me " .. tostring(mach.UseText[math.random(1, #mach.UseText)])) -- 88
		mach:SetThanksText(mach.ThanksTexts[math.random(1, #mach.ThanksTexts)]) -- 89
		mach:EmitSound("Autodealer_Squeal") -- 90
		ply:AddMoney(-cost, "Autocommerce") -- 91
		local _obj_0 = GAMEMODE.taxes_stored -- 92
		_obj_0.sales = _obj_0.sales + taxed -- 92
		local _obj_1 = GAMEMODE.Stocks -- 93
		_obj_1[item] = _obj_1[item] - 1 -- 93
		local product -- 94
		if weapon then -- 95
			product = ents.Create("evilrp/spawned/weapon") -- 96
			product:SetModel(etab.WorldModel) -- 98
			product:SetWeaponClass(item) -- 99
		else -- 101
			product = ents.Create(item) -- 101
		end -- 95
		local ent_pos = mach:GetPos() -- 102
		local tr = util.TraceLine({ -- 104
			endpos = ent_pos + (mach:GetForward() * 32) + (mach:GetUp() * 16) + (mach:GetRight() * 8), -- 104
			filter = ply, -- 105
			start = ply:EyePos(), -- 106
			mask = MASK_NPCWORLDSTATIC -- 107
		}) -- 103
		product:Spawn() -- 109
		product:Activate() -- 110
		product:SetAngles(Angle(90, 90, 90)) -- 111
		DarkRP.placeEntity(product, tr, ply) -- 112
		net.Start("evilrp_receive_stocks") -- 113
		net.WriteTable(GAMEMODE.Stocks) -- 114
		return net.Broadcast() -- 115
	end) -- 59
end -- 6
local Autodealer_Squeal -- 117
do -- 117
	local _class_0 -- 117
	local _parent_0 = SOUND -- 117
	local _base_0 = { -- 117
		sound = (function() -- 118
			local _accum_0 = { } -- 118
			local _len_0 = 1 -- 118
			for i = 1, 4 do -- 118
				_accum_0[_len_0] = "placenta/coinkeeper" .. tostring(i) .. ".wav" -- 118
				_len_0 = _len_0 + 1 -- 118
			end -- 118
			return _accum_0 -- 118
		end)(), -- 119
		level = SNDLVL_70DB -- 117
	} -- 117
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 119
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 117
			_base_0[_key_0] = _val_0 -- 117
		end -- 117
	end -- 119
	if _base_0.__index == nil then -- 117
		_base_0.__index = _base_0 -- 117
	end -- 119
	setmetatable(_base_0, _parent_0.__base) -- 117
	_class_0 = setmetatable({ -- 117
		__init = function(self, ...) -- 117
			return _class_0.__parent.__init(self, ...) -- 117
		end, -- 117
		__base = _base_0, -- 117
		__name = "Autodealer_Squeal", -- 117
		__parent = _parent_0 -- 117
	}, { -- 117
		__index = function(cls, name) -- 117
			local val = rawget(_base_0, name) -- 117
			if val == nil then -- 117
				local parent = rawget(cls, "__parent") -- 117
				if parent then -- 117
					return parent[name] -- 117
				end -- 117
			else -- 117
				return val -- 117
			end -- 117
		end, -- 117
		__call = function(cls, ...) -- 117
			local _self_0 = setmetatable({ }, _base_0) -- 117
			cls.__init(_self_0, ...) -- 117
			return _self_0 -- 117
		end -- 117
	}) -- 117
	_base_0.__class = _class_0 -- 117
	if _parent_0.__inherited then -- 117
		_parent_0.__inherited(_parent_0, _class_0) -- 117
	end -- 117
	Autodealer_Squeal = _class_0 -- 117
end -- 119
local Autodealer_Squeal_Bad -- 121
do -- 121
	local _class_0 -- 121
	local _parent_0 = Autodealer_Squeal -- 121
	local _base_0 = { -- 121
		pitch = { -- 122
			80, -- 122
			95 -- 122
		} -- 121
	} -- 121
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 122
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 121
			_base_0[_key_0] = _val_0 -- 121
		end -- 121
	end -- 122
	if _base_0.__index == nil then -- 121
		_base_0.__index = _base_0 -- 121
	end -- 122
	setmetatable(_base_0, _parent_0.__base) -- 121
	_class_0 = setmetatable({ -- 121
		__init = function(self, ...) -- 121
			return _class_0.__parent.__init(self, ...) -- 121
		end, -- 121
		__base = _base_0, -- 121
		__name = "Autodealer_Squeal_Bad", -- 121
		__parent = _parent_0 -- 121
	}, { -- 121
		__index = function(cls, name) -- 121
			local val = rawget(_base_0, name) -- 121
			if val == nil then -- 121
				local parent = rawget(cls, "__parent") -- 121
				if parent then -- 121
					return parent[name] -- 121
				end -- 121
			else -- 121
				return val -- 121
			end -- 121
		end, -- 121
		__call = function(cls, ...) -- 121
			local _self_0 = setmetatable({ }, _base_0) -- 121
			cls.__init(_self_0, ...) -- 121
			return _self_0 -- 121
		end -- 121
	}) -- 121
	_base_0.__class = _class_0 -- 121
	if _parent_0.__inherited then -- 121
		_parent_0.__inherited(_parent_0, _class_0) -- 121
	end -- 121
	Autodealer_Squeal_Bad = _class_0 -- 121
end -- 122
if CLIENT then -- 124
	local Spleen_Autodealer -- 125
	do -- 125
		local _class_0 -- 125
		local _parent_0 = FONT -- 125
		local _base_0 = { -- 125
			font = "Spleen 6x12", -- 127
			size = 14 -- 125
		} -- 125
		for _key_0, _val_0 in pairs(_parent_0.__base) do -- 127
			if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 125
				_base_0[_key_0] = _val_0 -- 125
			end -- 125
		end -- 127
		if _base_0.__index == nil then -- 125
			_base_0.__index = _base_0 -- 125
		end -- 127
		setmetatable(_base_0, _parent_0.__base) -- 125
		_class_0 = setmetatable({ -- 125
			__init = function(self, ...) -- 125
				return _class_0.__parent.__init(self, ...) -- 125
			end, -- 125
			__base = _base_0, -- 125
			__name = "Spleen_Autodealer", -- 125
			__parent = _parent_0 -- 125
		}, { -- 125
			__index = function(cls, name) -- 125
				local val = rawget(_base_0, name) -- 125
				if val == nil then -- 125
					local parent = rawget(cls, "__parent") -- 125
					if parent then -- 125
						return parent[name] -- 125
					end -- 125
				else -- 125
					return val -- 125
				end -- 125
			end, -- 125
			__call = function(cls, ...) -- 125
				local _self_0 = setmetatable({ }, _base_0) -- 125
				cls.__init(_self_0, ...) -- 125
				return _self_0 -- 125
			end -- 125
		}) -- 125
		_base_0.__class = _class_0 -- 125
		if _parent_0.__inherited then -- 125
			_parent_0.__inherited(_parent_0, _class_0) -- 125
		end -- 125
		Spleen_Autodealer = _class_0 -- 125
	end -- 127
end -- 124
local pressed = false -- 129
local Autodealer -- 131
do -- 131
	local _class_0 -- 131
	local _parent_0 = ENTITY -- 131
	local _base_0 = { -- 131
		Base = "base_anim", -- 133
		Type = "anim", -- 134
		PrintName = "Autodealer", -- 135
		Spawnable = true, -- 136
		AdminSpawnable = true, -- 137
		Interesting = true, -- 139
		Pocketable = false, -- 141
		UseText = { -- 142
			"purchases something.", -- 142
			"exchanges money for goods and/or services.", -- 143
			"wastes kronor on a capitalist device.", -- 144
			"buys something from a kapitalist kiosk.", -- 145
			"purchases a product.", -- 146
			"feeds money to a capitalist machine.", -- 147
			"performs a monetary exchange." -- 148
		}, -- 150
		SetupDataTables = function(self) -- 150
			self:NetworkVar("Float", "CantPurchaseUntil") -- 151
			self:NetworkVar("String", "ThanksText") -- 152
			return self:NetworkVar("Int", "Kits") -- 153
		end, -- 155
		ThanksTexts = { -- 156
			"Thanks", -- 156
			"Buy more stuff", -- 157
			"I love you", -- 158
			"Keep spending", -- 159
			"More krona now", -- 160
			"Give more krona", -- 161
			"Stay obedient", -- 162
			"Again please", -- 163
			"Please buy stuff", -- 164
			"It feels good", -- 165
			"Buy another" -- 166
		}, -- 168
		HateTexts = { -- 169
			"I hope you die", -- 169
			"How dare you?", -- 170
			"You are nothing", -- 171
			"I hate you", -- 172
			"You're a bad person", -- 173
			"Don't touch me", -- 174
			"Kill yourself", -- 175
			"Get a job", -- 176
			"Deadbeat", -- 177
			"Get away from me", -- 178
			"Go away freak" -- 179
		}, -- 181
		AmmoCost = 50, -- 182
		AmmoMax = 10, -- 184
		Initialize = function(self) -- 184
			if CLIENT then -- 185
				return -- 185
			end -- 185
			self:SetModel("models/props_combine/combine_smallmonitor001.mdl") -- 186
			self:PhysicsInit(SOLID_VPHYSICS) -- 187
			self:PhysWake() -- 188
			return self:GetPhysicsObject():EnableMotion(false) -- 189
		end, -- 191
		GetAmmoCost = function(self) -- 191
			return math.ceil(self.AmmoCost + (self.AmmoCost * (GetGlobalInt("tax_sales") / 100))) -- 191
		end, -- 193
		Think = function(self) -- 193
			if SERVER then -- 194
				local ct = CurTime() -- 195
				if not self.next_regen then -- 196
					self.next_regen = ct + 15 -- 196
				end -- 196
				if ct >= self.next_regen then -- 197
					self.next_regen = ct + 15 -- 198
					local kits = self:GetKits() -- 199
					if kits < self.AmmoMax then -- 200
						kits = kits + 1 -- 201
						self:SetKits(kits) -- 202
						return self:EmitSound("buttons/weapon_confirm.wav") -- 203
					end -- 200
				end -- 197
			end -- 194
		end, -- 205
		Draw = function(self) -- 205
			local team = lp:Team() -- 206
			self:DrawModel() -- 207
			local dist_sqr = self:GetPos():DistToSqr(lp:GetPos()) -- 208
			if not (dist_sqr < 128 ^ 2) then -- 209
				return -- 209
			end -- 209
			self.cache = self.cache or { } -- 210
			if not ui3d2d.startDraw(self:LocalToWorld(pos), self:LocalToWorldAngles(ang), .1, self) then -- 211
				return -- 211
			end -- 211
			surface.SetMaterial(noise) -- 212
			surface.SetDrawColor(255, 255, 255, 255) -- 213
			surface.DrawTexturedRect(0, 0, 212, 150) -- 214
			local desp = (lp:GetDespair() * 0.01) -- 215
			local font = "Spleen_Autodealer" -- 216
			surface.SetFont(font) -- 217
			local _, txt_h = surface.GetTextSize("[!]") -- 218
			local y = 0 -- 219
			if GAMEMODE.Stocks then -- 220
				local keys = table.GetKeys(GAMEMODE.Stocks) -- 221
				local pages = math.floor(#keys / 3) -- 222
				page = math.min(page, pages) -- 223
				local start = 1 + (page * 3) -- 225
				for i = start, start + 2 do -- 226
					local _continue_0 = false -- 227
					repeat -- 227
						local item = keys[i] -- 227
						if not item then -- 228
							_continue_0 = true -- 228
							break -- 228
						end -- 228
						local amount = GAMEMODE.Stocks[item] -- 229
						local etab = self.cache[item] -- 230
						if not etab then -- 231
							etab = scripted_ents.Get(item) or weapons.Get(item) -- 232
							self.cache[item] = etab -- 233
						end -- 231
						local name = etab.PrintName -- 234
						local price = (etab.Price * 1.5) or 100 -- 235
						if ply:Team() == TEAM_URCHIN then -- 236
							price = math.floor(cost * 0.7) -- 237
						end -- 236
						local taxed = math.floor(price * (GetGlobalInt("tax_sales") / 100)) -- 238
						price = price + taxed -- 239
						local cost = tostring(price) .. " krona" -- 240
						if amount <= 0 then -- 241
							cost = "OUT OF STOCK" -- 242
						elseif CurTime() < self:GetCantPurchaseUntil() then -- 243
							cost = self:GetThanksText() -- 244
						end -- 241
						local txt = tostring(name) .. "<col=0,200,0> <col=0,200,200>(x" .. tostring(amount) .. ")\n<col=0,200,0>" .. tostring(cost) -- 245
						local txt_obj = scribe.Parse("<f=" .. tostring(font) .. "><ol=2>" .. tostring(txt)) -- 246
						txt_obj:Draw(24, y, 1, TEXT_ALIGN_LEFT) -- 247
						local txt_h -- 248
						txt_h = txt_obj:GetTall() -- 248
						local button_txt = "[ ]" -- 249
						if ui3d2d.isHovering(0, y, 24, txt_h) then -- 250
							if ui3d2d.isPressing() and team ~= TEAM_GHOST then -- 251
								button_txt = "[!]" -- 252
								if not pressed and amount > 0 then -- 253
									pressed = true -- 254
									net.Start("evilrp_purchase_stock") -- 255
									net.WriteEntity(self) -- 256
									net.WriteString(item) -- 257
									net.SendToServer() -- 258
								end -- 253
							else -- 260
								button_txt = "[X]" -- 260
							end -- 251
						end -- 250
						local button_txt_obj = scribe.Parse("<f=" .. tostring(font) .. ">" .. tostring(button_txt)) -- 261
						button_txt_obj:Draw(0, y + 2, 1, TEXT_ALIGN_LEFT) -- 262
						y = y + txt_h -- 263
						_continue_0 = true -- 227
					until true -- 263
					if not _continue_0 then -- 263
						break -- 263
					end -- 263
				end -- 263
				local x = 0 -- 264
				if not (page < 1) then -- 266
					local button_txt = "[p]" -- 267
					if ui3d2d.isHovering(x, y, 24, txt_h) then -- 268
						button_txt = "[P]" -- 269
						if ui3d2d.isPressing() and team ~= TEAM_GHOST then -- 270
							if not pressed then -- 271
								pressed = true -- 272
								page = page - 1 -- 273
							end -- 271
						end -- 270
					end -- 268
					local button_txt_obj = scribe.Parse("<f=" .. tostring(font) .. ">" .. tostring(button_txt)) -- 274
					button_txt_obj:Draw(x, y + 2, 1, TEXT_ALIGN_LEFT) -- 275
					local txt_w = button_txt_obj:GetWide() -- 276
					x = x + txt_w -- 277
				end -- 266
				if not (page >= pages) then -- 278
					local button_txt = "[n]" -- 279
					if ui3d2d.isHovering(x, y, 24, txt_h) then -- 280
						button_txt = "[N]" -- 281
						if ui3d2d.isPressing() and team ~= TEAM_GHOST then -- 282
							if not pressed then -- 283
								pressed = true -- 284
								page = page + 1 -- 285
							end -- 283
						end -- 282
					end -- 280
					local button_txt_obj = scribe.Parse("<f=" .. tostring(font) .. ">" .. tostring(button_txt)) -- 286
					button_txt_obj:Draw(x, y + 2, 1, TEXT_ALIGN_LEFT) -- 287
				end -- 278
				x = 0 -- 288
				local wep = lp:GetActiveWeapon() -- 290
				if IsValid(wep) and string.find(wep:GetClass(), "evilrp_weapon/") then -- 291
					local button_txt = "[ammo:" .. tostring(self:GetKits()) .. "/<c=0,200,0>$" .. tostring(self:GetAmmoCost()) .. "</c>]" -- 292
					local txt_w = surface.GetTextSize(button_txt) -- 293
					y = y + txt_h -- 294
					if ui3d2d.isHovering(x, y, txt_w, txt_h) then -- 295
						button_txt = "[AMMO:" .. tostring(self:GetKits()) .. "/<c=0,200,0>$" .. tostring(self:GetAmmoCost()) .. "</c>]" -- 296
						if ui3d2d.isPressing() and team ~= TEAM_GHOST then -- 297
							if not pressed then -- 298
								pressed = true -- 299
								net.Start("evilrp_purchase_ammo") -- 300
								net.WriteEntity(self) -- 301
								net.SendToServer() -- 302
							end -- 298
						end -- 297
					end -- 295
					local button_txt_obj = scribe.Parse("<f=" .. tostring(font) .. ">" .. tostring(button_txt)) -- 303
					button_txt_obj:Draw(x, y + 2, 1, TEXT_ALIGN_LEFT) -- 304
				end -- 291
			end -- 220
			if pressed and not ui3d2d.isPressing() then -- 305
				pressed = false -- 305
			end -- 305
			return ui3d2d.endDraw() -- 306
		end -- 131
	} -- 131
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 307
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 131
			_base_0[_key_0] = _val_0 -- 131
		end -- 131
	end -- 307
	if _base_0.__index == nil then -- 131
		_base_0.__index = _base_0 -- 131
	end -- 307
	setmetatable(_base_0, _parent_0.__base) -- 131
	_class_0 = setmetatable({ -- 131
		__init = function(self, ...) -- 131
			return _class_0.__parent.__init(self, ...) -- 131
		end, -- 131
		__base = _base_0, -- 131
		__name = "Autodealer", -- 131
		__parent = _parent_0 -- 131
	}, { -- 131
		__index = function(cls, name) -- 131
			local val = rawget(_base_0, name) -- 131
			if val == nil then -- 131
				local parent = rawget(cls, "__parent") -- 131
				if parent then -- 131
					return parent[name] -- 131
				end -- 131
			else -- 131
				return val -- 131
			end -- 131
		end, -- 131
		__call = function(cls, ...) -- 131
			local _self_0 = setmetatable({ }, _base_0) -- 131
			cls.__init(_self_0, ...) -- 131
			return _self_0 -- 131
		end -- 131
	}) -- 131
	_base_0.__class = _class_0 -- 131
	if _parent_0.__inherited then -- 131
		_parent_0.__inherited(_parent_0, _class_0) -- 131
	end -- 131
	Autodealer = _class_0 -- 131
	return _class_0 -- 307
end -- 307
