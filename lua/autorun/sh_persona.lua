PERSONAS = { }
local _class_0
local _base_0 = {
	name = "",
	desc = "Your shining personality.",
	GetDesc = function(self, ply)
		return self.desc
	end,
	Inform = function(self, ply)
		return ply:Notify("<c=128,128,128>\"" .. tostring(self:GetDesc(ply)) .. "\"")
	end
}
if _base_0.__index == nil then
	_base_0.__index = _base_0
end
_class_0 = setmetatable({
	__init = function() end,
	__base = _base_0,
	__name = "PERSONA"
}, {
	__index = _base_0,
	__call = function(cls, ...)
		local _self_0 = setmetatable({ }, _base_0)
		cls.__init(_self_0, ...)
		return _self_0
	end
})
_base_0.__class = _class_0
local self = _class_0;
self.__inherited = function(self, child)
	self.index = self.index + 1
	PERSONAS[2 ^ self.index] = child
	child.index = 2 ^ self.index
	local _obj_0 = self.list
	_obj_0[#_obj_0 + 1] = child.index
end
self.index = 0
self.list = { }
PERSONA = _class_0
