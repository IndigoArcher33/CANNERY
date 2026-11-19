-- [yue]: darkrp_modules\water\sv_water.yue
local meta = FindMetaTable("Player") -- 1
for k, v in pairs({ -- 4
	CheckWater = function(self, distance) -- 4
		local start = self:GetShootPos() -- 5
		local tr = util.TraceLine({ -- 7
			start = start, -- 7
			endpos = start + (self:GetAimVector() * distance), -- 8
			mask = bit.bor(MASK_WATER, MASK_SOLID), -- 9
			filter = self -- 10
		}) -- 6
		if not tr.Hit then -- 12
			return false -- 12
		end -- 12
		if not (tr.MatType == MAT_SLOSH) then -- 13
			return false -- 13
		end -- 13
		return true -- 14
	end -- 4
}) do -- 15
	meta[k] = v -- 3
end -- 3
local gulp = Sound("npc/barnacle/barnacle_gulp2.wav") -- 17
local choke = Sound("cannery/vocal/pain/mild/liverish3.ogg") -- 18
local drink_water -- 20
drink_water = function(ply, key) -- 20
	if IN_USE == key then -- 22
		if not ply:CheckWater(80) then -- 23
			return -- 23
		end -- 23
		ply:DoAnimationEvent(ACT_GMOD_GESTURE_ITEM_GIVE) -- 24
		ply:AddThirst(-5) -- 25
		if ply:HasOddity(ODDITY_HYDROPHOBIC) then -- 26
			ply:AddDespair(20) -- 27
			ply:TakeDamage(10) -- 28
			return ply:EmitSound(choke) -- 29
		elseif ply:HasOddity(ODDITY_SKUMBORN) then -- 30
			ply:SetHealth(math.min(ply:Health() + 5, ply:GetMaxHealth())) -- 31
			return ply:EmitSound(gulp) -- 32
		else -- 34
			ply:AddDespair(10) -- 34
			ply:TakeDamage(5) -- 35
			return ply:EmitSound(gulp) -- 36
		end -- 26
	end -- 36
end -- 20
return hook.Add("KeyPress", "evilrp_drink_water", drink_water) -- 38
