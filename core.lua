-- By D4KiR
local _, SpecBisTooltip = ...
local BIS_ICON = format("|T%s:20:20:0:0|t", SpecBisTooltip:GetAddonIcon())
local validEquipSlots = {"INVTYPE_HEAD", "INVTYPE_NECK", "INVTYPE_SHOULDER", "INVTYPE_CLOAK", "INVTYPE_ROBE", "INVTYPE_CHEST", "INVTYPE_WRIST", "INVTYPE_HAND", "INVTYPE_WAIST", "INVTYPE_LEGS", "INVTYPE_FEET", "INVTYPE_FINGER", "INVTYPE_TRINKET", "INVTYPE_WEAPON", "INVTYPE_2HWEAPON", "INVTYPE_WEAPONMAINHAND", "INVTYPE_WEAPONOFFHAND", "INVTYPE_HOLDABLE", "INVTYPE_RANGED", "INVTYPE_RANGEDRIGHT", "INVTYPE_AMMO", "INVTYPE_THROWN", "INVTYPE_SHIELD", "INVTYPE_QUIVER", "INVTYPE_RELIC",}
local invalidEquipSlots = {}
invalidEquipSlots["INVTYPE_TABARD"] = true
invalidEquipSlots["INVTYPE_BODY"] = true
invalidEquipSlots["INVTYPE_BAG"] = true
invalidEquipSlots["INVTYPE_NON_EQUIP_IGNORE"] = true
function SpecBisTooltip:HoldModifierText()
	return SpecBisTooltip:Trans("LID_HOLDMODIFIER") .. " "
end

function SpecBisTooltip:GetBisItemText(itemId)
	if itemId == nil then return "" end
	local id = tonumber(itemId)
	if id == nil then return tostring(itemId) end
	local name, link = SpecBisTooltip:GetItemInfo(id)
	return link or name or tostring(id)
end

local once = true
local once2 = true
function SpecBisTooltip:GetItemTyp(class, specId, itemId, invType)
	if itemId == nil then return "NOTBIS", nil end
	local _, _, _, _, _, _, _, _, itemEquipLoc, _, _, _, _, _, _, _, _ = SpecBisTooltip:GetItemInfo(itemId)
	if SpecBisTooltip:GetBisTable()[SpecBisTooltip:GetBisPool()][class] == nil then
		if once then
			once = false
			SpecBisTooltip:MSG("[GetItemTyp] Missing Class: " .. class .. " | WoW: " .. SpecBisTooltip:GetBisPool())
		end
		return
	end

	if SpecBisTooltip:GetBisTable()[SpecBisTooltip:GetBisPool()][class][specId] == nil then
		if once2 then
			once2 = false
			SpecBisTooltip:MSG("[GetItemTyp] Missing Spec for Class: " .. class .. " OR no spec selected" .. " | WoW: " .. SpecBisTooltip:GetBisPool())
		end
		return
	end

	if SBTTABPC and invType then
		if SBTTABPC[invType .. 1] then SBTTABPC[invType .. 1] = tonumber(SBTTABPC[invType .. 1]) end
		if SBTTABPC[invType .. 2] then SBTTABPC[invType .. 2] = tonumber(SBTTABPC[invType .. 2]) end
		if SBTTABPC[invType .. 1] and SBTTABPC[invType .. 1] == itemId or SBTTABPC[invType .. 2] and SBTTABPC[invType .. 2] == itemId then
			return "BIS", nil
		elseif SBTTABPC[invType] then
			SBTTABPC[invType] = tonumber(SBTTABPC[invType])
			if SBTTABPC[invType] == itemId then
				return "BIS", nil
			else
				return "NOTBIS", nil
			end
		end
	end

	if itemEquipLoc ~= nil and tContains(validEquipSlots, itemEquipLoc) then
		local phaseKey, entry = SpecBisTooltip:GetBestPhaseEntry(SpecBisTooltip:GetBisTable()[SpecBisTooltip:GetBisPool()][class][specId], itemId)
		if phaseKey then
			local roles = SpecBisTooltip:FilterRoles(entry[3])
			if roles and #roles == 0 then return "NOTBIS", nil end
			return phaseKey, entry[1], roles
		end
	end
	return "NOTBIS", nil
end

local function IsCatalystSource(sourceId)
	return type(sourceId) == "string" and string.find(sourceId, "catalyst", 1, true) == 1
end

local function GetCatalystSourceId(class, specId, itemId, content)
	if not SpecBisTooltip:GV(SBTTAB, "SHOWCATALYST", true) then return nil end
	local tierItemId = SpecBisTooltip:GetCatalystTarget(class, specId, content, itemId)
	if tierItemId == nil then return nil end
	return "catalyst;into=" .. tierItemId
end

