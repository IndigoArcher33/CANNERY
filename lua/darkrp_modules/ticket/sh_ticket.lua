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
			return self:Remove() -- 48
		end -- 1
	} -- 1
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 48
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 1
			_base_0[_key_0] = _val_0 -- 1
		end -- 1
	end -- 48
	if _base_0.__index == nil then -- 1
		_base_0.__index = _base_0 -- 1
	end -- 48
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
end -- 48
local TicketMachine -- 50
do -- 50
	local _class_0 -- 50
	local _parent_0 = ENTITY -- 50
	local _base_0 = { -- 50
		Base = "base_anim", -- 52
		Type = "anim", -- 53
		PrintName = "Ticket Machine", -- 54
		Category = "EvilRP: Devices", -- 55
		Spawnable = true, -- 56
		AdminSpawnable = true, -- 57
		Interesting = true, -- 58
		Pocketable = false, -- 60
		Price = 1000, -- 62
		Initialize = function(self) -- 62
			if CLIENT then -- 63
				return -- 63
			end -- 63
			self:SetUseType(SIMPLE_USE) -- 64
			self:SetModel("models/props_combine/combine_intmonitor001.mdl") -- 65
			self:PhysicsInit(SOLID_VPHYSICS) -- 66
			self:PhysWake() -- 67
			return self:GetPhysicsObject():EnableMotion(false) -- 68
		end, -- 70
		Use = function(self, ply) -- 70
			if CLIENT then -- 71
				return -- 71
			end -- 71
			if not (IsValid(ply) and ply:IsPlayer() and ply:Alive()) then -- 72
				return -- 72
			end -- 72
			if ply:Team() == TEAM_GHOST then -- 73
				return -- 73
			end -- 73
			local ct = CurTime() -- 74
			if ct < (self.next_purchase or 0) then -- 75
				return -- 75
			end -- 75
			self.next_purchase = ct + 1 -- 76
			local max_items = ply:getJobTable().maxpocket or GAMEMODE.Config.pocketitems -- 77
			if table.Count(ply.darkRPPocket or { }) >= max_items then -- 78
				ply:Notify("<c=200,0,0>Your pockets are full.") -- 79
				self:EmitSound("buttons/weapon_cant_buy.wav") -- 80
				return -- 81
			end -- 78
			if (ply:getDarkRPVar("money") or 0) < self.Price then -- 82
				ply:Notify("<c=200,0,0>A ticket costs $" .. tostring(self.Price) .. ". You can't afford it.") -- 83
				self:EmitSound("buttons/weapon_cant_buy.wav") -- 84
				ply:ConCommand("say /me grimaces.") -- 85
				ply:AddDespair(10) -- 86
				return -- 87
			end -- 82
			ply:AddMoney(-self.Price, "Ticket") -- 88
			local ticket = ents.Create(Ticket.__barcode) -- 89
			ticket:SetPos(self:GetPos() + self:GetUp() * 40) -- 91
			ticket:Spawn() -- 92
			ticket:Activate() -- 93
			self:EmitSound("buttons/weapon_confirm.wav") -- 94
			ply:DoAnimationEvent(ACT_GMOD_GESTURE_ITEM_GIVE) -- 95
			ply:EmitSound("Pocket_Item") -- 96
			return ply:addPocketItem(ticket) -- 97
		end, -- 99
		HUDRender = function(self) -- 99
			return { -- 101
				self.PrintName, -- 101
				{ -- 102
					text = "A one-way ticket out, for $" .. tostring(self.Price) .. ".", -- 102
					font = "Spleen_Label_Small" -- 102
				}, -- 102
				{ -- 103
					text = "Grants " .. tostring(Ticket.StemCells) .. " stem cells, or " .. tostring(Ticket.GoalStemCells) .. " if you completed your goal.", -- 103
					font = "Spleen_Label_Small" -- 103
				} -- 103
			} -- 104
		end -- 50
	} -- 50
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 104
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 50
			_base_0[_key_0] = _val_0 -- 50
		end -- 50
	end -- 104
	if _base_0.__index == nil then -- 50
		_base_0.__index = _base_0 -- 50
	end -- 104
	setmetatable(_base_0, _parent_0.__base) -- 50
	_class_0 = setmetatable({ -- 50
		__init = function(self, ...) -- 50
			return _class_0.__parent.__init(self, ...) -- 50
		end, -- 50
		__base = _base_0, -- 50
		__name = "TicketMachine", -- 50
		__parent = _parent_0 -- 50
	}, { -- 50
		__index = function(cls, name) -- 50
			local val = rawget(_base_0, name) -- 50
			if val == nil then -- 50
				local parent = rawget(cls, "__parent") -- 50
				if parent then -- 50
					return parent[name] -- 50
				end -- 50
			else -- 50
				return val -- 50
			end -- 50
		end, -- 50
		__call = function(cls, ...) -- 50
			local _self_0 = setmetatable({ }, _base_0) -- 50
			cls.__init(_self_0, ...) -- 50
			return _self_0 -- 50
		end -- 50
	}) -- 50
	_base_0.__class = _class_0 -- 50
	if _parent_0.__inherited then -- 50
		_parent_0.__inherited(_parent_0, _class_0) -- 50
	end -- 50
	TicketMachine = _class_0 -- 50
	return _class_0 -- 104
end -- 104
