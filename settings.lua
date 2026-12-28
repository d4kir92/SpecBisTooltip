local _, SpecBisTooltip = ...
local ICON = SpecBisTooltip:GetAddonIcon()
local DEFAULT_WIDTH = 700
local MIN_WIDTH = 580
local DEFAULT_HEIGHT = 600
local WHATSNEW_SINCE = "2026-11-21"
local validEquipSlotsClassic = {"INVTYPE_HEAD", "INVTYPE_NECK", "INVTYPE_SHOULDER", "INVTYPE_CLOAK", "INVTYPE_CHEST", "INVTYPE_WRIST", "INVTYPE_HAND", "INVTYPE_WAIST", "INVTYPE_LEGS", "INVTYPE_FEET", "INVTYPE_FINGER", "INVTYPE_TRINKET", "INVTYPE_WEAPON", "INVTYPE_2HWEAPON", "INVTYPE_WEAPONMAINHAND", "INVTYPE_HOLDABLE", "INVTYPE_RANGED", "INVTYPE_THROWN", "INVTYPE_SHIELD", "INVTYPE_RELIC",}
local validEquipSlotsRetail = {"INVTYPE_HEAD", "INVTYPE_NECK", "INVTYPE_SHOULDER", "INVTYPE_CLOAK", "INVTYPE_CHEST", "INVTYPE_WRIST", "INVTYPE_HAND", "INVTYPE_WAIST", "INVTYPE_LEGS", "INVTYPE_FEET", "INVTYPE_FINGER", "INVTYPE_TRINKET", "INVTYPE_WEAPON", "INVTYPE_2HWEAPON", "INVTYPE_WEAPONMAINHAND", "INVTYPE_HOLDABLE", "INVTYPE_RANGED", "INVTYPE_SHIELD"}
local sbt_settings = nil
local customSlotFields = {}
local function GetGuideItem(invType, key)
	local specId = SpecBisTooltip:GetTalentInfo()
	local class = SpecBisTooltip:GetPlayerClass()
	local roles = SpecBisTooltip:GetSpecRoles(class, specId)
	local num = tonumber(string.match(key, "(%d)$"))
	local _, _, _, itemId = SpecBisTooltip:GetBisSource(invType, class, specId, SpecBisTooltip:GV(SBTTAB, "PREFERREDCONTENT", "BISO"), num, true, roles and roles[1])
	local guideText = ""
	if itemId then guideText = " (" .. SpecBisTooltip:Trans("LID_GUIDEITEMID") .. ": " .. itemId .. ")" end
	return itemId, guideText
end

local function RefreshGuideItems()
	for _, field in ipairs(customSlotFields) do
		local itemId, guideText = GetGuideItem(field[1], field[4])
		field[2].Label:SetText(SpecBisTooltip:Trans("LID_ITEM") .. guideText)
		field[3].guideItemID = itemId
		field[3]:Refresh()
	end
end

function SpecBisTooltip:RefreshGuideItems()
	RefreshGuideItems()
end
local function ShowMinimapButtonDefault()
	return SpecBisTooltip:GetWoWBuild() ~= "RETAIL"
end