function SpecBisTooltip:GetItemTypRetail(class, specId, itemId, content, invType)
	if itemId == nil then return "NOTBIS", nil, nil end
	local name, _, _, _, _, _, _, _, itemEquipLoc, _, _, _, _, _, _, _, _ = SpecBisTooltip:GetItemInfo(itemId)
	if name == nil then return end
	local classData = SpecBisTooltip:GetBisTable()[SpecBisTooltip:GetBisPool()][class]
	if classData == nil then
		if once then
			once = false
			SpecBisTooltip:MSG("Missing Class: " .. class .. " | WoW: " .. SpecBisTooltip:GetBisPool())
		end
		return
	end

	local specData = classData[specId]
	if specData == nil then
		if once2 then
			once2 = false
			SpecBisTooltip:MSG("[GetItemTypRetail] Missing Spec for Class: " .. class .. " OR no spec selected")
		end
		return
	end

	if SBTTABPC and invType then
		if SBTTABPC[invType .. 1] then SBTTABPC[invType .. 1] = tonumber(SBTTABPC[invType .. 1]) end
		if SBTTABPC[invType .. 2] then SBTTABPC[invType .. 2] = tonumber(SBTTABPC[invType .. 2]) end
		if SBTTABPC[invType .. 1] and SBTTABPC[invType .. 1] == itemId or SBTTABPC[invType .. 2] and SBTTABPC[invType .. 2] == itemId then
			return content, nil
		elseif SBTTABPC[invType] then
			SBTTABPC[invType] = tonumber(SBTTABPC[invType])
			if SBTTABPC[invType] == itemId then
				return content, nil
			else
				return "NOTBIS", nil
			end
		end
	end

	if itemEquipLoc ~= nil and tContains(validEquipSlots, itemEquipLoc) then
		local contentData = specData[content]
		local heroSpecId = SpecBisTooltip:GetHeroSpecId()
		if heroSpecId and contentData and contentData[heroSpecId] and contentData[heroSpecId][itemId] then
			return content, contentData[heroSpecId][itemId][1]
		elseif contentData and contentData[itemId] then
			return content, contentData[itemId][1], contentData[itemId][2]
		end

		local catalystSourceId = GetCatalystSourceId(class, specId, itemId, content)
		if catalystSourceId then return content, catalystSourceId end
	end
	return "NOTBIS", nil, nil
end

function SpecBisTooltip:GetSpecItemTyp(itemId, specId, invType)
	local engClass = SpecBisTooltip:GetPlayerClass()
	if engClass and specId then return SpecBisTooltip:GetItemTyp(engClass, specId, itemId, invType) end
	return nil, nil, nil
end

function SpecBisTooltip:GetSpecItemTypRetail(itemId, specId, content, invType)
	local engClass = SpecBisTooltip:GetPlayerClass()
	if engClass and specId then return SpecBisTooltip:GetItemTypRetail(engClass, specId, itemId, content, invType) end
	return nil, nil, nil
end

function SpecBisTooltip:GetSpecItemTypTrinketRetail(itemId, specId)
	local engClass = SpecBisTooltip:GetPlayerClass()
	if engClass and specId then return SpecBisTooltip:GetItemTypRetail(engClass, specId, itemId, "TRINKETS", "INVTYPE_TRINKET") end
	return nil, nil, nil
end

