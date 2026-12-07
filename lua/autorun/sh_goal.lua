-- [yue]: autorun/sh_goal.yue
GOALS = { } -- 1
GOAL_TICKET_STEM_CELLS = 5 -- 2
do -- 3
	local _class_0 -- 3
	local _base_0 = { -- 3
		name = "", -- 14
		desc = "Something you must do before you leave.", -- 15
		target = 1, -- 17
		GetDesc = function(self, ply) -- 17
			return self.desc -- 17
		end, -- 20
		GetProgressText = function(self, ply) -- 20
			return "Progress: " .. tostring(math.min(ply:GoalProgress(self.index), self.target)) .. "/" .. tostring(self.target) -- 21
		end, -- 23
		Inform = function(self, ply) -- 23
			return ply:Notify("<c=128,128,128>\"" .. tostring(self:GetDesc(ply)) .. "\"") -- 24
		end, -- 26
		OnComplete = function(self, ply) -- 26
			ply:Notify("<c=0,200,0>GOAL COMPLETE: " .. tostring(self.name) .. ". Your ticket is worth more stem cells.") -- 27
			return ply:EmitSound("buttons/bell1.wav") -- 28
		end -- 3
	} -- 3
	if _base_0.__index == nil then -- 3
		_base_0.__index = _base_0 -- 3
	end -- 28
	_class_0 = setmetatable({ -- 3
		__init = function() end, -- 3
		__base = _base_0, -- 3
		__name = "GOAL" -- 3
	}, { -- 3
		__index = _base_0, -- 3
		__call = function(cls, ...) -- 3
			local _self_0 = setmetatable({ }, _base_0) -- 3
			cls.__init(_self_0, ...) -- 3
			return _self_0 -- 3
		end -- 3
	}) -- 3
	_base_0.__class = _class_0 -- 3
	local self = _class_0; -- 3
	self.__inherited = function(self, child) -- 4
		self.index = self.index + 1 -- 5
		GOALS[2 ^ self.index] = child -- 6
		child.index = 2 ^ self.index -- 7
		do -- 8
			local _obj_0 = self.list -- 8
			_obj_0[#_obj_0 + 1] = child.index -- 8
		end -- 8
	end -- 4
	self.index = 0 -- 10
	self.list = { } -- 11
	GOAL = _class_0 -- 3
end -- 28
