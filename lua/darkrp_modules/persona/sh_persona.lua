-- [yue]: darkrp_modules\persona\sh_persona.yue
PERSONA.index = 0 -- 1
PERSONA.list = { } -- 2
local Mentat -- 4
do -- 4
	local _class_0 -- 4
	local _parent_0 = Persona -- 4
	local _base_0 = { -- 4
		name = "Mentat", -- 6
		desc = "A human computer with a plan for everything." -- 4
	} -- 4
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 6
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 4
			_base_0[_key_0] = _val_0 -- 4
		end -- 4
	end -- 6
	if _base_0.__index == nil then -- 4
		_base_0.__index = _base_0 -- 4
	end -- 6
	setmetatable(_base_0, _parent_0.__base) -- 4
	_class_0 = setmetatable({ -- 4
		__init = function(self, ...) -- 4
			return _class_0.__parent.__init(self, ...) -- 4
		end, -- 4
		__base = _base_0, -- 4
		__name = "Mentat", -- 4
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
	Mentat = _class_0 -- 4
end -- 6
PERSONA_MENTAT = Mentat.index -- 7
local Logikant -- 9
do -- 9
	local _class_0 -- 9
	local _parent_0 = Persona -- 9
	local _base_0 = { -- 9
		name = "Logikant", -- 11
		desc = "A tactician with a heroic past." -- 9
	} -- 9
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 11
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 9
			_base_0[_key_0] = _val_0 -- 9
		end -- 9
	end -- 11
	if _base_0.__index == nil then -- 9
		_base_0.__index = _base_0 -- 9
	end -- 11
	setmetatable(_base_0, _parent_0.__base) -- 9
	_class_0 = setmetatable({ -- 9
		__init = function(self, ...) -- 9
			return _class_0.__parent.__init(self, ...) -- 9
		end, -- 9
		__base = _base_0, -- 9
		__name = "Logikant", -- 9
		__parent = _parent_0 -- 9
	}, { -- 9
		__index = function(cls, name) -- 9
			local val = rawget(_base_0, name) -- 9
			if val == nil then -- 9
				local parent = rawget(cls, "__parent") -- 9
				if parent then -- 9
					return parent[name] -- 9
				end -- 9
			else -- 9
				return val -- 9
			end -- 9
		end, -- 9
		__call = function(cls, ...) -- 9
			local _self_0 = setmetatable({ }, _base_0) -- 9
			cls.__init(_self_0, ...) -- 9
			return _self_0 -- 9
		end -- 9
	}) -- 9
	_base_0.__class = _class_0 -- 9
	if _parent_0.__inherited then -- 9
		_parent_0.__inherited(_parent_0, _class_0) -- 9
	end -- 9
	Logikant = _class_0 -- 9
end -- 11
PERSONA_LOGIKANT = Logikant.index -- 12
local Kommander -- 14
do -- 14
	local _class_0 -- 14
	local _parent_0 = Persona -- 14
	local _base_0 = { -- 14
		name = "Kommander", -- 16
		desc = "A leader with a bloody past." -- 14
	} -- 14
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 16
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 14
			_base_0[_key_0] = _val_0 -- 14
		end -- 14
	end -- 16
	if _base_0.__index == nil then -- 14
		_base_0.__index = _base_0 -- 14
	end -- 16
	setmetatable(_base_0, _parent_0.__base) -- 14
	_class_0 = setmetatable({ -- 14
		__init = function(self, ...) -- 14
			return _class_0.__parent.__init(self, ...) -- 14
		end, -- 14
		__base = _base_0, -- 14
		__name = "Kommander", -- 14
		__parent = _parent_0 -- 14
	}, { -- 14
		__index = function(cls, name) -- 14
			local val = rawget(_base_0, name) -- 14
			if val == nil then -- 14
				local parent = rawget(cls, "__parent") -- 14
				if parent then -- 14
					return parent[name] -- 14
				end -- 14
			else -- 14
				return val -- 14
			end -- 14
		end, -- 14
		__call = function(cls, ...) -- 14
			local _self_0 = setmetatable({ }, _base_0) -- 14
			cls.__init(_self_0, ...) -- 14
			return _self_0 -- 14
		end -- 14
	}) -- 14
	_base_0.__class = _class_0 -- 14
	if _parent_0.__inherited then -- 14
		_parent_0.__inherited(_parent_0, _class_0) -- 14
	end -- 14
	Kommander = _class_0 -- 14
end -- 16
PERSONA_KOMMANDER = Kommander.index -- 17
local Debatant -- 19
do -- 19
	local _class_0 -- 19
	local _parent_0 = Persona -- 19
	local _base_0 = { -- 19
		name = "Debatant", -- 21
		desc = "A quick-witted public speaker." -- 19
	} -- 19
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 21
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 19
			_base_0[_key_0] = _val_0 -- 19
		end -- 19
	end -- 21
	if _base_0.__index == nil then -- 19
		_base_0.__index = _base_0 -- 19
	end -- 21
	setmetatable(_base_0, _parent_0.__base) -- 19
	_class_0 = setmetatable({ -- 19
		__init = function(self, ...) -- 19
			return _class_0.__parent.__init(self, ...) -- 19
		end, -- 19
		__base = _base_0, -- 19
		__name = "Debatant", -- 19
		__parent = _parent_0 -- 19
	}, { -- 19
		__index = function(cls, name) -- 19
			local val = rawget(_base_0, name) -- 19
			if val == nil then -- 19
				local parent = rawget(cls, "__parent") -- 19
				if parent then -- 19
					return parent[name] -- 19
				end -- 19
			else -- 19
				return val -- 19
			end -- 19
		end, -- 19
		__call = function(cls, ...) -- 19
			local _self_0 = setmetatable({ }, _base_0) -- 19
			cls.__init(_self_0, ...) -- 19
			return _self_0 -- 19
		end -- 19
	}) -- 19
	_base_0.__class = _class_0 -- 19
	if _parent_0.__inherited then -- 19
		_parent_0.__inherited(_parent_0, _class_0) -- 19
	end -- 19
	Debatant = _class_0 -- 19
end -- 21
PERSONA_DEBATANT = Debatant.index -- 22
local Idealist -- 24
do -- 24
	local _class_0 -- 24
	local _parent_0 = Persona -- 24
	local _base_0 = { -- 24
		name = "Idealist", -- 26
		desc = "A dreamer with a goal." -- 24
	} -- 24
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 26
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 24
			_base_0[_key_0] = _val_0 -- 24
		end -- 24
	end -- 26
	if _base_0.__index == nil then -- 24
		_base_0.__index = _base_0 -- 24
	end -- 26
	setmetatable(_base_0, _parent_0.__base) -- 24
	_class_0 = setmetatable({ -- 24
		__init = function(self, ...) -- 24
			return _class_0.__parent.__init(self, ...) -- 24
		end, -- 24
		__base = _base_0, -- 24
		__name = "Idealist", -- 24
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
	Idealist = _class_0 -- 24
end -- 26
PERSONA_IDEALIST = IDEALIST.index -- 27
local Delusionist -- 29
do -- 29
	local _class_0 -- 29
	local _parent_0 = Persona -- 29
	local _base_0 = { -- 29
		name = "Delusionist", -- 31
		desc = "An expert at shattering dreams." -- 29
	} -- 29
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 31
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 29
			_base_0[_key_0] = _val_0 -- 29
		end -- 29
	end -- 31
	if _base_0.__index == nil then -- 29
		_base_0.__index = _base_0 -- 29
	end -- 31
	setmetatable(_base_0, _parent_0.__base) -- 29
	_class_0 = setmetatable({ -- 29
		__init = function(self, ...) -- 29
			return _class_0.__parent.__init(self, ...) -- 29
		end, -- 29
		__base = _base_0, -- 29
		__name = "Delusionist", -- 29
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
	Delusionist = _class_0 -- 29
end -- 31
PERSONA_DELUSIONIST = Delusionist.index -- 32
local Narcissist -- 34
do -- 34
	local _class_0 -- 34
	local _parent_0 = Persona -- 34
	local _base_0 = { -- 34
		name = "Narcissist", -- 36
		desc = "A god, a golden god." -- 34
	} -- 34
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 36
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 34
			_base_0[_key_0] = _val_0 -- 34
		end -- 34
	end -- 36
	if _base_0.__index == nil then -- 34
		_base_0.__index = _base_0 -- 34
	end -- 36
	setmetatable(_base_0, _parent_0.__base) -- 34
	_class_0 = setmetatable({ -- 34
		__init = function(self, ...) -- 34
			return _class_0.__parent.__init(self, ...) -- 34
		end, -- 34
		__base = _base_0, -- 34
		__name = "Narcissist", -- 34
		__parent = _parent_0 -- 34
	}, { -- 34
		__index = function(cls, name) -- 34
			local val = rawget(_base_0, name) -- 34
			if val == nil then -- 34
				local parent = rawget(cls, "__parent") -- 34
				if parent then -- 34
					return parent[name] -- 34
				end -- 34
			else -- 34
				return val -- 34
			end -- 34
		end, -- 34
		__call = function(cls, ...) -- 34
			local _self_0 = setmetatable({ }, _base_0) -- 34
			cls.__init(_self_0, ...) -- 34
			return _self_0 -- 34
		end -- 34
	}) -- 34
	_base_0.__class = _class_0 -- 34
	if _parent_0.__inherited then -- 34
		_parent_0.__inherited(_parent_0, _class_0) -- 34
	end -- 34
	Narcissist = _class_0 -- 34
end -- 36
PERSONA_NARCISSIST = Narcissist.index -- 37
local Politician -- 39
do -- 39
	local _class_0 -- 39
	local _parent_0 = Persona -- 39
	local _base_0 = { -- 39
		name = "Politician", -- 41
		desc = "A political figure with no power." -- 39
	} -- 39
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 41
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 39
			_base_0[_key_0] = _val_0 -- 39
		end -- 39
	end -- 41
	if _base_0.__index == nil then -- 39
		_base_0.__index = _base_0 -- 39
	end -- 41
	setmetatable(_base_0, _parent_0.__base) -- 39
	_class_0 = setmetatable({ -- 39
		__init = function(self, ...) -- 39
			return _class_0.__parent.__init(self, ...) -- 39
		end, -- 39
		__base = _base_0, -- 39
		__name = "Politician", -- 39
		__parent = _parent_0 -- 39
	}, { -- 39
		__index = function(cls, name) -- 39
			local val = rawget(_base_0, name) -- 39
			if val == nil then -- 39
				local parent = rawget(cls, "__parent") -- 39
				if parent then -- 39
					return parent[name] -- 39
				end -- 39
			else -- 39
				return val -- 39
			end -- 39
		end, -- 39
		__call = function(cls, ...) -- 39
			local _self_0 = setmetatable({ }, _base_0) -- 39
			cls.__init(_self_0, ...) -- 39
			return _self_0 -- 39
		end -- 39
	}) -- 39
	_base_0.__class = _class_0 -- 39
	if _parent_0.__inherited then -- 39
		_parent_0.__inherited(_parent_0, _class_0) -- 39
	end -- 39
	Politician = _class_0 -- 39
end -- 41
PERSONA_POLITICIAN = Politician.index -- 42
local Poindexter -- 44
do -- 44
	local _class_0 -- 44
	local _parent_0 = Persona -- 44
	local _base_0 = { -- 44
		name = "Poindexter", -- 46
		desc = "A shifty drifter with street smarts." -- 44
	} -- 44
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 46
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 44
			_base_0[_key_0] = _val_0 -- 44
		end -- 44
	end -- 46
	if _base_0.__index == nil then -- 44
		_base_0.__index = _base_0 -- 44
	end -- 46
	setmetatable(_base_0, _parent_0.__base) -- 44
	_class_0 = setmetatable({ -- 44
		__init = function(self, ...) -- 44
			return _class_0.__parent.__init(self, ...) -- 44
		end, -- 44
		__base = _base_0, -- 44
		__name = "Poindexter", -- 44
		__parent = _parent_0 -- 44
	}, { -- 44
		__index = function(cls, name) -- 44
			local val = rawget(_base_0, name) -- 44
			if val == nil then -- 44
				local parent = rawget(cls, "__parent") -- 44
				if parent then -- 44
					return parent[name] -- 44
				end -- 44
			else -- 44
				return val -- 44
			end -- 44
		end, -- 44
		__call = function(cls, ...) -- 44
			local _self_0 = setmetatable({ }, _base_0) -- 44
			cls.__init(_self_0, ...) -- 44
			return _self_0 -- 44
		end -- 44
	}) -- 44
	_base_0.__class = _class_0 -- 44
	if _parent_0.__inherited then -- 44
		_parent_0.__inherited(_parent_0, _class_0) -- 44
	end -- 44
	Poindexter = _class_0 -- 44
end -- 46
PERSONA_POINDEXTER = Poindexter.index -- 47
local Altruist -- 49
do -- 49
	local _class_0 -- 49
	local _parent_0 = Persona -- 49
	local _base_0 = { -- 49
		name = "Altruist", -- 51
		desc = "A humanitarian willing to go do anything." -- 49
	} -- 49
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 51
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 49
			_base_0[_key_0] = _val_0 -- 49
		end -- 49
	end -- 51
	if _base_0.__index == nil then -- 49
		_base_0.__index = _base_0 -- 49
	end -- 51
	setmetatable(_base_0, _parent_0.__base) -- 49
	_class_0 = setmetatable({ -- 49
		__init = function(self, ...) -- 49
			return _class_0.__parent.__init(self, ...) -- 49
		end, -- 49
		__base = _base_0, -- 49
		__name = "Altruist", -- 49
		__parent = _parent_0 -- 49
	}, { -- 49
		__index = function(cls, name) -- 49
			local val = rawget(_base_0, name) -- 49
			if val == nil then -- 49
				local parent = rawget(cls, "__parent") -- 49
				if parent then -- 49
					return parent[name] -- 49
				end -- 49
			else -- 49
				return val -- 49
			end -- 49
		end, -- 49
		__call = function(cls, ...) -- 49
			local _self_0 = setmetatable({ }, _base_0) -- 49
			cls.__init(_self_0, ...) -- 49
			return _self_0 -- 49
		end -- 49
	}) -- 49
	_base_0.__class = _class_0 -- 49
	if _parent_0.__inherited then -- 49
		_parent_0.__inherited(_parent_0, _class_0) -- 49
	end -- 49
	Altruist = _class_0 -- 49
end -- 51
PERSONA_ALTRUIST = Altruist.index -- 52
local Grinder -- 54
do -- 54
	local _class_0 -- 54
	local _parent_0 = Persona -- 54
	local _base_0 = { -- 54
		name = "Grinder", -- 56
		desc = "A hard worker built for duty." -- 54
	} -- 54
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 56
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 54
			_base_0[_key_0] = _val_0 -- 54
		end -- 54
	end -- 56
	if _base_0.__index == nil then -- 54
		_base_0.__index = _base_0 -- 54
	end -- 56
	setmetatable(_base_0, _parent_0.__base) -- 54
	_class_0 = setmetatable({ -- 54
		__init = function(self, ...) -- 54
			return _class_0.__parent.__init(self, ...) -- 54
		end, -- 54
		__base = _base_0, -- 54
		__name = "Grinder", -- 54
		__parent = _parent_0 -- 54
	}, { -- 54
		__index = function(cls, name) -- 54
			local val = rawget(_base_0, name) -- 54
			if val == nil then -- 54
				local parent = rawget(cls, "__parent") -- 54
				if parent then -- 54
					return parent[name] -- 54
				end -- 54
			else -- 54
				return val -- 54
			end -- 54
		end, -- 54
		__call = function(cls, ...) -- 54
			local _self_0 = setmetatable({ }, _base_0) -- 54
			cls.__init(_self_0, ...) -- 54
			return _self_0 -- 54
		end -- 54
	}) -- 54
	_base_0.__class = _class_0 -- 54
	if _parent_0.__inherited then -- 54
		_parent_0.__inherited(_parent_0, _class_0) -- 54
	end -- 54
	Grinder = _class_0 -- 54
end -- 56
PERSONA_GRINDER = Grinder.index -- 57
local FamilyMan -- 59
do -- 59
	local _class_0 -- 59
	local _parent_0 = Persona -- 59
	local _base_0 = { -- 59
		name = "Family Man", -- 61
		desc = "A family man, a swingin' man." -- 59
	} -- 59
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 61
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 59
			_base_0[_key_0] = _val_0 -- 59
		end -- 59
	end -- 61
	if _base_0.__index == nil then -- 59
		_base_0.__index = _base_0 -- 59
	end -- 61
	setmetatable(_base_0, _parent_0.__base) -- 59
	_class_0 = setmetatable({ -- 59
		__init = function(self, ...) -- 59
			return _class_0.__parent.__init(self, ...) -- 59
		end, -- 59
		__base = _base_0, -- 59
		__name = "FamilyMan", -- 59
		__parent = _parent_0 -- 59
	}, { -- 59
		__index = function(cls, name) -- 59
			local val = rawget(_base_0, name) -- 59
			if val == nil then -- 59
				local parent = rawget(cls, "__parent") -- 59
				if parent then -- 59
					return parent[name] -- 59
				end -- 59
			else -- 59
				return val -- 59
			end -- 59
		end, -- 59
		__call = function(cls, ...) -- 59
			local _self_0 = setmetatable({ }, _base_0) -- 59
			cls.__init(_self_0, ...) -- 59
			return _self_0 -- 59
		end -- 59
	}) -- 59
	_base_0.__class = _class_0 -- 59
	if _parent_0.__inherited then -- 59
		_parent_0.__inherited(_parent_0, _class_0) -- 59
	end -- 59
	FamilyMan = _class_0 -- 59
end -- 61
PERSONA_FAMILYMAN = Familyman.index -- 62
local Tinkerer -- 64
do -- 64
	local _class_0 -- 64
	local _parent_0 = Persona -- 64
	local _base_0 = { -- 64
		name = "Tinkerer", -- 66
		desc = "An engineer focused on innovation." -- 64
	} -- 64
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 66
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 64
			_base_0[_key_0] = _val_0 -- 64
		end -- 64
	end -- 66
	if _base_0.__index == nil then -- 64
		_base_0.__index = _base_0 -- 64
	end -- 66
	setmetatable(_base_0, _parent_0.__base) -- 64
	_class_0 = setmetatable({ -- 64
		__init = function(self, ...) -- 64
			return _class_0.__parent.__init(self, ...) -- 64
		end, -- 64
		__base = _base_0, -- 64
		__name = "Tinkerer", -- 64
		__parent = _parent_0 -- 64
	}, { -- 64
		__index = function(cls, name) -- 64
			local val = rawget(_base_0, name) -- 64
			if val == nil then -- 64
				local parent = rawget(cls, "__parent") -- 64
				if parent then -- 64
					return parent[name] -- 64
				end -- 64
			else -- 64
				return val -- 64
			end -- 64
		end, -- 64
		__call = function(cls, ...) -- 64
			local _self_0 = setmetatable({ }, _base_0) -- 64
			cls.__init(_self_0, ...) -- 64
			return _self_0 -- 64
		end -- 64
	}) -- 64
	_base_0.__class = _class_0 -- 64
	if _parent_0.__inherited then -- 64
		_parent_0.__inherited(_parent_0, _class_0) -- 64
	end -- 64
	Tinkerer = _class_0 -- 64
end -- 66
PERSONA_TINKERER = Tinkerer.index -- 67
local Prospect -- 69
do -- 69
	local _class_0 -- 69
	local _parent_0 = Persona -- 69
	local _base_0 = { -- 69
		name = "Prospect", -- 71
		desc = "A blank canvas." -- 69
	} -- 69
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 71
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 69
			_base_0[_key_0] = _val_0 -- 69
		end -- 69
	end -- 71
	if _base_0.__index == nil then -- 69
		_base_0.__index = _base_0 -- 69
	end -- 71
	setmetatable(_base_0, _parent_0.__base) -- 69
	_class_0 = setmetatable({ -- 69
		__init = function(self, ...) -- 69
			return _class_0.__parent.__init(self, ...) -- 69
		end, -- 69
		__base = _base_0, -- 69
		__name = "Prospect", -- 69
		__parent = _parent_0 -- 69
	}, { -- 69
		__index = function(cls, name) -- 69
			local val = rawget(_base_0, name) -- 69
			if val == nil then -- 69
				local parent = rawget(cls, "__parent") -- 69
				if parent then -- 69
					return parent[name] -- 69
				end -- 69
			else -- 69
				return val -- 69
			end -- 69
		end, -- 69
		__call = function(cls, ...) -- 69
			local _self_0 = setmetatable({ }, _base_0) -- 69
			cls.__init(_self_0, ...) -- 69
			return _self_0 -- 69
		end -- 69
	}) -- 69
	_base_0.__class = _class_0 -- 69
	if _parent_0.__inherited then -- 69
		_parent_0.__inherited(_parent_0, _class_0) -- 69
	end -- 69
	Prospect = _class_0 -- 69
end -- 71
PERSONA_PROSPECT = Prospect.index -- 72
local CEO -- 74
do -- 74
	local _class_0 -- 74
	local _parent_0 = Persona -- 74
	local _base_0 = { -- 74
		name = "CEO", -- 76
		desc = "An executive who rules with money." -- 74
	} -- 74
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 76
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 74
			_base_0[_key_0] = _val_0 -- 74
		end -- 74
	end -- 76
	if _base_0.__index == nil then -- 74
		_base_0.__index = _base_0 -- 74
	end -- 76
	setmetatable(_base_0, _parent_0.__base) -- 74
	_class_0 = setmetatable({ -- 74
		__init = function(self, ...) -- 74
			return _class_0.__parent.__init(self, ...) -- 74
		end, -- 74
		__base = _base_0, -- 74
		__name = "CEO", -- 74
		__parent = _parent_0 -- 74
	}, { -- 74
		__index = function(cls, name) -- 74
			local val = rawget(_base_0, name) -- 74
			if val == nil then -- 74
				local parent = rawget(cls, "__parent") -- 74
				if parent then -- 74
					return parent[name] -- 74
				end -- 74
			else -- 74
				return val -- 74
			end -- 74
		end, -- 74
		__call = function(cls, ...) -- 74
			local _self_0 = setmetatable({ }, _base_0) -- 74
			cls.__init(_self_0, ...) -- 74
			return _self_0 -- 74
		end -- 74
	}) -- 74
	_base_0.__class = _class_0 -- 74
	if _parent_0.__inherited then -- 74
		_parent_0.__inherited(_parent_0, _class_0) -- 74
	end -- 74
	CEO = _class_0 -- 74
end -- 76
PERSONA_CEO = CEO.index -- 77
local Jester -- 79
do -- 79
	local _class_0 -- 79
	local _parent_0 = Persona -- 79
	local _base_0 = { -- 79
		name = "Jester", -- 81
		desc = "An entertainer who lives by Jester Law." -- 79
	} -- 79
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 81
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 79
			_base_0[_key_0] = _val_0 -- 79
		end -- 79
	end -- 81
	if _base_0.__index == nil then -- 79
		_base_0.__index = _base_0 -- 79
	end -- 81
	setmetatable(_base_0, _parent_0.__base) -- 79
	_class_0 = setmetatable({ -- 79
		__init = function(self, ...) -- 79
			return _class_0.__parent.__init(self, ...) -- 79
		end, -- 79
		__base = _base_0, -- 79
		__name = "Jester", -- 79
		__parent = _parent_0 -- 79
	}, { -- 79
		__index = function(cls, name) -- 79
			local val = rawget(_base_0, name) -- 79
			if val == nil then -- 79
				local parent = rawget(cls, "__parent") -- 79
				if parent then -- 79
					return parent[name] -- 79
				end -- 79
			else -- 79
				return val -- 79
			end -- 79
		end, -- 79
		__call = function(cls, ...) -- 79
			local _self_0 = setmetatable({ }, _base_0) -- 79
			cls.__init(_self_0, ...) -- 79
			return _self_0 -- 79
		end -- 79
	}) -- 79
	_base_0.__class = _class_0 -- 79
	if _parent_0.__inherited then -- 79
		_parent_0.__inherited(_parent_0, _class_0) -- 79
	end -- 79
	Jester = _class_0 -- 79
end -- 81
PERSONA_JESTER = Jester.index -- 82
local meta = FindMetaTable("Player") -- 84
for k, v in pairs({ -- 86
	Personas = function(self) -- 86
		return self:GetNWInt("evilrp_personas", 0) -- 86
	end, -- 86
	PersonaList = function(self) -- 87
		local returns = { } -- 88
		for k, v in pairs(PERSONAS) do -- 89
			if self:HasPersona(k) then -- 90
				returns[#returns + 1] = v -- 90
			end -- 90
		end -- 90
		return returns -- 91
	end, -- 87
	HasPersona = function(self, persona) -- 92
		return bit.Check(self:Personas(), persona) -- 92
	end, -- 92
	ClearPersonas = function(self) -- 93
		return self:SetNWInt("evilrp_personas", 0) -- 93
	end, -- 93
	AddPersona = function(self, persona) -- 94
		if self:HasPersona(persona) then -- 95
			return -- 95
		end -- 95
		local odds = bit.Set(self:Personas(), persona) -- 96
		self:SetNWInt("evilrp_personas", odds) -- 97
		timer.Simple(1, function() -- 98
			return PERSONAS[persona]:Inform(self) -- 98
		end) -- 98
		return odds -- 99
	end, -- 94
	RemovePersona = function(self, persona) -- 100
		if not self:HasPersona(persona) then -- 101
			return -- 101
		end -- 101
		local odds = bit.Unset(self:Personas(), persona) -- 102
		self:SetNWInt("evilrp_personas", odds) -- 103
		return odds -- 104
	end -- 100
}) do -- 105
	meta[k] = v -- 85
end -- 85
