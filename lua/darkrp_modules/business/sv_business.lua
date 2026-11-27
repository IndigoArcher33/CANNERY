-- [yue]: darkrp_modules\business\sv_business.yue
if not GAMEMODE.Stocks then -- 4
	GAMEMODE.Stocks = { -- 2
		["evilrp_melee/pipe"] = 5, -- 2
		["evilrp_melee/knife"] = 3 -- 3
	} -- 1
end -- 4
GAMEMODE.AddStock = function(self, item) -- 7
	local etab = scripted_ents.Get(item) or weapons.Get(item) -- 8
	if not etab then -- 10
		return -- 10
	end -- 10
	if self.Stocks[item] then -- 11
		local _obj_0 = self.Stocks -- 12
		_obj_0[item] = _obj_0[item] + 1 -- 12
	else -- 14
		self.Stocks[item] = 1 -- 14
	end -- 11
	local name = etab.PrintName -- 15
	local _list_0 = player.GetAll() -- 16
	for _index_0 = 1, #_list_0 do -- 16
		local p = _list_0[_index_0] -- 16
		local _continue_0 = false -- 17
		repeat -- 17
			if not p:Alive() then -- 17
				_continue_0 = true -- 17
				break -- 17
			end -- 17
			if not (p:Team() == TEAM_URCHIN) then -- 18
				_continue_0 = true -- 18
				break -- 18
			end -- 18
			p:SendChat("NOTICE", "[+STOCK] " .. tostring(name) .. ": " .. tostring(self.Stocks[item])) -- 19
			_continue_0 = true -- 17
		until true -- 19
		if not _continue_0 then -- 19
			break -- 19
		end -- 19
	end -- 19
	net.Start("evilrp_receive_stocks") -- 20
	net.WriteTable(self.Stocks) -- 21
	net.Broadcast() -- 22
	return hook.Run("EvilRP_StockAdded", item, self.Stocks[item]) -- 23
end -- 7
local _obj_0 = GAMEMODE -- 25
_obj_0.taxes = _obj_0.taxes or { -- 26
	labor = 0, -- 26
	sales = 0 -- 27
} -- 25
SetGlobalInt("tax_labor", GAMEMODE.taxes.labor) -- 30
SetGlobalInt("tax_sales", GAMEMODE.taxes.sales) -- 31
local _obj_1 = GAMEMODE -- 33
_obj_1.taxes_stored = _obj_1.taxes_stored or { -- 34
	labor = 0, -- 34
	sales = 0 -- 35
} -- 33