local col_green = "|cff90ee90"
local col_orange = "|cffbf9000"
local col_yellow = "|cffffff4b"
local col_red = "|cffff4b47"
local bisTextLookup = {
	["NOTBIS"] = {
		colorCode = col_red,
		translationArgs = {"LID_NOTBIS"}
	},
	["BIS"] = {
		colorCode = col_green,
		translationArgs = {"LID_BIS"}
	},
	["BISO"] = {
		colorCode = col_green,
		translationArgs = {"LID_BISO"}
	},
	["BISMR"] = {
		colorCode = col_green,
		translationArgs = {"LID_BISMR"}
	},
	["BISM"] = {
		colorCode = col_green,
		translationArgs = {"LID_BISM"}
	},
	["BISR"] = {
		colorCode = col_green,
		translationArgs = {"LID_BISR"}
	},
	["BIS,PVE"] = {
		colorCode = col_green,
		translationArgs = {"LID_BISPVE"}
	},
	["BIS,PREPATCH"] = {
		colorCode = col_green,
		translationArgs = {"LID_BISPREPATCH"}
	},
	["BIS,PVE,P1"] = {
		colorCode = col_green,
		translationArgs = {"LID_BISPVEPHASEX", nil, 1}
	},
	["BIS,PVE,P2"] = {
		colorCode = col_green,
		translationArgs = {"LID_BISPVEPHASEX", nil, 2}
	},
	["BIS,PVE,P3"] = {
		colorCode = col_green,
		translationArgs = {"LID_BISPVEPHASEX", nil, 3}
	},
	["BIS,PVE,P4"] = {
		colorCode = col_green,
		translationArgs = {"LID_BISPVEPHASEX", nil, 4}
	},
	["BIS,PVE,P5"] = {
		colorCode = col_green,
		translationArgs = {"LID_BISPVEPHASEX", nil, 5}
	},
	["BIS,PVE,P6"] = {
		colorCode = col_green,
		translationArgs = {"LID_BISPVEPHASEX", nil, 6}
	},
	["BIS,PVE,SODP1"] = {
		colorCode = col_green,
		translationArgs = {"LID_BISPVESODX", nil, 1}
	},
	["BIS,PVE,SODP2"] = {
		colorCode = col_green,
		translationArgs = {"LID_BISPVESODX", nil, 2}
	},
	["BIS,PVE,SODP3"] = {
		colorCode = col_green,
		translationArgs = {"LID_BISPVESODX", nil, 3}
	},
	["BIS,PVE,SODP4"] = {
		colorCode = col_green,
		translationArgs = {"LID_BISPVESODX", nil, 4}
	},
	["BIS,PVE,SODP5"] = {
		colorCode = col_green,
		translationArgs = {"LID_BISPVESODX", nil, 5}
	},
	["BIS,PVE,SODP6"] = {
		colorCode = col_green,
		translationArgs = {"LID_BISPVESODX", nil, 6}
	},
	["BIS,PVE,SODP7"] = {
		colorCode = col_green,
		translationArgs = {"LID_BISPVESODX", nil, 7}
	},
	["BIS,PVE,SODP8"] = {
		colorCode = col_green,
		translationArgs = {"LID_BISPVESODX", nil, 8}
	},
	["BIS,PVP"] = {
		colorCode = col_green,
		translationArgs = {"LID_BISPVP"}
	},
	["S+"] = {
		colorCode = col_green,
		translationArgs = {"LID_BISTRINKETX", nil, "S+"}
	},
	["S"] = {
		colorCode = col_green,
		translationArgs = {"LID_BISTRINKETX", nil, "S"}
	},
	["S-"] = {
		colorCode = col_green,
		translationArgs = {"LID_BISTRINKETX", nil, "S-"}
	},
	["A+"] = {
		colorCode = col_yellow,
		translationArgs = {"LID_BISTRINKETX", nil, "A+"}
	},
	["A"] = {
		colorCode = col_yellow,
		translationArgs = {"LID_BISTRINKETX", nil, "A"}
	},
	["A-"] = {
		colorCode = col_yellow,
		translationArgs = {"LID_BISTRINKETX", nil, "A-"}
	},
	["B+"] = {
		colorCode = col_yellow,
		translationArgs = {"LID_BISTRINKETX", nil, "B+"}
	},
	["B"] = {
		colorCode = col_yellow,
		translationArgs = {"LID_BISTRINKETX", nil, "B"}
	},
	["B-"] = {
		colorCode = col_yellow,
		translationArgs = {"LID_BISTRINKETX", nil, "B-"}
	},
	["C+"] = {
		colorCode = col_orange,
		translationArgs = {"LID_BISTRINKETX", nil, "C+"}
	},
	["C"] = {
		colorCode = col_orange,
		translationArgs = {"LID_BISTRINKETX", nil, "C"}
	},
	["C-"] = {
		colorCode = col_orange,
		translationArgs = {"LID_BISTRINKETX", nil, "C-"}
	},
	["D+"] = {
		colorCode = col_orange,
		translationArgs = {"LID_BISTRINKETX", nil, "D+"}
	},
	["D"] = {
		colorCode = col_orange,
		translationArgs = {"LID_BISTRINKETX", nil, "D"}
	},
	["D-"] = {
		colorCode = col_orange,
		translationArgs = {"LID_BISTRINKETX", nil, "D-"}
	},
	["E+"] = {
		colorCode = col_red,
		translationArgs = {"LID_BISTRINKETX", nil, "E+"}
	},
	["E"] = {
		colorCode = col_red,
		translationArgs = {"LID_BISTRINKETX", nil, "E"}
	},
	["E-"] = {
		colorCode = col_red,
		translationArgs = {"LID_BISTRINKETX", nil, "E-"}
	},
	["F+"] = {
		colorCode = col_red,
		translationArgs = {"LID_BISTRINKETX", nil, "F+"}
	},
	["F"] = {
		colorCode = col_red,
		translationArgs = {"LID_BISTRINKETX", nil, "F"}
	},
	["F-"] = {
		colorCode = col_red,
		translationArgs = {"LID_BISTRINKETX", nil, "F-"}
	},
	["G+"] = {
		colorCode = col_red,
		translationArgs = {"LID_BISTRINKETX", nil, "G+"}
	},
	["G"] = {
		colorCode = col_red,
		translationArgs = {"LID_BISTRINKETX", nil, "G"}
	},
	["G-"] = {
		colorCode = col_red,
		translationArgs = {"LID_BISTRINKETX", nil, "G-"}
	},
	["No"] = {
		colorCode = col_red,
		translationArgs = {"LID_BISTRINKETX", nil, "No"}
	},
	["PREBIS,PVE"] = {
		colorCode = col_yellow,
		translationArgs = {"LID_PREBISPVE"}
	},
	["PREBIS,PVE,P1"] = {
		colorCode = col_yellow,
		translationArgs = {"LID_PREBISPVEPHASEX", nil, 1}
	},
	["PREBIS,PVE,P2"] = {
		colorCode = col_yellow,
		translationArgs = {"LID_PREBISPVEPHASEX", nil, 2}
	},
	["PREBIS,PVE,P3"] = {
		colorCode = col_yellow,
		translationArgs = {"LID_PREBISPVEPHASEX", nil, 3}
	},
	["PREBIS,PVE,P4"] = {
		colorCode = col_yellow,
		translationArgs = {"LID_PREBISPVEPHASEX", nil, 4}
	},
	["PREBIS,PVE,P5"] = {
		colorCode = col_yellow,
		translationArgs = {"LID_PREBISPVEPHASEX", nil, 5}
	},
	["PREBIS,PVE,P6"] = {
		colorCode = col_yellow,
		translationArgs = {"LID_PREBISPVEPHASEX", nil, 6}
	},
	["PREBIS,PVE,SODP1"] = {
		colorCode = col_yellow,
		translationArgs = {"LID_PREBISPVESODX", nil, 1}
	},
	["PREBIS,PVE,SODP2"] = {
		colorCode = col_yellow,
		translationArgs = {"LID_PREBISPVESODX", nil, 2}
	},
	["PREBIS,PVE,SODP3"] = {
		colorCode = col_yellow,
		translationArgs = {"LID_PREBISPVESODX", nil, 3}
	},
	["PREBIS,PVE,SODP4"] = {
		colorCode = col_yellow,
		translationArgs = {"LID_PREBISPVESODX", nil, 4}
	},
	["PREBIS,PVE,SODP5"] = {
		colorCode = col_yellow,
		translationArgs = {"LID_PREBISPVESODX", nil, 5}
	},
	["PREBIS,PVE,SODP6"] = {
		colorCode = col_yellow,
		translationArgs = {"LID_PREBISPVESODX", nil, 6}
	},
	["PREBIS,PVE,SODP7"] = {
		colorCode = col_yellow,
		translationArgs = {"LID_PREBISPVESODX", nil, 7}
	},
	["PREBIS,PVE,SODP8"] = {
		colorCode = col_yellow,
		translationArgs = {"LID_PREBISPVESODX", nil, 8}
	},
	["?"] = {
		colorCode = col_red,
		translationArgs = {"LID_BISTRINKETX", nil, "?"}
	},
	["??????"] = {
		colorCode = col_red,
		translationArgs = {"LID_BISTRINKETX", nil, "?????"}
	},
	["TRINKETS"] = {
		colorCode = col_red,
		translationArgs = {"LID_"}
	}
}

