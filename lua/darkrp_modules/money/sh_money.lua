-- [yue]: darkrp_modules\money\sh_money.yue
local meta = FindMetaTable("Player") -- 1
meta.AddMoney = function(self, amt, src) -- 2
	if src == nil then -- 2
		src = "From thin air" -- 2
	end -- 2
	self:addMoney(amt) -- 3
	local amt_str = #{ -- 4
		amt -- 4
	} -- 4
	if amt > 0 then -- 5
		amt_str = "<c=0,200,0>+" .. amt -- 6
	else -- 8
		amt_str = "<c=200,0,0>" .. amt -- 8
	end -- 5
	return self:Notify(tostring(src) .. ": " .. tostring(amt_str)) -- 9
end -- 2
local GiveMoney -- 11
do -- 11
	local _class_0 -- 11
	local _parent_0 = SOUND -- 11
	local _base_0 = { -- 11
		sound = "ambient/levels/labs/coinslot1.wav" -- 11
	} -- 11
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 12
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 11
			_base_0[_key_0] = _val_0 -- 11
		end -- 11
	end -- 12
	if _base_0.__index == nil then -- 11
		_base_0.__index = _base_0 -- 11
	end -- 12
	setmetatable(_base_0, _parent_0.__base) -- 11
	_class_0 = setmetatable({ -- 11
		__init = function(self, ...) -- 11
			return _class_0.__parent.__init(self, ...) -- 11
		end, -- 11
		__base = _base_0, -- 11
		__name = "GiveMoney", -- 11
		__parent = _parent_0 -- 11
	}, { -- 11
		__index = function(cls, name) -- 11
			local val = rawget(_base_0, name) -- 11
			if val == nil then -- 11
				local parent = rawget(cls, "__parent") -- 11
				if parent then -- 11
					return parent[name] -- 11
				end -- 11
			else -- 11
				return val -- 11
			end -- 11
		end, -- 11
		__call = function(cls, ...) -- 11
			local _self_0 = setmetatable({ }, _base_0) -- 11
			cls.__init(_self_0, ...) -- 11
			return _self_0 -- 11
		end -- 11
	}) -- 11
	_base_0.__class = _class_0 -- 11
	if _parent_0.__inherited then -- 11
		_parent_0.__inherited(_parent_0, _class_0) -- 11
	end -- 11
	GiveMoney = _class_0 -- 11
end -- 12
if SERVER then -- 14
	netstream.Hook("BeginPaying", function(ply) -- 15
		local paying = ply:GetNWBool("evilrp_paying") -- 16
		if not (paying or ply.cant_pay) then -- 17
			ply:Notify("Scroll to the desired payment amount.") -- 18
			ply:Notify("Left click to pay or drop money.") -- 19
			return ply:SetNWBool("evilrp_paying", true) -- 20
		end -- 17
	end) -- 15
	return netstream.Hook("DropMoney", function(ply, amount) -- 21
		if not ply:GetNWBool("evilrp_paying") then -- 22
			return -- 22
		end -- 22
		if not amount or amount < 1 then -- 23
			ply:SetNWBool("evilrp_paying", false) -- 25
			ply:Notify("Nevermind.") -- 26
			return -- 27
		end -- 23
		if ply:Team() == TEAM_GHOST then -- 28
			return -- 28
		end -- 28
		if not ply:Alive() then -- 29
			return -- 29
		end -- 29
		local money = ply:getDarkRPVar("money") -- 30
		if amount > money then -- 31
			return -- 31
		end -- 31
		if amount < 1 then -- 32
			return -- 32
		end -- 32
		local wep = ply:GetActiveWeapon() -- 33
		ply:SetNWBool("evilrp_paying", false) -- 34
		local tr = GAMEMODE:GetHandTrace(ply, 80) -- 35
		if tr.Entity and IsValid(tr.Entity) and tr.Entity:IsPlayer() and tr.Entity:Alive() and tr.Entity:Team() ~= TEAM_GHOST then -- 36
			local oply = tr.Entity -- 37
			ply:AddMoney(-amount, "Transaction") -- 38
			oply:AddMoney(amount, "Payment") -- 39
			ply:DoAnimationEvent(ACT_GMOD_GESTURE_ITEM_GIVE) -- 40
			oply:DoAnimationEvent(ACT_GMOD_GESTURE_ITEM_PLACE) -- 41
			ply:EmitSound("GiveMoney") -- 42
			oply:SendChat("GENERIC", "<c=0,200,0>" .. tostring(ply:Name()) .. " gave you " .. tostring(amount) .. " bones.") -- 43
		else -- 45
			ply:AddMoney(-amount, "Dropped") -- 45
			ply:DoAnimationEvent(ACT_GMOD_GESTURE_ITEM_DROP) -- 46
			local start = ply:EyePos() -- 47
			local trace = { -- 49
				start = start, -- 49
				endpos = start + ply:GetAimVector() * 85, -- 50
				filter = ply -- 51
			} -- 48
			tr = util.TraceLine(trace) -- 53
			local moneybag = DarkRP.createMoneyBag(tr.HitPos, amount) -- 54
			DarkRP.placeEntity(moneybag, tr, ply) -- 55
			DarkRP.log(tostring(ply:Nick()) .. " (" .. tostring(ply:SteamID()) .. ") has dropped " .. tostring(DarkRP.formatMoney(amount))) -- 56
		end -- 36
		ply.cant_pay = true -- 57
		return timer.Simple(1, function() -- 58
			if not IsValid(ply) then -- 59
				return -- 59
			end -- 59
			ply.cant_pay = false -- 60
		end) -- 60
	end) -- 60
else -- 62
	local drop_or_give_money -- 62
	drop_or_give_money = function(ply, bind, pressed) -- 62
		bind = bind:lower() -- 63
		if not pressed then -- 64
			return -- 64
		end -- 64
		if not ply:GetNWBool("evilrp_paying") then -- 65
			return -- 65
		end -- 65
		if not bind:find("+attack") then -- 66
			return -- 66
		end -- 66
		return netstream.Send("DropMoney", ply.payment_amount) -- 67
	end -- 62
	return hook.Add("PlayerBindPress", "evilrp_payment", drop_or_give_money) -- 68
end -- 14
