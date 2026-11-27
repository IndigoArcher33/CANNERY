-- [yue]: darkrp_modules\ticket\sh_ticket.yue
local Ticket -- 1
do -- 1
	local _class_0 -- 1
	local _parent_0 = ITEM -- 1
	local _base_0 = { -- 1
		PrintName = "Ticket", -- 3
		Description = "A one-way ticket out of here.\nUse it from your pockets. You can't take anything with you.", -- 4
		Model = Model("models/props_c17/paper01.mdl"), -- 5
		Category = "EvilRP: Items", -- 6
		Spawnable = true, -- 7
		AdminOnly = true, -- 8
		Interesting = true, -- 10
		OnlyInventoryUse = true, -- 11
		Undroppable = true, -- 12
		Sound = Sound("ambient/machines/teleport1.wav"), -- 13
		StemCells = 2, -- 15
		UseText = { -- 16
			"punches their ticket.", -- 16
			"tears their ticket in half.", -- 17
			"grasps for freedom.", -- 18
			"is finally free." -- 19
		}, -- 22
		OnUseFinish = function(self, ply) -- 22
			if ply:Team() == TEAM_GHOST or not ply:Alive() then -- 23
				self:SetNWBool("usefail", true) -- 25
				ply:Notify("<c=200,0,0>You're already dead.") -- 26
				return -- 27
			end -- 23
			local pos = ply:GetPos() -- 28
			local ang = ply:EyeAngles() -- 29
			if not ply:changeTeam(TEAM_GHOST, true) then -- 30
				self:SetNWBool("usefail", true) -- 31
				return -- 32
			end -- 30
			_class_0.__parent.__base.OnUseFinish(self, ply) -- 33
			ply:WipeBelongings() -- 34
			ply:Spawn() -- 35
			ply:SetPos(pos) -- 36
			ply:SetEyeAngles(ang) -- 37
			ply:AddStemCells(self.StemCells) -- 38
			return self:Remove() -- 39
		end -- 1
	} -- 1
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 39
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 1
			_base_0[_key_0] = _val_0 -- 1
		end -- 1
	end -- 39
	if _base_0.__index == nil then -- 1
		_base_0.__index = _base_0 -- 1
	end -- 39
	setmetatable(_base_0, _parent_0.__base) -- 1
	_class_0 = setmetatable({ -- 1
		__init = function(self, ...) -- 1
			return _class_0.__parent.__init(self, ...) -- 1
		end, -- 1
		__base = _base_0, -- 1
		__name = "Ticket", -- 1
		__parent = _parent_0 -- 1
	}, { -- 1
		__index = function(cls, name) -- 1
			local val = rawget(_base_0, name) -- 1
			if val == nil then -- 1
				local parent = rawget(cls, "__parent") -- 1
				if parent then -- 1
					return parent[name] -- 1
				end -- 1
			else -- 1
				return val -- 1
			end -- 1
		end, -- 1
		__call = function(cls, ...) -- 1
			local _self_0 = setmetatable({ }, _base_0) -- 1
			cls.__init(_self_0, ...) -- 1
			return _self_0 -- 1
		end -- 1
	}) -- 1
	_base_0.__class = _class_0 -- 1
	if _parent_0.__inherited then -- 1
		_parent_0.__inherited(_parent_0, _class_0) -- 1
	end -- 1
	Ticket = _class_0 -- 1