local function ApplyDefaults()
	SBTTAB = SBTTAB or {}
	SBTTABPC = SBTTABPC or {}
	SpecBisTooltip:SV(SBTTAB, "SHOWMINIMAPBUTTON", SpecBisTooltip:GV(SBTTAB, "SHOWMINIMAPBUTTON", ShowMinimapButtonDefault()))
	SpecBisTooltip:SV(SBTTAB, "SMALLERTOOLTIP", SpecBisTooltip:GV(SBTTAB, "SMALLERTOOLTIP", false))
	SpecBisTooltip:SV(SBTTAB, "SHOWPREBIS", SpecBisTooltip:GV(SBTTAB, "SHOWPREBIS", true))
	SpecBisTooltip:SV(SBTTAB, "SHOWOTHERSPECS", SpecBisTooltip:GV(SBTTAB, "SHOWOTHERSPECS", true))
	SpecBisTooltip:SV(SBTTAB, "SHOWOTHERCLASSES", SpecBisTooltip:GV(SBTTAB, "SHOWOTHERCLASSES", false))
	SpecBisTooltip:SV(SBTTAB, "SHOWNOTBIS", SpecBisTooltip:GV(SBTTAB, "SHOWNOTBIS", false))
	if SpecBisTooltip:GetBisPool() == "RETAIL" then
		SpecBisTooltip:SV(SBTTAB, "PREFERREDCONTENT", SpecBisTooltip:GV(SBTTAB, "PREFERREDCONTENT", "BISO"))
		SpecBisTooltip:SV(SBTTAB, "SHOWCATALYST", SpecBisTooltip:GV(SBTTAB, "SHOWCATALYST", true))
	else
		SpecBisTooltip:SV(SBTTAB, "SHOWOLDERPHASES", SpecBisTooltip:GV(SBTTAB, "SHOWOLDERPHASES", true))
	end
end

local function GetCollapsed(key)
	if key == nil then return nil end
	if type(SBTTAB) ~= "table" then return nil end
	if type(SBTTAB["COLLAPSED"]) ~= "table" then return nil end

	return SBTTAB["COLLAPSED"][key]
end

local function SetCollapsed(key, collapsed)
	if key == nil then return end
	if type(SBTTAB) ~= "table" then return end
	if type(SBTTAB["COLLAPSED"]) ~= "table" then SBTTAB["COLLAPSED"] = {} end
	if collapsed then
		SBTTAB["COLLAPSED"][key] = true
	else
		SBTTAB["COLLAPSED"][key] = nil
	end
end

local function AddCheckbox(key, value, func)
	sbt_settings:AddCheckbox({
		["label"] = "LID_" .. key,
		["search"] = key,
		["value"] = SpecBisTooltip:GV(SBTTAB, key, value),
		["func"] = function(val)
			SpecBisTooltip:SV(SBTTAB, key, val)
			if func then func(val) end
		end
	})
end

local function GetCustomSlots()
	local slots = {}
	local tab = validEquipSlotsClassic
	if SpecBisTooltip:GetBisPool() == "RETAIL" then tab = validEquipSlotsRetail end
	for _, invType in ipairs(tab) do
		if invType == "INVTYPE_FINGER" or invType == "INVTYPE_TRINKET" then
			tinsert(slots, {invType, invType .. 1})
			tinsert(slots, {invType, invType .. 2})
		else
			tinsert(slots, {invType, invType})
		end
	end

	return slots
end