local missingTypes = {}
local function GetBISText(typ)
	if not SpecBisTooltip:GV(SBTTAB, "SHOWPREBIS", true) and string.find(typ, "PRE", 1, true) then typ = "NOTBIS" end
	local entry = bisTextLookup[typ]
	if entry == nil then
		local pre, sod, number = string.match(typ, "^(%u*)BIS,PVE,(%u-)P(%d+)$")
		if number then
			local colorCode = col_green
			local lid = "LID_BISPVEPHASEX"
			if pre == "PRE" then
				colorCode = col_yellow
				lid = "LID_PREBISPVEPHASEX"
			end

			if sod == "SOD" then lid = string.gsub(lid, "PHASEX", "SODX") end
			entry = {
				colorCode = colorCode,
				translationArgs = {lid, nil, tonumber(number)}
			}

			bisTextLookup[typ] = entry
		end
	end
	if typ == "NOTBIS" and not SpecBisTooltip:GV(SBTTAB, "SHOWNOTBIS", true) then return "" end
	if entry then
		local colorCode = entry.colorCode
		local text = SpecBisTooltip:Trans(unpack(entry.translationArgs))
		return colorCode .. text
	else
		if missingTypes[tostring(typ)] == nil then
			missingTypes[tostring(typ)] = true
			SpecBisTooltip:MSG("Missing Type in GetBISText:", "[" .. tostring(typ) .. "]", "Level:", UnitLevel("player"))
		end
		return ""
	end
end

local function AddToTooltipRetail(tooltip, id, specId, icon, content, invType)
	if id == nil then return end
	local bisTyp, sourceId = SpecBisTooltip:GetSpecItemTypRetail(id, specId, content, invType)
	if bisTyp == nil then return end
	return bisTyp, sourceId
end

local function AddToTooltipTrinketRetail(tooltip, id, specId, icon)
	if id == nil then return end
	local typ, _, tier = SpecBisTooltip:GetSpecItemTypTrinketRetail(id, specId)
	if tier == nil then return end
	local iconText = ""
	if icon then iconText = "|T" .. icon .. ":20:20:0:0|t" end
	local bisText = GetBISText(tier)
	if bisText ~= "" then
		if bisText ~= "BLOCKED" then
			if typ == "NOTBIS" then
				return false
			else
				tooltip:AddDoubleLine(iconText .. " " .. bisText, BIS_ICON)
			end
		end
		return true
	else
		local _, _, _, _, _, _, _, _, itemEquipLoc, _, _, _, _, _, _, _, _ = SpecBisTooltip:GetItemInfo(id)
		if itemEquipLoc and itemEquipLoc ~= "" and not tContains(validEquipSlots, itemEquipLoc) and invalidEquipSlots[itemEquipLoc] == nil then tooltip:AddDoubleLine("BIS: ERROR? " .. specId .. " " .. tostring(itemEquipLoc), BIS_ICON) end
	end
	return false
end

local function AddToTooltip(tooltip, id, specId, icon, invType, num)
	local n = num or 1
	local class = SpecBisTooltip:GetPlayerClass()
	if id == nil then return end
	local typ, _, roles = SpecBisTooltip:GetSpecItemTyp(id, specId, invType)
	if typ == nil then return end
	local iconText = ""
	if icon then iconText = "|T" .. icon .. ":20:20:0:0|t" end
	local bisText = GetBISText(typ)
	if bisText ~= "" then
		if bisText ~= "BLOCKED" then
			if typ == "NOTBIS" then
				if invType then
					local _, _, _, itemId, custom = SpecBisTooltip:GetBisSource(invType, class, specId, n)
					if custom and itemId then
						local source = SBTTABPC[invType .. "_SOURCE"]
						if n then source = SBTTABPC[invType .. n .. "_SOURCE"] end
						if source and source ~= "" then
							tooltip:AddDoubleLine(iconText .. " [C] " .. bisText .. ": " .. SpecBisTooltip:GetBisItemText(itemId),format(SpecBisTooltip:Trans("LID_yourbissource"), source) .. " " .. BIS_ICON)
						else
							tooltip:AddDoubleLine(iconText .. " [C] " .. bisText .. ": " .. SpecBisTooltip:GetBisItemText(itemId),BIS_ICON)
						end
					else
						tooltip:AddDoubleLine(iconText .. " " .. bisText, BIS_ICON)
					end
				end
			else
				tooltip:AddDoubleLine(iconText .. " " .. bisText .. SpecBisTooltip:GetRoleHint(roles), BIS_ICON)
			end
		end
	else
		local _, _, _, _, _, _, _, _, itemEquipLoc, _, _, _, _, _, _, _, _ = SpecBisTooltip:GetItemInfo(id)
		if itemEquipLoc and itemEquipLoc ~= "" and not tContains(validEquipSlots, itemEquipLoc) and invalidEquipSlots[itemEquipLoc] == nil then tooltip:AddDoubleLine("BIS: ERROR? " .. specId .. " " .. tostring(itemEquipLoc), BIS_ICON) end
	end
end

local function AddBisTooltip(tooltip, otherClasses, bisText, oldBisText, specIcon, leftText)
	if bisText ~= "" and bisText ~= "BLOCKED" then
		if otherClasses then
			tooltip:AddDoubleLine(format("%s %s", leftText, oldBisText), BIS_ICON)
		else
			tooltip:AddDoubleLine(format("|T%s:20:20:0:0|t %s", specIcon, oldBisText), BIS_ICON)
		end
	end
end

