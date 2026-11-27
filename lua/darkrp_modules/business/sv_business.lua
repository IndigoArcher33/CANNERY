-- [yue]: darkrp_modules\business\sv_business.yue
if not GAMEMODE.Stocks then -- 12
	GAMEMODE.Stocks = { -- 2
		["evilrp_melee/hammer"] = 5, -- 2
		["evilrp_melee/knife"] = 3, -- 3
		["item/food/joychips"] = 10, -- 4
		["item/food/joywafer"] = 10, -- 5
		["item/food/ration"] = 10, -- 6
		["item/food/moldmelon"] = 20, -- 7
		["item/food/drink/smearbeer"] = 20, -- 8
		["item/food/drink/fearbeer"] = 20, -- 9
		["item/food/drink/twitchel"] = 20, -- 10
		["packet/eyeight"] = 20 -- 11
	} -- 1
end -- 12
GAMEMODE.AddStock = function(self, item) -- 15
	local etab = scripted_ents.Get(item) or weapons.Get(item) -- 16
	if not etab then -- 18
		return -- 18
	end -- 18
	if self.Stocks[item] then -- 19
		local _obj_0 = self.Stocks -- 20
		_obj_0[item] = _obj_0[item] + 1 -- 20
	else -- 22
		self.Stocks[item] = 1 -- 22
	end -- 19
	local name = etab.PrintName -- 23
	local _list_0 = player.GetAll() -- 24
	for _index_0 = 1, #_list_0 do -- 24
		local p = _list_0[_index_0] -- 24
		local _continue_0 = false -- 25
		repeat -- 25
			if not p:Alive() then -- 25
				_continue_0 = true -- 25
				break -- 25
			end -- 25
			if not (p:Team() == TEAM_URCHIN) then -- 26
				_continue_0 = true -- 26
				break -- 26
			end -- 26
			p:SendChat("NOTICE", "[+STOCK] " .. tostring(name) .. ": " .. tostring(self.Stocks[item])) -- 27
			_continue_0 = true -- 25
		until true -- 27
		if not _continue_0 then -- 27
			break -- 27
		end -- 27
	end -- 27
	net.Start("evilrp_receive_stocks") -- 28
	net.WriteTable(self.Stocks) -- 29
	net.Broadcast() -- 30
	return hook.Run("EvilRP_StockAdded", item, self.Stocks[item]) -- 31
end -- 15
local _obj_0 = GAMEMODE -- 33
_obj_0.taxes = _obj_0.taxes or { -- 34
	labor = 0, -- 34
	sales = 0 -- 35
} -- 33
SetGlobalInt("tax_labor", GAMEMODE.taxes.labor) -- 38
SetGlobalInt("tax_sales", GAMEMODE.taxes.sales) -- 39
local _obj_1 = GAMEMODE -- 41
_obj_1.taxes_stored = _obj_1.taxes_stored or { -- 42
	labor = 0, -- 42
	sales = 0 -- 43
} -- 41
