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
		StemCells = 2, -- 14
		GoalStemCells = GOAL_TICKET_STEM_CELLS, -- 16
		GetStemCells = function(self, ply) -- 16
			if IsValid(ply) and ply.HasCompletedAnyGoal and ply:HasCompletedAnyGoal() then -- 17
				return self.GoalStemCells -- 18
			end -- 17
			return self.StemCells -- 19
		end, -- 21
		UseText = { -- 22
			"punches their ticket.", -- 22
			"tears their ticket in half.", -- 23
			"grasps for freedom.", -- 24
			"is finally free." -- 25
		}, -- 28
		OnUseFinish = function(self, ply) -- 28
			if ply:Team() == TEAM_GHOST or not ply:Alive() then -- 29
				self:SetNWBool("usefail", true) -- 31
				ply:Notify("<c=200,0,0>You're already dead.") -- 32
				return -- 33
			end -- 29
			hook.Run("EvilRP_PlayerLeaving", ply) -- 35
			local cells = self:GetStemCells(ply) -- 36
			local pos = ply:GetPos() -- 37
			local ang = ply:EyeAngles() -- 38
			if not ply:changeTeam(TEAM_GHOST, true) then -- 39
				self:SetNWBool("usefail", true) -- 40
				return -- 41
			end -- 39
			_class_0.__parent.__base.OnUseFinish(self, ply) -- 42
			ply:WipeBelongings() -- 43
			ply:Spawn() -- 44
			ply:SetPos(pos) -- 45
			ply:SetEyeAngles(ang) -- 46
			ply:AddStemCells(cells) -- 47
			ply:ClearGoals() -- 48
			return self:Remove() -- 49
		end -- 1
	} -- 1
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 49
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 1
			_base_0[_key_0] = _val_0 -- 1
		end -- 1
	end -- 49
	if _base_0.__index == nil then -- 1
		_base_0.__index = _base_0 -- 1
	end -- 49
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
end -- 49
local TicketMachine -- 51
do -- 51
	local _class_0 -- 51
	local _parent_0 = ENTITY -- 51
	local _base_0 = { -- 51
		Base = "base_anim", -- 53
		Type = "anim", -- 54
		PrintName = "Ticket Machine", -- 55
		Category = "EvilRP: Devices", -- 56
		Spawnable = true, -- 57
		AdminSpawnable = true, -- 58
		Interesting = true, -- 59
		Pocketable = false, -- 61
		Price = 1000, -- 63
		Initialize = function(self) -- 63
			if CLIENT then -- 64
				return -- 64
			end -- 64
			self:SetUseType(SIMPLE_USE) -- 65
			self:SetModel("models/props_combine/combine_intmonitor001.mdl") -- 66
			self:PhysicsInit(SOLID_VPHYSICS) -- 67
			self:PhysWake() -- 68
			return self:GetPhysicsObject():EnableMotion(false) -- 69
		end, -- 71
		Use = function(self, ply) -- 71
			if CLIENT then -- 72
				return -- 72
			end -- 72
			if not (IsValid(ply) and ply:IsPlayer() and ply:Alive()) then -- 73
				return -- 73
			end -- 73
			if ply:Team() == TEAM_GHOST then -- 74
				return -- 74
			end -- 74
			local ct = CurTime() -- 75
			if ct < (self.next_purchase or 0) then -- 76
				return -- 76
			end -- 76
			self.next_purchase = ct + 1 -- 77
			local max_items = ply:getJobTable().maxpocket or GAMEMODE.Config.pocketitems -- 78
			if table.Count(ply.darkRPPocket or { }) >= max_items then -- 79
				ply:Notify("<c=200,0,0>Your pockets are full.") -- 80
				self:EmitSound("buttons/weapon_cant_buy.wav") -- 81
				return -- 82
			end -- 79
			if (ply:getDarkRPVar("money") or 0) < self.Price then -- 83
				ply:Notify("<c=200,0,0>A ticket costs $" .. tostring(self.Price) .. ". You can't afford it.") -- 84
				self:EmitSound("buttons/weapon_cant_buy.wav") -- 85
				ply:ConCommand("say /me grimaces.") -- 86
				ply:AddDespair(10) -- 87
				return -- 88
			end -- 83
			ply:AddMoney(-self.Price, "Ticket") -- 89
			local ticket = ents.Create(Ticket.__barcode) -- 90
			ticket:SetPos(self:GetPos() + self:GetUp() * 40) -- 92
			ticket:Spawn() -- 93
			ticket:Activate() -- 94
			self:EmitSound("buttons/weapon_confirm.wav") -- 95
			ply:DoAnimationEvent(ACT_GMOD_GESTURE_ITEM_GIVE) -- 96
			ply:EmitSound("Pocket_Item") -- 97
			return ply:addPocketItem(ticket) -- 98
		end, -- 100
		HUDRender = function(self) -- 100
			return { -- 102
				self.PrintName, -- 102
				{ -- 103
					text = "A one-way ticket out, for $" .. tostring(self.Price) .. ".", -- 103
					font = "Spleen_Label_Small" -- 103
				}, -- 103
				{ -- 104
					text = "Grants " .. tostring(Ticket.StemCells) .. " stem cells, or " .. tostring(Ticket.GoalStemCells) .. " if you completed your goal.", -- 104
					font = "Spleen_Label_Small" -- 104
				} -- 104
			} -- 105
		end -- 51
	} -- 51
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 105
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 51
			_base_0[_key_0] = _val_0 -- 51
		end -- 51
	end -- 105
	if _base_0.__index == nil then -- 51
		_base_0.__index = _base_0 -- 51
	end -- 105
	setmetatable(_base_0, _parent_0.__base) -- 51
	_class_0 = setmetatable({ -- 51
		__init = function(self, ...) -- 51
			return _class_0.__parent.__init(self, ...) -- 51
		end, -- 51
		__base = _base_0, -- 51
		__name = "TicketMachine", -- 51
		__parent = _parent_0 -- 51
	}, { -- 51
		__index = function(cls, name) -- 51
			local val = rawget(_base_0, name) -- 51
			if val == nil then -- 51
				local parent = rawget(cls, "__parent") -- 51
				if parent then -- 51
					return parent[name] -- 51
				end -- 51
			else -- 51
				return val -- 51
			end -- 51
		end, -- 51
		__call = function(cls, ...) -- 51
			local _self_0 = setmetatable({ }, _base_0) -- 51
			cls.__init(_self_0, ...) -- 51
			return _self_0 -- 51
		end -- 51
	}) -- 51
	_base_0.__class = _class_0 -- 51
	if _parent_0.__inherited then -- 51
		_parent_0.__inherited(_parent_0, _class_0) -- 51
	end -- 51
	TicketMachine = _class_0 -- 51
	return _class_0 -- 105
end -- 105