local function AddBisTooltipRetail(tooltip, otherClasses, bisText, oldBisText, specIcon, leftText)
	if bisText ~= "" and bisText ~= "BLOCKED" then tooltip:AddDoubleLine(leftText .. " " .. oldBisText, BIS_ICON) end
end

local function FitForSpec(specId, yourSpecId, otherClasses, className, ownClassName)
	if otherClasses then return className ~= ownClassName end
	return specId ~= yourSpecId and className == ownClassName
end

local function AddBisForSpec(tooltip, itemId, yourSpecId, otherClasses)
	local ownClassName = SpecBisTooltip:GetPlayerClass()
	local bfs = SpecBisTooltip:GetBFS(itemId)
	local num = 0
	if bfs == nil then
		if otherClasses then
			tooltip:AddDoubleLine(SpecBisTooltip:Trans("LID_NOOTHERCLASSNEEDSTHIS"), BIS_ICON)
		else
			tooltip:AddDoubleLine(SpecBisTooltip:Trans("LID_NOOTHERSPECNEEDSTHIS"), BIS_ICON)
		end
		return
	end

	local oldBisText = nil
	local leftText = ""
	local max = 0
	local lastTab = ""
	for i, tab in pairs(bfs) do
		local className = tab[1]
		local specId = tab[2]
		if FitForSpec(specId, yourSpecId, otherClasses, className, ownClassName) then
			max = max + 1
			lastTab = tab
		end
	end

	local index = 0
	local maxRow = 12
	if not SpecBisTooltip:GV(SBTTAB, "SMALLERTOOLTIP", false) or IsControlKeyDown() then maxRow = 24 end
	for i, tab in pairs(bfs) do
		local className = tab[1]
		local specId = tab[2]
		if FitForSpec(specId, yourSpecId, otherClasses, className, ownClassName) then
			if num == 0 then
				if otherClasses then
					tooltip:AddDoubleLine(SpecBisTooltip:Trans("LID_OTHERCLASSES") .. ":", BIS_ICON)
				else
					tooltip:AddDoubleLine(SpecBisTooltip:Trans("LID_OTHERSPECS") .. ":", BIS_ICON)
				end
			end

			local specIcon = SpecBisTooltip:GetSpecIcon(className, specId)
			if tab[3][1] then
				local bisText = GetBISText(tab[3][1])
				if oldBisText == nil then oldBisText = bisText end
				if otherClasses == false then
					AddBisTooltip(tooltip, otherClasses, bisText, bisText, specIcon, leftText)
					leftText = ""
				elseif bisText ~= oldBisText and leftText ~= "" then
					AddBisTooltip(tooltip, otherClasses, oldBisText, oldBisText, specIcon, leftText)
					leftText = ""
					index = 0
				end

				oldBisText = bisText
				index = index + 1
				leftText = leftText .. format("|T%s:20:20:0:0|t", specIcon) --.. specId
				if otherClasses and tab == lastTab then
					AddBisTooltip(tooltip, otherClasses, bisText, oldBisText, specIcon, leftText)
				elseif otherClasses and index == maxRow then
					AddBisTooltip(tooltip, otherClasses, bisText, oldBisText, specIcon, leftText)
					leftText = ""
					index = 0
				end
			end

			num = num + 1
		end
	end

	if num == 0 then
		if otherClasses then
			tooltip:AddDoubleLine(SpecBisTooltip:Trans("LID_NOOTHERCLASSNEEDSTHIS"), BIS_ICON)
		else
			tooltip:AddDoubleLine(SpecBisTooltip:Trans("LID_NOOTHERSPECNEEDSTHIS"), BIS_ICON)
		end
	end
end

local function AddBisForSpecRetail(tooltip, itemId, yourSpecId, otherClasses, content, first)
	if first == nil then first = false end
	local ownClassName = SpecBisTooltip:GetPlayerClass()
	local bfs = SpecBisTooltip:GetBFSRetail(itemId, content)
	local num = 0
	if bfs == nil then return false end
	local oldBisText = nil
	local leftText = ""
	local max = 0
	local lastTab = ""
	for i, tab in pairs(bfs) do
		local className = tab[1]
		local specId = tab[2]
		if FitForSpec(specId, yourSpecId, otherClasses, className, ownClassName) then
			max = max + 1
			lastTab = tab
		end
	end

	local index = 0
	local maxRow = 12
	if not SpecBisTooltip:GV(SBTTAB, "SMALLERTOOLTIP", false) or IsControlKeyDown() then maxRow = 24 end
	for i, tab in pairs(bfs) do
		local className = tab[1]
		local specId = tab[2]
		if FitForSpec(specId, yourSpecId, otherClasses, className, ownClassName) then
			index = index + 1
			if first and num == 0 and max > 0 then
				if otherClasses then
					tooltip:AddDoubleLine(SpecBisTooltip:Trans("LID_OTHERCLASSES") .. ":", BIS_ICON)
				else
					tooltip:AddDoubleLine(SpecBisTooltip:Trans("LID_OTHERSPECS") .. ":", BIS_ICON)
				end
			end

			local specIcon = SpecBisTooltip:GetSpecIcon(className, specId)
			local bisText = GetBISText(content)
			if content == "TRINKETS" and tab[3] and tab[3][2] then bisText = GetBISText(tab[3][2]) end
			if oldBisText == nil then oldBisText = bisText end
			if bisText ~= oldBisText and leftText ~= "" then
				AddBisTooltipRetail(tooltip, otherClasses, oldBisText, oldBisText, specIcon, leftText)
				leftText = ""
				index = 1
			end

			oldBisText = bisText
			leftText = leftText .. format("|T%s:20:20:0:0|t", specIcon) --.. specId
			if max > 0 and tab == lastTab then
				AddBisTooltipRetail(tooltip, otherClasses, bisText, oldBisText, specIcon, leftText)
			elseif index == maxRow then
				AddBisTooltipRetail(tooltip, otherClasses, bisText, oldBisText, specIcon, leftText)
				leftText = ""
				index = 0
			end

			num = num + 1
		end
	end
	return max > 0
