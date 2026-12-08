Obj_Slot = 0x0C
Keypress = 0
Keytarget = 1

ObjFacing = {}
ObjFacing[1] = {"Up", 0x00}
ObjFacing[2] = {"Up & Right", 0x20}
ObjFacing[3] = {"Right", 0x40}
ObjFacing[4] = {"Down & Right", 0x60}
ObjFacing[5] = {"Down", 0x80}
ObjFacing[6] = {"Down & Left", 0xA0}
ObjFacing[7] = {"Left", 0xC0}
ObjFacing[8] = {"Up & Left", 0xE0}

CopyAbilities = {}
CopyAbilities[1] = {"cutter", 0x01}
CopyAbilities[2] = {"beam", 0x02}
CopyAbilities[3] = {"yo-yo", 0x03}
CopyAbilities[4] = {"ninja", 0x04}
CopyAbilities[5] = {"wing", 0x05}
CopyAbilities[6] = {"fighter", 0x06}
CopyAbilities[7] = {"jet", 0x07}
CopyAbilities[8] = {"sword", 0x08}
CopyAbilities[9] = {"fire", 0x09}
CopyAbilities[10] = {"stone", 0x0A}
CopyAbilities[11] = {"bomb", 0x0B}
CopyAbilities[12] = {"plasma", 0x0C}
CopyAbilities[13] = {"wheel", 0x0D}
CopyAbilities[14] = {"ice", 0x0E}
CopyAbilities[15] = {"mirror", 0x0F}
CopyAbilities[16] = {"copy", 0x10}
CopyAbilities[17] = {"suplex", 0x11}
CopyAbilities[18] = {"hammer", 0x12}
CopyAbilities[19] = {"parasol", 0x13}
CopyAbilities[20] = {"mike", 0x14}
CopyAbilities[21] = {"sleep", 0x15}
CopyAbilities[22] = {"paint", 0x16}
CopyAbilities[23] = {"cook", 0x17}
CopyAbilities[24] = {"crash", 0x18}

--[[
ObjCategories[1] = { "kirby", 0x02, 0x04 }
ObjCategories[2] = { "helper", 0x04, 0x06 } --double check this
ObjCategories[3] = { "helper item", 0x06, 0x08 } --double check this
ObjCategories[4] = { "kirby projectiles", 0x06, 0x0D } --double check this
ObjCategories[5] = { "enemies", 0x18, 0x40 }
ObjCategories[6] = { "bosses", 0x18, 0x40 }
ObjCategories[7] = { "enemy projectiles", 0x18, 0x40 }
--ObjCategories[8] = { "ui?", 0x10, 0x30 }
ObjCategories[8] = { "decorative particles", 0x40, 0x7A }
]]--

EnemyProjectiles = {}
EnemyProjectiles[1] = { "feather", 0x0A }
EnemyProjectiles[2] = { "jr. bomb", 0x12 }
EnemyProjectiles[3] = { "knuckle punch", 0x17 }
EnemyProjectiles[4] = { "sr. bomb", 0x22 }
EnemyProjectiles[5] = { "lobster flame", 0x35 }
EnemyProjectiles[6] = { "mini lobster", 0x36 }
EnemyProjectiles[7] = { "paint blobby", 0x37 }

