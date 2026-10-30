-- [yue]: darkrp_modules\crime\sh_crime.yue
CRIMES = { } -- 1
local CRIME -- 2
do -- 2
	local _class_0 -- 2
	local _base_0 = { -- 2
		name = "crime", -- 9
		duration = 60, -- 10
		CommittedBy = function(self, who) -- 12
			local pos = who:EyePos() -- 13
			local _list_0 = player.GetAll() -- 14
			for _index_0 = 1, #_list_0 do -- 14
				local ply = _list_0[_index_0] -- 14
				local _continue_0 = false -- 15
				repeat -- 15
					if ply == who then -- 15
						_continue_0 = true -- 15
						break -- 15
					end -- 15
					local team = ply:Team() -- 16
					if not (team == TEAM_SANITAR or team == TEAM_KOMMANDANT) then -- 17
						_continue_0 = true -- 17
						break -- 17
					end -- 17
					if ply:CanSee(who) and ply:LookingInDirection(who:EyePos(), 0.6) then -- 18
						who:MakeWanted(self.duration, self.name) -- 19
						return true -- 20
					end -- 18
					_continue_0 = true -- 15
				until true -- 15
				if not _continue_0 then -- 15
					break -- 15
				end -- 15
			end -- 14
		end -- 12
	} -- 2
	if _base_0.__index == nil then -- 2
		_base_0.__index = _base_0 -- 2
	end -- 2
	_class_0 = setmetatable({ -- 2
		__init = function() end, -- 2
		__base = _base_0, -- 2
		__name = "CRIME" -- 2
	}, { -- 2
		__index = _base_0, -- 2
		__call = function(cls, ...) -- 2
			local _self_0 = setmetatable({ }, _base_0) -- 2
			cls.__init(_self_0, ...) -- 2
			return _self_0 -- 2
		end -- 2
	}) -- 2
	_base_0.__class = _class_0 -- 2
	local self = _class_0; -- 2
	self.index = 0 -- 3
	self.__inherited = function(self, child) -- 4
		CRIMES[child.__name:lower()] = child -- 5
		self.index = self.index + 1 -- 6
		child.index = self.index -- 7
	end -- 4
	CRIME = _class_0 -- 2
end -- 2
local Thought -- 22
do -- 22
	local _class_0 -- 22
	local _parent_0 = CRIME -- 22
	local _base_0 = { -- 22
		name = "thoughtcrime", -- 23
		duration = 60, -- 24
		CommittedBy = function(self, who) -- 25
			local made_wanted = _class_0.__parent.__base.CommittedBy(self, who) -- 26
			if not made_wanted then -- 27
				return GAMEMODE:LightningPunish(who) -- 27
			end -- 27
		end -- 25
	} -- 22
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 22
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 22
			_base_0[_key_0] = _val_0 -- 22
		end -- 22
	end -- 22
	if _base_0.__index == nil then -- 22
		_base_0.__index = _base_0 -- 22
	end -- 22
	setmetatable(_base_0, _parent_0.__base) -- 22
	_class_0 = setmetatable({ -- 22
		__init = function(self, ...) -- 22
			return _class_0.__parent.__init(self, ...) -- 22
		end, -- 22
		__base = _base_0, -- 22
		__name = "Thought", -- 22
		__parent = _parent_0 -- 22
	}, { -- 22
		__index = function(cls, name) -- 22
			local val = rawget(_base_0, name) -- 22
			if val == nil then -- 22
				local parent = rawget(cls, "__parent") -- 22
				if parent then -- 22
					return parent[name] -- 22
				end -- 22
			else -- 22
				return val -- 22
			end -- 22
		end, -- 22
		__call = function(cls, ...) -- 22
			local _self_0 = setmetatable({ }, _base_0) -- 22
			cls.__init(_self_0, ...) -- 22
			return _self_0 -- 22
		end -- 22
	}) -- 22
	_base_0.__class = _class_0 -- 22
	if _parent_0.__inherited then -- 22
		_parent_0.__inherited(_parent_0, _class_0) -- 22
	end -- 22
	Thought = _class_0 -- 22
end -- 22
local Assault -- 29
do -- 29
	local _class_0 -- 29
	local _parent_0 = CRIME -- 29
	local _base_0 = { -- 29
		name = "assault", -- 30
		duration = 90, -- 31
		CommittedBy = function(self, who, victim) -- 32
			if who == victim then -- 33
				return -- 33
			end -- 33
			return _class_0.__parent.__base.CommittedBy(self, who) -- 34
		end -- 32
	} -- 29
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 29
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 29
			_base_0[_key_0] = _val_0 -- 29
		end -- 29
	end -- 29
	if _base_0.__index == nil then -- 29
		_base_0.__index = _base_0 -- 29
	end -- 29
	setmetatable(_base_0, _parent_0.__base) -- 29
	_class_0 = setmetatable({ -- 29
		__init = function(self, ...) -- 29
			return _class_0.__parent.__init(self, ...) -- 29
		end, -- 29
		__base = _base_0, -- 29
		__name = "Assault", -- 29
		__parent = _parent_0 -- 29
	}, { -- 29
		__index = function(cls, name) -- 29
			local val = rawget(_base_0, name) -- 29
			if val == nil then -- 29
				local parent = rawget(cls, "__parent") -- 29
				if parent then -- 29
					return parent[name] -- 29
				end -- 29
			else -- 29
				return val -- 29
			end -- 29
		end, -- 29
		__call = function(cls, ...) -- 29
			local _self_0 = setmetatable({ }, _base_0) -- 29
			cls.__init(_self_0, ...) -- 29
			return _self_0 -- 29
		end -- 29
	}) -- 29
	_base_0.__class = _class_0 -- 29
	if _parent_0.__inherited then -- 29
		_parent_0.__inherited(_parent_0, _class_0) -- 29
	end -- 29
	Assault = _class_0 -- 29
end -- 29
local Murder -- 36
local _class_0 -- 36
local _parent_0 = CRIME -- 36
local _base_0 = { -- 36
	name = "murder", -- 37
	duration = 300 -- 38
} -- 36
for _key_0, _val_0 in pairs(_parent_0.__base) do -- 36
	if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 36
		_base_0[_key_0] = _val_0 -- 36
	end -- 36
end -- 36
if _base_0.__index == nil then -- 36
	_base_0.__index = _base_0 -- 36
end -- 36
setmetatable(_base_0, _parent_0.__base) -- 36
_class_0 = setmetatable({ -- 36
	__init = function(self, ...) -- 36
		return _class_0.__parent.__init(self, ...) -- 36
	end, -- 36
	__base = _base_0, -- 36
	__name = "Murder", -- 36
	__parent = _parent_0 -- 36
}, { -- 36
	__index = function(cls, name) -- 36
		local val = rawget(_base_0, name) -- 36
		if val == nil then -- 36
			local parent = rawget(cls, "__parent") -- 36
			if parent then -- 36
				return parent[name] -- 36
			end -- 36
		else -- 36
			return val -- 36
		end -- 36
	end, -- 36
	__call = function(cls, ...) -- 36
		local _self_0 = setmetatable({ }, _base_0) -- 36
		cls.__init(_self_0, ...) -- 36
		return _self_0 -- 36
	end -- 36
}) -- 36
_base_0.__class = _class_0 -- 36
if _parent_0.__inherited then -- 36
	_parent_0.__inherited(_parent_0, _class_0) -- 36
end -- 36
Murder = _class_0 -- 36
return _class_0 -- 36