end

local specNotFoundOnce = true
local specIconNotFoundOnce = true
local function GetPrefferredText()
	if SpecBisTooltip:GetBisPool() == "RETAIL" then return " (" .. SpecBisTooltip:Trans("LID_" .. SpecBisTooltip:GV(SBTTAB, "PREFERREDCONTENT", "BISO")) .. ")" end
	return ""
end

local function GetCatalystSourceText(sourceName, sourceLocation)
	local catalystText = SpecBisTooltip:Trans("LID_catalyst")
	if not SpecBisTooltip:GV(SBTTAB, "SHOWCATALYST", true) then return catalystText end
	if sourceName == nil or sourceName == "" then return catalystText end
	if sourceLocation and sourceLocation ~= "" then return format(SpecBisTooltip:Trans("LID_CATALYSTFROM"), sourceName) .. " (" .. sourceLocation .. ")" end
	return format(SpecBisTooltip:Trans("LID_CATALYSTFROM"), sourceName)
end

local function HasCatalystDetail(sourceName)
	if not SpecBisTooltip:GV(SBTTAB, "SHOWCATALYST", true) then return false end
	return sourceName ~= nil and sourceName ~= ""
end

function SpecBisTooltip:AddBisText(tooltip, specId, itemId, icon, bisTyp, sourceId)
	local iconText = ""
	if icon then iconText = "|T" .. icon .. ":20:20:0:0|t" end
	local bisText = GetBISText(bisTyp)
	if bisText == "" then
		local _, _, _, _, _, _, _, _, itemEquipLoc, _, _, _, _, _, _, _, _ = SpecBisTooltip:GetItemInfo(itemId)
		if itemEquipLoc and itemEquipLoc ~= "" and not tContains(validEquipSlots, itemEquipLoc) and invalidEquipSlots[itemEquipLoc] == nil then tooltip:AddDoubleLine("BIS: ERROR? " .. specId .. " " .. tostring(itemEquipLoc), BIS_ICON) end
		return false
	end

	if bisText == "BLOCKED" then return false end
	if bisTyp == "NOTBIS" then return false end
	local sourceKind, sourceName = SpecBisTooltip:GetSource(sourceId)
	if sourceKind == "catalystinto" and sourceName then
		tooltip:AddDoubleLine(iconText .. " " .. bisText .. " " .. format(SpecBisTooltip:Trans("LID_CATALYSTINTO"), sourceName), BIS_ICON)
		return true
	end

	tooltip:AddDoubleLine(iconText .. " " .. bisText, BIS_ICON)
	return true
end

local function AddYourSpecSource(tooltip, invType, class, specId, n, role, icon)
	local yourSpecText = format("|T%s:20:20:0:0|t", icon)
	if role then yourSpecText = yourSpecText .. SpecBisTooltip:GetRoleHint({role}) end
	local sourceKind, sourceName, sourceLocation, itemId, custom = SpecBisTooltip:GetBisSource(invType, class, specId, SpecBisTooltip:GV(SBTTAB, "PREFERREDCONTENT", "BISO"), n, nil, role)
	if sourceKind and sourceKind ~= "" and (sourceLocation ~= nil or sourceKind == "catalyst") then
		if not SpecBisTooltip:GV(SBTTAB, "SMALLERTOOLTIP", false) or IsControlKeyDown() then
			if sourceKind == "catalyst" then
				tooltip:AddDoubleLine(yourSpecText .. GetPrefferredText() .. ": " .. SpecBisTooltip:GetBisItemText(itemId), SpecBisTooltip:Trans("LID_SOURCE") .. ": " .. GetCatalystSourceText(sourceName, sourceLocation) .. " " .. BIS_ICON)
			elseif sourceLocation and sourceLocation ~= "" then
				tooltip:AddDoubleLine(yourSpecText .. GetPrefferredText() .. ": " .. SpecBisTooltip:GetBisItemText(itemId), SpecBisTooltip:Trans("LID_SOURCE") .. ": " .. sourceName .. " (" .. sourceLocation .. ")[" .. SpecBisTooltip:Trans("LID_" .. sourceKind) .. "] " .. BIS_ICON)
			else
				tooltip:AddDoubleLine(yourSpecText .. GetPrefferredText() .. ": " .. SpecBisTooltip:GetBisItemText(itemId), SpecBisTooltip:Trans("LID_SOURCE") .. ": " .. sourceName .. " [" .. SpecBisTooltip:Trans("LID_" .. sourceKind) .. "] " .. BIS_ICON)
			end
		elseif sourceKind == "catalyst" then
			if HasCatalystDetail(sourceName) then
				tooltip:AddDoubleLine(yourSpecText .. GetPrefferredText() .. ": " .. SpecBisTooltip:GetBisItemText(itemId), SpecBisTooltip:HoldModifierText() .. " " .. BIS_ICON)
			else
				tooltip:AddDoubleLine(yourSpecText .. GetPrefferredText() .. ": " .. SpecBisTooltip:GetBisItemText(itemId), BIS_ICON)
			end
		elseif sourceLocation and sourceLocation ~= "" then
			tooltip:AddDoubleLine(yourSpecText .. GetPrefferredText() .. ": " .. SpecBisTooltip:GetBisItemText(itemId), SpecBisTooltip:HoldModifierText() .. " " .. BIS_ICON)
		else
			tooltip:AddDoubleLine(yourSpecText .. GetPrefferredText() .. ": " .. SpecBisTooltip:GetBisItemText(itemId), BIS_ICON)
		end
	elseif itemId then
		if custom then
			local source = SBTTABPC[invType .. "_SOURCE"]
			if n then source = SBTTABPC[invType .. n .. "_SOURCE"] end
			if source and source ~= "" then
				tooltip:AddDoubleLine(yourSpecText .. " [C]: " .. SpecBisTooltip:GetBisItemText(itemId),format(SpecBisTooltip:Trans("LID_yourbissource"), source) .. " " .. BIS_ICON)
			else
				tooltip:AddDoubleLine(yourSpecText .. " [C]: " .. SpecBisTooltip:GetBisItemText(itemId),BIS_ICON)
			end
		else
			tooltip:AddDoubleLine(yourSpecText .. ": " .. SpecBisTooltip:GetBisItemText(itemId),BIS_ICON)
		end
	elseif n ~= 2 then
		tooltip:AddDoubleLine(yourSpecText, BIS_ICON)
	end
