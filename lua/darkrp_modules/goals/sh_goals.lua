-- [yue]: darkrp_modules\goals\sh_goals.yue
GOAL.index = 0 -- 1
GOAL.list = { } -- 2
local Canman -- 4
do -- 4
	local _class_0 -- 4
	local _parent_0 = GOAL -- 4
	local _base_0 = { -- 4
		name = "Can Man", -- 6
		desc = "You were born with the superhuman ability to expertly jam meat into cans. Produce 30 cans before leaving.", -- 7
		target = 30 -- 4
	} -- 4
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 7
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 4
			_base_0[_key_0] = _val_0 -- 4
		end -- 4
	end -- 7
	if _base_0.__index == nil then -- 4
		_base_0.__index = _base_0 -- 4
	end -- 7
	setmetatable(_base_0, _parent_0.__base) -- 4
	_class_0 = setmetatable({ -- 4
		__init = function(self, ...) -- 4
			return _class_0.__parent.__init(self, ...) -- 4
		end, -- 4
		__base = _base_0, -- 4
		__name = "Canman", -- 4
		__parent = _parent_0 -- 4
	}, { -- 4
		__index = function(cls, name) -- 4
			local val = rawget(_base_0, name) -- 4
			if val == nil then -- 4
				local parent = rawget(cls, "__parent") -- 4
				if parent then -- 4
					return parent[name] -- 4
				end -- 4
			else -- 4
				return val -- 4
			end -- 4
		end, -- 4
		__call = function(cls, ...) -- 4
			local _self_0 = setmetatable({ }, _base_0) -- 4
			cls.__init(_self_0, ...) -- 4
			return _self_0 -- 4
		end -- 4
	}) -- 4
	_base_0.__class = _class_0 -- 4
	if _parent_0.__inherited then -- 4
		_parent_0.__inherited(_parent_0, _class_0) -- 4
	end -- 4
	Canman = _class_0 -- 4
end -- 7
GOAL_CANMAN = Canman.index -- 8
local Ratslayer -- 10
do -- 10
	local _class_0 -- 10
	local _parent_0 = GOAL -- 10
	local _base_0 = { -- 10
		name = "Ratslayer", -- 12
		desc = "You were a professional exterminator before your konviction. You must honor your family's name as the RATSLAYER. Kill 30 rats before departing.", -- 13
		target = 30 -- 10
	} -- 10
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 13
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 10
			_base_0[_key_0] = _val_0 -- 10
		end -- 10
	end -- 13
	if _base_0.__index == nil then -- 10
		_base_0.__index = _base_0 -- 10
	end -- 13
	setmetatable(_base_0, _parent_0.__base) -- 10
	_class_0 = setmetatable({ -- 10
		__init = function(self, ...) -- 10
			return _class_0.__parent.__init(self, ...) -- 10
		end, -- 10
		__base = _base_0, -- 10
		__name = "Ratslayer", -- 10
		__parent = _parent_0 -- 10
	}, { -- 10
		__index = function(cls, name) -- 10
			local val = rawget(_base_0, name) -- 10
			if val == nil then -- 10
				local parent = rawget(cls, "__parent") -- 10
				if parent then -- 10
					return parent[name] -- 10
				end -- 10
			else -- 10
				return val -- 10
			end -- 10
		end, -- 10
		__call = function(cls, ...) -- 10
			local _self_0 = setmetatable({ }, _base_0) -- 10
			cls.__init(_self_0, ...) -- 10
			return _self_0 -- 10
		end -- 10
	}) -- 10
	_base_0.__class = _class_0 -- 10
	if _parent_0.__inherited then -- 10
		_parent_0.__inherited(_parent_0, _class_0) -- 10
	end -- 10
	Ratslayer = _class_0 -- 10