end -- 39
local TicketMachine -- 41
do -- 41
	local _class_0 -- 41
	local _parent_0 = ENTITY -- 41
	local _base_0 = { -- 41
		Base = "base_anim", -- 43
		Type = "anim", -- 44
		PrintName = "Ticket Machine", -- 45
		Category = "EvilRP: Devices", -- 46
		Spawnable = true, -- 47
		AdminSpawnable = true, -- 48
		Interesting = true, -- 49
		Pocketable = false, -- 51
		Price = 1000, -- 53
		Initialize = function(self) -- 53
			if CLIENT then -- 54
				return -- 54
			end -- 54
			self:SetUseType(SIMPLE_USE) -- 55
			self:SetModel("models/props_interiors/VendingMachineSoda01a.mdl") -- 56
			self:PhysicsInit(SOLID_VPHYSICS) -- 57
			self:PhysWake() -- 58
			return self:GetPhysicsObject():EnableMotion(false) -- 59
		end, -- 61
		Use = function(self, ply) -- 61
			if CLIENT then -- 62
				return -- 62
			end -- 62
			if not (IsValid(ply) and ply:IsPlayer() and ply:Alive()) then -- 63
				return -- 63
			end -- 63
			if ply:Team() == TEAM_GHOST then -- 64
				return -- 64
			end -- 64
			local ct = CurTime() -- 65
			if ct < (self.next_purchase or 0) then -- 66
				return -- 66
			end -- 66
			self.next_purchase = ct + 1 -- 67
			local max_items = ply:getJobTable().maxpocket or GAMEMODE.Config.pocketitems -- 68
			if table.Count(ply.darkRPPocket or { }) >= max_items then -- 69
				ply:Notify("<c=200,0,0>Your pockets are full.") -- 70
				self:EmitSound("buttons/weapon_cant_buy.wav") -- 71
				return -- 72
			end -- 69
			if (ply:getDarkRPVar("money") or 0) < self.Price then -- 73
				ply:Notify("<c=200,0,0>A ticket costs $" .. tostring(self.Price) .. ". You can't afford it.") -- 74
				self:EmitSound("buttons/weapon_cant_buy.wav") -- 75
				ply:ConCommand("say /me grimaces.") -- 76
				ply:AddDespair(10) -- 77
				return -- 78
			end -- 73
			ply:AddMoney(-self.Price, "Ticket") -- 79
			local ticket = ents.Create(Ticket.__barcode) -- 80
			ticket:SetPos(self:GetPos() + self:GetUp() * 40) -- 82
			ticket:Spawn() -- 83
			ticket:Activate() -- 84
			self:EmitSound("buttons/weapon_confirm.wav") -- 85
			ply:DoAnimationEvent(ACT_GMOD_GESTURE_ITEM_GIVE) -- 86
			ply:EmitSound("Pocket_Item") -- 87
			return ply:addPocketItem(ticket) -- 88
		end, -- 90
		HUDRender = function(self) -- 90
			return { -- 92
				self.PrintName, -- 92
				{ -- 93
					text = "A one-way ticket out, for $" .. tostring(self.Price) .. ".", -- 93
					font = "Spleen_Label_Small" -- 93
				}, -- 93
				{ -- 94
					text = "Grants " .. tostring(Ticket.StemCells) .. " stem cells.", -- 94
					font = "Spleen_Label_Small" -- 94
				} -- 94
			} -- 95
		end -- 41
	} -- 41
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 95
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 41
			_base_0[_key_0] = _val_0 -- 41
		end -- 41
	end -- 95
	if _base_0.__index == nil then -- 41
		_base_0.__index = _base_0 -- 41
	end -- 95
	setmetatable(_base_0, _parent_0.__base) -- 41
	_class_0 = setmetatable({ -- 41
		__init = function(self, ...) -- 41
			return _class_0.__parent.__init(self, ...) -- 41
		end, -- 41
		__base = _base_0, -- 41
		__name = "TicketMachine", -- 41
		__parent = _parent_0 -- 41
	}, { -- 41
		__index = function(cls, name) -- 41
			local val = rawget(_base_0, name) -- 41
			if val == nil then -- 41
				local parent = rawget(cls, "__parent") -- 41
				if parent then -- 41
					return parent[name] -- 41
				end -- 41
			else -- 41
				return val -- 41
			end -- 41
		end, -- 41
		__call = function(cls, ...) -- 41
			local _self_0 = setmetatable({ }, _base_0) -- 41
			cls.__init(_self_0, ...) -- 41
			return _self_0 -- 41
		end -- 41
	}) -- 41
	_base_0.__class = _class_0 -- 41
	if _parent_0.__inherited then -- 41
		_parent_0.__inherited(_parent_0, _class_0) -- 41
	end -- 41
	TicketMachine = _class_0 -- 41
	return _class_0 -- 95
end -- 95