end

local function OnTooltipSetItem(tooltip, data)
	local class = SpecBisTooltip:GetPlayerClass()
	local id = nil
	local isToken = false
	if data and data.id then
		id = data.id
	elseif tooltip.GetItem then
		local _, link = tooltip:GetItem()
		if link then id = tonumber(strmatch(link, "item:(%d+):")) end
	end

	if id == nil then return end
	local invType = select(9, SpecBisTooltip:GetItemInfo(id))
	if invType == nil then return end
	if invType == "" then return end
	local specId, icon = SpecBisTooltip:GetTalentInfo()
	if SpecBisTooltip.DEBUG then tooltip:AddDoubleLine("SpecBisTooltip  ItemId: " .. id) end
	if invalidEquipSlots[invType] then
		local id1, id2, id3 = SpecBisTooltip:IsBisToken(class, specId, id)
		if id1 == nil and id2 == nil and id3 == nil then return end
		id = id1 or id2 or id3
		isToken = true
	end

	local n = 1
	if invType == "INVTYPE_TRINKET" then
		local trinket2 = GetInventoryItemID("player", getglobal("INVSLOT_TRINKET2"))
		if trinket2 == id then n = 2 end
	end

	if invType == "INVTYPE_FINGER" then
		local ring2 = GetInventoryItemID("player", getglobal("INVSLOT_FINGER2"))
		if ring2 == id then n = 2 end
	end

	if invType == "INVTYPE_WEAPON" or invType == "INVTYPE_2HWEAPON" or invType == "INVTYPE_WEAPONMAINHAND" or invType == "INVTYPE_WEAPONOFFHAND" or invType == "INVTYPE_HOLDABLE" then
		local weapon2 = GetInventoryItemID("player", getglobal("INVSLOT_OFFHAND"))
		if weapon2 == id then n = 2 end
	end

	if specId then
		if icon then
			local slotNumbers = {n}
			if invType == "INVTYPE_FINGER" or invType == "INVTYPE_TRINKET" then slotNumbers = {1, 2} end
			for _, role in ipairs(SpecBisTooltip:GetSpecRoles(class, specId) or {false}) do
				for _, slotNumber in ipairs(slotNumbers) do
					AddYourSpecSource(tooltip, invType, class, specId, slotNumber, role or nil, icon)
				end
			end

			if SpecBisTooltip:GetBisPool() == "RETAIL" then
				local bisTyp1, sourceId1 = AddToTooltipRetail(tooltip, id, specId, icon, "BISO", invType)
				local bisTyp2, sourceId2 = AddToTooltipRetail(tooltip, id, specId, icon, "BISR", invType)
				local bisTyp3, sourceId3 = AddToTooltipRetail(tooltip, id, specId, icon, "BISM", invType)
				local collapse = bisTyp1 == "BISO" and bisTyp2 == "BISR" and bisTyp3 == "BISM"
				if collapse and (IsCatalystSource(sourceId1) or IsCatalystSource(sourceId2) or IsCatalystSource(sourceId3)) then collapse = sourceId1 == sourceId2 and sourceId1 == sourceId3 end
				if collapse then
					SpecBisTooltip:AddBisText(tooltip, specId, id, icon, "BIS", sourceId1)
				else
					SpecBisTooltip:AddBisText(tooltip, specId, id, icon, bisTyp1, sourceId1)
					SpecBisTooltip:AddBisText(tooltip, specId, id, icon, bisTyp2, sourceId2)
					SpecBisTooltip:AddBisText(tooltip, specId, id, icon, bisTyp3, sourceId3)
				end

				if bisTyp1 == "NOTBIS" and bisTyp2 == "NOTBIS" and bisTyp3 == "NOTBIS" and GetBISText("NOTBIS") then
					if invType == "INVTYPE_TRINKET" then
						AddToTooltipTrinketRetail(tooltip, id, specId, icon)
					else
						tooltip:AddDoubleLine("|T" .. icon .. ":20:20:0:0|t" .. " " .. GetBISText("NOTBIS"), BIS_ICON)
					end
				end

				if SpecBisTooltip:GV(SBTTAB, "SHOWOTHERSPECS", true) then
					local first = true
					if AddBisForSpecRetail(tooltip, id, specId, false, "BISO", first) then first = false end
					if AddBisForSpecRetail(tooltip, id, specId, false, "BISR", first) then first = false end
					if AddBisForSpecRetail(tooltip, id, specId, false, "BISM", first) then first = false end
					if invType == "INVTYPE_TRINKET" and AddBisForSpecRetail(tooltip, id, specId, false, "TRINKETS", first) then first = false end
					if first then tooltip:AddDoubleLine(SpecBisTooltip:Trans("LID_NOOTHERSPECNEEDSTHIS"), BIS_ICON) end
				end

				if SpecBisTooltip:GV(SBTTAB, "SHOWOTHERCLASSES", false) then
					if isToken then
						tooltip:AddDoubleLine(SpecBisTooltip:Trans("LID_OTHERCLASSESMAYALSO"), BIS_ICON)
					else
						local first = true
						if AddBisForSpecRetail(tooltip, id, specId, true, "BISO", first) then first = false end
						if AddBisForSpecRetail(tooltip, id, specId, true, "BISR", first) then first = false end
						if AddBisForSpecRetail(tooltip, id, specId, true, "BISM", first) then first = false end
						if invType == "INVTYPE_TRINKET" and AddBisForSpecRetail(tooltip, id, specId, true, "TRINKETS", first) then first = false end
						if first then tooltip:AddDoubleLine(SpecBisTooltip:Trans("LID_NOOTHERCLASSNEEDSTHIS"), BIS_ICON) end
					end
				end
			else
				AddToTooltip(tooltip, id, specId, icon, invType)
				if SpecBisTooltip:GV(SBTTAB, "SHOWOTHERSPECS", true) then AddBisForSpec(tooltip, id, specId, false) end
				if SpecBisTooltip:GV(SBTTAB, "SHOWOTHERCLASSES", false) then
					if isToken then
						tooltip:AddDoubleLine(SpecBisTooltip:Trans("LID_OTHERCLASSESMAYALSO"), BIS_ICON)
					else
						AddBisForSpec(tooltip, id, specId, true)
					end
				end
			end
		elseif specIconNotFoundOnce then
			specIconNotFoundOnce = false
			SpecBisTooltip:MSG("Icon for Spec not found")
			SpecBisTooltip:After(10, function() specIconNotFoundOnce = true end, "spec not found 1")
		end
	else
		local lvl = UnitLevel("PLAYER")
		if lvl and lvl < 10 and specNotFoundOnce then
			specNotFoundOnce = false
			SpecBisTooltip:After(10, function() specNotFoundOnce = true end, "spec not found 2")
		elseif specNotFoundOnce then
			specNotFoundOnce = false
			SpecBisTooltip:MSG("Spec not found")
			SpecBisTooltip:After(10, function() specNotFoundOnce = true end, "spec not found 3")
		end
	end
