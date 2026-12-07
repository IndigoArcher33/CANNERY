-- [yue]: darkrp_modules\equipment\sh_equipment.yue
local BG_CATEGORY_PANTS = 1 -- 1
local BG_CATEGORY_TORSO = 2 -- 2
local BG_CATEGORY_HEADGEAR = 3 -- 3
local BG_CATEGORY_MASK = 5 -- 4
local BG_CATEGORY_EYES = 8 -- 5
EQUIP_SLOTS = { -- 9
	"torso", -- 9
	"mask", -- 10
	"eyes", -- 11
	"head" -- 12
} -- 8
local dequip -- 14
dequip = function(ply, cmd, args) -- 14
	if not (#args > 0) then -- 15
		if CLIENT then -- 16
			MsgC(Color(200, 0, 0), "No argument specified.\n", Color(200, 200, 200), "Options follow:\n") -- 17
			local _list_0 = EQUIP_SLOTS -- 18
			for _index_0 = 1, #_list_0 do -- 18
				local slot = _list_0[_index_0] -- 18
				MsgC(Color(0, 200, 0), tostring(slot) .. "\n") -- 19
			end -- 19
			return -- 20
		end -- 16
	else -- 22
		local slot = args[1] -- 22
		if not EQUIPMENT:GetEquippedClass(ply, slot) then -- 23
			if CLIENT then -- 24
				MsgC(Color(200, 0, 0), "No equipment found in slot '", Color(200, 200, 200), slot, Color(200, 0, 0), "'.\n") -- 25
			end -- 24
			return -- 26
		else -- 28
			if CLIENT then -- 28
				return EQUIPMENT:RequestUnequip(slot) -- 28
			end -- 28
		end -- 23
	end -- 15
end -- 14
concommand.Add("dequip", dequip) -- 30
if SERVER then -- 32
	util.AddNetworkString("evilrp_dequip") -- 33
	net.Receive("evilrp_dequip", function(len, ply) -- 34
		local slot = net.ReadString() -- 35
		local equipped = EQUIPMENT:GetEquipped(ply, slot) -- 36
		if not IsValid(equipped) then -- 37
			return -- 37
		end -- 37
		if not EQUIPMENT:Unequip(equipped) then -- 38
			return -- 38
		end -- 38
		local max_items = ply:getJobTable().maxpocket or GAMEMODE.Config.pocketitems -- 40
		if table.Count(ply.darkRPPocket or { }) < max_items then -- 41
			ply:addPocketItem(equipped) -- 42
			ply:EmitSound("Pocket_Item") -- 43
			return -- 44
		end -- 41
		ply:Notify("<c=200,0,0>Your pockets are full.") -- 45
		local start = ply:EyePos() -- 46
		local tr = util.TraceLine({ -- 48
			start = start, -- 48
			endpos = start + ply:GetAimVector() * 65, -- 49
			filter = ply -- 50
		}) -- 47
		return DarkRP.placeEntity(equipped, tr, ply) -- 51
	end) -- 34
end -- 32
do -- 53
	local _class_0 -- 53
	local _parent_0 = ITEM -- 53
	local _base_0 = { -- 53
		EquipSlot = "torso", -- 110
		Draw = function(self) -- 110
			local parent = self:GetParent() -- 111
			if IsValid(parent) and parent:IsPlayer() then -- 112
				return -- 112
			end -- 112
			return self:DrawModel() -- 113
		end, -- 115
		Sound = Sound("foley/alyx_hug_eli.wav"), -- 117
		CanEquip = function(self, ply) -- 117
			return true -- 117
		end, -- 119
		CanUnequip = function(self, ply) -- 119
			return true -- 119
		end, -- 121
		OnRemove = function(self) -- 121
			return EQUIPMENT:Unequip(self) -- 121
		end, -- 123
		OnUseFinish = function(self, ply) -- 123
			if not (IsValid(ply) and ply:IsPlayer()) then -- 124
				return -- 124
			end -- 124
			if not self:CanEquip(ply) then -- 125
				return -- 125
			end -- 125
			local equipped = EQUIPMENT:GetEquipped(ply, self.EquipSlot) -- 126
			if IsValid(equipped) then -- 127
				if equipped:GetClass() == self:GetClass() then -- 128
					return -- 128
				end -- 128
				if not equipped:CanUnequip(ply) then -- 129
					return -- 129
				end -- 129
				if EQUIPMENT:Unequip(equipped) then -- 130
					equipped:SetPos(self:GetPos() + Vector(0, 0, 1)) -- 132
					equipped:SetAngles(self:GetAngles()) -- 133
					equipped:PhysWake() -- 134
				end -- 130
			end -- 127
			EQUIPMENT:Equip(ply, self) -- 135
			return _class_0.__parent.__base.OnUseFinish(self, ply) -- 136
		end, -- 139
		OnEquip = function(self, ply) -- 139
			self.StoreData = { } -- 140
			self:SetupModel(ply) -- 141
			return ply:SetupHands() -- 142
		end, -- 147
		OnUnequip = function(self, ply) -- 147
			local data = self.StoreData -- 148
			if self.Bodygroups then -- 149
				for k, v in pairs(self.Bodygroups) do -- 150
					ply:SetBodygroup(k, 0) -- 151
				end -- 151
			end -- 149
		end, -- 155
		SetupModel = function(self, ply) -- 155
			if self.Bodygroups then -- 156
				for k, v in pairs(self.Bodygroups) do -- 157
					ply:SetBodygroup(k, v) -- 158
				end -- 158
			end -- 156
		end, -- 160
		RenderScreenspaceEffects = function(self) end, -- 162
		HUDPaint = function(self) end -- 53
	} -- 53
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 162
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 53
			_base_0[_key_0] = _val_0 -- 53
		end -- 53
	end -- 162
	if _base_0.__index == nil then -- 53
		_base_0.__index = _base_0 -- 53
	end -- 162
	setmetatable(_base_0, _parent_0.__base) -- 53
	_class_0 = setmetatable({ -- 53
		__init = function(self, ...) -- 53
			return _class_0.__parent.__init(self, ...) -- 53
		end, -- 53
		__base = _base_0, -- 53
		__name = "EQUIPMENT", -- 53
		__parent = _parent_0 -- 53
	}, { -- 53
		__index = function(cls, name) -- 53
			local val = rawget(_base_0, name) -- 53
			if val == nil then -- 53
				local parent = rawget(cls, "__parent") -- 53
				if parent then -- 53
					return parent[name] -- 53
				end -- 53
			else -- 53
				return val -- 53
			end -- 53
		end, -- 53
		__call = function(cls, ...) -- 53
			local _self_0 = setmetatable({ }, _base_0) -- 53
			cls.__init(_self_0, ...) -- 53
			return _self_0 -- 53
		end -- 53
	}) -- 53
	_base_0.__class = _class_0 -- 53
	local self = _class_0; -- 53
	self.__entity = "eq" -- 54
	self.GetEquipped = function(self, ply, slot) -- 56
		return ply:GetNWEntity("evilrp_equipped_" .. tostring(slot)) -- 57
	end -- 56
	self.GetEquippedClass = function(self, ply, slot) -- 61
		local cls = ply:GetNWString("evilrp_equipped_class_" .. tostring(slot), "") -- 62
		return cls ~= "" and cls or nil -- 63
	end -- 61
	self.RequestUnequip = function(self, slot) -- 66
		if not CLIENT then -- 67
			return -- 67
		end -- 67
		net.Start("evilrp_dequip") -- 68
		net.WriteString(slot) -- 69
		return net.SendToServer() -- 70
	end -- 66
	self.Equip = function(self, ply, ent) -- 72
		if not SERVER then -- 73
			return -- 73
		end -- 73
		if not ent.EquipSlot then -- 74
			return -- 74
		end -- 74
		local slot = ent.EquipSlot -- 75
		if IsValid(self:GetEquipped(ply, slot)) then -- 76
			return -- 76
		end -- 76
		ply:SetNWEntity("evilrp_equipped_" .. tostring(slot), ent) -- 77
		ply:SetNWString("evilrp_equipped_class_" .. tostring(slot), ent:GetClass()) -- 78
		ply:DeleteOnRemove(ent) -- 79
		ent:SetParent(ply) -- 81
		ent:DrawShadow(false) -- 85
		ent:SetCollisionGroup(COLLISION_GROUP_IN_VEHICLE) -- 86
		ent:OnEquip(ply) -- 87
		ent:SetPos(Vector()) -- 88
		return ent -- 80
	end -- 72
	self.Unequip = function(self, ent) -- 90
		if not SERVER then -- 91
			return -- 91
		end -- 91
		if not ent.EquipSlot then -- 92
			return -- 92
		end -- 92
		local slot = ent.EquipSlot -- 93
		local ply = ent:GetParent() -- 94
		if not IsValid(ply) then -- 95
			return -- 95
		end -- 95
		ply:SetNWEntity("evilrp_equipped_" .. tostring(slot), NULL) -- 96
		ply:SetNWString("evilrp_equipped_class_" .. tostring(slot), "") -- 97
		ply:DontDeleteOnRemove(ent) -- 98
		ent:SetParent(nil) -- 100
		ent:DrawShadow(true) -- 101
		ent:SetCollisionGroup(COLLISION_GROUP_WEAPON) -- 102
		ent:OnUnequip(ply) -- 103
		if ent.StoreData then -- 104
			table.Empty(ent.StoreData) -- 104
		end -- 104
		return true -- 105
	end -- 90
	if _parent_0.__inherited then -- 53
		_parent_0.__inherited(_parent_0, _class_0) -- 53
	end -- 53
	EQUIPMENT = _class_0 -- 53
end -- 162
local meta = FindMetaTable("Player") -- 164
meta.GetAllEquipment = function(self) -- 165
	local equipment = { } -- 166
	local _list_0 = EQUIP_SLOTS -- 167
	for _index_0 = 1, #_list_0 do -- 167
		local slot = _list_0[_index_0] -- 167
		local equipped = EQUIPMENT:GetEquipped(self, slot) -- 168
		if IsValid(equipped) then -- 169
			equipment[#equipment + 1] = equipped -- 170
		end -- 169
	end -- 170
	return equipment -- 171
end -- 165
meta.UpdateEquipmentBodygroups = function(self) -- 172
	self:SetBodygroup(1, 0) -- 176
	self:SetBodygroup(2, 0) -- 177
	self:SetBodygroup(3, 0) -- 178
	self:SetBodygroup(4, 0) -- 179
	self:SetBodygroup(5, 0) -- 180
	self:SetBodygroup(6, 0) -- 181
	self:SetBodygroup(7, 0) -- 182
	self:SetBodygroup(8, 0) -- 183
	self:SetBodygroup(9, 0) -- 184
	local _list_0 = self:GetAllEquipment() -- 186
	for _index_0 = 1, #_list_0 do -- 186
		local equipped = _list_0[_index_0] -- 186
		equipped:SetupModel(self) -- 186
	end -- 185
end -- 172
if CLIENT then -- 188
	local equipment_screenspace -- 189
	equipment_screenspace = function() -- 189
		local lp = LocalPlayer() -- 190
		local _list_0 = EQUIP_SLOTS -- 191
		for _index_0 = 1, #_list_0 do -- 191
			local slot = _list_0[_index_0] -- 191
			local _continue_0 = false -- 192
			repeat -- 192
				local equipped = EQUIPMENT:GetEquipped(lp, slot) -- 192
				if not IsValid(equipped) then -- 193
					_continue_0 = true -- 193
					break -- 193
				end -- 193
				equipped:RenderScreenspaceEffects() -- 194
				_continue_0 = true -- 192
			until true -- 194
			if not _continue_0 then -- 194
				break -- 194
			end -- 194
		end -- 194
		return -- 195
	end -- 189
	hook.Add("RenderScreenspaceEffects", "evilrp_equipment", equipment_screenspace) -- 196
	local equipment_hudpaint -- 198
	equipment_hudpaint = function() -- 198
		local lp = LocalPlayer() -- 199
		local _list_0 = EQUIP_SLOTS -- 200
		for _index_0 = 1, #_list_0 do -- 200
			local slot = _list_0[_index_0] -- 200
			local _continue_0 = false -- 201
			repeat -- 201
				local equipped = EQUIPMENT:GetEquipped(lp, slot) -- 201
				if not IsValid(equipped) then -- 202
					_continue_0 = true -- 202
					break -- 202
				end -- 202
				equipped:HUDPaint() -- 203
				_continue_0 = true -- 201
			until true -- 203
			if not _continue_0 then -- 203
				break -- 203
			end -- 203
		end -- 203
		return -- 204
	end -- 198
	hook.Add("HUDPaintBackground", "evilrp_equipment", equipment_hudpaint) -- 205
else -- 207
	local death_equipment_loss -- 207
	death_equipment_loss = function(ply, attacker, dmg) -- 207
		local _list_0 = EQUIP_SLOTS -- 208
		for _index_0 = 1, #_list_0 do -- 208
			local slot = _list_0[_index_0] -- 208
			local _continue_0 = false -- 209
			repeat -- 209
				local equipped = EQUIPMENT:GetEquipped(ply, slot) -- 209
				if not IsValid(equipped) then -- 210
					_continue_0 = true -- 210
					break -- 210
				end -- 210
				EQUIPMENT:Unequip(equipped) -- 211
				_continue_0 = true -- 209
			until true -- 211
			if not _continue_0 then -- 211
				break -- 211
			end -- 211
		end -- 211
		return -- 212
	end -- 207
	hook.Add("DoPlayerDeath", "evilrp_death_equipment", death_equipment_loss) -- 214
end -- 188
local Eyes -- 216
do -- 216
	local _class_0 -- 216
	local _parent_0 = EQUIPMENT -- 216
	local _base_0 = { -- 216
		EquipSlot = "eyes" -- 216
	} -- 216
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 217
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 216
			_base_0[_key_0] = _val_0 -- 216
		end -- 216
	end -- 217
	if _base_0.__index == nil then -- 216
		_base_0.__index = _base_0 -- 216
	end -- 217
	setmetatable(_base_0, _parent_0.__base) -- 216
	_class_0 = setmetatable({ -- 216
		__init = function(self, ...) -- 216
			return _class_0.__parent.__init(self, ...) -- 216
		end, -- 216
		__base = _base_0, -- 216
		__name = "Eyes", -- 216
		__parent = _parent_0 -- 216
	}, { -- 216
		__index = function(cls, name) -- 216
			local val = rawget(_base_0, name) -- 216
			if val == nil then -- 216
				local parent = rawget(cls, "__parent") -- 216
				if parent then -- 216
					return parent[name] -- 216
				end -- 216
			else -- 216
				return val -- 216
			end -- 216
		end, -- 216
		__call = function(cls, ...) -- 216
			local _self_0 = setmetatable({ }, _base_0) -- 216
			cls.__init(_self_0, ...) -- 216
			return _self_0 -- 216
		end -- 216
	}) -- 216
	_base_0.__class = _class_0 -- 216
	if _parent_0.__inherited then -- 216
		_parent_0.__inherited(_parent_0, _class_0) -- 216
	end -- 216
	Eyes = _class_0 -- 216
end -- 217
local Glasses -- 219
do -- 219
	local _class_0 -- 219
	local _parent_0 = Eyes -- 219
	local _base_0 = { -- 219
		Model = Model("models/props_junk/cardboard_box004a.mdl"), -- 223
		Sound = Sound("foley/alyx_hug_eli.wav"), -- 225
		Category = "EvilRP: Glasses", -- 227
		RenderScreenspaceEffects = function(self) -- 227
			local abs, cos, sin = math.abs, math.cos, math.sin -- 228
			local ct = CurTime() -- 229
			local lp = LocalPlayer() -- 230
			if not (lp:GetViewEntity() == lp) then -- 231
				return -- 231
			end -- 231
			if cookie.GetNumber("evilrp_thirdperson", 0) == 1 then -- 232
				return -- 232
			end -- 232
			local tab = { -- 234
				["$pp_colour_addr"] = 0, -- 234
				["$pp_colour_addg"] = 0, -- 235
				["$pp_colour_addb"] = 0, -- 236
				["$pp_colour_brightness"] = -0.25, -- 237
				["$pp_colour_contrast"] = 1.5, -- 238
				["$pp_colour_colour"] = 1.9, -- 239
				["$pp_colour_mulr"] = 0, -- 240
				["$pp_colour_mulg"] = 0, -- 241
				["$pp_colour_mulb"] = 0 -- 242
			} -- 233
			return DrawColorModify(tab) -- 243
		end -- 219
	} -- 219
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 245
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 219
			_base_0[_key_0] = _val_0 -- 219
		end -- 219
	end -- 245
	if _base_0.__index == nil then -- 219
		_base_0.__index = _base_0 -- 219
	end -- 245
	setmetatable(_base_0, _parent_0.__base) -- 219
	_class_0 = setmetatable({ -- 219
		__init = function(self, ...) -- 219
			return _class_0.__parent.__init(self, ...) -- 219
		end, -- 219
		__base = _base_0, -- 219
		__name = "Glasses", -- 219
		__parent = _parent_0 -- 219
	}, { -- 219
		__index = function(cls, name) -- 219
			local val = rawget(_base_0, name) -- 219
			if val == nil then -- 219
				local parent = rawget(cls, "__parent") -- 219
				if parent then -- 219
					return parent[name] -- 219
				end -- 219
			else -- 219
				return val -- 219
			end -- 219
		end, -- 219
		__call = function(cls, ...) -- 219
			local _self_0 = setmetatable({ }, _base_0) -- 219
			cls.__init(_self_0, ...) -- 219
			return _self_0 -- 219
		end -- 219
	}) -- 219
	_base_0.__class = _class_0 -- 219
	if _parent_0.__inherited then -- 219
		_parent_0.__inherited(_parent_0, _class_0) -- 219
	end -- 219
	Glasses = _class_0 -- 219
end -- 245
local SunGlasses -- 246
do -- 246
	local _class_0 -- 246
	local _parent_0 = Glasses -- 246
	local _base_0 = { -- 246
		PrintName = "Sunglasses", -- 249
		Category = "EvilRP: Glasses", -- 251
		Description = "Glasses of the rich and powerful, a lucky charm for the misfortuned.", -- 253
		Bodygroups = { -- 254
			[BG_CATEGORY_EYES] = 3 -- 254
		} -- 246
	} -- 246
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 254
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 246
			_base_0[_key_0] = _val_0 -- 246
		end -- 246
	end -- 254
	if _base_0.__index == nil then -- 246
		_base_0.__index = _base_0 -- 246
	end -- 254
	setmetatable(_base_0, _parent_0.__base) -- 246
	_class_0 = setmetatable({ -- 246
		__init = function(self, ...) -- 246
			return _class_0.__parent.__init(self, ...) -- 246
		end, -- 246
		__base = _base_0, -- 246
		__name = "SunGlasses", -- 246
		__parent = _parent_0 -- 246
	}, { -- 246
		__index = function(cls, name) -- 246
			local val = rawget(_base_0, name) -- 246
			if val == nil then -- 246
				local parent = rawget(cls, "__parent") -- 246
				if parent then -- 246
					return parent[name] -- 246
				end -- 246
			else -- 246
				return val -- 246
			end -- 246
		end, -- 246
		__call = function(cls, ...) -- 246
			local _self_0 = setmetatable({ }, _base_0) -- 246
			cls.__init(_self_0, ...) -- 246
			return _self_0 -- 246
		end -- 246
	}) -- 246
	_base_0.__class = _class_0 -- 246
	if _parent_0.__inherited then -- 246
		_parent_0.__inherited(_parent_0, _class_0) -- 246
	end -- 246
	SunGlasses = _class_0 -- 246
end -- 254
local UKRN -- 256
do -- 256
	local _class_0 -- 256
	local _parent_0 = Glasses -- 256
	local _base_0 = { -- 256
		PrintName = "UKRN Vision", -- 259
		Category = "EvilRP: Glasses", -- 261
		Description = "Glasses that melt your thoughts into the ancient power of the markets.. \n According to the advertisements of said glasses..", -- 264
		Bodygroups = { -- 265
			[BG_CATEGORY_EYES] = 3 -- 265
		} -- 256
	} -- 256
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 265
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 256
			_base_0[_key_0] = _val_0 -- 256
		end -- 256
	end -- 265
	if _base_0.__index == nil then -- 256
		_base_0.__index = _base_0 -- 256
	end -- 265
	setmetatable(_base_0, _parent_0.__base) -- 256
	_class_0 = setmetatable({ -- 256
		__init = function(self, ...) -- 256
			return _class_0.__parent.__init(self, ...) -- 256
		end, -- 256
		__base = _base_0, -- 256
		__name = "UKRN", -- 256
		__parent = _parent_0 -- 256
	}, { -- 256
		__index = function(cls, name) -- 256
			local val = rawget(_base_0, name) -- 256
			if val == nil then -- 256
				local parent = rawget(cls, "__parent") -- 256
				if parent then -- 256
					return parent[name] -- 256
				end -- 256
			else -- 256
				return val -- 256
			end -- 256
		end, -- 256
		__call = function(cls, ...) -- 256
			local _self_0 = setmetatable({ }, _base_0) -- 256
			cls.__init(_self_0, ...) -- 256
			return _self_0 -- 256
		end -- 256
	}) -- 256
	_base_0.__class = _class_0 -- 256
	if _parent_0.__inherited then -- 256
		_parent_0.__inherited(_parent_0, _class_0) -- 256
	end -- 256
	UKRN = _class_0 -- 256
end -- 265
local Mask -- 267
do -- 267
	local _class_0 -- 267
	local _parent_0 = EQUIPMENT -- 267
	local _base_0 = { -- 267
		EquipSlot = "mask" -- 267
	} -- 267
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 268
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 267
			_base_0[_key_0] = _val_0 -- 267
		end -- 267
	end -- 268
	if _base_0.__index == nil then -- 267
		_base_0.__index = _base_0 -- 267
	end -- 268
	setmetatable(_base_0, _parent_0.__base) -- 267
	_class_0 = setmetatable({ -- 267
		__init = function(self, ...) -- 267
			return _class_0.__parent.__init(self, ...) -- 267
		end, -- 267
		__base = _base_0, -- 267
		__name = "Mask", -- 267
		__parent = _parent_0 -- 267
	}, { -- 267
		__index = function(cls, name) -- 267
			local val = rawget(_base_0, name) -- 267
			if val == nil then -- 267
				local parent = rawget(cls, "__parent") -- 267
				if parent then -- 267
					return parent[name] -- 267
				end -- 267
			else -- 267
				return val -- 267
			end -- 267
		end, -- 267
		__call = function(cls, ...) -- 267
			local _self_0 = setmetatable({ }, _base_0) -- 267
			cls.__init(_self_0, ...) -- 267
			return _self_0 -- 267
		end -- 267
	}) -- 267
	_base_0.__class = _class_0 -- 267
	if _parent_0.__inherited then -- 267
		_parent_0.__inherited(_parent_0, _class_0) -- 267
	end -- 267
	Mask = _class_0 -- 267
end -- 268
local GasMask -- 270
do -- 270
	local _class_0 -- 270
	local _parent_0 = Mask -- 270
	local _base_0 = { -- 270
		Model = Model("models/betaroyale/gasmask.mdl"), -- 274
		Sound = Sound("foley/alyx_hug_eli.wav"), -- 276
		Category = "EvilRP: Mask", -- 278
		RenderScreenspaceEffects = function(self) -- 278
			local abs, cos, sin = math.abs, math.cos, math.sin -- 279
			local ct = CurTime() -- 280
			local lp = LocalPlayer() -- 281
			if not (lp:GetViewEntity() == lp) then -- 282
				return -- 282
			end -- 282
			if cookie.GetNumber("evilrp_thirdperson", 0) == 1 then -- 283
				return -- 283
			end -- 283
			local tab = { -- 285
				["$pp_colour_addr"] = 0, -- 285
				["$pp_colour_addg"] = 0, -- 286
				["$pp_colour_addb"] = 0, -- 287
				["$pp_colour_brightness"] = -0.05, -- 288
				["$pp_colour_contrast"] = 1.5, -- 289
				["$pp_colour_colour"] = 1.9, -- 290
				["$pp_colour_mulr"] = 0, -- 291
				["$pp_colour_mulg"] = 0, -- 292
				["$pp_colour_mulb"] = 0 -- 293
			} -- 284
			return DrawColorModify(tab) -- 294
		end -- 270
	} -- 270
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 294
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 270
			_base_0[_key_0] = _val_0 -- 270
		end -- 270
	end -- 294
	if _base_0.__index == nil then -- 270
		_base_0.__index = _base_0 -- 270
	end -- 294
	setmetatable(_base_0, _parent_0.__base) -- 270
	_class_0 = setmetatable({ -- 270
		__init = function(self, ...) -- 270
			return _class_0.__parent.__init(self, ...) -- 270
		end, -- 270
		__base = _base_0, -- 270
		__name = "GasMask", -- 270
		__parent = _parent_0 -- 270
	}, { -- 270
		__index = function(cls, name) -- 270
			local val = rawget(_base_0, name) -- 270
			if val == nil then -- 270
				local parent = rawget(cls, "__parent") -- 270
				if parent then -- 270
					return parent[name] -- 270
				end -- 270
			else -- 270
				return val -- 270
			end -- 270
		end, -- 270
		__call = function(cls, ...) -- 270
			local _self_0 = setmetatable({ }, _base_0) -- 270
			cls.__init(_self_0, ...) -- 270
			return _self_0 -- 270
		end -- 270
	}) -- 270
	_base_0.__class = _class_0 -- 270
	if _parent_0.__inherited then -- 270
		_parent_0.__inherited(_parent_0, _class_0) -- 270
	end -- 270
	GasMask = _class_0 -- 270
end -- 294
local KonvictMask -- 296
do -- 296
	local _class_0 -- 296
	local _parent_0 = GasMask -- 296
	local _base_0 = { -- 296
		PrintName = "Respirator", -- 299
		Category = "EvilRP: Mask", -- 301
		Description = "A mask for employees in hazardous enviornments.\nCan withstand toxic fumes.", -- 303
		Bodygroups = { -- 304
			[BG_CATEGORY_MASK] = 4 -- 304
		} -- 296
	} -- 296
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 304
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 296
			_base_0[_key_0] = _val_0 -- 296
		end -- 296
	end -- 304
	if _base_0.__index == nil then -- 296
		_base_0.__index = _base_0 -- 296
	end -- 304
	setmetatable(_base_0, _parent_0.__base) -- 296
	_class_0 = setmetatable({ -- 296
		__init = function(self, ...) -- 296
			return _class_0.__parent.__init(self, ...) -- 296
		end, -- 296
		__base = _base_0, -- 296
		__name = "KonvictMask", -- 296
		__parent = _parent_0 -- 296
	}, { -- 296
		__index = function(cls, name) -- 296
			local val = rawget(_base_0, name) -- 296
			if val == nil then -- 296
				local parent = rawget(cls, "__parent") -- 296
				if parent then -- 296
					return parent[name] -- 296
				end -- 296
			else -- 296
				return val -- 296
			end -- 296
		end, -- 296
		__call = function(cls, ...) -- 296
			local _self_0 = setmetatable({ }, _base_0) -- 296
			cls.__init(_self_0, ...) -- 296
			return _self_0 -- 296
		end -- 296
	}) -- 296
	_base_0.__class = _class_0 -- 296
	if _parent_0.__inherited then -- 296
		_parent_0.__inherited(_parent_0, _class_0) -- 296
	end -- 296
	KonvictMask = _class_0 -- 296
end -- 304
local SecMask -- 306
do -- 306
	local _class_0 -- 306
	local _parent_0 = GasMask -- 306
	local _base_0 = { -- 306
		PrintName = "SocioSec Purification Mask", -- 309
		Category = "EvilRP: Mask", -- 311
		Description = "A mask for employees in combat enviornments.\nCan withstand nerve agent.", -- 313
		Bodygroups = { -- 314
			[BG_CATEGORY_MASK] = 3 -- 314
		} -- 306
	} -- 306
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 314
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 306
			_base_0[_key_0] = _val_0 -- 306
		end -- 306
	end -- 314
	if _base_0.__index == nil then -- 306
		_base_0.__index = _base_0 -- 306
	end -- 314
	setmetatable(_base_0, _parent_0.__base) -- 306
	_class_0 = setmetatable({ -- 306
		__init = function(self, ...) -- 306
			return _class_0.__parent.__init(self, ...) -- 306
		end, -- 306
		__base = _base_0, -- 306
		__name = "SecMask", -- 306
		__parent = _parent_0 -- 306
	}, { -- 306
		__index = function(cls, name) -- 306
			local val = rawget(_base_0, name) -- 306
			if val == nil then -- 306
				local parent = rawget(cls, "__parent") -- 306
				if parent then -- 306
					return parent[name] -- 306
				end -- 306
			else -- 306
				return val -- 306
			end -- 306
		end, -- 306
		__call = function(cls, ...) -- 306
			local _self_0 = setmetatable({ }, _base_0) -- 306
			cls.__init(_self_0, ...) -- 306
			return _self_0 -- 306
		end -- 306
	}) -- 306
	_base_0.__class = _class_0 -- 306
	if _parent_0.__inherited then -- 306
		_parent_0.__inherited(_parent_0, _class_0) -- 306
	end -- 306
	SecMask = _class_0 -- 306
end -- 314
local Torso -- 316
do -- 316
	local _class_0 -- 316
	local _parent_0 = EQUIPMENT -- 316
	local _base_0 = { -- 316
		EquipSlot = "torso" -- 316
	} -- 316
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 317
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 316
			_base_0[_key_0] = _val_0 -- 316
		end -- 316
	end -- 317
	if _base_0.__index == nil then -- 316
		_base_0.__index = _base_0 -- 316
	end -- 317
	setmetatable(_base_0, _parent_0.__base) -- 316
	_class_0 = setmetatable({ -- 316
		__init = function(self, ...) -- 316
			return _class_0.__parent.__init(self, ...) -- 316
		end, -- 316
		__base = _base_0, -- 316
		__name = "Torso", -- 316
		__parent = _parent_0 -- 316
	}, { -- 316
		__index = function(cls, name) -- 316
			local val = rawget(_base_0, name) -- 316
			if val == nil then -- 316
				local parent = rawget(cls, "__parent") -- 316
				if parent then -- 316
					return parent[name] -- 316
				end -- 316
			else -- 316
				return val -- 316
			end -- 316
		end, -- 316
		__call = function(cls, ...) -- 316
			local _self_0 = setmetatable({ }, _base_0) -- 316
			cls.__init(_self_0, ...) -- 316
			return _self_0 -- 316
		end -- 316
	}) -- 316
	_base_0.__class = _class_0 -- 316
	if _parent_0.__inherited then -- 316
		_parent_0.__inherited(_parent_0, _class_0) -- 316
	end -- 316
	Torso = _class_0 -- 316
end -- 317
local Outfit -- 319
do -- 319
	local _class_0 -- 319
	local _parent_0 = Torso -- 319
	local _base_0 = { -- 319
		Model = Model("models/props_junk/cardboard_box003b.mdl"), -- 323
		Sound = Sound("foley/alyx_hug_eli.wav"), -- 325
		Category = "EvilRP: Outfit" -- 319
	} -- 319
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 325
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 319
			_base_0[_key_0] = _val_0 -- 319
		end -- 319
	end -- 325
	if _base_0.__index == nil then -- 319
		_base_0.__index = _base_0 -- 319
	end -- 325
	setmetatable(_base_0, _parent_0.__base) -- 319
	_class_0 = setmetatable({ -- 319
		__init = function(self, ...) -- 319
			return _class_0.__parent.__init(self, ...) -- 319
		end, -- 319
		__base = _base_0, -- 319
		__name = "Outfit", -- 319
		__parent = _parent_0 -- 319
	}, { -- 319
		__index = function(cls, name) -- 319
			local val = rawget(_base_0, name) -- 319
			if val == nil then -- 319
				local parent = rawget(cls, "__parent") -- 319
				if parent then -- 319
					return parent[name] -- 319
				end -- 319
			else -- 319
				return val -- 319
			end -- 319
		end, -- 319
		__call = function(cls, ...) -- 319
			local _self_0 = setmetatable({ }, _base_0) -- 319
			cls.__init(_self_0, ...) -- 319
			return _self_0 -- 319
		end -- 319
	}) -- 319
	_base_0.__class = _class_0 -- 319
	if _parent_0.__inherited then -- 319
		_parent_0.__inherited(_parent_0, _class_0) -- 319
	end -- 319
	Outfit = _class_0 -- 319
end -- 325
local Jacket -- 327
do -- 327
	local _class_0 -- 327
	local _parent_0 = Torso -- 327
	local _base_0 = { -- 327
		Model = Model("models/props_junk/cardboard_box003b.mdl"), -- 331
		Sound = Sound("foley/alyx_hug_eli.wav"), -- 333
		Category = "EvilRP: Jacket" -- 327
	} -- 327
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 333
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 327
			_base_0[_key_0] = _val_0 -- 327
		end -- 327
	end -- 333
	if _base_0.__index == nil then -- 327
		_base_0.__index = _base_0 -- 327
	end -- 333
	setmetatable(_base_0, _parent_0.__base) -- 327
	_class_0 = setmetatable({ -- 327
		__init = function(self, ...) -- 327
			return _class_0.__parent.__init(self, ...) -- 327
		end, -- 327
		__base = _base_0, -- 327
		__name = "Jacket", -- 327
		__parent = _parent_0 -- 327
	}, { -- 327
		__index = function(cls, name) -- 327
			local val = rawget(_base_0, name) -- 327
			if val == nil then -- 327
				local parent = rawget(cls, "__parent") -- 327
				if parent then -- 327
					return parent[name] -- 327
				end -- 327
			else -- 327
				return val -- 327
			end -- 327
		end, -- 327
		__call = function(cls, ...) -- 327
			local _self_0 = setmetatable({ }, _base_0) -- 327
			cls.__init(_self_0, ...) -- 327
			return _self_0 -- 327
		end -- 327
	}) -- 327
	_base_0.__class = _class_0 -- 327
	if _parent_0.__inherited then -- 327
		_parent_0.__inherited(_parent_0, _class_0) -- 327
	end -- 327
	Jacket = _class_0 -- 327
end -- 333
local Suit -- 335
do -- 335
	local _class_0 -- 335
	local _parent_0 = Outfit -- 335
	local _base_0 = { -- 335
		PrintName = "Sleek Suit", -- 338
		Category = "EvilRP: Outfit", -- 340
		Description = "Clothes of the rich and powerful, tell the world you earned your wealth.", -- 342
		Bodygroups = { -- 343
			[BG_CATEGORY_TORSO] = 15, -- 343
			[BG_CATEGORY_PANTS] = 1 -- 344
		} -- 335
	} -- 335
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 344
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 335
			_base_0[_key_0] = _val_0 -- 335
		end -- 335
	end -- 344
	if _base_0.__index == nil then -- 335
		_base_0.__index = _base_0 -- 335
	end -- 344
	setmetatable(_base_0, _parent_0.__base) -- 335
	_class_0 = setmetatable({ -- 335
		__init = function(self, ...) -- 335
			return _class_0.__parent.__init(self, ...) -- 335
		end, -- 335
		__base = _base_0, -- 335
		__name = "Suit", -- 335
		__parent = _parent_0 -- 335
	}, { -- 335
		__index = function(cls, name) -- 335
			local val = rawget(_base_0, name) -- 335
			if val == nil then -- 335
				local parent = rawget(cls, "__parent") -- 335
				if parent then -- 335
					return parent[name] -- 335
				end -- 335
			else -- 335
				return val -- 335
			end -- 335
		end, -- 335
		__call = function(cls, ...) -- 335
			local _self_0 = setmetatable({ }, _base_0) -- 335
			cls.__init(_self_0, ...) -- 335
			return _self_0 -- 335
		end -- 335
	}) -- 335
	_base_0.__class = _class_0 -- 335
	if _parent_0.__inherited then -- 335
		_parent_0.__inherited(_parent_0, _class_0) -- 335
	end -- 335
	Suit = _class_0 -- 335
end -- 344
local RatJacket -- 346
do -- 346
	local _class_0 -- 346
	local _parent_0 = Jacket -- 346
	local _base_0 = { -- 346
		PrintName = "Rat Jacket", -- 349
		Category = "EvilRP: Jacket", -- 351
		Description = "A jacket made from rat hides. Subpar materials lead to itchiness.", -- 353
		Price = 100, -- 355
		Bodygroups = { -- 356
			[BG_CATEGORY_TORSO] = 1 -- 356
		} -- 346
	} -- 346
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 356
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 346
			_base_0[_key_0] = _val_0 -- 346
		end -- 346
	end -- 356
	if _base_0.__index == nil then -- 346
		_base_0.__index = _base_0 -- 346
	end -- 356
	setmetatable(_base_0, _parent_0.__base) -- 346
	_class_0 = setmetatable({ -- 346
		__init = function(self, ...) -- 346
			return _class_0.__parent.__init(self, ...) -- 346
		end, -- 346
		__base = _base_0, -- 346
		__name = "RatJacket", -- 346
		__parent = _parent_0 -- 346
	}, { -- 346
		__index = function(cls, name) -- 346
			local val = rawget(_base_0, name) -- 346
			if val == nil then -- 346
				local parent = rawget(cls, "__parent") -- 346
				if parent then -- 346
					return parent[name] -- 346
				end -- 346
			else -- 346
				return val -- 346
			end -- 346
		end, -- 346
		__call = function(cls, ...) -- 346
			local _self_0 = setmetatable({ }, _base_0) -- 346
			cls.__init(_self_0, ...) -- 346
			return _self_0 -- 346
		end -- 346
	}) -- 346
	_base_0.__class = _class_0 -- 346
	if _parent_0.__inherited then -- 346
		_parent_0.__inherited(_parent_0, _class_0) -- 346
	end -- 346
	RatJacket = _class_0 -- 346
end -- 356
local HoodJacket -- 358
do -- 358
	local _class_0 -- 358
	local _parent_0 = Jacket -- 358
	local _base_0 = { -- 358
		PrintName = "Hooded Jacket", -- 361
		Category = "EvilRP: Jacket", -- 363
		Description = "A jacket with a hood on it. Nothing more, nothing less.", -- 365
		Price = 150, -- 367
		Bodygroups = { -- 368
			[BG_CATEGORY_TORSO] = 2 -- 368
		} -- 358
	} -- 358
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 368
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 358
			_base_0[_key_0] = _val_0 -- 358
		end -- 358
	end -- 368
	if _base_0.__index == nil then -- 358
		_base_0.__index = _base_0 -- 358
	end -- 368
	setmetatable(_base_0, _parent_0.__base) -- 358
	_class_0 = setmetatable({ -- 358
		__init = function(self, ...) -- 358
			return _class_0.__parent.__init(self, ...) -- 358
		end, -- 358
		__base = _base_0, -- 358
		__name = "HoodJacket", -- 358
		__parent = _parent_0 -- 358
	}, { -- 358
		__index = function(cls, name) -- 358
			local val = rawget(_base_0, name) -- 358
			if val == nil then -- 358
				local parent = rawget(cls, "__parent") -- 358
				if parent then -- 358
					return parent[name] -- 358
				end -- 358
			else -- 358
				return val -- 358
			end -- 358
		end, -- 358
		__call = function(cls, ...) -- 358
			local _self_0 = setmetatable({ }, _base_0) -- 358
			cls.__init(_self_0, ...) -- 358
			return _self_0 -- 358
		end -- 358
	}) -- 358
	_base_0.__class = _class_0 -- 358
	if _parent_0.__inherited then -- 358
		_parent_0.__inherited(_parent_0, _class_0) -- 358
	end -- 358
	HoodJacket = _class_0 -- 358
end -- 368
local LeatherJacket -- 370
do -- 370
	local _class_0 -- 370
	local _parent_0 = Jacket -- 370
	local _base_0 = { -- 370
		PrintName = "Leather Jacket", -- 373
		Category = "EvilRP: Jacket", -- 375
		Description = "A jacket made from tanned hide. Worn by hoodlums and gangsters.", -- 377
		Price = 200, -- 379
		Bodygroups = { -- 380
			[BG_CATEGORY_TORSO] = 6 -- 380
		} -- 370
	} -- 370
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 380
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 370
			_base_0[_key_0] = _val_0 -- 370
		end -- 370
	end -- 380
	if _base_0.__index == nil then -- 370
		_base_0.__index = _base_0 -- 370
	end -- 380
	setmetatable(_base_0, _parent_0.__base) -- 370
	_class_0 = setmetatable({ -- 370
		__init = function(self, ...) -- 370
			return _class_0.__parent.__init(self, ...) -- 370
		end, -- 370
		__base = _base_0, -- 370
		__name = "LeatherJacket", -- 370
		__parent = _parent_0 -- 370
	}, { -- 370
		__index = function(cls, name) -- 370
			local val = rawget(_base_0, name) -- 370
			if val == nil then -- 370
				local parent = rawget(cls, "__parent") -- 370
				if parent then -- 370
					return parent[name] -- 370
				end -- 370
			else -- 370
				return val -- 370
			end -- 370
		end, -- 370
		__call = function(cls, ...) -- 370
			local _self_0 = setmetatable({ }, _base_0) -- 370
			cls.__init(_self_0, ...) -- 370
			return _self_0 -- 370
		end -- 370
	}) -- 370
	_base_0.__class = _class_0 -- 370
	if _parent_0.__inherited then -- 370
		_parent_0.__inherited(_parent_0, _class_0) -- 370
	end -- 370
	LeatherJacket = _class_0 -- 370
end -- 380
local PaddedJacket -- 382
do -- 382
	local _class_0 -- 382
	local _parent_0 = Jacket -- 382
	local _base_0 = { -- 382
		PrintName = "Padded Jacket", -- 385
		Category = "EvilRP: Jacket", -- 387
		Description = "A thick jacket. Might stop a knife.\nMIGHT...", -- 389
		Price = 150, -- 391
		Bodygroups = { -- 392
			[BG_CATEGORY_TORSO] = 7 -- 392
		} -- 382
	} -- 382
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 392
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 382
			_base_0[_key_0] = _val_0 -- 382
		end -- 382
	end -- 392
	if _base_0.__index == nil then -- 382
		_base_0.__index = _base_0 -- 382
	end -- 392
	setmetatable(_base_0, _parent_0.__base) -- 382
	_class_0 = setmetatable({ -- 382
		__init = function(self, ...) -- 382
			return _class_0.__parent.__init(self, ...) -- 382
		end, -- 382
		__base = _base_0, -- 382
		__name = "PaddedJacket", -- 382
		__parent = _parent_0 -- 382
	}, { -- 382
		__index = function(cls, name) -- 382
			local val = rawget(_base_0, name) -- 382
			if val == nil then -- 382
				local parent = rawget(cls, "__parent") -- 382
				if parent then -- 382
					return parent[name] -- 382
				end -- 382
			else -- 382
				return val -- 382
			end -- 382
		end, -- 382
		__call = function(cls, ...) -- 382
			local _self_0 = setmetatable({ }, _base_0) -- 382
			cls.__init(_self_0, ...) -- 382
			return _self_0 -- 382
		end -- 382
	}) -- 382
	_base_0.__class = _class_0 -- 382
	if _parent_0.__inherited then -- 382
		_parent_0.__inherited(_parent_0, _class_0) -- 382
	end -- 382
	PaddedJacket = _class_0 -- 382
end -- 392
local LayeredJacket -- 394
do -- 394
	local _class_0 -- 394
	local _parent_0 = Jacket -- 394
	local _base_0 = { -- 394
		PrintName = "Layered Jacket", -- 397
		Category = "EvilRP: Jacket", -- 399
		Description = "A thicker jacket. Prolonged use might cause heatstroke.", -- 401
		Price = 150, -- 403
		Bodygroups = { -- 404
			[BG_CATEGORY_TORSO] = 8 -- 404
		} -- 394
	} -- 394
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 404
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 394
			_base_0[_key_0] = _val_0 -- 394
		end -- 394
	end -- 404
	if _base_0.__index == nil then -- 394
		_base_0.__index = _base_0 -- 394
	end -- 404
	setmetatable(_base_0, _parent_0.__base) -- 394
	_class_0 = setmetatable({ -- 394
		__init = function(self, ...) -- 394
			return _class_0.__parent.__init(self, ...) -- 394
		end, -- 394
		__base = _base_0, -- 394
		__name = "LayeredJacket", -- 394
		__parent = _parent_0 -- 394
	}, { -- 394
		__index = function(cls, name) -- 394
			local val = rawget(_base_0, name) -- 394
			if val == nil then -- 394
				local parent = rawget(cls, "__parent") -- 394
				if parent then -- 394
					return parent[name] -- 394
				end -- 394
			else -- 394
				return val -- 394
			end -- 394
		end, -- 394
		__call = function(cls, ...) -- 394
			local _self_0 = setmetatable({ }, _base_0) -- 394
			cls.__init(_self_0, ...) -- 394
			return _self_0 -- 394
		end -- 394
	}) -- 394
	_base_0.__class = _class_0 -- 394
	if _parent_0.__inherited then -- 394
		_parent_0.__inherited(_parent_0, _class_0) -- 394
	end -- 394
	LayeredJacket = _class_0 -- 394
end -- 404
local UtilityJacket -- 406
do -- 406
	local _class_0 -- 406
	local _parent_0 = Jacket -- 406
	local _base_0 = { -- 406
		PrintName = "Utility Jacket", -- 409
		Category = "EvilRP: Jacket", -- 411
		Description = "A useful jacket. Fitted with deep pockets.", -- 413
		Price = 150, -- 415
		Bodygroups = { -- 416
			[BG_CATEGORY_TORSO] = 9 -- 416
		} -- 406
	} -- 406
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 416
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 406
			_base_0[_key_0] = _val_0 -- 406
		end -- 406
	end -- 416
	if _base_0.__index == nil then -- 406
		_base_0.__index = _base_0 -- 406
	end -- 416
	setmetatable(_base_0, _parent_0.__base) -- 406
	_class_0 = setmetatable({ -- 406
		__init = function(self, ...) -- 406
			return _class_0.__parent.__init(self, ...) -- 406
		end, -- 406
		__base = _base_0, -- 406
		__name = "UtilityJacket", -- 406
		__parent = _parent_0 -- 406
	}, { -- 406
		__index = function(cls, name) -- 406
			local val = rawget(_base_0, name) -- 406
			if val == nil then -- 406
				local parent = rawget(cls, "__parent") -- 406
				if parent then -- 406
					return parent[name] -- 406
				end -- 406
			else -- 406
				return val -- 406
			end -- 406
		end, -- 406
		__call = function(cls, ...) -- 406
			local _self_0 = setmetatable({ }, _base_0) -- 406
			cls.__init(_self_0, ...) -- 406
			return _self_0 -- 406
		end -- 406
	}) -- 406
	_base_0.__class = _class_0 -- 406
	if _parent_0.__inherited then -- 406
		_parent_0.__inherited(_parent_0, _class_0) -- 406
	end -- 406
	UtilityJacket = _class_0 -- 406
end -- 416
local Head -- 418
do -- 418
	local _class_0 -- 418
	local _parent_0 = EQUIPMENT -- 418
	local _base_0 = { -- 418
		EquipSlot = "head" -- 418
	} -- 418
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 419
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 418
			_base_0[_key_0] = _val_0 -- 418
		end -- 418
	end -- 419
	if _base_0.__index == nil then -- 418
		_base_0.__index = _base_0 -- 418
	end -- 419
	setmetatable(_base_0, _parent_0.__base) -- 418
	_class_0 = setmetatable({ -- 418
		__init = function(self, ...) -- 418
			return _class_0.__parent.__init(self, ...) -- 418
		end, -- 418
		__base = _base_0, -- 418
		__name = "Head", -- 418
		__parent = _parent_0 -- 418
	}, { -- 418
		__index = function(cls, name) -- 418
			local val = rawget(_base_0, name) -- 418
			if val == nil then -- 418
				local parent = rawget(cls, "__parent") -- 418
				if parent then -- 418
					return parent[name] -- 418
				end -- 418
			else -- 418
				return val -- 418
			end -- 418
		end, -- 418
		__call = function(cls, ...) -- 418
			local _self_0 = setmetatable({ }, _base_0) -- 418
			cls.__init(_self_0, ...) -- 418
			return _self_0 -- 418
		end -- 418
	}) -- 418
	_base_0.__class = _class_0 -- 418
	if _parent_0.__inherited then -- 418
		_parent_0.__inherited(_parent_0, _class_0) -- 418
	end -- 418
	Head = _class_0 -- 418
end -- 419
local Hat -- 421
do -- 421
	local _class_0 -- 421
	local _parent_0 = Head -- 421
	local _base_0 = { -- 421
		Model = Model("models/props_junk/cardboard_box004a.mdl"), -- 425
		Sound = Sound("foley/alyx_hug_eli.wav"), -- 427
		Category = "EvilRP: Hat" -- 421
	} -- 421
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 427
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 421
			_base_0[_key_0] = _val_0 -- 421
		end -- 421
	end -- 427
	if _base_0.__index == nil then -- 421
		_base_0.__index = _base_0 -- 421
	end -- 427
	setmetatable(_base_0, _parent_0.__base) -- 421
	_class_0 = setmetatable({ -- 421
		__init = function(self, ...) -- 421
			return _class_0.__parent.__init(self, ...) -- 421
		end, -- 421
		__base = _base_0, -- 421
		__name = "Hat", -- 421
		__parent = _parent_0 -- 421
	}, { -- 421
		__index = function(cls, name) -- 421
			local val = rawget(_base_0, name) -- 421
			if val == nil then -- 421
				local parent = rawget(cls, "__parent") -- 421
				if parent then -- 421
					return parent[name] -- 421
				end -- 421
			else -- 421
				return val -- 421
			end -- 421
		end, -- 421
		__call = function(cls, ...) -- 421
			local _self_0 = setmetatable({ }, _base_0) -- 421
			cls.__init(_self_0, ...) -- 421
			return _self_0 -- 421
		end -- 421
	}) -- 421
	_base_0.__class = _class_0 -- 421
	if _parent_0.__inherited then -- 421
		_parent_0.__inherited(_parent_0, _class_0) -- 421
	end -- 421
	Hat = _class_0 -- 421
end -- 427
local Beanie -- 429
do -- 429
	local _class_0 -- 429
	local _parent_0 = Hat -- 429
	local _base_0 = { -- 429
		PrintName = "Green Beanie", -- 432
		Category = "EvilRP: Hat", -- 434
		Description = "A green beanie, keeps your head warm.", -- 436
		Price = 50, -- 438
		Bodygroups = { -- 439
			[BG_CATEGORY_HEADGEAR] = 2 -- 439
		} -- 429
	} -- 429
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 439
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 429
			_base_0[_key_0] = _val_0 -- 429
		end -- 429
	end -- 439
	if _base_0.__index == nil then -- 429
		_base_0.__index = _base_0 -- 429
	end -- 439
	setmetatable(_base_0, _parent_0.__base) -- 429
	_class_0 = setmetatable({ -- 429
		__init = function(self, ...) -- 429
			return _class_0.__parent.__init(self, ...) -- 429
		end, -- 429
		__base = _base_0, -- 429
		__name = "Beanie", -- 429
		__parent = _parent_0 -- 429
	}, { -- 429
		__index = function(cls, name) -- 429
			local val = rawget(_base_0, name) -- 429
			if val == nil then -- 429
				local parent = rawget(cls, "__parent") -- 429
				if parent then -- 429
					return parent[name] -- 429
				end -- 429
			else -- 429
				return val -- 429
			end -- 429
		end, -- 429
		__call = function(cls, ...) -- 429
			local _self_0 = setmetatable({ }, _base_0) -- 429
			cls.__init(_self_0, ...) -- 429
			return _self_0 -- 429
		end -- 429
	}) -- 429
	_base_0.__class = _class_0 -- 429
	if _parent_0.__inherited then -- 429
		_parent_0.__inherited(_parent_0, _class_0) -- 429
	end -- 429
	Beanie = _class_0 -- 429
end -- 439
local BrimBeanie -- 441
do -- 441
	local _class_0 -- 441
	local _parent_0 = Hat -- 441
	local _base_0 = { -- 441
		PrintName = "Brimmed Beanie", -- 444
		Category = "EvilRP: Hat", -- 446
		Description = "A brimmed beanie, keeps your head warm\nand keeps the sun out.", -- 448
		Price = 50, -- 450
		Bodygroups = { -- 451
			[BG_CATEGORY_HEADGEAR] = 4 -- 451
		} -- 441
	} -- 441
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 451
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 441
			_base_0[_key_0] = _val_0 -- 441
		end -- 441
	end -- 451
	if _base_0.__index == nil then -- 441
		_base_0.__index = _base_0 -- 441
	end -- 451
	setmetatable(_base_0, _parent_0.__base) -- 441
	_class_0 = setmetatable({ -- 441
		__init = function(self, ...) -- 441
			return _class_0.__parent.__init(self, ...) -- 441
		end, -- 441
		__base = _base_0, -- 441
		__name = "BrimBeanie", -- 441
		__parent = _parent_0 -- 441
	}, { -- 441
		__index = function(cls, name) -- 441
			local val = rawget(_base_0, name) -- 441
			if val == nil then -- 441
				local parent = rawget(cls, "__parent") -- 441
				if parent then -- 441
					return parent[name] -- 441
				end -- 441
			else -- 441
				return val -- 441
			end -- 441
		end, -- 441
		__call = function(cls, ...) -- 441
			local _self_0 = setmetatable({ }, _base_0) -- 441
			cls.__init(_self_0, ...) -- 441
			return _self_0 -- 441
		end -- 441
	}) -- 441
	_base_0.__class = _class_0 -- 441
	if _parent_0.__inherited then -- 441
		_parent_0.__inherited(_parent_0, _class_0) -- 441
	end -- 441
	BrimBeanie = _class_0 -- 441
end -- 451
local Cap -- 453
do -- 453
	local _class_0 -- 453
	local _parent_0 = Hat -- 453
	local _base_0 = { -- 453
		PrintName = "Cap", -- 456
		Category = "EvilRP: Hat", -- 458
		Description = "A basic cap. Keeps the light out.", -- 460
		Price = 50, -- 462
		Bodygroups = { -- 463
			[BG_CATEGORY_HEADGEAR] = 5 -- 463
		} -- 453
	} -- 453
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 463
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 453
			_base_0[_key_0] = _val_0 -- 453
		end -- 453
	end -- 463
	if _base_0.__index == nil then -- 453
		_base_0.__index = _base_0 -- 453
	end -- 463
	setmetatable(_base_0, _parent_0.__base) -- 453
	_class_0 = setmetatable({ -- 453
		__init = function(self, ...) -- 453
			return _class_0.__parent.__init(self, ...) -- 453
		end, -- 453
		__base = _base_0, -- 453
		__name = "Cap", -- 453
		__parent = _parent_0 -- 453
	}, { -- 453
		__index = function(cls, name) -- 453
			local val = rawget(_base_0, name) -- 453
			if val == nil then -- 453
				local parent = rawget(cls, "__parent") -- 453
				if parent then -- 453
					return parent[name] -- 453
				end -- 453
			else -- 453
				return val -- 453
			end -- 453
		end, -- 453
		__call = function(cls, ...) -- 453
			local _self_0 = setmetatable({ }, _base_0) -- 453
			cls.__init(_self_0, ...) -- 453
			return _self_0 -- 453
		end -- 453
	}) -- 453
	_base_0.__class = _class_0 -- 453
	if _parent_0.__inherited then -- 453
		_parent_0.__inherited(_parent_0, _class_0) -- 453
	end -- 453
	Cap = _class_0 -- 453
end -- 463
local Ushanka -- 465
do -- 465
	local _class_0 -- 465
	local _parent_0 = Hat -- 465
	local _base_0 = { -- 465
		PrintName = "Ushanka", -- 468
		Category = "EvilRP: Hat", -- 470
		Description = "A winter hat, keeps your head warm.\nFavored by anti-Kommission terrorists.", -- 472
		Price = 100, -- 474
		Bodygroups = { -- 475
			[BG_CATEGORY_HEADGEAR] = 9 -- 475
		} -- 465
	} -- 465
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 475
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 465
			_base_0[_key_0] = _val_0 -- 465
		end -- 465
	end -- 475
	if _base_0.__index == nil then -- 465
		_base_0.__index = _base_0 -- 465
	end -- 475
	setmetatable(_base_0, _parent_0.__base) -- 465
	_class_0 = setmetatable({ -- 465
		__init = function(self, ...) -- 465
			return _class_0.__parent.__init(self, ...) -- 465
		end, -- 465
		__base = _base_0, -- 465
		__name = "Ushanka", -- 465
		__parent = _parent_0 -- 465
	}, { -- 465
		__index = function(cls, name) -- 465
			local val = rawget(_base_0, name) -- 465
			if val == nil then -- 465
				local parent = rawget(cls, "__parent") -- 465
				if parent then -- 465
					return parent[name] -- 465
				end -- 465
			else -- 465
				return val -- 465
			end -- 465
		end, -- 465
		__call = function(cls, ...) -- 465
			local _self_0 = setmetatable({ }, _base_0) -- 465
			cls.__init(_self_0, ...) -- 465
			return _self_0 -- 465
		end -- 465
	}) -- 465
	_base_0.__class = _class_0 -- 465
	if _parent_0.__inherited then -- 465
		_parent_0.__inherited(_parent_0, _class_0) -- 465
	end -- 465
	Ushanka = _class_0 -- 465
	return _class_0 -- 475
end -- 475
