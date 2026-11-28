-- [yue]: darkrp_modules\persona\sv_deathdespair.yue
local persona_lean = { -- 5
	[PERSONA_KOMMANDER] = -1, -- 5
	[PERSONA_LOGIKANT] = -1, -- 6
	[PERSONA_NARCISSIST] = -1, -- 7
	[PERSONA_DELUSIONIST] = -1, -- 8
	[PERSONA_IDEALIST] = 1, -- 9
	[PERSONA_ALTRUIST] = 1, -- 10
	[PERSONA_FAMILYMAN] = 1, -- 11
	[PERSONA_CEO] = 1 -- 12
} -- 4
local oddity_lean = { -- 16
	[ODDITY_NECROPHILIA] = -1, -- 16
	[ODDITY_CANNIBALISM] = -1, -- 17
	[ODDITY_DELINQUENCY] = -1, -- 18
	[ODDITY_COTARDISM] = 1, -- 19
	[ODDITY_DEPRESSION] = 1 -- 20
} -- 15
local TIERS = { -- 24
	distraught = { -- 25
		despair = 70, -- 25
		frighten = true, -- 26
		lines = { -- 28
			"<c=120,120,255>What have I done... I can still see their eyes.", -- 28
			"<c=120,120,255>No, no, no. I didn't mean it. I didn't MEAN it.", -- 29
			"<c=120,120,255>I'm a monster. They're going to come for me next.", -- 30
			"<c=120,120,255>I can't stop shaking. Please, someone, make it stop." -- 31
		} -- 27
	}, -- 24
	disturbed = { -- 35
		despair = 40, -- 35
		frighten = false, -- 36
		lines = { -- 38
			"<c=180,180,180>It went quiet so fast. Too fast.", -- 38
			"<c=180,180,180>The warmth left them while I watched.", -- 39
			"<c=180,180,180>Something in me went cold just now.", -- 40
			"<c=180,180,180>One less heartbeat in this place." -- 41
		} -- 37
	}, -- 34
	depraved = { -- 45
		despair = 20, -- 45
		frighten = false, -- 46
		lines = { -- 48
			"<c=200,0,0>Flesh. That's all they ever were.", -- 48
			"<c=200,0,0>Another one for the pile. Who's next?", -- 49
			"<c=200,0,0>I felt nothing. I'd do it again.", -- 50
			"<c=200,0,0>They should have stayed out of my way." -- 51
		} -- 47
	} -- 44
} -- 23
local tier_for -- 56
tier_for = function(ply) -- 56
	local lean = 0 -- 57
	for persona, v in pairs(persona_lean) do -- 58
		if ply:HasPersona(persona) then -- 59
			lean = lean + v -- 59
		end -- 59
	end -- 59
	for oddity, v in pairs(oddity_lean) do -- 60
		if ply:HasOddity(oddity) then -- 61
			lean = lean + v -- 61
		end -- 61
	end -- 61
	if lean < 0 then -- 62
		return TIERS.depraved -- 62
	end -- 62
	if lean > 0 then -- 63
		return TIERS.distraught -- 63
	end -- 63
	return TIERS.disturbed -- 64
end -- 56
local murder_despair -- 66
murder_despair = function(attacker) -- 66
	local tier = tier_for(attacker) -- 67
	attacker:AddDespair(tier.despair) -- 68
	attacker:Notify(tier.lines[math.random(#tier.lines)]) -- 69
	if tier.frighten then -- 70
		net.Start("evilrp_frighten") -- 71
		return net.Send(attacker) -- 72
	end -- 70
end -- 66
local death_despair -- 74
death_despair = function(ply, attacker, dmg) -- 74
	if ply:Team() == TEAM_GHOST then -- 75
		return -- 75
	end -- 75
	if not (IsValid(attacker) and attacker:IsPlayer()) then -- 76
		return -- 76
	end -- 76
	if attacker == ply then -- 77
		return -- 77
	end -- 77
	return murder_despair(attacker) -- 78
end -- 74
return hook.Add("DoPlayerDeath", "death_despair", death_despair) -- 80