local function AddItemPreview(holder, guideItemID)
	local box = holder.control
	box:ClearAllPoints()
	box:SetPoint("BOTTOMLEFT", holder, "BOTTOMLEFT", 6, 0)
	box:SetPoint("BOTTOMRIGHT", holder, "BOTTOMRIGHT", -48, 0)
	local button = CreateFrame("Button", nil, holder)
	button.guideItemID = guideItemID
	button:SetSize(32, 32)
	button:SetPoint("BOTTOMRIGHT", holder, "BOTTOMRIGHT", -4, -4)
	button:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
	button.icon = button:CreateTexture(nil, "BACKGROUND")
	button.icon:SetAllPoints()
	button.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
	button.border = button:CreateTexture(nil, "OVERLAY")
	button.border:SetTexture("Interface\\Common\\WhiteIconFrame")
	button.border:SetAllPoints()
	button.border:Hide()
	function button:ShowItemTooltip()
		if not self.itemID then return end
		GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
		GameTooltip:SetHyperlink("item:" .. self.itemID)
		GameTooltip:Show()
	end

	function button:Refresh()
		self:UnregisterEvent("GET_ITEM_INFO_RECEIVED")
		if GameTooltip:IsOwned(self) then GameTooltip:Hide() end
		self.itemID = tonumber(box:GetText())
		if box:GetText() == "" then self.itemID = self.guideItemID end
		self.link = nil
		self.border:Hide()
		if not self.itemID or self.itemID <= 0 then
			self.itemID = nil
			self:Hide()
			return
		end

		self:RegisterEvent("GET_ITEM_INFO_RECEIVED")
		local name, link, quality, _, _, _, _, _, _, texture = SpecBisTooltip:GetItemInfo(self.itemID)
		self.link = link
		self.icon:SetTexture(texture or 134400)
		if name then
			self:UnregisterEvent("GET_ITEM_INFO_RECEIVED")
			local color = ITEM_QUALITY_COLORS[quality]
			if color then
				self.border:SetVertexColor(color.r, color.g, color.b)
				self.border:Show()
			end
		end

		self:Show()
		if self:IsMouseOver() then self:ShowItemTooltip() end
	end

	button:SetScript("OnEnter", button.ShowItemTooltip)
	button:SetScript("OnLeave", function(self)
		if GameTooltip:IsOwned(self) then GameTooltip:Hide() end
	end)
	button:SetScript("OnHide", function(self)
		if GameTooltip:IsOwned(self) then GameTooltip:Hide() end
	end)
	button:SetScript("OnClick", function(self)
		if self.link then HandleModifiedItemClick(self.link) end
	end)
	button:SetScript("OnEvent", function(self, _, itemID, success)
		if itemID ~= self.itemID then return end
		self:UnregisterEvent("GET_ITEM_INFO_RECEIVED")
		if success then
			self:Refresh()
		else
			self:Hide()
		end
	end)
	box:HookScript("OnTextChanged", function() button:Refresh() end)
	button:Refresh()
	return button
end

local function AddCustomSlot(invType, key, guideText, guideItemID)
	sbt_settings:AddCategory({
		["label"] = "LID_" .. key,
		["search"] = key,
		["key"] = "CUSTOM_" .. key,
		["level"] = 2
	})

	local item = SpecBisTooltip:GV(SBTTABPC, key, "")
	if item == nil then item = "" end
	local itemField = sbt_settings:AddEditbox({
		["label"] = SpecBisTooltip:Trans("LID_ITEM") .. guideText,
		["search"] = key,
		["value"] = tostring(item),
		["numeric"] = true,
		["maxLetters"] = 10,
		["func"] = function(value) SpecBisTooltip:SV(SBTTABPC, key, tonumber(value)) end
	})

	table.insert(customSlotFields, {invType, itemField, AddItemPreview(itemField, guideItemID), key})

	local source = SpecBisTooltip:GV(SBTTABPC, key .. "_SOURCE", "")
	if source == nil then source = "" end
	sbt_settings:AddEditbox({
		["label"] = "LID_SOURCE",
		["search"] = key .. "_SOURCE",
		["value"] = tostring(source),
		["func"] = function(value)
			if value == "" then value = nil end
			SpecBisTooltip:SV(SBTTABPC, key .. "_SOURCE", value)
		end
	})
end

local function ShowWhatsNewSafe()
	if InCombatLockdown() then
		SpecBisTooltip:After(3, ShowWhatsNewSafe, "WhatsNewCombat")
		return
	end

	if SpecBisTooltip.WhatsNew then SpecBisTooltip.WhatsNew:ShowIfNew() end
end

function SpecBisTooltip:ToggleSettings()
	if sbt_settings then sbt_settings:Toggle() end
end

