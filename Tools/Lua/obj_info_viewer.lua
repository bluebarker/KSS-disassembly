-- get json file
local jsonUtils = require("json.utils")
local j = jsonUtils.j
local parseJson = jsonUtils.parseJson

-- write all the table data
-- parseJson assumes the key value pair is named "String" and "Value" respectively
-- additional parameters can be added by adding it to the function input
ObjFacing = parseJson(j.ObjFacing)
CopyAbilities = parseJson(j.CopyAbilities)
ObjCategories = parseJson(j.ObjCategories, "ObjTable")
EnemyProjectiles = parseJson(j.EnemyProjectiles)
Enemies = parseJson(j.Enemies)

-- ram
Obj_Category = tonumber(j.RAM.Obj_Category)
Obj_VAR0 = tonumber(j.RAM.VAR0)
Obj_VAR1 = tonumber(j.RAM.VAR1)
Obj_CopyAbilityTable = tonumber(j.RAM.ObjCopyAbilityTable)

-- default values
Obj_Slot = 0x01
Keypress = 0
Keytarget = 1

-- make every starting letter capital in a word
function capitalizeWords(str)
    return str:gsub("(%S+)", function(word)
        return word:sub(1, 1):upper() .. word:sub(2):lower()
    end)
end

function handleInput()
	-- find next active object
	-- shift left
	if emu.isKeyPressed("Page Up") then
		if Keypress == 0 and Obj_Slot > 0x00 then
			while TempActive == 0xFFFF and Obj_Slot > 0x00 do
				Obj_Slot = Obj_Slot - 0x01
				TempActive = emu.read16( Obj_Category + (Obj_Slot*0x02), Memory )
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
	-- shift right
	elseif emu.isKeyPressed("Page Down") then
		if Keypress == 0 and Obj_Slot < 0x3C then
			while TempActive == 0xFFFF and Obj_Slot < 0x3C do
				Obj_Slot = Obj_Slot + 0x01
				TempActive = emu.read16( Obj_Category + (Obj_Slot*0x02), Memory )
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
		
	-- shift to next object slot
	-- shift left
	elseif emu.isKeyPressed(",") then
		if Keypress == 0 and Obj_Slot > 0x00 then
			Obj_Slot = Obj_Slot - 0x01
		end
		Keypress = Keypress + .1
		if Keypress >= Keytarget then
			Keypress = 0
			Keytarget = Keytarget - (Keytarget/10) 
		end
	-- shift right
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
end

function getObjID()
	-- VAR0 is basically the "Object's ID"
	-- This value consists of two bytes
	VAR0 = emu.read( Obj_VAR0 + ByteObj_Slot + 0x01, Memory )
	VAR0Display = string.format("%02X", VAR0)
	
	-- The lower byte of Var0 is the objects "category"
	-- AKA what ActionScript script it starts with
	CurrentCat = emu.read16( Obj_Category + ByteObj_Slot, Memory )
	-- Display category as bytes by default
	DisplayCat = string.format("%02X", CurrentCat)

	for _, row in ipairs(ObjCategories) do
		-- match the category byte with the value byte in the json table
		if CurrentCat == row.Value then
			-- write the string to the display instead of the byte
			DisplayCat = capitalizeWords(row.String)

			-- check if object category has a group associated with it
			-- i.e. enemy IDs are directed to the "Enemies" table
			-- Get the string for the category's paired object table, and look it up as a variable name in the script
			local ObjTable = _G[row.ObjTable]
			-- If the table name doesn't exist, skip VAR0 ID categorization
			if ObjTable then
			for _, row in ipairs(ObjTable) do
				if VAR0 == row.Value then
					VAR0Display = capitalizeWords(row.String)
					break 
					end
				end
				break
			end
		end
	end
	
end

function getObjVars()
	VAR1 = emu.read( Obj_VAR1 + (ByteObj_Slot+0x01), Memory )

	for _, row in ipairs(ObjFacing) do
		if VAR1 == row.Value then
			VAR1 = row.String
			break 
		end
	end
	
end

function getObjAbility()
	Copy = emu.read( Obj_CopyAbilityTable + VAR0, Memory )
	CopyMatch = false
	
	for _, row in ipairs(CopyAbilities) do
		if Copy == row.Value then
			CopyMatch = true
			Copy = row.String
			break 
		end
	end	
	
	if not CopyMatch then
		Copy = string.format("%02X", Copy)
	end

end

-- Main loop
function everyFrame()

	TempActive = 0xFFFF

	-- for shifting between different objects
	handleInput()
	
	-- get byte offset to read object tables from
	ByteObj_Slot = Obj_Slot*0x02
	
	-- retrieve a bunch of object info
	getObjID()
	getObjVars()
	getObjAbility()

	-- Draw object info
	Memory = emu.memType.sa1Memory
	ObjProperties = {}
	ObjProperties[1] = { "[" .. string.format("%02X", Obj_Slot ) .. "] ", DisplayCat .. " | " .. "Type: " .. VAR0Display .. " (" .. string.format("%02X", emu.read( Obj_VAR0 + ByteObj_Slot, Memory ) ) .. ")" }
	ObjProperties[2] = { "", "HP: " .. emu.read16( 0x0077CE + ByteObj_Slot, Memory, true ) .. "/" .. emu.read16( 0xD040AA + (VAR0*0x02), Memory, true ) .. " Score: " .. emu.read16( 0xD0418A + (VAR0*0x02), Memory )  .. " Copy: " .. capitalizeWords(Copy) }	
	ObjProperties[3] = { "", "X: " .. emu.read16( 0x006986 + ByteObj_Slot, Memory ) .. " Y: " .. emu.read16( 0x006A00 + ByteObj_Slot, Memory )}
	ObjProperties[4] = { "Speed ", "X: " .. emu.read16( 0x006B6E + ByteObj_Slot, Memory, true ) .. " Y: " .. emu.read16( 0x006BE8 + ByteObj_Slot, Memory, true ) }
	ObjProperties[5] = { "SpriteMap: ", string.format("%02X", emu.read16( 0x0065B0 + ByteObj_Slot, Memory ) ) .. string.format("%04X", emu.read16( 0x006536 + ByteObj_Slot, Memory ) ) }
	ObjProperties[6] = { "Pose: ", string.format("%04X", emu.read16( 0x006436 + ByteObj_Slot, Memory ) ) }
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
	for _, row in ipairs(ObjProperties) do
		Obj_String = Obj_String .. row[1] .. row[2] .. "\n"
	end
	
	ObjActive = emu.read16( Obj_Category + ByteObj_Slot, Memory )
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

emu.addEventCallback(everyFrame, emu.eventType.endFrame)