Enemies = {}
Enemies[1] = { "waddle dee", 0x01 }
Enemies[2] = { "waddle doo", 0x02 }
Enemies[3] = { "sir kibbles", 0x03 }
Enemies[4] = { "noddy", 0x04 }
Enemies[5] = { "bomber", 0x05 }
Enemies[6] = { "cappy", 0x06 }
Enemies[7] = { "waddle dee (arena)", 0x07 }
Enemies[8] = { "gator", 0x08 }
Enemies[9] = { "bio spark", 0x09 }
Enemies[10] = { "bronto burt", 0x0A }
Enemies[11] = { "capsule j", 0x0B }
Enemies[12] = { "burnin' leo", 0x0C }
Enemies[13] = { "gordo", 0x0D }
Enemies[14] = { "gim", 0x0E }
Enemies[15] = { "wheelie", 0x0F }
Enemies[16] = { "jungle bomb", 0x10 }
Enemies[17] = { "lovely", 0x11 }
Enemies[18] = { "knuckle joe", 0x12 }
Enemies[19] = { "poppy bros jr.", 0x13 }
Enemies[20] = { "grizzo", 0x14 }
Enemies[21] = { "shotzo", 0x15 }
Enemies[22] = { "broom hatter", 0x16 }
Enemies[23] = { "kabu", 0x17 }
Enemies[24] = { "scarfy", 0x18 } --31: sit still
--Enemies[25] --0x19
Enemies[26] = { "twizzy", 0x1A }
Enemies[27] = { "tookey", 0x1B }
Enemies[28] = { "blooper", 0x1C }
Enemies[29] = { "glunk", 0x1D }
Enemies[30] = { "slippy", 0x1E }
Enemies[31] = { "squishy", 0x1F }
Enemies[32] = { "blade knight", 0x20 }
Enemies[33] = { "dacooga (blue nova missile)", 0x21 }
Enemies[34] = { "axe knight", 0x22 }
Enemies[35] = { "trident knight", 0x23 }
Enemies[36] = { "javelin knight", 0x24 }
Enemies[37] = { "mace knight", 0x25 }
Enemies[38] = { "birdon", 0x26 }
Enemies[39] = { "plasma wisp", 0x27 }
Enemies[40] = { "rocky", 0x28 }
Enemies[41] = { "chilly", 0x29 }
Enemies[42] = { "smirror", 0x2A }
Enemies[43] = { "walky", 0x2B }
Enemies[44] = { "t.a.c.", 0x2C }
Enemies[45] = { "magical sweeper", 0x2D }
Enemies[46] = { "moto shotzo", 0x2E }
Enemies[47] = { "laser ball", 0x2F }
Enemies[48] = { "bounder", 0x30 }
Enemies[49] = { "hanging waddle dee", 0x31 }
Enemies[50] = { "hanging waddle doo", 0x32 }
Enemies[51] = { "parasol", 0x33 }
Enemies[52] = { "parasol waddle dee", 0x34 }
Enemies[53] = { "parasol waddle doo", 0x35 }
Enemies[54] = { "parasol shotzo", 0x36 } --unused enemy?
Enemies[55] = { "coconut", 0x37 }
Enemies[56] = { "pata (blue nova disk)", 0x38 }
Enemies[57] = { "poppy bros jr. (bomb)", 0x39 }
Enemies[58] = { "poppy bros jr. (boomerang)", 0x3A }
Enemies[59] = { "volm (red nova enemies)", 0x3B }
Enemies[60] = { "iron mam (dyna blade)", 0x3C }
--Enemies[61] --0x3D
Enemies[62] = { "block dispenser (single)?", 0x3E }
--Enemies[63] --0x3F
Enemies[64] = { "midboss spawner", 0x40 }
Enemies[65] = { "iron mam", 0x41 }
Enemies[66] = { "jukid", 0x42 }
Enemies[67] = { "poppy bros sr.", 0x43 }
Enemies[68] = { "chef kawasaki", 0x44 }
Enemies[69] = { "mr. frosty", 0x45 }
Enemies[70] = { "bonkers", 0x46 }
Enemies[71] = { "buggzy", 0x47 }
--Enemies[72] --0x48
--Enemies[73] --0x49
--Enemies[74] --0x4A
--Enemies[75] --0x4B
--Enemies[76] --0x4C
--Enemies[77] --0x4D
--Enemies[78] --0x4E
--Enemies[79] --0x4F
Enemies[80] = { "whispy woods", 0x50 }
Enemies[81] = { "lololo & lalala", 0x51 }
Enemies[82] = { "kracko jr.", 0x52 }
Enemies[83] = { "kracko", 0x53 }
Enemies[84] = { "king dedede", 0x54 }
Enemies[85] = { "dyna blade", 0x55 }
Enemies[86] = { "fatty whale", 0x56 }
Enemies[87] = { "chameleo arm", 0x57 }
Enemies[88] = { "wham bam rock", 0x58 }
Enemies[89] = { "reactor", 0x59 }
Enemies[90] = { "meta knight", 0x5A }
Enemies[91] = { "flying meta knight", 0x5B }
Enemies[92] = { "twin woods", 0x5C }
Enemies[93] = { "battle windows", 0x5D }
Enemies[94] = { "combo cannon", 0x5E }
Enemies[95] = { "heavy lobster", 0x5F }
Enemies[96] = { "heart of nova", 0x60 }
Enemies[97] = { "marx", 0x61 }
--Enemies[98] --0x62
--Enemies[99] --0x63
--Enemies[100] -- 0x64
Enemies[101] = { "king dedede (gourmet race)", 0x65 }
--Enemies[102] --0x66
--Enemies[103] --0x67
Enemies[104] = { "midboss arena 1 (4 battles)", 0x68 }
Enemies[105] = { "midboss arena 2 (3 battles)", 0x69 }
Enemies[106] = { "food (gourmet race tutorial)", 0x6A }
Enemies[107] = { "food (tutorial candy)", 0x6B }
Enemies[108] = { "food (tutorial sushi)", 0x6C }
Enemies[109] = { "waddle dee (tutorial)", 0x6D }
Enemies[110] = { "waddle doo (tutorial)", 0x6E }
--Enemies[111] --0x6F
--Enemies[112] --0x70
--Enemies[113] --0x71
Enemies[114] = { "star door frame", 0x72 } --00: regular frame, 10: save room frame
Enemies[115] = { "clear star", 0x73 }
--Enemies[116] --0x74
Enemies[117] = { "warp star", 0x75 }
Enemies[118] = { "warp star (arrival)", 0x76 }
Enemies[119] = { "autoscroll trigger", 0x77 }
Enemies[120] = { "minecart", 0x78 }
Enemies[121] = { "warp cannon", 0x79 }
Enemies[122] = { "automatic cannon", 0x7A }
Enemies[123] = { "fuse", 0x7B }
Enemies[124] = { "catapult", 0x7C }
Enemies[125] = { "spring", 0x7D }
Enemies[126] = { "scroll limit", 0x7E }
--Enemies[127] --0x7F
Enemies[128] = { "1up (floating)", 0x80 }
Enemies[129] = { "invincibility candy (floating)", 0x81 }
Enemies[130] = { "maximum tomato (floating)", 0x82 }
Enemies[131] = { "food 1 (floating)", 0x83 }
Enemies[132] = { "food 2 (floating)", 0x84 }
Enemies[133] = { "food 3 (floating)", 0x85 }
Enemies[134] = { "random food (falling)", 0x86 }
--Enemies[135] --0x87
Enemies[136] = { "1up (falling)", 0x88 }
Enemies[137] = { "invincibility candy (falling)", 0x89 }
Enemies[138] = { "maximum tomato (falling)", 0x8A }
Enemies[139] = { "food 1 (falling)", 0x8B }
Enemies[140] = { "food 2 (falling)", 0x8C }
Enemies[141] = { "food 3 (falling)", 0x8D }
--Enemies[142] --0x8E
Enemies[143] = { "maximum tomato (saveroom)", 0x8F }
Enemies[144] = { "copy source 1", 0x90 }
Enemies[145] = { "copy source 2", 0x91 }
Enemies[146] = { "random source essence", 0x92 }
--Enemies[147] --0x93
Enemies[148] = { "copy essence deluxe 1", 0x94 }
Enemies[149] = { "copy essence deluxe 2", 0x95 }
--Enemies[150] --0x96
--Enemies[151] --0x97
--Enemies[152] --0x98
Enemies[153] = { "fuse switch", 0x99 }
Enemies[154] = { "switch (destroy)", 0x9A }
Enemies[155] = { "switch (open)", 0x9B }
--Enemies[156] --0x9C
Enemies[157] = { "switch (sprite summon)", 0x9D }
Enemies[158] = { "switch (?)", 0x9E }
Enemies[159] = { "switch (?)", 0x9F }
Enemies[160] = { "goal cannnon", 0xA0 }
--Enemies[161] --0xA1
--Enemies[162] --0xA2
Enemies[163] = { "green greens cutscene", 0xA3 }
Enemies[164] = { "float islands cutscene", 0xA4 }
Enemies[165] = { "bubbly clouds cutscene", 0xA5 }
Enemies[166] = { "mt. dedede cutscene", 0xA6 }
--Enemies[167] --0xA7
Enemies[168] = { "warp star (milky way wishes map?)", 0xA8 }
--Enemies[169] --0xA9
Enemies[170] = { "spawn from cannon", 0xAA }
Enemies[171] = { "miniboss spawner", 0xAB }
Enemies[172] = { "waddle dee/knights spawner", 0xAC }
--Enemies[173] --0xAD
--Enemies[174] --0xAE
--Enemies[175] --0xAF
--Enemies[176] --0xB0
--Enemies[177] --0xB1
--Enemies[178] --0xB2
--Enemies[179] --0xB3
--Enemies[180] --0xB4
--Enemies[181] --0xB5
--Enemies[182] --0xB6
--Enemies[183] --0xB7
Enemies[184] = { "treasure chest (falling)", 0xB8 }
Enemies[185] = { "treasure chest (floating?)", 0xB9 }
Enemies[186] = { "save point", 0xBA }
--Enemies[187] --0xBB
Enemies[188] = { "conversation trigger", 0xBC }
Enemies[189] = { "meta conversation/special sprite", 0xBD }
--Enemies[190] --0xBE
--Enemies[191] --0xBF
Enemies[192] = { "starter waddle dee (gourmet race)", 0xC0 }
Enemies[193] = { "goal event or arrow sign", 0xC1 }
Enemies[194] = { "food 1 (gourmet race)", 0xC2 }
Enemies[195] = { "food 2 (gourmet race)", 0xC3 }
Enemies[196] = { "food 3 (gourmet race)", 0xC4 }
Enemies[197] = { "food 4 (gourmet race)", 0xC5 }
Enemies[198] = { "food 5 (gourmet race)", 0xC6 }
Enemies[199] = { "food 6 (gourmet race)", 0xC7 }
Enemies[200] = { "food 7 (gourmet race)", 0xC8 }
Enemies[201] = { "food 8 (gourmet race)", 0xC9 }
Enemies[202] = { "food 9 (gourmet race)", 0xCA }
Enemies[203] = { "food 10 (gourmet race)", 0xCB }
Enemies[204] = { "food 11 (gourmet race)", 0xCC }
Enemies[205] = { "food 12 (gourmet race)", 0xCD }
Enemies[206] = { "food 13 (gourmet race)", 0xCE }
Enemies[207] = { "food 14 (gourmet race)", 0xCF }
Enemies[208] = { "food 15 (gourmet race)", 0xD0 }
Enemies[209] = { "food 16 (gourmet race)", 0xD1 }
Enemies[210] = { "maximum tomato (gourmet race)", 0xD2 }
--Enemies[211] --0xD3
--Enemies[212] --0xD4
--Enemies[213] --0xD5
--Enemies[214] --0xD6
--Enemies[215] --0xD7
--Enemies[216] --0xD8
--Enemies[217] --0xD9
--Enemies[218] --0xDA
--Enemies[219] --0xDB
--Enemies[220] --0xDC
--Enemies[221] --0xDD
--Enemies[222] --0xDE
--Enemies[223] --0xDF
--Enemies[224] --0xE0
--Enemies[225] --0xE1
--Enemies[226] --0xE2
--Enemies[227] --0xE3
--Enemies[228] --0xE4
--Enemies[229] --0xE5
--Enemies[230] --0xE6
--Enemies[231] --0xE7
--Enemies[232] --0xE8
--Enemies[233] --0xE9
--Enemies[234] --0xEA
--Enemies[235] --0xEB
--Enemies[236] --0xEC
--Enemies[237] --0xED
--Enemies[238] --0xEE
--Enemies[239] --0xEF
Enemies[240] = { "wooden stake", 0xF0 }
Enemies[241] = { "trapdoor", 0xF1 }
Enemies[242] = { "candle", 0xF2 }
Enemies[243] = { "block spawner", 0xF3 }
Enemies[244] = { "moving platform", 0xF4 }
Enemies[245] = { "string platform", 0xF5 }
Enemies[246] = { "elevator", 0xF6 }
--Enemies[247] --0xF7
--Enemies[248] --0xF8
--Enemies[249] --0xF9
--Enemies[250] --0xFA
--Enemies[251] --0xFB
--Enemies[252] --0xFC
--Enemies[253] --0xFD
--Enemies[254] --0xFE
Enemies[255] = { "sprite end judgement", 0xFF }

