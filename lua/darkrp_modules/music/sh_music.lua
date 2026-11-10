-- [yue]: darkrp_modules\music\sh_music.yue
AMBIENCE_COOLDOWN = AMBIENCE_COOLDOWN or 0 -- 2
MUSIC = { -- 6
	songs = { -- 7
		living = { -- 9
			{ -- 9
				name = "eclipsing", -- 9
				artist = "box", -- 10
				path = "dysphoria/music/idle/box/eclipsing.ogg", -- 11
				duration = (60 * 10) + 9 -- 12
			}, -- 9
			{ -- 13
				name = "lucidity", -- 13
				artist = "box", -- 14
				path = "dysphoria/music/idle/box/lucidity.ogg", -- 15
				duration = (60 * 1) + 1 -- 16
			}, -- 13
			{ -- 17
				name = "post awareness horrors", -- 17
				artist = "box", -- 18
				path = "dysphoria/music/idle/box/postawarenesshorrors.ogg", -- 19
				duration = (60 * 1) + 44 -- 20
			}, -- 17
			{ -- 21
				name = "sun sinks", -- 21
				artist = "box", -- 22
				path = "dysphoria/music/idle/box/sunsinks.ogg", -- 23
				duration = (60 * 1) + 32 -- 24
			}, -- 21
			{ -- 25
				name = "traipsing about although decline looms", -- 25
				artist = "box", -- 26
				path = "dysphoria/music/idle/box/traipsing.ogg", -- 27
				duration = (60 * 2) + 26 -- 28
			} -- 25
		}, -- 7
		dead = { -- 30
			{ -- 30
				name = "Ghost", -- 30
				artist = "Amanita", -- 31
				path = "placenta/music/ghost.ogg", -- 32
				duration = 114 -- 33
			} -- 30
		}, -- 29
		menu = { -- 35
			{ -- 35
				name = "Bleed Me An Ocean", -- 35
				artist = "Acid Bath", -- 36
				path = "dysphoria/music/bleedmeanocean_demo.wav", -- 37
				duration = 481 -- 38
			} -- 35
		}, -- 34
		autostitcher = { -- 40
			{ -- 40
				name = "White Awakening (Cable Hogue Soundtrack, #1)", -- 40
				artist = "Les Rallizes Dénudés", -- 41
				path = "dysphoria/music/whitewaking/cablehogue1.ogg", -- 42
				duration = 319 -- 43
			}, -- 40
			{ -- 44
				name = "White Awakening (Cable Hogue Soundtrack, #2)", -- 44
				artist = "Les Rallizes Dénudés", -- 45
				path = "dysphoria/music/whitewaking/cablehogue2.ogg", -- 46
				duration = 400 -- 47
			}, -- 44
			{ -- 48
				name = "White Awakening (December's Black Children)", -- 48
				artist = "Les Rallizes Dénudés", -- 49
				path = "dysphoria/music/whitewaking/december.ogg", -- 50
				duration = 297 -- 51
			}, -- 48
			{ -- 52
				name = "White Awakening (Double Heads, Live)", -- 52
				artist = "Les Rallizes Dénudés", -- 53
				path = "dysphoria/music/whitewaking/doubleheads.ogg", -- 54
				duration = 382 -- 55
			}, -- 52
			{ -- 56
				name = "White Awakening (Great White Wonder)", -- 56
				artist = "Les Rallizes Dénudés", -- 57
				path = "dysphoria/music/whitewaking/greatwhitewonder.ogg", -- 58
				duration = 335 -- 59
			}, -- 56
			{ -- 60
				name = "White Awakening (Live at Housei University)", -- 60
				artist = "Les Rallizes Dénudés", -- 61
				path = "dysphoria/music/whitewaking/housei.ogg", -- 62
				duration = 502 -- 63
			}, -- 60
			{ -- 64
				name = "White Awakening (Live 1972)", -- 64
				artist = "Les Rallizes Dénudés", -- 65
				path = "dysphoria/music/whitewaking/live72.ogg", -- 66
				duration = 388 -- 67
			}, -- 64
			{ -- 68
				name = "White Awakening (Double Heads, Mars Studio)", -- 68
				artist = "Les Rallizes Dénudés", -- 69
				path = "dysphoria/music/whitewaking/marsstudiodoubleheads.ogg", -- 70
				duration = 398 -- 71
			}, -- 68
			{ -- 72
				name = "White Awakening (Naked Diza Star)", -- 72
				artist = "Les Rallizes Dénudés", -- 73
				path = "dysphoria/music/whitewaking/nakeddizastar.ogg", -- 74
				duration = 353 -- 75
			}, -- 72
			{ -- 76
				name = "White Awakening (Live at Meguro Rokumeikan, 1983)", -- 76
				artist = "Les Rallizes Dénudés", -- 77
				path = "dysphoria/music/whitewaking/rokumeikan83.ogg", -- 78
				duration = 661 -- 79
			}, -- 76
			{ -- 80
				name = "White Awakening (Live at Meguro Rokumeikan, Aug. 1984)", -- 80
				artist = "Les Rallizes Dénudés", -- 81
				path = "dysphoria/music/whitewaking/rokumeikan84.ogg", -- 82
				duration = 653 -- 83
			}, -- 80
			{ -- 84
				name = "White Awakening (Live at Meguro Rokumeikan, Apr. 1984)", -- 84
				artist = "Les Rallizes Dénudés", -- 85
				path = "dysphoria/music/whitewaking/rokumeikan84april.ogg", -- 86
				duration = 610 -- 87
			}, -- 84
			{ -- 88
				name = "White Awakening (Live at Meguro Rokumeikan, 1987)", -- 88
				artist = "Les Rallizes Dénudés", -- 89
				path = "dysphoria/music/whitewaking/rokumeikan87.ogg", -- 90
				duration = 437 -- 91
			}, -- 88
			{ -- 92
				name = "White Awakening (Studio and Soundboard, '73-77)", -- 92
				artist = "Les Rallizes Dénudés", -- 93
				path = "dysphoria/music/whitewaking/soundboard7377.ogg", -- 94
				duration = 301 -- 95
			}, -- 92
			{ -- 96
				name = "White Awakening (The OZ Tapes)", -- 96
				artist = "Les Rallizes Dénudés", -- 97
				path = "dysphoria/music/whitewaking/theoztapes.ogg", -- 98
				duration = 231 -- 99
			}, -- 96
			{ -- 100
				name = "White Awakening (Christmas Eve, 1994)", -- 100
				artist = "Les Rallizes Dénudés", -- 101
				path = "dysphoria/music/whitewaking/xmaseve94.ogg", -- 102
				duration = 584 -- 103
			}, -- 100
			{ -- 104
				name = "White Awakening (Live at Yaneura Shibuya, 1976)", -- 104
				artist = "Les Rallizes Dénudés", -- 105
				path = "dysphoria/music/whitewaking/yaneura76.ogg", -- 106
				duration = 283 -- 107
			}, -- 104
			{ -- 108
				name = "White Awakening (Live at Yaneura Shibuya, June 1979)", -- 108
				artist = "Les Rallizes Dénudés", -- 109
				path = "dysphoria/music/whitewaking/yaneura79.ogg", -- 110
				duration = 293 -- 111
			}, -- 108
			{ -- 112
				name = "White Awakening (Live at Yaneura Shibuya, April 1979)", -- 112
				artist = "Les Rallizes Dénudés", -- 113
				path = "dysphoria/music/whitewaking/yaneura79april.ogg", -- 114
				duration = 284 -- 115
			}, -- 112
			{ -- 116
				name = "White Awakening (Live at Yaneura Shibuya, 1980)", -- 116
				artist = "Les Rallizes Dénudés", -- 117
				path = "dysphoria/music/whitewaking/yaneura80.ogg", -- 118
				duration = 515 -- 119
			}, -- 116
			{ -- 120
				name = "White Awakening/Enter The Mirror (Live at Yaneura Shibuya, 1981)", -- 120
				artist = "Les Rallizes Dénudés", -- 121
				path = "dysphoria/music/whitewaking/yaneura81.ogg", -- 122
				duration = 482 -- 123
			} -- 120
		} -- 39
	}, -- 6
	Reset = function(self) -- 127
		if IsValid(AMBIENCE) then -- 128
			AMBIENCE:Stop() -- 128
		end -- 128
		AMBIENCE = nil -- 129
		AMBIENCE_COOLDOWN = CurTime() + 10 -- 130
		return self:CreateAmbient() -- 131
	end, -- 127
	CreateAmbient = function(self) -- 133
		local vol = 0.666 -- 134
		local songs = self.songs.living -- 135
		local lp = LocalPlayer() -- 136
		if not IsValid(lp) then -- 137
			return -- 137
		end -- 137
		local autostitcher = lp:GetNWEntity("evilrp_autostitcher", NULL) -- 138
		if IsValid(autostitcher) and autostitcher:GetPatient() == lp then -- 139
			songs = self.songs.autostitcher -- 140
		end -- 139
		if (not lp.Team) or lp:Team() == TEAM_GHOST then -- 141
			songs = self.songs.dead -- 142
		end -- 141
		if lp.InMainMenu then -- 143
			songs = self.songs.menu -- 144
		end -- 143
		local song = songs[math.random(1, #songs)] -- 146
		local path, duration = song.path, song.duration -- 147
		return sound.PlayFile("sound/" .. tostring(song.path), "noblock", function(amb) -- 148
			if IsValid(amb) then -- 149
				if IsValid(AMBIENCE) then -- 150
					AMBIENCE:Stop() -- 150
				end -- 150
				amb:SetVolume(vol) -- 152
				amb:Play() -- 153
				AMBIENCE = amb -- 154
				MsgC(Color(150, 150, 150), "Now playing ", Color(150, 220, 0), song.name, Color(150, 150, 150), ", by ", Color(150, 0, 150), song.artist, Color(150, 150, 150), "...\n") -- 156
				AMBIENCE_COOLDOWN = CurTime() + duration + math.random(6, 666) -- 167
			end -- 149
		end) -- 167
	end -- 133
} -- 5
if SERVER then -- 169
	util.AddNetworkString("evilrp_music_start") -- 170
	hook.Add("PlayerSpawn", "evilrp_music", function(ply) -- 171
		net.Start("evilrp_music_start") -- 172
		return net.Send(ply) -- 173
	end) -- 171
else -- 175
	net.Receive("evilrp_music_start", function(len, ply) -- 175
		if not timer.Exists("evilrp_ambient_music") then -- 176
			return timer.Create("evilrp_ambient_music", 5, 0, function() -- 177
				if AMBIENCE_COOLDOWN > CurTime() then -- 178
					return -- 178
				end -- 178
				return MUSIC:CreateAmbient() -- 179
			end) -- 179
		end -- 176
	end) -- 175
end -- 169
if CLIENT then -- 181
	if not table.IsEmpty(MUSIC.songs) then -- 182
		local _list_0 = MUSIC.songs -- 183
		for _index_0 = 1, #_list_0 do -- 183
			local data = _list_0[_index_0] -- 183
			util.PrecacheSound(data.path) -- 183
		end -- 183
	end -- 182
	local reset_music -- 184
	reset_music = function(ply) -- 184
		if IsValid(AMBIENCE) then -- 185
			AMBIENCE:Stop() -- 185
		end -- 185
		AMBIENCE_COOLDOWN = CurTime() -- 186
		return -- 187
	end -- 184
	return hook.Add("OnPlayerChangedTeam", "evilrp_reset_music", reset_music) -- 188
end -- 181
