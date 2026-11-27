-- [yue]: darkrp_modules\pocket_evil\sv_init.yue
util.AddNetworkString("EvilRP_Pocket") -- 1
util.AddNetworkString("EvilRP_PocketMenu") -- 2
util.AddNetworkString("EvilRP_spawnPocket") -- 3
local send_pocket_items -- 5
send_pocket_items = function(ply) -- 5
	net.Start("EvilRP_Pocket") -- 6
	net.WriteTable(ply:GetPocketItems()) -- 7
	return net.Send(ply) -- 8
end -- 5
hook.Add("OnPlayerChangedTeam", "evilrp_send_pocket", send_pocket_items) -- 10
local meta = FindMetaTable("Player") -- 12
local undroppable -- 15
undroppable = function(item) -- 15
	local etab = item and scripted_ents.Get(item.Class) -- 16
	return etab and etab.Undroppable -- 17
end -- 15
for k, v in pairs({ -- 23
	LastDroppablePocketItem = function(self) -- 23
		local max_k = 0 -- 24
		for k, v in pairs(self.darkRPPocket or { }) do -- 25
			local _continue_0 = false -- 26
			repeat -- 26
				if k < max_k then -- 26
					_continue_0 = true -- 26
					break -- 26
				end -- 26
				if undroppable(v) then -- 27
					_continue_0 = true -- 27
					break -- 27
				end -- 27
				max_k = k -- 28
				_continue_0 = true -- 26
			until true -- 28
			if not _continue_0 then -- 28
				break -- 28
			end -- 28
		end -- 28
		return max_k -- 29
	end, -- 23
	GetPocketItems = function(self) -- 30
		self.darkRPPocket = self.darkRPPocket or { } -- 31
		local res = { } -- 32
		for k, v in pairs(self.darkRPPocket) do -- 33
			local r = { -- 35
				model = v.Model, -- 35
				class = v.Class -- 36
			} -- 34
			if v.DT then -- 38
				r.wepcls = v.DT.WeaponClass -- 38
			end -- 38
			res[k] = r -- 39
		end -- 39
		return res -- 40
	end -- 30
}) do -- 41
	meta[k] = v -- 21
end -- 19
net.Receive("EvilRP_spawnPocket", function(len, ply) -- 43
	local item = net.ReadFloat() -- 44
	local use = net.ReadBool() -- 45
	if not (ply.darkRPPocket and ply.darkRPPocket[item]) then -- 46
		return -- 46
	end -- 46
	if not ply:Alive() then -- 47
		return -- 47
	end -- 47
	if not use and undroppable(ply.darkRPPocket[item]) then -- 48
		DarkRP.notify(ply, 1, 4, "You can't drop that.") -- 49
		send_pocket_items(ply) -- 50
		return -- 51
	end -- 48
	local can_pickup, message = hook.Call("canDropPocketItem", nil, ply, item, ply.darkRPPocket[item]) -- 52
	if can_pickup == false then -- 53
		if message then -- 54
			DarkRP.notify(ply, 1, 4, message) -- 54
		end -- 54
		send_pocket_items(ply) -- 55
		return -- 56
	end -- 53
	local dropped = ply:dropPocketItem(item) -- 57
	if use then -- 58
		return timer.Simple(0.1, function() -- 59
			dropped.inventory_use = true -- 60
			dropped:Use(ply) -- 61
			if dropped:GetNWBool("usefail") then -- 62
				dropped:SetNWBool("usefail", false) -- 63
				return ply:addPocketItem(dropped) -- 64
			end -- 62
		end) -- 64
	else -- 66
		return dropped:SetNWEntity("evilrp_submitter", ply) -- 66
	end -- 58
end) -- 43
local drop_pocket_item -- 68
drop_pocket_item = function(ply) -- 68
	if not (IsValid(ply) and ply:Alive()) then -- 69
		return -- 69
	end -- 69
	if ply:Team() == TEAM_GHOST then -- 70
		return -- 70
	end -- 70
	local max_k = ply:LastDroppablePocketItem() -- 71
	if max_k > 0 then -- 72
		local item = ply:dropPocketItem(max_k) -- 73
		return timer.Simple(0.0666, function() -- 74
			if item and IsValid(item) and item:GetClass():find("trash/*") then -- 74
				return ply:PickupObject(item) -- 74
			end -- 74
		end) -- 74
	end -- 72
end -- 68
return hook.Add("ShowHelp", "evilrp_drop_pocket_item", drop_pocket_item) -- 76
