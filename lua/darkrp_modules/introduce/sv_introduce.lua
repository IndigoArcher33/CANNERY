-- [yue]: darkrp_modules\introduce\sv_introduce.yue
util.AddNetworkString("evilrp_introduce") -- 4
local INTRODUCE_RANGE = 256 -- 6
local INTRODUCE_COOLDOWN = 1 -- 7
local INTRODUCE_LINES = { -- 11
	"Name's %s.", -- 11
	"I'm %s.", -- 12
	"Hey. %s.", -- 13
	"Call me %s.", -- 14
	"They call me %s.", -- 15
	"%s. Pleasure, I'm sure.", -- 16
	"You can call me %s.", -- 17
	"I go by %s.", -- 18
	"%s. Don't wear it out.", -- 19
	"The name's %s. Remember it." -- 20
} -- 10
local INTRODUCE_GESTURES = { -- 25
	ACT_GMOD_GESTURE_WAVE, -- 25
	ACT_GMOD_GESTURE_BECON, -- 26
	ACT_GMOD_GESTURE_SALUTE -- 27
} -- 24
EvilRPIntroduceCD = function(ply) -- 31
	local ct = CurTime() -- 32
	if (ply.introduceCD or 0) > ct then -- 33
		return true -- 33
	end -- 33
	ply.introduceCD = ct + INTRODUCE_COOLDOWN -- 34
	return false -- 35
end -- 31
EvilRPIntroduceDo = function(ply, target) -- 37
	if ply == target then -- 38
		return -- 38
	end -- 38
	if not (ply:Alive() and target:Alive()) then -- 39
		return -- 39
	end -- 39
	if ply:GetPos():DistToSqr(target:GetPos()) > INTRODUCE_RANGE ^ 2 then -- 40
		return -- 40
	end -- 40
	ply:PlaySignal(INTRODUCE_GESTURES[math.random(#INTRODUCE_GESTURES)], true) -- 41
	local name = ply:Nick() -- 42
	local line = INTRODUCE_LINES[math.random(#INTRODUCE_LINES)] -- 43
	ply:Say(line:format(name)) -- 44
	net.Start("evilrp_introduce") -- 45
	net.WriteEntity(ply) -- 46
	net.Send(target) -- 47
	return hook.Run("EvilRPIntroduced", ply, target) -- 48
end -- 37
net.Receive("evilrp_introduce", function(len, ply) -- 50
	if EvilRPIntroduceCD(ply) then -- 51
		return -- 51
	end -- 51
	local target = net.ReadEntity() -- 52
	if not (IsValid(target) and target:IsPlayer()) then -- 53
		return -- 53
	end -- 53
	return EvilRPIntroduceDo(ply, target) -- 54
end) -- 50
return print("[evilrp_introduce] sv loaded") -- 56
