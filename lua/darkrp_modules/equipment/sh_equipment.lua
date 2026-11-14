-- [yue]: darkrp_modules\equipment\sh_equipment.yue
local BG_CATEGORY_EYES = 8 -- 1
EQUIP_SLOTS = { -- 5
	"torso", -- 5
	"mask", -- 6
	"eyes" -- 7
} -- 4
local dequip -- 9
dequip = function(ply, cmd, args) -- 9
	if not (#args > 0) then -- 10
		if CLIENT then -- 11
			MsgC(Color(200, 0, 0), "No argument specified.\n", Color(200, 200, 200), "Options follow:\n") -- 12
			local _list_0 = EQUIP_SLOTS -- 13
			for _index_0 = 1, #_list_0 do -- 13
				local slot = _list_0[_index_0] -- 13
				MsgC(Color(0, 200, 0), tostring(slot) .. "\n") -- 14
			end -- 14
			return -- 15
		end -- 11
	else -- 17
		local slot = args[1] -- 17
		local equipped = EQUIPMENT:GetEquipped(ply, slot) -- 18
		if not IsValid(equipped) then -- 19
			if CLIENT then -- 20
				MsgC(Color(200, 0, 0), "No equipment found in slot '", Color(200, 200, 200), slot, Color(200, 0, 0), "'.\n") -- 21
			end -- 20
			return -- 22
		else -- 24
			if CLIENT then -- 24
				net.Start("evilrp_dequip") -- 25
				net.WriteString(slot) -- 26
				return net.SendToServer() -- 27
			end -- 24
		end -- 19
	end -- 10
end -- 9
concommand.Add("dequip", dequip) -- 29
if SERVER then -- 31
	util.AddNetworkString("evilrp_dequip") -- 32
	net.Receive("evilrp_dequip", function(len, ply) -- 33
		local slot = net.ReadString() -- 34
		local equipped = EQUIPMENT:GetEquipped(ply, slot) -- 35
		if not IsValid(equipped) then -- 36
			return -- 36
		end -- 36
		EQUIPMENT:Unequip(equipped) -- 37
		local start = ply:EyePos() -- 38
		local tr = util.TraceLine({ -- 40
			start = start, -- 40
			endpos = start + ply:GetAimVector() * 65, -- 41
			filter = ply -- 42
		}) -- 39
		return DarkRP.placeEntity(equipped, tr, ply) -- 43
	end) -- 33
end -- 31
do -- 45
	local _class_0 -- 45
	local _parent_0 = ITEM -- 45
	local _base_0 = { -- 45
		EquipSlot = "torso", -- 82
		Sound = Sound("foley/alyx_hug_eli.wav"), -- 84
		CanEquip = function(self, ply) -- 84
			return true -- 84
		end, -- 86
		CanUnequip = function(self, ply) -- 86
			return true -- 86
		end, -- 88
		OnRemove = function(self) -- 88
			return EQUIPMENT:Unequip(self) -- 88
		end, -- 90
		OnUseFinish = function(self, ply) -- 90
			if not (IsValid(ply) and ply:IsPlayer()) then -- 91
				return -- 91
			end -- 91
			if not self:CanEquip(ply) then -- 92
				return -- 92
			end -- 92
			local equipped = EQUIPMENT:GetEquipped(ply, self.EquipSlot) -- 93
			if IsValid(equipped) then -- 94
				if equipped:GetClass() == self:GetClass() then -- 95
					return -- 95
				end -- 95
				if not equipped:CanUnequip(ply) then -- 96
					return -- 96
				end -- 96
				EQUIPMENT:Unequip(equipped) -- 97
				equipped:SetPos(self:GetPos() + Vector(0, 0, 1)) -- 99
				equipped:SetAngles(self:Getangles()) -- 100
				equipped:PhysWake() -- 101
			end -- 94
			EQUIPMENT:Equip(ply, self) -- 102
			return _class_0.__parent.__base.OnUseFinish(self) -- 103
		end, -- 106
		OnEquip = function(self, ply) -- 106
			self.StoreData = { } -- 107
			self:SetupModel(ply) -- 108
			return ply:SetupHands() -- 109
		end, -- 114
		OnUnequip = function(self, ply) -- 114
			local data = self.StoreData -- 115
			if self.Bodygroups then -- 116
				for k, v in pairs(self.Bodygroups) do -- 117
					ply:SetBodygroup(k, 0) -- 118
				end -- 118
			end -- 116
		end, -- 122
		SetupModel = function(self, ply) -- 122
			if self.Bodygroups then -- 123
				for k, v in pairs(self.Bodygroups) do -- 124
					ply:SetBodygroup(k, v) -- 125
				end -- 125
			end -- 123
		end, -- 127
		RenderScreenspaceEffects = function(self) end, -- 129
		HUDPaint = function(self) end -- 45
	} -- 45
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 129
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 45
			_base_0[_key_0] = _val_0 -- 45
		end -- 45
	end -- 129
	if _base_0.__index == nil then -- 45
		_base_0.__index = _base_0 -- 45
	end -- 129
	setmetatable(_base_0, _parent_0.__base) -- 45
	_class_0 = setmetatable({ -- 45
		__init = function(self, ...) -- 45
			return _class_0.__parent.__init(self, ...) -- 45
		end, -- 45
		__base = _base_0, -- 45
		__name = "EQUIPMENT", -- 45
		__parent = _parent_0 -- 45
	}, { -- 45
		__index = function(cls, name) -- 45
			local val = rawget(_base_0, name) -- 45
			if val == nil then -- 45
				local parent = rawget(cls, "__parent") -- 45
				if parent then -- 45
					return parent[name] -- 45
				end -- 45
			else -- 45
				return val -- 45
			end -- 45
		end, -- 45
		__call = function(cls, ...) -- 45
			local _self_0 = setmetatable({ }, _base_0) -- 45
			cls.__init(_self_0, ...) -- 45
			return _self_0 -- 45
		end -- 45
	}) -- 45
	_base_0.__class = _class_0 -- 45
	local self = _class_0; -- 45
	self.__entity = "eq" -- 46
	self.GetEquipped = function(self, ply, slot) -- 48
		return ply:GetNWEntity("evilrp_equipped_" .. tostring(slot)) -- 49
	end -- 48
	self.Equip = function(self, ply, ent) -- 51
		if not SERVER then -- 52
			return -- 52
		end -- 52
		if not ent.EquipSlot then -- 53
			return -- 53
		end -- 53
		local slot = ent.EquipSlot -- 54
		if IsValid(self:GetEquipped(ply, slot)) then -- 55
			return -- 55
		end -- 55
		ply:SetNWEntity("evilrp_equipped_" .. tostring(slot), ent) -- 56
		ply:DeleteOnRemove(ent) -- 57
		ent:SetParent(ply) -- 59
		ent:SetNoDraw(true) -- 60
		ent:SetCollisionGroup(COLLISION_GROUP_IN_VEHICLE) -- 61
		ent:OnEquip(ply) -- 62
		ent:SetPos(Vector()) -- 63
		return ent -- 58
	end -- 51
	self.Unequip = function(self, ent) -- 65
		if not SERVER then -- 66
			return -- 66
		end -- 66
		if not ent.EquipSlot then -- 67
			return -- 67
		end -- 67
		local slot = ent.EquipSlot -- 68
		local ply = ent:GetParent() -- 69
		if not IsValid(ply) then -- 70
			return -- 70
		end -- 70
		ply:SetNWEntity("evilrp_equipped_" .. tostring(slot), NULL) -- 71
		ply:DontDeleteOnRemove(ent) -- 72
		ent:SetParent(nil) -- 74
		ent:SetNoDraw(false) -- 75
		ent:SetCollisionGroup(COLLISION_GROUP_WEAPON) -- 76
		ent:OnUnequip(ply) -- 77
		return table.Empty(ent.StoreData) -- 78
	end -- 65
	if _parent_0.__inherited then -- 45
		_parent_0.__inherited(_parent_0, _class_0) -- 45
	end -- 45
	EQUIPMENT = _class_0 -- 45
end -- 129
local meta = FindMetaTable("Player") -- 131
meta.GetAllEquipment = function(self) -- 132
	local equipment = { } -- 133
	local _list_0 = EQUIP_SLOTS -- 134
	for _index_0 = 1, #_list_0 do -- 134
		local slot = _list_0[_index_0] -- 134
		local equipped = EQUIPMENT:GetEquipped(self, slot) -- 135
		if IsValid(equipped) then -- 136
			equipment[#equipment + 1] = equipped -- 137
		end -- 136
	end -- 137
	return equipment -- 138
end -- 132
meta.UpdateEquipmentBodygroups = function(self) -- 139
	self:SetBodygroup(1, 0) -- 143
	self:SetBodygroup(2, 0) -- 144
	self:SetBodygroup(3, 0) -- 145
	self:SetBodygroup(4, 0) -- 146
	self:SetBodygroup(5, 0) -- 147
	self:SetBodygroup(6, 0) -- 148
	self:SetBodygroup(7, 0) -- 149
	self:SetBodygroup(8, 0) -- 150
	self:SetBodygroup(9, 0) -- 151
	local _list_0 = self:GetAllEquipment() -- 153
	for _index_0 = 1, #_list_0 do -- 153
		local equipped = _list_0[_index_0] -- 153
		equipped:SetupModel(self) -- 153
	end -- 152
end -- 139
if CLIENT then -- 155
	local equipment_screenspace -- 156
	equipment_screenspace = function() -- 156
		local lp = LocalPlayer() -- 157
		local _list_0 = EQUIP_SLOTS -- 158
		for _index_0 = 1, #_list_0 do -- 158
			local slot = _list_0[_index_0] -- 158
			local _continue_0 = false -- 159
			repeat -- 159
				local equipped = EQUIPMENT:GetEquipped(lp, slot) -- 159
				if not IsValid(equipped) then -- 160
					_continue_0 = true -- 160
					break -- 160
				end -- 160
				equipped:RenderScreenspaceEffects() -- 161
				_continue_0 = true -- 159
			until true -- 161
			if not _continue_0 then -- 161
				break -- 161
			end -- 161
		end -- 161
		return -- 162
	end -- 156
	hook.Add("RenderScreenspaceEffects", "evilrp_equipment", equipment_screenspace) -- 163
	local equipment_hudpaint -- 165
	equipment_hudpaint = function() -- 165
		local lp = LocalPlayer() -- 166
		local _list_0 = EQUIP_SLOTS -- 167
		for _index_0 = 1, #_list_0 do -- 167
			local slot = _list_0[_index_0] -- 167
			local _continue_0 = false -- 168
			repeat -- 168
				local equipped = EQUIPMENT:GetEquipped(lp, slot) -- 168
				if not IsValid(equipped) then -- 169
					_continue_0 = true -- 169
					break -- 169
				end -- 169
				equipped:HUDPaint() -- 170
				_continue_0 = true -- 168
			until true -- 170
			if not _continue_0 then -- 170
				break -- 170
			end -- 170
		end -- 170
		return -- 171
	end -- 165
	hook.Add("HUDPaintBackground", "evilrp_equipment", equipment_hudpaint) -- 172
else -- 174
	local death_equipment_loss -- 174
	death_equipment_loss = function(ply, attacker, dmg) -- 174
		local _list_0 = EQUIP_SLOTS -- 175
		for _index_0 = 1, #_list_0 do -- 175
			local slot = _list_0[_index_0] -- 175
			local _continue_0 = false -- 176
			repeat -- 176
				local equipped = EQUIPMENT:GetEquipped(ply, slot) -- 176
				if not IsValid(equipped) then -- 177
					_continue_0 = true -- 177
					break -- 177
				end -- 177
				EQUIPMENT:Unequip(equipped) -- 178
				_continue_0 = true -- 176
			until true -- 178
			if not _continue_0 then -- 178
				break -- 178
			end -- 178
		end -- 178
		return -- 179
	end -- 174
	hook.Add("DoPlayerDeath", "evilrp_death_equipment", death_equipment_loss) -- 181
end -- 155
local Eyes -- 183
do -- 183
	local _class_0 -- 183
	local _parent_0 = EQUIPMENT -- 183
	local _base_0 = { -- 183
		EquipSlot = "eyes" -- 183
	} -- 183
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 184
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 183
			_base_0[_key_0] = _val_0 -- 183
		end -- 183
	end -- 184
	if _base_0.__index == nil then -- 183
		_base_0.__index = _base_0 -- 183
	end -- 184
	setmetatable(_base_0, _parent_0.__base) -- 183
	_class_0 = setmetatable({ -- 183
		__init = function(self, ...) -- 183
			return _class_0.__parent.__init(self, ...) -- 183
		end, -- 183
		__base = _base_0, -- 183
		__name = "Eyes", -- 183
		__parent = _parent_0 -- 183
	}, { -- 183
		__index = function(cls, name) -- 183
			local val = rawget(_base_0, name) -- 183
			if val == nil then -- 183
				local parent = rawget(cls, "__parent") -- 183
				if parent then -- 183
					return parent[name] -- 183
				end -- 183
			else -- 183
				return val -- 183
			end -- 183
		end, -- 183
		__call = function(cls, ...) -- 183
			local _self_0 = setmetatable({ }, _base_0) -- 183
			cls.__init(_self_0, ...) -- 183
			return _self_0 -- 183
		end -- 183
	}) -- 183
	_base_0.__class = _class_0 -- 183
	if _parent_0.__inherited then -- 183
		_parent_0.__inherited(_parent_0, _class_0) -- 183
	end -- 183
	Eyes = _class_0 -- 183
end -- 184
local Glasses -- 186
do -- 186
	local _class_0 -- 186
	local _parent_0 = Eyes -- 186
	local _base_0 = { -- 186
		Model = Model("models/props_junk/cardboard_box004a.mdl"), -- 190
		Sound = Sound("foley/alyx_hug_eli.wav"), -- 192
		Category = "EvilRP: Glasses", -- 194
		RenderScreenspaceEffects = function(self) -- 194
			local abs, cos, sin = math.abs, math.cos, math.sin -- 195
			local ct = CurTime() -- 196
			local lp = LocalPlayer() -- 197
			if not (lp:GetViewEntity() == lp) then -- 198
				return -- 198
			end -- 198
			if cookie.GetNumber("evilrp_thirdperson", 0) == 1 then -- 199
				return -- 199
			end -- 199
			local tab = { -- 201
				["$pp_colour_addr"] = 0, -- 201
				["$pp_colour_addg"] = 0, -- 202
				["$pp_colour_addb"] = 0, -- 203
				["$pp_colour_brightness"] = -0.05, -- 204
				["$pp_colour_contrast"] = 1.5, -- 205
				["$pp_colour_colour"] = 1.9, -- 206
				["$pp_colour_mulr"] = 0, -- 207
				["$pp_colour_mulg"] = 0, -- 208
				["$pp_colour_mulb"] = 0 -- 209
			} -- 200
			return DrawColorModify(tab) -- 210
		end -- 186
	} -- 186
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 212
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 186
			_base_0[_key_0] = _val_0 -- 186
		end -- 186
	end -- 212
	if _base_0.__index == nil then -- 186
		_base_0.__index = _base_0 -- 186
	end -- 212
	setmetatable(_base_0, _parent_0.__base) -- 186
	_class_0 = setmetatable({ -- 186
		__init = function(self, ...) -- 186
			return _class_0.__parent.__init(self, ...) -- 186
		end, -- 186
		__base = _base_0, -- 186
		__name = "Glasses", -- 186
		__parent = _parent_0 -- 186
	}, { -- 186
		__index = function(cls, name) -- 186
			local val = rawget(_base_0, name) -- 186
			if val == nil then -- 186
				local parent = rawget(cls, "__parent") -- 186
				if parent then -- 186
					return parent[name] -- 186
				end -- 186
			else -- 186
				return val -- 186
			end -- 186
		end, -- 186
		__call = function(cls, ...) -- 186
			local _self_0 = setmetatable({ }, _base_0) -- 186
			cls.__init(_self_0, ...) -- 186
			return _self_0 -- 186
		end -- 186
	}) -- 186
	_base_0.__class = _class_0 -- 186
	if _parent_0.__inherited then -- 186
		_parent_0.__inherited(_parent_0, _class_0) -- 186
	end -- 186
	Glasses = _class_0 -- 186
end -- 212
local SunGlasses -- 213
do -- 213
	local _class_0 -- 213
	local _parent_0 = Glasses -- 213
	local _base_0 = { -- 213
		PrintName = "Sunglasses", -- 216
		Category = "EvilRP: Glasses", -- 218
		Description = "Glasses of the rich and powerful, a lucky charm for the misfortuned.", -- 220
		Bodygroups = { -- 221
			[BG_CATEGORY_EYES] = 3 -- 221
		} -- 213
	} -- 213
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 221
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 213
			_base_0[_key_0] = _val_0 -- 213
		end -- 213
	end -- 221
	if _base_0.__index == nil then -- 213
		_base_0.__index = _base_0 -- 213
	end -- 221
	setmetatable(_base_0, _parent_0.__base) -- 213
	_class_0 = setmetatable({ -- 213
		__init = function(self, ...) -- 213
			return _class_0.__parent.__init(self, ...) -- 213
		end, -- 213
		__base = _base_0, -- 213
		__name = "SunGlasses", -- 213
		__parent = _parent_0 -- 213
	}, { -- 213
		__index = function(cls, name) -- 213
			local val = rawget(_base_0, name) -- 213
			if val == nil then -- 213
				local parent = rawget(cls, "__parent") -- 213
				if parent then -- 213
					return parent[name] -- 213
				end -- 213
			else -- 213
				return val -- 213
			end -- 213
		end, -- 213
		__call = function(cls, ...) -- 213
			local _self_0 = setmetatable({ }, _base_0) -- 213
			cls.__init(_self_0, ...) -- 213
			return _self_0 -- 213
		end -- 213
	}) -- 213
	_base_0.__class = _class_0 -- 213
	if _parent_0.__inherited then -- 213
		_parent_0.__inherited(_parent_0, _class_0) -- 213
	end -- 213
	SunGlasses = _class_0 -- 213
end -- 221
local UKRN -- 223
do -- 223
	local _class_0 -- 223
	local _parent_0 = Glasses -- 223
	local _base_0 = { -- 223
		PrintName = "UKRN Vision", -- 226
		Category = "EvilRP: Glasses", -- 228
		Description = "Glasses that melt your thoughts into the ancient power of the markets.. \n According to the advertisements of said glasses..", -- 230
		Bodygroups = { -- 231
			[BG_CATEGORY_EYES] = 3 -- 231
		} -- 223
	} -- 223
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 231
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 223
			_base_0[_key_0] = _val_0 -- 223
		end -- 223
	end -- 231
	if _base_0.__index == nil then -- 223
		_base_0.__index = _base_0 -- 223
	end -- 231
	setmetatable(_base_0, _parent_0.__base) -- 223
	_class_0 = setmetatable({ -- 223
		__init = function(self, ...) -- 223
			return _class_0.__parent.__init(self, ...) -- 223
		end, -- 223
		__base = _base_0, -- 223
		__name = "UKRN", -- 223
		__parent = _parent_0 -- 223
	}, { -- 223
		__index = function(cls, name) -- 223
			local val = rawget(_base_0, name) -- 223
			if val == nil then -- 223
				local parent = rawget(cls, "__parent") -- 223
				if parent then -- 223
					return parent[name] -- 223
				end -- 223
			else -- 223
				return val -- 223
			end -- 223
		end, -- 223
		__call = function(cls, ...) -- 223
			local _self_0 = setmetatable({ }, _base_0) -- 223
			cls.__init(_self_0, ...) -- 223
			return _self_0 -- 223
		end -- 223
	}) -- 223
	_base_0.__class = _class_0 -- 223
	if _parent_0.__inherited then -- 223
		_parent_0.__inherited(_parent_0, _class_0) -- 223
	end -- 223
	UKRN = _class_0 -- 223
	return _class_0 -- 231
end -- 231