ObjCategories = {}
ObjCategories[1] = { "inactive", 0xFFFF }
ObjCategories[2] = { "kirby", 0x01 }
ObjCategories[3] = { "helper", 0x02 }
ObjCategories[4] = { "helper spawn", 0x03 }
ObjCategories[5] = { "kirby projectile", 0x05 }
ObjCategories[6] = { "enemy", 0x09, Enemies }
ObjCategories[7] = { "enemy projectile", 0x0B, EnemyProjectiles }
ObjCategories[8] = { "warp star", 0x0D }
ObjCategories[9] = { "selector", 0x11 }
ObjCategories[10] = { "menu?", 0x00 }

function printInfo()

	TempActive = 0xFFFF

	if emu.isKeyPressed("Page Up") then
		if Keypress == 0 and Obj_Slot > 0x00 then
			while TempActive == 0xFFFF and Obj_Slot > 0x00 do
				Obj_Slot = Obj_Slot - 0x01
				TempActive = emu.read16( 0x00623C + (Obj_Slot*0x02), Memory )
				if TempActive ~= 0xFFFF then
					break
				end
			end
		end
		Keypress = Keypress + .1
		if Keypress >= Keytarget then
			Keypress = 0
			Keytarget = Keytarget - (Keytarget/10) 
		end		
	elseif emu.isKeyPressed("Page Down") then
		if Keypress == 0 and Obj_Slot < 0x3C then
			while TempActive == 0xFFFF and Obj_Slot < 0x3C do
				Obj_Slot = Obj_Slot + 0x01
				TempActive = emu.read16( 0x00623C + (Obj_Slot*0x02), Memory )
				if TempActive ~= 0xFFFF then
					break
				end			
			end
		end
		Keypress = Keypress + .1
		if Keypress >= Keytarget then
			Keypress = 0
			Keytarget = Keytarget - (Keytarget/10) 
		end		
	elseif emu.isKeyPressed(",") then
		if Keypress == 0 and Obj_Slot > 0x00 then
			Obj_Slot = Obj_Slot - 0x01
		end
		Keypress = Keypress + .1
		if Keypress >= Keytarget then
			Keypress = 0
			Keytarget = Keytarget - (Keytarget/10) 
		end
	elseif emu.isKeyPressed(".") then
		if Keypress == 0 and Obj_Slot < 0x3C then
			Obj_Slot = Obj_Slot + 0x01
		end
		Keypress = Keypress + .1
		if Keypress >= Keytarget then
			Keypress = 0
			Keytarget = Keytarget - (Keytarget/10)
		end		
	else 
		Keypress = 0
		Keytarget = 1
	end
	
	ByteObj_Slot = Obj_Slot*0x02

	--[[
	CurrentCat = "/"
	MatchedCat = false
	for key,value in ipairs(ObjCategories) do
		if ByteObj_Slot >= value[2] and ByteObj_Slot < value[3] then
			MatchedCat = true
			CurrentCat = CurrentCat .. value[1] .. "/"
		end
	end
	
	if not MatchedCat then
		CurrentCat = ""
	end
	]]--

	VAR0 = emu.read( 0x006D56 + ByteObj_Slot + 0x01, Memory )
	VAR0Display = string.format("%02X", VAR0)
	
	CurrentCat = emu.read16( 0x00623C + ByteObj_Slot, Memory )	
	DisplayCat = string.format("%02X", CurrentCat)		

	--if CurrentCat == 0x09 then
	for key,value in pairs(ObjCategories) do
		if CurrentCat == value[2] then
			DisplayCat = string.upper(value[1])
			if value[3] then
				for keyB,valueB in pairs(value[3]) do
					if VAR0 == valueB[2] then
						VAR0Display = string.upper(valueB[1])
						break 
					end
				end
				break
			end
		end
	end
	--end
	
	Copy = emu.read( 0xD0426A + VAR0, Memory )
	CopyMatch = false
	
	for key,value in pairs(CopyAbilities) do
		if Copy == value[2] then
			CopyMatch = true
			Copy = value[1]
			break 
		end
	end	
	
	if not CopyMatch then
		Copy = string.format("%02X", Copy)
	end
	
	VAR1 = emu.read( 0x006DD0 + (ByteObj_Slot+0x01), Memory )

	for key,value in pairs(ObjFacing) do
		if VAR1 == value[2] then
			VAR1 = value[1]
			break 
		end
	end
	
	Memory = emu.memType.sa1Memory
	ObjProperties = {}
	ObjProperties[1] = { "[" .. string.format("%02X", Obj_Slot ) .. "] ", DisplayCat .. " | " .. "Type: " .. VAR0Display .. " (" .. string.format("%02X", emu.read( 0x006D56 + ByteObj_Slot, Memory ) ) .. ")" }
	ObjProperties[2] = { "", "HP: " .. emu.read16( 0x0077CE + ByteObj_Slot, Memory, true ) .. "/" .. emu.read16( 0xD040AA + (VAR0*0x02), Memory, true ) .. " Score: " .. emu.read16( 0xD0418A + (VAR0*0x02), Memory )  .. " Copy: " .. string.upper(Copy) }	
	ObjProperties[3] = { "", "X: " .. emu.read16( 0x006986 + ByteObj_Slot, Memory ) .. " Y: " .. emu.read16( 0x006A00 + ByteObj_Slot, Memory )}
	ObjProperties[4] = { "Speed ", "X: " .. emu.read16( 0x006B6E + ByteObj_Slot, Memory, true ) .. " Y: " .. emu.read16( 0x006BE8 + ByteObj_Slot, Memory, true ) }
	ObjProperties[5] = { "Spritemap: ", string.format("%02X", emu.read16( 0x0065B0 + ByteObj_Slot, Memory ) ) .. string.format("%04X", emu.read16( 0x006536 + ByteObj_Slot, Memory ) ) }
	ObjProperties[6] = { "Pose: ", string.format("%02X", emu.read16( 0x006436 + ByteObj_Slot, Memory ) ) }
	ObjProperties[7] = { "Z Layer: ", string.format("%02X", emu.read16( 0x0064B6 + ByteObj_Slot, Memory ) ) }
	ObjProperties[8] = { "TickCallback: ", string.format("%02X", emu.read16( 0x0063B6 + ByteObj_Slot, Memory ) ) .. string.format("%04X", emu.read16( 0x00633C + ByteObj_Slot, Memory ) ) }
	ObjProperties[9] = { "TickLoop: ", string.format("%04X", emu.read16( 0x0066AA + ByteObj_Slot, Memory ) ) }
	ObjProperties[10] = { "Script: ", "(" .. string.format("%02X", emu.read( 0x006818 + ByteObj_Slot + 0x01, Memory ) ) .. ") " .. string.format("%02X", emu.read( 0x006818 + ByteObj_Slot, Memory ) ) .. string.format("%04X", emu.read16( 0x00679E + ByteObj_Slot, Memory ) )}
	ObjProperties[11] = { "ScriptTimer: ", string.format("%02X", emu.read16( 0x006724 + ByteObj_Slot, Memory ) ) }
	ObjProperties[12] = { "Facing: ", VAR1 }
	ObjProperties[13] = { "V2: ", string.format("%02X", emu.read16( 0x006E4A + ByteObj_Slot, Memory ) ) }
	ObjProperties[14] = { "V3: ", string.format("%02X", emu.read16( 0x006EC4 + ByteObj_Slot, Memory ) ) }
	ObjProperties[15] = { "V4: ", string.format("%02X", emu.read16( 0x006F3E + ByteObj_Slot, Memory ) ) }
	ObjProperties[16] = { "V5: ", string.format("%02X", emu.read16( 0x006FB8 + ByteObj_Slot, Memory ) ) }
	ObjProperties[17] = { "V6: ", string.format("%02X", emu.read16( 0x007032 + ByteObj_Slot, Memory ) ) }
	ObjProperties[18] = { "V7: ", string.format("%02X", emu.read16( 0x0070AC + ByteObj_Slot, Memory ) ) }
	ObjProperties[19] = { "V8: ", string.format("%02X", emu.read16( 0x007126 + ByteObj_Slot, Memory ) ) }
	ObjProperties[20] = { "V9: ", string.format("%02X", emu.read16( 0x0071A0 + ByteObj_Slot, Memory ) ) }
	ObjProperties[21] = { "Table60BC: ", string.format("%02X", emu.read16( 0x0060BC + ByteObj_Slot, Memory ) ) }
	ObjProperties[22] = { "Table613C: ", string.format("%02X", emu.read16( 0x00613C + ByteObj_Slot, Memory ) ) }
	ObjProperties[23] = { "Table61BC: ", string.format("%02X", emu.read16( 0x0061BC + ByteObj_Slot, Memory ) ) }
	ObjProperties[24] = { "Table62BC: ", string.format("%02X", emu.read16( 0x0062BC + ByteObj_Slot, Memory ) ) }
	
	
	Obj_String = ""

	for key,value in ipairs(ObjProperties) do
		Obj_String = Obj_String .. value[1] .. value[2] .. "\n"	
	end
	
	ObjActive = emu.read16( 0x00623C + ByteObj_Slot, Memory )
	TextColor = 0xFFFFFF
	
	if ObjActive == 0xFFFF then
		TextColor = 0x908a99
	end
	
	--emu.drawString(1,8,Obj_String,0x7F000000,0xFF000000)
	--emu.drawString(3,8,Obj_String,0x7F000000,0xFF000000)
	--emu.drawString(1,10,Obj_String,0x7F000000,0xFF000000)
	emu.drawString(2,9,Obj_String,0x7F000000,0xFF000000)
	
	--emu.drawString(2,8,Obj_String,0x7F000000,0xFF000000)
	emu.drawString(1,9,Obj_String,0x7F000000,0xFF000000)
	--emu.drawString(1,9,Obj_String,0x7F000000,0xFF000000)
	--emu.drawString(3,9,Obj_String,0x7F000000,0xFF000000)
	
	emu.drawString(1,8,Obj_String,TextColor,0xAF000000)

end

emu.addEventCallback(printInfo, emu.eventType.endFrame)

