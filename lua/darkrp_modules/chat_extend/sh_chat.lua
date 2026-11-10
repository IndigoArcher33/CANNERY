-- [yue]: darkrp_modules\chat_extend\sh_chat.yue
TAB_LOOC = 2 ^ 1 -- 1
TAB_OOC = 2 ^ 2 -- 2
TAB_IC = 2 ^ 3 -- 3
TAB_ADMIN = 2 ^ 4 -- 4
TAB_PM = 2 ^ 5 -- 5
TAB_RADIO = 2 ^ 6 -- 6
local meta = FindMetaTable("Player") -- 8
local speech_gestures = { -- 11
	"Gesture01", -- 11
	"Gesture05", -- 12
	"Gesture05NP", -- 13
	"Gesture06", -- 14
	"Gesture06NP", -- 15
	"Gesture07", -- 16
	"Gesture13", -- 17
	"E_g_shrug", -- 18
	"G_medurgent_mid", -- 19
	"G_righthandroll", -- 20
	"G_righthandheavy", -- 21
	"g_palm_out_l", -- 22
	"g_palm_out_high_l" -- 23
} -- 10
local speech_gestures_weapon = { -- 26
	"g_rifle_lhand", -- 26
	"g_rifle_lhand_low", -- 27
	"bg_accentup", -- 28
	"bg_up_l", -- 29
	"bg_up_r", -- 30
	"g_palm_out_high_l", -- 31
	"g_palm_up_high_l" -- 32
} -- 25
local nonweapon_holdtypes = { -- 35
	"camera", -- 35
	"duel", -- 36
	"knife", -- 37
	"melee", -- 38
	"melee2", -- 39
	"physgun", -- 40
	"slam", -- 41
	"normal", -- 42
	"grenade", -- 43
	"fist" -- 44
} -- 34
local nonweapon_holdtypes_array = { } -- 46
for _index_0 = 1, #nonweapon_holdtypes do -- 47
	local ht = nonweapon_holdtypes[_index_0] -- 47
	nonweapon_holdtypes_array[ht] = true -- 47
end -- 47
local speech_gesture_chance = 50 -- 49
local speech_gesture_cooldown = 5 -- 50
for k, v in pairs({ -- 53
	SpeechGesture = function(self) -- 53
		local ct = CurTime() -- 54
		self.next_speech_gesture = self.next_speech_gesture or ct -- 55
		if not (math.random(1, 100) <= speech_gesture_chance) then -- 56
			return -- 56
		end -- 56
		if not (ct >= self.next_speech_gesture) then -- 57
			return -- 57
		end -- 57
		self.next_speech_gesture = ct + speech_gesture_cooldown -- 58
		local wep = self:GetActiveWeapon() -- 59
		local ht = "normal" -- 60
		if wep and IsValid(wep) then -- 61
			ht = wep:GetHoldType() -- 62
		end -- 61
		local anims = speech_gestures_weapon -- 63
		if nonweapon_holdtypes_array[ht] then -- 64
			anims = speech_gestures -- 64
		end -- 64
		local gest = anims[math.random(1, #anims)] -- 65
		return self:PlaySignal(gest, true) -- 66
	end, -- 53
	PlaySpeechSound = function(self, text, lvl) -- 67
		if lvl == nil then -- 67
			lvl = SNDLVL_65DB -- 67
		end -- 67
		local jt = self:getJobTable() -- 68
		local snd -- 69
		local sounds = jt.speech_sounds -- 70
		if self:HasOddity(ODDITY_SKUMBORN) then -- 72
			do -- 73
				local _accum_0 = { } -- 73
				local _len_0 = 1 -- 73
				for i = 1, 3 do -- 73
					_accum_0[_len_0] = "npc/stalker/stalker_pain" .. tostring(i) .. ".wav" -- 73
					_len_0 = _len_0 + 1 -- 73
				end -- 73
				sounds = _accum_0 -- 73
			end -- 73
		end -- 72
		if sounds then -- 74
			if type(sounds) == "function" then -- 75
				sounds = sounds(self) -- 75
			end -- 75
			do -- 76
				local _exp_0 = type(sounds) -- 76
				if "string" == _exp_0 then -- 77
					snd = sounds -- 78
				elseif "table" == _exp_0 then -- 79
					snd = sounds[math.random(1, #sounds)] -- 80
				end -- 80
			end -- 80
		end -- 74
		self:SpeechGesture() -- 81
		self.speech_sound = CreateSound(self, snd) -- 82
		local _with_0 = self.speech_sound -- 83
		local pitch -- 84
		if jt.speech_pitch then -- 85
			do -- 86
				local _exp_0 = type(jt.speech_pitch) -- 86
				if "table" == _exp_0 then -- 87
					pitch = math.random(jt.speech_pitch[1], jt.speech_pitch[2]) -- 88
				elseif "number" == _exp_0 then -- 89
					pitch = jt.speech_pitch -- 90
				else -- 92
					pitch = math.random(85, 115) -- 92
				end -- 92
			end -- 92
		else -- 94
			pitch = math.random(85, 115) -- 94
		end -- 85
		_with_0:PlayEx(0.8, pitch) -- 95
		return _with_0 -- 83
	end -- 67
}) do -- 96
	meta[k] = v -- 52
end -- 52