function SpecBisTooltip:InitSettings()
	ApplyDefaults()
	if SpecBisTooltip.GetDesign == nil then
		SpecBisTooltip:InitAddonDesign({
			["getDB"] = function() return SBTTAB end,
			["key"] = "DESIGN",
			["default"] = "modern"
		})
	end

	sbt_settings = SpecBisTooltip:CreateUIWindow({
		["name"] = "SpecBisTooltipSettings",
		["pTab"] = {"CENTER"},
		["width"] = math.max(MIN_WIDTH, SpecBisTooltip:GV(SBTTAB, "WINDOWWIDTH", DEFAULT_WIDTH)),
		["height"] = SpecBisTooltip:GV(SBTTAB, "WINDOWHEIGHT", DEFAULT_HEIGHT),
		["minWidth"] = MIN_WIDTH,
		["minHeight"] = 300,
		["navigation"] = "pages",
		["navWidth"] = 192,
		["design"] = SpecBisTooltip:GetDesign(),
		["onResize"] = function(width, height)
			SpecBisTooltip:SV(SBTTAB, "WINDOWWIDTH", width)
			SpecBisTooltip:SV(SBTTAB, "WINDOWHEIGHT", height)
		end,
		["getCollapsed"] = function(key) return GetCollapsed(key) end,
		["setCollapsed"] = function(key, collapsed) SetCollapsed(key, collapsed) end,
		["title"] = format("|T%d:16:16:0:0|t SpecBisTooltip v%s", ICON, SpecBisTooltip:GetVersion())
	})

	SBTTAB.WHATSNEW = SBTTAB.WHATSNEW or {}
	SpecBisTooltip.WhatsNew = SpecBisTooltip:CreateUIWhatsNew({
		["name"] = "SpecBisTooltipWhatsNew",
		["title"] = format("|T%d:16:16:0:0|t SpecBisTooltip v%s", ICON, SpecBisTooltip:GetVersion()),
		["db"] = SBTTAB.WHATSNEW,
		["since"] = WHATSNEW_SINCE,
		["getSettings"] = function() return sbt_settings end
	})

	sbt_settings:SuspendLayout()
	sbt_settings:AddSearch()
	sbt_settings:AddDiscordFooter("https://discord.gg/SvfCbfZDKp")
	sbt_settings:AddCategory({
		["label"] = "LID_TOOLTIP",
		["search"] = "TOOLTIP",
		["key"] = "TOOLTIP",
		["level"] = 1,
		["navIcon"] = "Interface\\Icons\\INV_Misc_Note_02",
		["navSection"] = "LID_NAV_TOOLTIPS"
	})

	AddCheckbox("SMALLERTOOLTIP", false)
	AddCheckbox("SHOWPREBIS", true)
	AddCheckbox("SHOWNOTBIS", false)
	sbt_settings:AddCategory({
		["label"] = "LID_OTHERSPECS",
		["search"] = "OTHERSPECS OTHERCLASSES",
		["key"] = "TOOLTIP_OTHERS",
		["level"] = 2
	})

	AddCheckbox("SHOWOTHERSPECS", true)
	AddCheckbox("SHOWOTHERCLASSES", false)
	if SpecBisTooltip:GetBisPool() == "RETAIL" then
		sbt_settings:AddCategory({
			["label"] = "LID_PREFERREDCONTENT",
			["search"] = "PREFERREDCONTENT CATALYST",
			["key"] = "CONTENT",
			["level"] = 1,
			["navIcon"] = "Interface\\Icons\\Achievement_Boss_CThun",
			["navSection"] = "LID_NAV_FEATURES"
		})

		sbt_settings:AddDropdown({
			["label"] = "LID_PREFERREDCONTENT",
			["search"] = "PREFERREDCONTENT",
			["value"] = SpecBisTooltip:GV(SBTTAB, "PREFERREDCONTENT", "BISO"),
			["choices"] = {
				{
					["value"] = "BISO",
					["label"] = "LID_PREFERREDBISO"
				},
				{
					["value"] = "BISR",
					["label"] = "LID_PREFERREDBISR"
				},
				{
					["value"] = "BISM",
					["label"] = "LID_PREFERREDBISM"
				},
			},
			["func"] = function(value) SpecBisTooltip:SV(SBTTAB, "PREFERREDCONTENT", value) end
		})

		AddCheckbox("SHOWCATALYST", true)
	else
		sbt_settings:AddCategory({
			["label"] = "LID_CURRENTPHASE",
			["search"] = "CURRENTPHASE PHASE FERAL",
			["key"] = "PHASE",
			["level"] = 1,
			["navIcon"] = "Interface\\Icons\\INV_Misc_PocketWatch_01",
			["navSection"] = "LID_NAV_FEATURES"
		})

		local phaseKey = SpecBisTooltip:GetPhaseSettingKey()
		local phaseChoices = {
			{
				["value"] = "AUTO",
				["label"] = "LID_PHASEAUTO"
			}
		}

		for _, number in ipairs(SpecBisTooltip:GetPhaseNumbers()) do
			table.insert(phaseChoices, {
				["value"] = number,
				["label"] = SpecBisTooltip:GetPhaseName(number)
			})
		end

		sbt_settings:AddDropdown({
			["label"] = "LID_CURRENTPHASE",
			["search"] = "CURRENTPHASE",
			["value"] = SpecBisTooltip:GV(SBTTAB, phaseKey, "AUTO"),
			["choices"] = phaseChoices,
			["func"] = function(value) SpecBisTooltip:SV(SBTTAB, phaseKey, value) end
		})

		AddCheckbox("SHOWOLDERPHASES", true)
		if SpecBisTooltip:HasMergedFeral() and SpecBisTooltip:GetPlayerClass() == "DRUID" then
			sbt_settings:AddDropdown({
				["label"] = "LID_FERALROLE",
				["search"] = "FERALROLE",
				["added"] = WHATSNEW_SINCE,
				["value"] = SpecBisTooltip:GV(SBTTAB, "FERALROLE", "BOTH"),
				["choices"] = {
					{
						["value"] = "BOTH",
						["label"] = "LID_FERALBOTH"
					},
					{
						["value"] = "DPS",
						["label"] = "LID_FERALDPS"
					},
					{
						["value"] = "TANK",
						["label"] = "LID_FERALTANK"
					},
				},
				["func"] = function(value)
					SpecBisTooltip:SV(SBTTAB, "FERALROLE", value)
					RefreshGuideItems()
				end
			})
		end
	end

	sbt_settings:AddCategory({
		["label"] = "LID_CUSTOMBISIDS",
		["search"] = "CUSTOMBISIDS",
		["key"] = "CUSTOMBISIDS",
		["level"] = 1,
		["navIcon"] = "Interface\\Icons\\INV_Misc_Gear_01",
		["navSection"] = "LID_NAV_FEATURES"
	})

	for _, slot in ipairs(GetCustomSlots()) do
		local itemId, guideText = GetGuideItem(slot[1], slot[2])
		AddCustomSlot(slot[1], slot[2], guideText, itemId)
	end

	sbt_settings:AddCategory({
		["label"] = "LID_GENERAL",
		["search"] = "GENERAL",
		["key"] = "GENERAL",
		["level"] = 1,
		["navIcon"] = "Interface\\Icons\\Trade_Engineering",
		["navSection"] = "LID_NAV_ADDON"
	})

	sbt_settings:AddAddonGeneralSettings({
		["getDB"] = function() return SBTTAB end,
		["designAdded"] = "2026-12-28",
		["mmBtnName"] = "SpecBisTooltip",
		["mmBtnKey"] = "SHOWMINIMAPBUTTON",
		["mmBtnDefault"] = ShowMinimapButtonDefault(),
		["compKey"] = "ADDONCOMPARTMENT",
		["compAdded"] = "2026-12-28",
		["whatsNew"] = SpecBisTooltip.WhatsNew,
		["whatsNewAdded"] = WHATSNEW_SINCE
	})

	sbt_settings:ResumeLayout()
	SpecBisTooltip:After(3, ShowWhatsNewSafe, "WhatsNew")
end