end -- 13
GOAL_RATSLAYER = Ratslayer.index -- 14
local Shopaholic -- 16
do -- 16
	local _class_0 -- 16
	local _parent_0 = GOAL -- 16
	local _base_0 = { -- 16
		name = "Shopaholic", -- 18
		desc = "Money comes and goes, but possessions are forever. Spend 500 kronor.", -- 19
		target = 500, -- 20
		GetProgressText = function(self, ply) -- 20
			return "Spent: " .. tostring(math.min(ply:GoalProgress(self.index), self.target)) .. "/" .. tostring(self.target) .. " kronor" -- 21
		end -- 16
	} -- 16
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 21
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 16
			_base_0[_key_0] = _val_0 -- 16
		end -- 16
	end -- 21
	if _base_0.__index == nil then -- 16
		_base_0.__index = _base_0 -- 16
	end -- 21
	setmetatable(_base_0, _parent_0.__base) -- 16
	_class_0 = setmetatable({ -- 16
		__init = function(self, ...) -- 16
			return _class_0.__parent.__init(self, ...) -- 16
		end, -- 16
		__base = _base_0, -- 16
		__name = "Shopaholic", -- 16
		__parent = _parent_0 -- 16
	}, { -- 16
		__index = function(cls, name) -- 16
			local val = rawget(_base_0, name) -- 16
			if val == nil then -- 16
				local parent = rawget(cls, "__parent") -- 16
				if parent then -- 16
					return parent[name] -- 16
				end -- 16
			else -- 16
				return val -- 16
			end -- 16
		end, -- 16
		__call = function(cls, ...) -- 16
			local _self_0 = setmetatable({ }, _base_0) -- 16
			cls.__init(_self_0, ...) -- 16
			return _self_0 -- 16
		end -- 16
	}) -- 16
	_base_0.__class = _class_0 -- 16
	if _parent_0.__inherited then -- 16
		_parent_0.__inherited(_parent_0, _class_0) -- 16
	end -- 16
	Shopaholic = _class_0 -- 16
end -- 21
GOAL_SHOPAHOLIC = Shopaholic.index -- 22
local Hoarder -- 24
do -- 24
	local _class_0 -- 24
	local _parent_0 = GOAL -- 24
	local _base_0 = { -- 24
		name = "Hoarder", -- 26
		desc = "Kant Station has many interesting trinkets. Leave with 8 items or more in your inventory.", -- 27
		target = 8, -- 29
		GetProgressText = function(self, ply) -- 29
			return "Checked when you use your ticket." -- 29
		end -- 24
	} -- 24
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 29
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 24
			_base_0[_key_0] = _val_0 -- 24
		end -- 24
	end -- 29
	if _base_0.__index == nil then -- 24
		_base_0.__index = _base_0 -- 24
	end -- 29
	setmetatable(_base_0, _parent_0.__base) -- 24
	_class_0 = setmetatable({ -- 24
		__init = function(self, ...) -- 24
			return _class_0.__parent.__init(self, ...) -- 24
		end, -- 24
		__base = _base_0, -- 24
		__name = "Hoarder", -- 24
		__parent = _parent_0 -- 24
	}, { -- 24
		__index = function(cls, name) -- 24
			local val = rawget(_base_0, name) -- 24
			if val == nil then -- 24
				local parent = rawget(cls, "__parent") -- 24
				if parent then -- 24
					return parent[name] -- 24
				end -- 24
			else -- 24
				return val -- 24
			end -- 24
		end, -- 24
		__call = function(cls, ...) -- 24
			local _self_0 = setmetatable({ }, _base_0) -- 24
			cls.__init(_self_0, ...) -- 24
			return _self_0 -- 24
		end -- 24
	}) -- 24
	_base_0.__class = _class_0 -- 24
	if _parent_0.__inherited then -- 24
		_parent_0.__inherited(_parent_0, _class_0) -- 24
	end -- 24
	Hoarder = _class_0 -- 24
end -- 29
GOAL_HOARDER = Hoarder.index -- 30
local progress_key -- 32
progress_key = function(goal) -- 32
	return "evilrp_goal_progress_" .. tostring(goal) -- 32
