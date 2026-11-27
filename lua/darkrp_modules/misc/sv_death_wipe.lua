-- [yue]: darkrp_modules\misc\sv_death_wipe.yue
local meta = FindMetaTable("Player") -- 1
meta.WipeBelongings = function(self) -- 3
	self.darkRPPocket = { } -- 4
	net.Start("EvilRP_Pocket") -- 5
	net.WriteTable({ }) -- 6
	net.Send(self) -- 7
	local money = self:getDarkRPVar("money") or 0 -- 8
	if money ~= 0 then -- 9
		return self:addMoney(-money) -- 9
	end -- 9
end -- 3
local death_wipe -- 11
death_wipe = function(ply, attacker, dmg) -- 11
	if not (IsValid(ply) and ply:IsPlayer()) then -- 12
		return -- 12
	end -- 12
	if ply:Team() == TEAM_GHOST then -- 13
		return -- 13
	end -- 13
	ply:WipeBelongings() -- 14
	return -- 15
end -- 11
return hook.Add("DoPlayerDeath", "evilrp_death_wipe", death_wipe) -- 17
