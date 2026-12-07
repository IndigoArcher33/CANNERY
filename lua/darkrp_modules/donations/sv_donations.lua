-- [yue]: darkrp_modules\donations\sv_donations.yue
hook.Add("Initialize", "evilrp_setup_table_donations", function() -- 1
	if not sql.TableExists("evilrp_donations") then -- 2
		return sql.Query("CREATE TABLE evilrp_donations( SteamID TEXT, Donations TEXT )") -- 3
	end -- 2
end) -- 1
local get_donations_from_string -- 7
get_donations_from_string = function(str) -- 7
	local donos = { } -- 8
	if str and string.len(str) > 0 then -- 9
		local expl = string.Explode("|", str) -- 10
		for _index_0 = 1, #expl do -- 11
			local v = expl[_index_0] -- 11
			donos[#donos + 1] = v -- 11
		end -- 11
	end -- 9
	return donos -- 12
end -- 7
hook.Add("PlayerInitialSpawn", "evilrp_setup_donations", function(ply) -- 14
	local donations_check = sql.Query("SELECT SteamID, Donations FROM evilrp_donations WHERE SteamID = '" .. ply:SteamID64() .. "'") -- 15
	if not donations_check then -- 16
		sql.Query("INSERT INTO evilrp_donations( SteamID, Donations ) VALUES( '" .. ply:SteamID64() .. "', '' )") -- 17
	end -- 16
	local donations = sql.Query("SELECT SteamID, Donations FROM evilrp_donations WHERE SteamID = '" .. ply:SteamID64() .. "'")[1] -- 18
	donations = get_donations_from_string(donations.Donations) -- 19
	ply.donations = donations -- 20
end) -- 14
local DONATION_EQUIPMENT = { -- 23
	lfr_suit = { -- 23
		"eq/torso/outfit/suit", -- 23
		"lfr_spawn_suit" -- 23
	}, -- 23
	lfr_sunglasses = { -- 24
		"eq/eyes/glasses/sunglasses", -- 24
		"lfr_spawn_sunglasses" -- 24
	} -- 24
} -- 22
local give_donation_equipment -- 27
give_donation_equipment = function(ply) -- 27
	if not (IsValid(ply) and ply:Alive()) then -- 28
		return -- 28
	end -- 28
	if ply.InMainMenu then -- 29
		return -- 29
	end -- 29
	if ply:Team() == TEAM_GHOST then -- 30
		return -- 30
	end -- 30
	for donation, _des_0 in pairs(DONATION_EQUIPMENT) do -- 31
		local cls, convar = _des_0[1], _des_0[2] -- 31
		local _continue_0 = false -- 32
		repeat -- 32
			if not ply:HasDonation(donation) then -- 32
				_continue_0 = true -- 32
				break -- 32
			end -- 32
			if not (ply:GetInfoNum(convar, 1) == 1) then -- 33
				_continue_0 = true -- 33
				break -- 33
			end -- 33
			local etab = scripted_ents.Get(cls) -- 34
			if not (etab and etab.EquipSlot) then -- 35
				_continue_0 = true -- 35
				break -- 35
			end -- 35
			if IsValid(EQUIPMENT:GetEquipped(ply, etab.EquipSlot)) then -- 36
				_continue_0 = true -- 36
				break -- 36
			end -- 36
			local ent = ents.Create(cls) -- 37
			if not IsValid(ent) then -- 38
				_continue_0 = true -- 38
				break -- 38
			end -- 38
			ent:SetPos(ply:GetPos()) -- 40
			ent:Spawn() -- 41
			ent:Activate() -- 42
			EQUIPMENT:Equip(ply, ent) -- 43
			_continue_0 = true -- 32
		until true -- 43
		if not _continue_0 then -- 43
			break -- 43
		end -- 43
	end -- 43
	return -- 44
end -- 27
return hook.Add("PlayerSpawn", "evilrp_donation_equipment", function(ply) -- 46
	timer.Simple(0.5, function() -- 48
		return give_donation_equipment(ply) -- 48
	end) -- 48
	return -- 49
end) -- 49