end -- 32
local meta = FindMetaTable("Player") -- 34
for k, v in pairs({ -- 36
	Goals = function(self) -- 36
		return self:GetNWInt("evilrp_goals", 0) -- 36
	end, -- 36
	GoalList = function(self) -- 37
		local returns = { } -- 38
		for k, v in pairs(GOALS) do -- 39
			if self:HasGoal(k) then -- 40
				returns[#returns + 1] = v -- 40
			end -- 40
		end -- 40
		return returns -- 41
	end, -- 37
	HasGoal = function(self, goal) -- 42
		return bit.Check(self:Goals(), goal) -- 42
	end, -- 42
	ClearGoals = function(self) -- 43
		self:SetNWInt("evilrp_goals", 0) -- 44
		self:SetNWInt("evilrp_goals_done", 0) -- 45
		for goal in pairs(GOALS) do -- 46
			self:SetNWInt(progress_key(goal), 0) -- 46
		end -- 46
	end, -- 43
	AddGoal = function(self, goal) -- 47
		if self:HasGoal(goal) then -- 48
			return -- 48
		end -- 48
		local odds = bit.Set(self:Goals(), goal) -- 49
		self:SetNWInt("evilrp_goals", odds) -- 50
		timer.Simple(1, function() -- 51
			if IsValid(self) then -- 51
				return GOALS[goal]:Inform(self) -- 51
			end -- 51
		end) -- 51
		return odds -- 52
	end, -- 47
	RemoveGoal = function(self, goal) -- 53
		if not self:HasGoal(goal) then -- 54
			return -- 54
		end -- 54
		local odds = bit.Unset(self:Goals(), goal) -- 55
		self:SetNWInt("evilrp_goals", odds) -- 56
		return odds -- 57
	end, -- 53
	GoalsCompleted = function(self) -- 60
		return self:GetNWInt("evilrp_goals_done", 0) -- 60
	end, -- 60
	HasCompletedGoal = function(self, goal) -- 61
		return bit.Check(self:GoalsCompleted(), goal) -- 61
	end, -- 61
	HasCompletedAnyGoal = function(self) -- 62
		return bit.band(self:Goals(), self:GoalsCompleted()) ~= 0 -- 62
	end, -- 62
	CompleteGoal = function(self, goal) -- 63
		if not SERVER then -- 64
			return -- 64
		end -- 64
		if not self:HasGoal(goal) then -- 65
			return -- 65
		end -- 65
		if self:HasCompletedGoal(goal) then -- 66
			return -- 66
		end -- 66
		self:SetNWInt("evilrp_goals_done", bit.Set(self:GoalsCompleted(), goal)) -- 67
		GOALS[goal]:OnComplete(self) -- 68
		return hook.Run("EvilRP_GoalCompleted", self, goal) -- 69
	end, -- 63
	GoalProgress = function(self, goal) -- 72
		return self:GetNWInt(progress_key(goal), 0) -- 72
	end, -- 72
	SetGoalProgress = function(self, goal, amt) -- 73
		if not SERVER then -- 74
			return -- 74
		end -- 74
		if not self:HasGoal(goal) then -- 75
			return -- 75
		end -- 75
		if self:HasCompletedGoal(goal) then -- 76
			return -- 76
		end -- 76
		self:SetNWInt(progress_key(goal), amt) -- 77
		if amt >= GOALS[goal].target then -- 78
			return self:CompleteGoal(goal) -- 78
		end -- 78
	end, -- 73
	AddGoalProgress = function(self, goal, amt) -- 79
		if amt == nil then -- 79
			amt = 1 -- 79
		end -- 79
		return self:SetGoalProgress(goal, self:GoalProgress(goal) + amt) -- 80
	end -- 79
}) do -- 81
	meta[k] = v -- 35
end -- 35
if not SERVER then -- 83
	return -- 83
end -- 83
hook.Add("EvilRP_FoodCanned", "evilrp_goal_canman", function(submitter, canned) -- 86
	if not (IsValid(submitter) and submitter:IsPlayer()) then -- 87
		return -- 87
	end -- 87
	return submitter:AddGoalProgress(GOAL_CANMAN, 1) -- 88
end) -- 86
hook.Add("OnNPCKilled", "evilrp_goal_ratslayer", function(npc, attacker) -- 91
	if not (IsValid(npc) and npc:GetClass() == "rat") then -- 92
		return -- 92
	end -- 92
	if not (IsValid(attacker) and attacker:IsPlayer()) then -- 93
		return -- 93
	end -- 93
	return attacker:AddGoalProgress(GOAL_RATSLAYER, 1) -- 94
end) -- 91
local SHOPAHOLIC_IGNORED = { -- 97
	Dropped = true, -- 97
	Ticket = true -- 97
} -- 97
hook.Add("EvilRP_MoneyChanged", "evilrp_goal_shopaholic", function(ply, amt, src) -- 98
	if not (amt < 0) then -- 99
		return -- 99
	end -- 99
	if SHOPAHOLIC_IGNORED[src] then -- 100
		return -- 100
	end -- 100
	return ply:AddGoalProgress(GOAL_SHOPAHOLIC, -amt) -- 101
end) -- 98
hook.Add("EvilRP_PlayerLeaving", "evilrp_goal_hoarder", function(ply) -- 104
	return ply:SetGoalProgress(GOAL_HOARDER, table.Count(ply.darkRPPocket or { })) -- 105
end) -- 104
return hook.Add("PlayerDeath", "evilrp_goal_reset", function(ply) -- 108
	ply:ClearGoals() -- 109
	return -- 110
end) -- 110
