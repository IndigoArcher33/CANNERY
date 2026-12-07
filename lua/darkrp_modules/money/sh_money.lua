-- [yue]: darkrp_modules\money\sh_money.yue
local meta = FindMetaTable("Player") -- 1
meta.AddMoney = function(self, amt, src) -- 2
	if src == nil then -- 2
		src = "From thin air" -- 2
	end -- 2
	self:addMoney(amt) -- 3
	if SERVER then -- 4
		hook.Run("EvilRP_MoneyChanged", self, amt, src) -- 4
	end -- 4
	local amt_str = #{ -- 5
		amt -- 5
	} -- 5
	if amt > 0 then -- 6
		amt_str = "<c=0,200,0>+" .. amt -- 7
	else -- 9
		amt_str = "<c=200,0,0>" .. amt -- 9
	end -- 6
	return self:Notify(tostring(src) .. ": " .. tostring(amt_str)) -- 10
end -- 2
local GiveMoney -- 12
do -- 12
	local _class_0 -- 12
	local _parent_0 = SOUND -- 12
	local _base_0 = { -- 12
		sound = "ambient/levels/labs/coinslot1.wav" -- 12
	} -- 12
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 13
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 12
			_base_0[_key_0] = _val_0 -- 12
		end -- 12
	end -- 13
	if _base_0.__index == nil then -- 12
		_base_0.__index = _base_0 -- 12
	end -- 13
	setmetatable(_base_0, _parent_0.__base) -- 12
	_class_0 = setmetatable({ -- 12
		__init = function(self, ...) -- 12
			return _class_0.__parent.__init(self, ...) -- 12
		end, -- 12
		__base = _base_0, -- 12
		__name = "GiveMoney", -- 12
		__parent = _parent_0 -- 12
	}, { -- 12
		__index = function(cls, name) -- 12
			local val = rawget(_base_0, name) -- 12
			if val == nil then -- 12
				local parent = rawget(cls, "__parent") -- 12
				if parent then -- 12
					return parent[name] -- 12
				end -- 12
			else -- 12
				return val -- 12
			end -- 12
		end, -- 12
		__call = function(cls, ...) -- 12
			local _self_0 = setmetatable({ }, _base_0) -- 12
			cls.__init(_self_0, ...) -- 12
			return _self_0 -- 12
		end -- 12
	}) -- 12
	_base_0.__class = _class_0 -- 12
	if _parent_0.__inherited then -- 12
		_parent_0.__inherited(_parent_0, _class_0) -- 12
	end -- 12
	GiveMoney = _class_0 -- 12
end -- 13
if SERVER then -- 15
	netstream.Hook("BeginPaying", function(ply) -- 16
		local paying = ply:GetNWBool("evilrp_paying") -- 17
		if not (paying or ply.cant_pay) then -- 18
			ply:Notify("Scroll to the desired payment amount.") -- 19
			ply:Notify("Left click to pay or drop money.") -- 20
			return ply:SetNWBool("evilrp_paying", true) -- 21
		end -- 18
	end) -- 16
	return netstream.Hook("DropMoney", function(ply, amount) -- 22
		if not ply:GetNWBool("evilrp_paying") then -- 23
			return -- 23
		end -- 23
		if not amount or amount < 1 then -- 24
			ply:SetNWBool("evilrp_paying", false) -- 26
			ply:Notify("Nevermind.") -- 27
			return -- 28
		end -- 24
		if ply:Team() == TEAM_GHOST then -- 29
			return -- 29
		end -- 29
		if not ply:Alive() then -- 30
			return -- 30
		end -- 30
		local money = ply:getDarkRPVar("money") -- 31
		if amount > money then -- 32
			return -- 32
		end -- 32
		if amount < 1 then -- 33
			return -- 33
		end -- 33
		local wep = ply:GetActiveWeapon() -- 34
		ply:SetNWBool("evilrp_paying", false) -- 35
		local tr = GAMEMODE:GetHandTrace(ply, 80) -- 36
		if tr.Entity and IsValid(tr.Entity) and tr.Entity:IsPlayer() and tr.Entity:Alive() and tr.Entity:Team() ~= TEAM_GHOST then -- 37
			local oply = tr.Entity -- 38
			ply:AddMoney(-amount, "Transaction") -- 39
			oply:AddMoney(amount, "Payment") -- 40
			ply:DoAnimationEvent(ACT_GMOD_GESTURE_ITEM_GIVE) -- 41
			oply:DoAnimationEvent(ACT_GMOD_GESTURE_ITEM_PLACE) -- 42
			ply:EmitSound("GiveMoney") -- 43
			oply:SendChat("GENERIC", "<c=0,200,0>" .. tostring(ply:Name()) .. " gave you " .. tostring(amount) .. " bones.") -- 44
		else -- 46
			ply:AddMoney(-amount, "Dropped") -- 46
			ply:DoAnimationEvent(ACT_GMOD_GESTURE_ITEM_DROP) -- 47
			local start = ply:EyePos() -- 48
			local trace = { -- 50
				start = start, -- 50
				endpos = start + ply:GetAimVector() * 85, -- 51
				filter = ply -- 52
			} -- 49
			tr = util.TraceLine(trace) -- 54
			local moneybag = DarkRP.createMoneyBag(tr.HitPos, amount) -- 55
			DarkRP.placeEntity(moneybag, tr, ply) -- 56
			DarkRP.log(tostring(ply:Nick()) .. " (" .. tostring(ply:SteamID()) .. ") has dropped " .. tostring(DarkRP.formatMoney(amount))) -- 57
		end -- 37
		ply.cant_pay = true -- 58
		return timer.Simple(1, function() -- 59
			if not IsValid(ply) then -- 60
				return -- 60
			end -- 60
			ply.cant_pay = false -- 61
		end) -- 61
	end) -- 61
else -- 63
	local drop_or_give_money -- 63
	drop_or_give_money = function(ply, bind, pressed) -- 63
		bind = bind:lower() -- 64
		if not pressed then -- 65
			return -- 65
		end -- 65
		if not ply:GetNWBool("evilrp_paying") then -- 66
			return -- 66
		end -- 66
		if not bind:find("+attack") then -- 67
			return -- 67
		end -- 67
		return netstream.Send("DropMoney", ply.payment_amount) -- 68
	end -- 63
	return hook.Add("PlayerBindPress", "evilrp_payment", drop_or_give_money) -- 69
end -- 15