end

local SBTSetup = CreateFrame("FRAME", "SBTSetup")
SpecBisTooltip:RegisterEvent(SBTSetup, "PLAYER_LOGIN")
SBTSetup:SetScript("OnEvent", function(self, event, ...)
	if event == "PLAYER_LOGIN" then
		SBTTAB = SBTTAB or {}
		SBTTABPC = SBTTABPC or {}
		SpecBisTooltip:SetDbTab(SBTTAB)
		SpecBisTooltip:SetVersion()
		SpecBisTooltip:InitLanguage({
			["getDB"] = function() return SBTTAB end,
			["key"] = "LANGUAGE",
			["onChange"] = function()
				if SpecBisTooltip.RefreshGuideItems then SpecBisTooltip:RefreshGuideItems() end
			end
		})

		SpecBisTooltip:InitAddonDesign({
			["getDB"] = function() return SBTTAB end,
			["key"] = "DESIGN",
			["default"] = "modern"
		})

		local function OnSlash(args)
			if type(args) == "string" and string.lower(strtrim(args)) == "debug" then
				SpecBisTooltip:ToggleDebug()
			else
				SpecBisTooltip:ToggleSettings()
			end
		end

		SpecBisTooltip:AddSlash("sbt", OnSlash)
		SpecBisTooltip:AddSlash("specbistooltip", OnSlash)
		local mmbtn = nil
		SpecBisTooltip:CreateMinimapButton({
			["name"] = "SpecBisTooltip",
			["icon"] = SpecBisTooltip:GetAddonIcon(),
			["var"] = mmbtn,
			["dbtab"] = SBTTAB,
			["vTT"] = {{format("|T%s:16:16:0:0|t SpecBisTooltip", SpecBisTooltip:GetAddonIcon()),"v" .. SpecBisTooltip:GetVersion()}, {SpecBisTooltip:Trans("LID_LEFTCLICK"), SpecBisTooltip:Trans("LID_OPENSETTINGS")}, {SpecBisTooltip:Trans("LID_RIGHTCLICK"), SpecBisTooltip:Trans("LID_OPENSETTINGS")}, {SpecBisTooltip:Trans("LID_SHIFTRIGHTCLICK"), SpecBisTooltip:Trans("LID_HIDEMINIMAPBUTTON")}},
			["funcL"] = function() SpecBisTooltip:ToggleSettings() end,
			["funcR"] = function() SpecBisTooltip:ToggleSettings() end,
			["funcSR"] = function()
				SpecBisTooltip:SV(SBTTAB, "SHOWMINIMAPBUTTON", false)
				SpecBisTooltip:HideMMBtn("SpecBisTooltip")
				SpecBisTooltip:MSG("Minimap Button is now hidden.")
			end,
			["dbkey"] = "SHOWMINIMAPBUTTON",
			["addoncompEnabled"] = SpecBisTooltip:GV(SBTTAB, "ADDONCOMPARTMENT", true)
		})

		SpecBisTooltip:After(1, function()
			if ItemRefTooltip and GameTooltip and ItemRefTooltip:HasScript("OnTooltipSetItem") and GameTooltip:HasScript("OnTooltipSetItem") then
				ItemRefTooltip:HookScript("OnTooltipSetItem", function(tooltip, ...) OnTooltipSetItem(tooltip, ...) end)
				GameTooltip:HookScript("OnTooltipSetItem", function(tooltip, ...) OnTooltipSetItem(tooltip, ...) end)
			elseif TooltipDataProcessor then
				TooltipDataProcessor.AddTooltipPostCall(Enum.TooltipDataType.Item, OnTooltipSetItem)
			end
		end, "Delay1")

		SpecBisTooltip:After(2, function() SpecBisTooltip:InitSettings() end, "InitSettings")
	end
end)
