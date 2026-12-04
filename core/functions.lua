local MCL, MCLcore = ...;

-- 12.1.5 removed the deprecated global item functions, and every mount
-- built from an item died on the first call with "attempt to call a nil
-- value".  C_Item has carried the same calls for several expansions;
-- falling back to the global keeps the older clients the .toc still
-- lists working.
local GetItemInfo = (C_Item and C_Item.GetItemInfo) or GetItemInfo
local GetItemIcon = (C_Item and C_Item.GetItemIconByID) or GetItemIcon

MCLcore.Function = {};
local MCL_functions = MCLcore.Function;
local L = MCLcore.L

MCLcore.mounts = {}
MCLcore.stats= {}
MCLcore.overviewStats = {}
MCLcore.overviewFrames = {}
MCLcore.mountFrames = {}
MCLcore.mountCheck = {}
MCLcore.addon_name = L["MCL | Mount Collection Log"]
MCLcore.pinnedMountsChanged = false  -- Flag to track if pinned mounts have been modified


function MCL_functions:getFaction()
    -- * --------------------------------
    -- * Get's player faction
    -- * --------------------------------
	if UnitFactionGroup("player") == "Alliance" then
		return "Horde" -- Inverse
	else
		return "Alliance" -- Inverse
	end
end

-- local function IsMountFactionSpecific(id)
--     if string.sub(id, 1, 1) == "m" then
--         mount_Id = string.sub(id, 2, -1)
--         local mountName, spellID, icon, _, _, _, _, isFactionSpecific, faction, _, isCollected, mountID, _ = C_MountJournal.GetMountInfoByID(mount_Id)
--         return faction, isFactionSpecific
--     else
--         mount_Id = C_MountJournal.GetMountFromItem(id)
--         local mountName, spellID, icon, _, _, _, _, isFactionSpecific, faction, _, isCollected, mountID, _ = C_MountJournal.GetMountInfoByID(mount_Id)
--         return faction, isFactionSpecific
--     end
-- end

local function GetMountInfoByIDChecked(mount_Id)
    local mountName, spellID, icon, _, _, _, _, isFactionSpecific, faction, _, isCollected, mountID, _ = C_MountJournal.GetMountInfoByID(mount_Id)
    return faction, isFactionSpecific
end

local function IsMountFactionSpecific(id)
    local mount_Id, ok, faction, isFactionSpecific

    if string.sub(id, 1, 1) == "m" then
        mount_Id = string.sub(id, 2, -1)
    else
        -- Use session cache to avoid unreliable GetMountFromItem
        if MCLcore.itemToMountCache and MCLcore.itemToMountCache[id] then
            mount_Id = MCLcore.itemToMountCache[id]
        else
            mount_Id = C_MountJournal.GetMountFromItem(id)
            if mount_Id and MCLcore.itemToMountCache then
                MCLcore.itemToMountCache[id] = mount_Id
            end
        end
    end

    -- Use pcall to execute GetMountInfoByIDChecked and capture any error
    local ok, faction, isFactionSpecific = pcall(GetMountInfoByIDChecked, mount_Id)

    -- If an error occurred, print the error message along with the id that caused the error
    if not ok then
        return nil, nil
    end
    -- Faction-locked to obtain, though the journal says either faction can use it
    local locked = MCLcore.factionLockedMounts and MCLcore.factionLockedMounts[tonumber(mount_Id)]
    if locked ~= nil then
        return locked, true
    end
    return faction, isFactionSpecific
end

MCLcore.Function.IsMountFactionSpecific = IsMountFactionSpecific

function MCL_functions:resetToDefault(setting)
    if setting == nil then
        MCL_SETTINGS = {}        
        MCL_SETTINGS.unobtainable = false
        MCL_SETTINGS.hideCollectedMounts = false
    end
    if setting == "Opacity" or setting == nil then
        MCL_SETTINGS.opacity = 0.94
    end
    if setting == "Texture" or setting == nil then
        MCL_SETTINGS.statusBarTexture = nil
    end
    if setting == "Colors" or setting == nil then
        MCL_SETTINGS.progressColors = {
            low = {
                ["a"] = 1,
                ["r"] = 0.929,
                ["g"] = 0.007,
                ["b"] = 0.019,
            },
            high = {
                ["a"] = 1,
                ["r"] = 0.1,
                ["g"] = 0.9,
                ["b"] = 0.1,
            },
            medium = {
                ["a"] = 1,
                ["r"] = 0.941,
                ["g"] = 0.658,
                ["b"] = 0.019,
            },
            complete = {
                ["a"] = 1,
                ["r"] = 0,
                ["g"] = 0.5,
                ["b"] = 0.9,
            },
        }
    end
    if setting == "HideCollectedMounts" or setting == nil then
        MCL_SETTINGS.hideCollectedMounts = false
    end
    if setting == "MountsPerRow" or setting == nil then
        MCL_SETTINGS.mountsPerRow = 12
    end
    if setting == "MountCardHover" or setting == nil then
        MCL_SETTINGS.enableMountCardHover = true
    end
    if setting == "Toast" or setting == nil then
        MCL_SETTINGS.enableCollectedToast = true
        MCL_SETTINGS.enableCollectedSound = true
        MCL_SETTINGS.enableCategoryCompleteToast = true
        MCL_SETTINGS.enableCategoryCompleteSound = true
        MCL_SETTINGS.enableSectionCompleteToast = true
        MCL_SETTINGS.enableSectionCompleteSound = true
        MCL_SETTINGS.toastPosition = nil
    end
    if setting == "Animations" or setting == nil then
        MCL_SETTINGS.enableAnimations = true
    end
end

if MCL_SETTINGS == nil then
    MCLcore.Function:resetToDefault()
end

-- Ensure mountsPerRow setting exists for existing users
if MCL_SETTINGS.mountsPerRow == nil then
    MCL_SETTINGS.mountsPerRow = 12
end

-- Ensure enableMountCardHover setting exists for existing users
if MCL_SETTINGS.enableMountCardHover == nil then
    MCL_SETTINGS.enableMountCardHover = true
end

-- Ensure toast settings exist for existing users
if MCL_SETTINGS.enableCollectedToast == nil then
    MCL_SETTINGS.enableCollectedToast = true
end
if MCL_SETTINGS.enableCollectedSound == nil then
    MCL_SETTINGS.enableCollectedSound = true
end
if MCL_SETTINGS.enableCategoryCompleteToast == nil then
    MCL_SETTINGS.enableCategoryCompleteToast = true
end
if MCL_SETTINGS.enableCategoryCompleteSound == nil then
    MCL_SETTINGS.enableCategoryCompleteSound = true
end
if MCL_SETTINGS.enableSectionCompleteToast == nil then
    MCL_SETTINGS.enableSectionCompleteToast = true
end
if MCL_SETTINGS.enableSectionCompleteSound == nil then
    MCL_SETTINGS.enableSectionCompleteSound = true
end

-- Ensure the animation toggle exists for existing users
if MCL_SETTINGS.uiScale == nil then
    MCL_SETTINGS.uiScale = 1
end
if MCL_SETTINGS.showReadyToast == nil then
    MCL_SETTINGS.showReadyToast = false
end
if MCL_SETTINGS.enableAnimations == nil then
    MCL_SETTINGS.enableAnimations = true
end

-- Tables Mounts into Global List
function MCL_functions:TableMounts(id, frame, section, category)
    local mount = {
        id = id,
        frame = frame,
        section =  section,
        category = category,
    }
    table.insert(MCLcore.mounts, mount)
end

-- Styled copy/link popup - MCL themed, reusable for URLs and text
-- Namespaced under MCLcore.Function; global alias kept for backward compat
function MCL_functions:ShowEditBox(text)
    KethoEditBox_Show(text)  -- delegate to setup function below
end
function KethoEditBox_Show(text)
    if not KethoEditBox then
        local f = CreateFrame("Frame", "KethoEditBox", UIParent, "BackdropTemplate")
        f:SetPoint("CENTER")
        f:SetSize(500, 50)
        f:SetFrameStrata("DIALOG")

        f:SetBackdrop({
            bgFile = "Interface\\Buttons\\WHITE8x8",
            edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
            edgeSize = 8,
            insets = { left = 2, right = 2, top = 2, bottom = 2 },
        })
        f:SetBackdropColor(unpack(MCL_COLORS.SURFACE_PANEL))
        f:SetBackdropBorderColor(MCL_SHADE("BORDER_ACCENT_DIM", 0.8))

        -- Movable
        f:SetMovable(true)
        f:SetClampedToScreen(true)
        f:EnableMouse(true)
        f:SetScript("OnMouseDown", function(self, button)
            if button == "LeftButton" then
                self:StartMoving()
            end
        end)
        f:SetScript("OnMouseUp", f.StopMovingOrSizing)

        -- Ctrl+C label
        local copyLabel = f:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
        copyLabel:SetPoint("LEFT", f, "LEFT", 10, 0)
        copyLabel:SetText(L["Ctrl+C:"])
        copyLabel:SetTextColor(unpack(MCL_COLORS.TEXT_MUTED))

        -- EditBox
        local eb = CreateFrame("EditBox", "KethoEditBoxEditBox", f)
        eb:SetPoint("LEFT", copyLabel, "RIGHT", 6, 0)
        eb:SetPoint("RIGHT", f, "RIGHT", -30, 0)
        eb:SetHeight(20)
        eb:SetFontObject("ChatFontNormal")
        eb:SetAutoFocus(false)
        eb:SetScript("OnEscapePressed", function() f:Hide() end)

        -- Close button
        local closeBtn = CreateFrame("Button", nil, f)
        closeBtn:SetSize(16, 16)
        closeBtn:SetPoint("RIGHT", f, "RIGHT", -6, 0)
        closeBtn:SetNormalTexture("Interface\\Buttons\\UI-Panel-MinimizeButton-Up")
        closeBtn:SetHighlightTexture("Interface\\Buttons\\UI-Panel-MinimizeButton-Highlight")
        closeBtn:SetScript("OnClick", function() f:Hide() end)

        f:Show()
    end

    if text then
        KethoEditBoxEditBox:SetText(text)
        KethoEditBoxEditBox:SetFocus()
        KethoEditBoxEditBox:HighlightText()
    end
    KethoEditBox:Show()
end

function MCL_functions:simplearmoryLink()
    local region = GetCVar("portal")

    local realmName = GetRealmName()

    local playerName = UnitName("player")

    local string = "https://simplearmory.com/#/"..region.."/"..realmName.."/"..playerName

    KethoEditBox_Show(string)

end

function MCL_functions:dfaLink()
    local region = GetCVar("portal")

    local realmName = GetRealmName()

    local playerName = UnitName("player")

    local string = "https://www.dataforazeroth.com/characters/"..region.."/"..realmName.."/"..playerName

    KethoEditBox_Show(string)

end

function MCL_functions:reportLink()
    KethoEditBox_Show("https://discord.gg/YvrpHSyqtj")
end

function MCL_functions:compareLink()
    local region = GetCVar("portal")

    local realmName = GetRealmName()

    local playerName = UnitName("player")
    local targetName, targetRealm
    if UnitIsPlayer("target") then
        targetName, targetRealm = UnitName("target")
        if targetRealm == nil then
            targetRealm = realmName
        end
    else
        KethoEditBox_Show(L["Mount off requires a target"])
        return
    end
    
    local string = "https://wow-mcl.herokuapp.com/?realma="..region.."."..realmName.."&charactera="..playerName.."&realmb="..region.."."..targetRealm.."&characterb="..targetName
    
    KethoEditBox_Show(string)
end

-- Does this section hold anything this character could ever collect?
-- true  - at least one mount the journal knows and this faction can use
-- false - the loaded journal has accounted for every mount, and each is
--         either the other faction's or not in the journal at all
-- nil   - cannot tell yet (journal still loading, or an item not cached)
--
-- On Forever every mount left in Unconfirmed is Horde-only, so an Alliance
-- character got an Unconfirmed tab reading 0/0 with nothing behind it.
-- Answering nil whenever in doubt is what keeps a cold login from hiding
-- every section before the journal is ready.
local function SectionHasAnythingForChar(section)
    local cats = section.mounts and section.mounts.categories
    if type(cats) ~= "table" then return true end   -- Pinned, Hidden, Overview
    local journalReady = C_MountJournal.GetNumMounts
        and (C_MountJournal.GetNumMounts() or 0) > 0
    local playerFaction = UnitFactionGroup("player")
    local sawAny = false
    for _, cat in pairs(cats) do
        for _, key in ipairs((type(cat) == "table" and cat.mounts) or {}) do
            local id = MCL_functions:GetMountID(key)
            if not id or id <= 0 then return nil end
            local name, _, _, _, _, _, _, isFactionSpecific, faction = C_MountJournal.GetMountInfoByID(id)
            if name then
                if not isFactionSpecific then return true end
                local side = (faction == 0 and "Horde") or (faction == 1 and "Alliance") or nil
                if side == nil or side == playerFaction then return true end
            elseif not journalReady then
                return nil
            end
            sawAny = true
        end
    end
    -- Not "sawAny and false or nil": with false in the middle, Lua's and/or
    -- idiom always falls through to nil, and nothing would ever be dropped.
    if sawAny then return false end
    return nil
end

function MCL_functions:initSections()
    -- * --------------------------------
    -- * Create variables and assign strings to each section.
    -- * --------------------------------

    local faction = MCL_functions:getFaction()
    MCLcore.sections = {}

    for i, v in ipairs(MCLcore.sectionNames) do
        -- Skip the opposite faction's section, and any section confirmed
        -- to hold nothing this character can collect.
        if v.name ~= faction and SectionHasAnythingForChar(v) ~= false then
            table.insert(MCLcore.sections, v)
        end
    end

    -- Reuse the nav frame rather than rebuilding it.
    --
    -- initSections runs more than once - again when mounts resolve late,
    -- and on the recovery path - and this line used to hand back a brand
    -- new nav each time, parented to the same window and drawn straight
    -- on top of the one before it.  The old one was never hidden, so its
    -- section counts stayed on screen underneath the new ones: two
    -- numbers in the same place, which is the doubled text people saw.
    -- The counts differed because the old nav was built before the late
    -- mounts resolved, which is also why it only showed up sometimes.
    --
    -- SetTabs tears down and rebuilds the tabs on the frame it is given,
    -- so keeping the frame loses nothing.  The overview below has always
    -- been guarded this way.
    local nav = MCLcore.MCL_MF_Nav
    local reusable = nav and nav.IsObjectType and nav:IsObjectType("Frame")
        and nav:GetParent() == MCLcore.MCL_MF

    if not reusable then
        -- A nav belonging to a window that has gone: get rid of it rather
        -- than leaving it parented and visible.
        if nav and nav.Hide then
            nav:Hide()
            nav:ClearAllPoints()
            nav:SetParent(nil)
        end
        MCLcore.MCL_MF_Nav = MCLcore.Frames:createNavFrame(MCLcore.MCL_MF, MCLcore.L["Sections"])
    end

    -- Create the overview parent frame before SetTabs
    if not MCLcore.overview or not MCLcore.overview:IsObjectType("Frame") then
        -- Use dynamic width from the actual main frame instead of a hardcoded value
        local curWidth = MCLcore.Frames:GetCurrentFrameDimensions()
        MCLcore.overview = CreateFrame("Frame", nil, MCL_mainFrame.ScrollChild, "BackdropTemplate")
        MCLcore.overview:SetSize(curWidth - 40, 550)  -- Symmetric padding within scroll viewport
        MCLcore.overview:SetPoint("TOPLEFT", MCL_mainFrame.ScrollChild, "TOPLEFT", 10, 0)  -- Consistent with other content frames
        MCLcore.overview:SetBackdropColor(unpack(MCL_COLORS.TRANSPARENT))
    end
    -- Build the overview content into the overview frame
    MCLcore.Frames:createOverviewCategory(MCLcore.sections, MCLcore.overview)

    local tabFrames, numTabs = MCLcore.Frames:SetTabs() 

    MCLcore.sectionFrames = {}
    for i=1, numTabs do
        -- The section frames are already created in SetTabs, just reference them
        if tabFrames and tabFrames[i] then
            table.insert(MCLcore.sectionFrames, tabFrames[i])
        end
    end    
end


-- * --------------------------------
-- * /mcl audit
-- * --------------------------------
-- Checks every mount MCL lists against the live mount journal and reports
-- the ones the journal has never heard of. Built for Forever, which ships
-- mount rows the journal does not expose - GetMountInfoByID returns nothing
-- for them - but just as useful on retail after a patch. The data files are
-- generated from the client's database tables, which cannot see this; only
-- the running game can.
function MCL_functions:AuditJournal()
    local numJournal = C_MountJournal.GetNumMounts and C_MountJournal.GetNumMounts() or 0
    if numJournal == 0 then
        print("|cff00CCFF[MCL]|r The mount journal has not loaded yet - try again in a few seconds.")
        return
    end

    local seen, missing, unresolved = {}, {}, 0
    local present, factionSpecific = 0, 0
    for _, section in ipairs(MCLcore.sectionNames or {}) do
        local cats = section.mounts and section.mounts.categories
        if type(cats) == "table" then
            for _, cat in pairs(cats) do
                for _, key in ipairs((type(cat) == "table" and cat.mounts) or {}) do
                    local id = MCL_functions:GetMountID(key)
                    if not id or id <= 0 then
                        unresolved = unresolved + 1
                    elseif not seen[id] then
                        seen[id] = true
                        local name, _, _, _, _, _, _, isFactionSpecific = C_MountJournal.GetMountInfoByID(id)
                        if name then
                            present = present + 1
                            if isFactionSpecific then factionSpecific = factionSpecific + 1 end
                        else
                            missing[#missing + 1] = string.format("m%d  %s / %s",
                                id, tostring(section.name), tostring(cat.name or "?"))
                        end
                    end
                end
            end
        end
    end

    print(string.format("|cff00CCFF[MCL]|r Journal audit: %d listed mounts in the journal "
        .. "(%d faction-specific), |cffFF6060%d not in it|r, %d unresolved.",
        present, factionSpecific, #missing, unresolved))
    table.sort(missing)
    for _, line in ipairs(missing) do
        print("    " .. line)
    end
end

function MCL_functions:GetCollectedMounts()
    local mounts = {}
    for k,v in pairs(C_MountJournal.GetMountIDs()) do
        local mountName, spellID, icon, _, isUsable, _, _, isFactionSpecific, faction, _, isCollected, mountID = C_MountJournal.GetMountInfoByID(v)
        if isCollected then
            if faction then
                if faction == 1 then
                    faction = "Alliance"
                else
                    faction = "Horde"
                end
            end
            if (isFactionSpecific == false) or (isFactionSpecific == true and faction == UnitFactionGroup("player")) then                     
                table.insert(mounts, mountID)
            end   
        end
    end
end

function MCL_functions:CreateBorder(frame, side)
    frame.borders = frame:CreateLine(nil, "BACKGROUND", nil, 0)
    local l = frame.borders
    l:SetThickness(1)
    l:SetColorTexture(MCL_SHADE("HIGHLIGHT_WHITE", 0.4))
	l:SetStartPoint("BOTTOM"..side)
	l:SetEndPoint("TOP"..side)
    return frame
end


function MCL_functions:CreateFullBorder(self)
    if not self.borders then
        self.borders = {}
        for i=1, 4 do
            self.borders[i] = self:CreateLine(nil, "BACKGROUND", nil, 0)
            local l = self.borders[i]
            l:SetThickness(2)
            l:SetColorTexture(unpack(MCL_COLORS.OVERLAY_SCRIM))
            if i==1 then
                l:SetStartPoint("TOPLEFT", 0, 1)
                l:SetEndPoint("TOPRIGHT", 0, 1)
            elseif i==2 then
                l:SetStartPoint("TOPRIGHT", 0, 1)
                l:SetEndPoint("BOTTOMRIGHT", 0, 2)
            elseif i==3 then
                l:SetStartPoint("BOTTOMRIGHT", 0, 2)
                l:SetEndPoint("BOTTOMLEFT", 0, 2)
            else
                l:SetStartPoint("BOTTOMLEFT", 0, 2)
                l:SetEndPoint("TOPLEFT", 0, 1)
            end
        end
    end
end

function MCL_functions:getTableLength(set)
    local i = 0
    for _ in pairs(set) do
        i = i + 1
    end
    return i
end

function MCL_functions:SetMouseClickFunctionality(frame, mountID, mountName, itemLink, spellID, isSteadyFlight, isPin)

    local lastLeftClick = 0
    frame:SetScript("OnMouseDown", function(self, button)
        if button == 'RightButton' and IsAltKeyDown() and MCL_SETTINGS and MCL_SETTINGS.enableHiddenMounts then
            -- Alt + Right-Click: hide / un-hide this mount (feature must be enabled in settings)
            MCLcore.Function:ToggleHidden(mountID, frame)
            return
        end
        if IsControlKeyDown() then
            if button == 'LeftButton' then
                DressUpMount(mountID)
            elseif button == 'RightButton' then
                -- Allow pinning of both collected and uncollected mounts
                -- Initialize MCL_PINNED if it doesn't exist
                if not MCL_PINNED then
                    MCL_PINNED = {}
                end
                
                local pin = false
                local pin_count = #MCL_PINNED
                for i=1, pin_count do
                    if MCL_PINNED[i].mountID == "m"..mountID then
                        pin = i
                        if isPin then break end
                    end
                end

                if pin ~= false then
                    if frame.pin then
                        frame.pin:SetAlpha(0)
                    end
                    table.remove(MCL_PINNED, pin)
                    MCLcore.Function:RebuildPinnedLookup()
                    
                    -- Set flag to indicate pinned mounts have been modified
                    MCLcore.pinnedMountsChanged = true
                    
                    -- Update all pin icons for this mount
                    MCLcore.Function:UpdateAllPinIcons(mountID)

                    if isPin then
                        -- Refresh the pinned section by recreating it
                        if MCLcore.pinnedFrame then
                            -- Clear existing mount frames more thoroughly
                            if MCLcore.mountFrames[1] then
                                for _, oldFrame in ipairs(MCLcore.mountFrames[1]) do
                                    if oldFrame and oldFrame:GetParent() then
                                        oldFrame:Hide()
                                        oldFrame:SetParent(nil)
                                    end
                                end
                            end
                            
                            -- Also clear any untracked children of PinnedFrame
                            local children = {MCLcore.pinnedFrame:GetChildren()}
                            for _, child in ipairs(children) do
                                if child and child:IsObjectType("Button") and child.mountID then
                                    child:Hide()
                                    child:SetParent(nil)
                                end
                            end
                            
                            MCLcore.mountFrames[1] = {}
                            
                            -- Clean up invalid pinned mounts before recreating
                            MCLcore.Function:CleanupInvalidPinnedMounts()
                            
                            -- Recreate the pinned section content
                            local overflow, mountFrame = MCLcore.Function:CreateMountsForCategory(MCL_PINNED, MCLcore.pinnedFrame, 30, MCLcore.pinnedTab, true, true)
                            MCLcore.mountFrames[1] = mountFrame
                        end
                    else
                        local index = 0
                        -- Initialize MCLcore.mountFrames[1] if it doesn't exist
                        if not MCLcore.mountFrames[1] then
                            MCLcore.mountFrames[1] = {}
                        end
                        for k,v in pairs(MCLcore.mountFrames[1]) do
                            index = index + 1
                            if tostring(v.mountID) == tostring(mountID) then
                                MCLcore.mountFrames[1][index]:Hide()                                
                                table.remove(MCLcore.mountFrames[1],  index)
                                for kk,vv in ipairs(MCLcore.mountFrames[1]) do
                                    if kk == 1 then
                                        vv:SetParent(MCLcore.pinnedFrame)
                                        vv:Show()
                                    else
                                        vv:SetParent(MCLcore.mountFrames[1][kk-1])
                                        vv:Show()
                                    end
                                end                                
                            end
                        end
                        
                        -- Refresh the pinned tab layout after unpinning
                        if MCL_frames and MCL_frames.RefreshLayout then
                            -- Check if we're currently viewing the Pinned tab
                            local isPinnedTabActive = false
                            if MCLcore.currentlySelectedTab and MCLcore.currentlySelectedTab.section and MCLcore.currentlySelectedTab.section.name == "Pinned" then
                                isPinnedTabActive = true
                            end
                            
                            -- Refresh the layout to update the pinned content
                            MCLcore.Frames:RefreshLayout()
                            
                            -- If we were on the Pinned tab, reselect it
                            if isPinnedTabActive and MCLcore.MCL_MF_Nav and MCLcore.MCL_MF_Nav.tabs then
                                for _, tab in ipairs(MCLcore.MCL_MF_Nav.tabs) do
                                    if tab.section and tab.section.name == "Pinned" then
                                        tab:GetScript("OnClick")(tab)
                                        break
                                    end
                                end
                            end
                        end
                    end
                else	                            
                    if frame.pin then
                        frame.pin:SetAlpha(1)
                    end
                    local t = {
                        mountID = "m"..mountID,
                        category = frame.category,
                        section = frame.section
                    }
                    if pin_count == 0 then
                        MCL_PINNED[1] = t
                    else
                        MCL_PINNED[pin_count+1] = t
                    end
                    MCLcore.Function:RebuildPinnedLookup()
                    
                    -- Set flag to indicate pinned mounts have been modified
                    MCLcore.pinnedMountsChanged = true
                    
                    MCLcore.Function:CreatePinnedMount(mountID, frame.category, frame.section)
                    -- Update all pin icons for this mount
                    MCLcore.Function:UpdateAllPinIcons(mountID)

                    -- Refresh the pinned tab layout after pinning
                    C_Timer.After(0.1, function()
                        if MCL_frames and MCL_frames.SetTabs then
                            -- Check if we're currently viewing the Pinned tab
                            local isPinnedTabActive = false
                            if MCLcore.currentlySelectedTab and MCLcore.currentlySelectedTab.section and MCLcore.currentlySelectedTab.section.name == "Pinned" then
                                isPinnedTabActive = true
                            end
                            
                            -- Refresh the tabs to update the pinned content
                            MCLcore.Frames:SetTabs()
                            
                            -- If we were on the Pinned tab, reselect it
                            if isPinnedTabActive and MCLcore.MCL_MF_Nav and MCLcore.MCL_MF_Nav.tabs then
                                for _, tab in ipairs(MCLcore.MCL_MF_Nav.tabs) do
                                    if tab.section and tab.section.name == "Pinned" then
                                        tab:GetScript("OnClick")(tab)
                                        break
                                    end
                                end
                            end
                        end
                    end)

                end
            end               
        elseif button=='LeftButton' then
            if IsShiftKeyDown() then
                -- Handle shift-click to link mount in chat
                if itemLink and ChatEdit_GetActiveWindow() then
                    ChatEdit_InsertLink(itemLink)
                elseif spellID then
                    local spellLink = C_Spell.GetSpellLink(spellID)
                    if spellLink and ChatEdit_GetActiveWindow() then
                        ChatEdit_InsertLink(spellLink)
                    end
                end
            else
                -- Double-click to summon collected mount
                local now = GetTime()
                if (now - lastLeftClick) < 0.3 then
                    if IsMountCollected(mountID) then
                        C_MountJournal.SummonByID(mountID)
                    end
                    lastLeftClick = 0
                else
                    lastLeftClick = now
                    -- Single-click: toggle dragonriding popup if applicable
                    if isSteadyFlight and not isPin then
                        if frame.pop and frame.pop:IsShown() then 
                            frame.pop:Hide()
                        elseif frame.pop then
                            frame.pop:Show()
                        end
                    end
                end
            end
        elseif button == 'RightButton' and not IsControlKeyDown() then
            -- Right-click to show/hide mount card
            if MCLcore and MCLcore.MountCard then
                local mountData = {
                    mountID = mountID,
                    id = mountID,
                    name = mountName,
                    category = frame.category,
                    section = frame.section
                }
                MCLcore.MountCard.Toggle(mountData, frame)
            end
        end
        if button == 'MiddleButton' then
            -- Middle click to cast mount if it's collected
            if IsMountCollected(mountID) then
                CastSpellByName(mountName);
            end
        end
    end)
end

-- Adds an "Origin: Section > Category" line to GameTooltip for pinned mounts
local function AddOriginTooltipLine(frame, isPinned)
    if isPinned and frame.section and frame.category then
        local origin
        local sec = L[frame.section]
        local cat = L[frame.category]
        if frame.section ~= "Unknown" and frame.category ~= "Unknown" then
            origin = sec .. " > " .. cat
        elseif frame.section ~= "Unknown" then
            origin = sec
        elseif frame.category ~= "Unknown" then
            origin = cat
        end
        if origin then
            GameTooltip:AddLine(L["Origin:"] .. " " .. origin, 0.5, 0.7, 1)
        end
    end
end

-- Put an item's tooltip on screen, cached or not.
--
-- GetItemInfo returns nothing for an item the client has never seen, and
-- the callers below resolve their link ONCE when the button is built -
-- at login, when almost nothing is cached.  The nil was then captured in
-- the hover closure for the lifetime of that button, and the draw was
-- wrapped in `if (itemLink)` with no else, so those mounts showed no
-- tooltip at all, however many times you hovered.  Which mounts were
-- affected came down to what happened to be in the cache, so it looked
-- arbitrary - and the mount card still appeared, because it does not
-- come through here.
--
-- SetItemByID works on an uncached item: it asks the server and fills
-- the tooltip in when the reply lands.  Re-reading GetItemInfo at hover
-- time also gives a second chance to find it cached by then.
local function ShowItemTooltip(frame, itemId)
    local _, link = GetItemInfo(itemId)
    if link then
        frame:SetHyperlinksEnabled(true)
        GameTooltip:SetHyperlink(link)
    else
        GameTooltip:SetItemByID(itemId)
    end
end

function MCL_functions:LinkMountItem(id, frame, pin, dragonriding)
	--Adding a tooltip for mounts
    if string.sub(id, 1, 1) == "m" then
        id = string.sub(id, 2, -1)
        local mountName, spellID, icon, _, _, _, _, isFactionSpecific, faction, _, isCollected, mountID, isSteadyFlight = C_MountJournal.GetMountInfoByID(id)

        frame:HookScript("OnEnter", function()
            -- Pre-check if mount data is available before showing tooltip
            local function isSourceDataReady()
                local _, description, source, _, mountTypeID, _, _, _, _ = C_MountJournal.GetMountInfoExtraByID(id)
                return source and source ~= ""
            end
            
            -- If source data is ready, show tooltip immediately
            if isSourceDataReady() then
                GameTooltip:SetOwner(frame, "ANCHOR_TOPLEFT")
                if (spellID) then
                    GameTooltip:SetSpellByID(spellID)
                    
                    local _, description, source, _, mountTypeID, _, _, _, _ = C_MountJournal.GetMountInfoExtraByID(id)
                    GameTooltip:AddLine(source)
                    AddOriginTooltipLine(frame, pin)
                    GameTooltip:Show()
                    frame:SetHyperlinksEnabled(true)
                end
            else
                -- Force load mount data and delay tooltip
                C_MountJournal.GetMountInfoByID(id) -- Ensure data is loaded
                
                C_Timer.After(0.15, function()
                    -- Only show delayed tooltip if mouse is still over the frame
                    if frame:IsMouseOver() then
                        local _, description, source, _, mountTypeID, _, _, _, _ = C_MountJournal.GetMountInfoExtraByID(id)
                        local sourceText = source and source ~= "" and source or nil
                        
                        -- If no Blizzard source, use MCL section/category fallback
                        if not sourceText then
                            if frame.section and frame.category then
                                if frame.section ~= "Unknown" and frame.category ~= "Unknown" then
                                    sourceText = L[frame.section] .. " - " .. L[frame.category]
                                elseif frame.section ~= "Unknown" then
                                    sourceText = L[frame.section]
                                elseif frame.category ~= "Unknown" then
                                    sourceText = L[frame.category]
                                end
                            end
                        end
                        sourceText = sourceText or L["Unknown"]
                        
                        GameTooltip:SetOwner(frame, "ANCHOR_TOPLEFT")
                        if (spellID) then
                            GameTooltip:SetSpellByID(spellID)
                            GameTooltip:AddLine(sourceText)
                            AddOriginTooltipLine(frame, pin)
                            GameTooltip:Show()
                            frame:SetHyperlinksEnabled(true)
                        end
                    end
                end)
            end
            
            -- Show MountCard on hover (only if enabled in settings)
            if MCLcore and MCLcore.MountCard and MCL_SETTINGS.enableMountCardHover then
                local mountData = {
                    mountID = mountID,
                    id = mountID,
                    name = mountName,
                    category = frame.category,
                    section = frame.section
                }
                MCLcore.MountCard.ShowOnHover(mountData, frame, 0.2)  -- Reduced from 0.8 to 0.2
            end
        end)
        frame:HookScript("OnLeave", function()
            GameTooltip:Hide()
            -- Note: MountCard is now persistent, so we don't hide it on hover end
        end)
        MCLcore.Function:SetMouseClickFunctionality(frame, mountID, mountName, itemLink, spellID, isSteadyFlight, pin)  
    else
        local item, itemLink = GetItemInfo(id);
        if dragonriding then
            frame:HookScript("OnEnter", function()
                -- Pre-check if dragonriding mount source data is available
                local function isDragonridingSourceReady()
                    local mountID = MCLcore.itemToMountCache and MCLcore.itemToMountCache[id] or C_MountJournal.GetMountFromItem(id)
                    if mountID then
                        if MCLcore.itemToMountCache then MCLcore.itemToMountCache[id] = mountID end
                        local _, description, source, _, mountTypeID, _, _, _, _ = C_MountJournal.GetMountInfoExtraByID(mountID)
                        return source and source ~= "", mountID
                    end
                    return false, nil
                end
                
                local isReady, mountID = isDragonridingSourceReady()
                
                if isReady then
                    -- Source data is ready, show tooltip immediately
                    GameTooltip:SetOwner(frame, "ANCHOR_TOPLEFT")
                    if (id) then
                        GameTooltip:SetItemByID(id)
                        local _, description, source, _, mountTypeID, _, _, _, _ = C_MountJournal.GetMountInfoExtraByID(mountID)
                        GameTooltip:AddLine(source)
                        AddOriginTooltipLine(frame, pin)
                        GameTooltip:Show()
                        frame:SetHyperlinksEnabled(true)
                    end
                else
                    -- Force load data and delay tooltip
                    if mountID then
                        C_MountJournal.GetMountInfoByID(mountID) -- Ensure data is loaded
                    end
                    
                    C_Timer.After(0.15, function()
                        -- Only show delayed tooltip if mouse is still over the frame
                        if frame:IsMouseOver() then
                            local retryMountID = MCLcore.itemToMountCache and MCLcore.itemToMountCache[id] or C_MountJournal.GetMountFromItem(id)
                            if retryMountID and MCLcore.itemToMountCache then MCLcore.itemToMountCache[id] = retryMountID end
                            local sourceText = nil
                            
                            if retryMountID then
                                local _, description, source, _, mountTypeID, _, _, _, _ = C_MountJournal.GetMountInfoExtraByID(retryMountID)
                                if source and source ~= "" then
                                    sourceText = source
                                end
                            end
                            
                            -- Fallback to MCL's category/section information if still no source
                            if not sourceText then
                                if frame.section and frame.category then
                                    if frame.section ~= "Unknown" and frame.category ~= "Unknown" then
                                        sourceText = L[frame.section] .. " - " .. L[frame.category]
                                    elseif frame.section ~= "Unknown" then
                                        sourceText = L[frame.section]
                                    elseif frame.category ~= "Unknown" then
                                        sourceText = L[frame.category]
                                    end
                                end
                            end
                            
                            -- Final fallback to the passed source parameter
                            if not sourceText and frame.source then
                                sourceText = frame.source
                            end
                            sourceText = sourceText or L["Unknown"]
                            
                            GameTooltip:SetOwner(frame, "ANCHOR_TOPLEFT")
                            if (id) then
                                GameTooltip:SetItemByID(id)
                                GameTooltip:AddLine(sourceText)
                                AddOriginTooltipLine(frame, pin)
                                GameTooltip:Show()
                                frame:SetHyperlinksEnabled(true)
                            end
                        end
                    end)
                end
                
                -- Show MountCard on hover for dragonriding mounts (only if enabled in settings)
                if MCLcore and MCLcore.MountCard and MCL_SETTINGS.enableMountCardHover then
                    local mountData = {
                        mountID = id,
                        id = id,
                        name = item or L["Unknown Mount"],
                        category = frame.category,
                        section = frame.section
                    }
                    MCLcore.MountCard.ShowOnHover(mountData, frame, 0.2)  -- Reduced from 0.8 to 0.2
                end
            end)
            frame:HookScript("OnLeave", function()
                GameTooltip:Hide()
                -- Note: MountCard is now persistent, so we don't hide it on hover end
            end)

        else
            local mountID = (MCLcore.itemToMountCache and MCLcore.itemToMountCache[id]) or C_MountJournal.GetMountFromItem(id)
            if mountID and MCLcore.itemToMountCache then MCLcore.itemToMountCache[id] = mountID end
            local mountName, spellID, icon, _, _, _, _, isFactionSpecific, faction, _, isCollected, mountID, isSteadyFlight = C_MountJournal.GetMountInfoByID(mountID)
        
            -- Special handling for fallback cases (negative IDs)
            if not mountID and type(id) == "number" and id < 0 then
                local originalItemId = -id
                local itemName, itemLink = GetItemInfo(originalItemId)
                
                frame:HookScript("OnEnter", function()
                    GameTooltip:SetOwner(frame, "ANCHOR_TOP")
                    if itemLink then
                        GameTooltip:SetHyperlink(itemLink)
                        GameTooltip:AddLine("|cFFFF0000" .. L["[MCL] Mount data not fully loaded"] .. "|r")
                        GameTooltip:AddLine("|cFFFFFF00" .. L["Try reloading UI or restarting game"] .. "|r")
                        GameTooltip:Show()
                        frame:SetHyperlinksEnabled(true)
                    else
                        GameTooltip:SetText(string.format("Item ID: %d", originalItemId))
                        GameTooltip:AddLine("|cFFFF0000" .. L["[MCL] Mount data not available"] .. "|r")
                        GameTooltip:Show()
                    end
                end)
                frame:HookScript("OnLeave", function()
                    GameTooltip:Hide()
                end)
                return
            end
            
            frame:HookScript("OnEnter", function()
                -- Pre-check if item-based mount source data is available
                local function isItemMountSourceReady()
                    local _, description, source, _, mountTypeID, _, _, _, _ = C_MountJournal.GetMountInfoExtraByID(mountID)
                    return source and source ~= ""
                end
                
                if isItemMountSourceReady() then
                    -- Source data is ready, show tooltip immediately
                    GameTooltip:SetOwner(frame, "ANCHOR_TOP")
                    ShowItemTooltip(frame, id)
                    local _, description, source, _, mountTypeID, _, _, _, _ = C_MountJournal.GetMountInfoExtraByID(mountID)
                    GameTooltip:AddLine(source)
                    AddOriginTooltipLine(frame, pin)
                    GameTooltip:Show()
                else
                    -- Force load data and delay tooltip
                    C_MountJournal.GetMountInfoByID(mountID) -- Ensure data is loaded
                    
                    C_Timer.After(0.15, function()
                        -- Only show delayed tooltip if mouse is still over the frame
                        if frame:IsMouseOver() then
                            local _, description, source, _, mountTypeID, _, _, _, _ = C_MountJournal.GetMountInfoExtraByID(mountID)
                            local sourceText = source and source ~= "" and source or nil
                            
                            -- Fallback to MCL's category/section information if still no source
                            if not sourceText then
                                if frame.section and frame.category then
                                    if frame.section ~= "Unknown" and frame.category ~= "Unknown" then
                                        sourceText = L[frame.section] .. " - " .. L[frame.category]
                                    elseif frame.section ~= "Unknown" then
                                        sourceText = L[frame.section]
                                    elseif frame.category ~= "Unknown" then
                                        sourceText = L[frame.category]
                                    end
                                end
                            end
                            sourceText = sourceText or L["Unknown"]
                            
                            GameTooltip:SetOwner(frame, "ANCHOR_TOP")
                            ShowItemTooltip(frame, id)
                            GameTooltip:AddLine(sourceText)
                            AddOriginTooltipLine(frame, pin)
                            GameTooltip:Show()
                        end
                    end)
                end
                
                -- Show MountCard on hover for item-based mounts (only if enabled in settings)
                if MCLcore and MCLcore.MountCard and mountID and MCL_SETTINGS.enableMountCardHover then
                    local mountData = {
                        mountID = mountID,
                        id = mountID,
                        name = mountName,
                        category = frame.category,
                        section = frame.section
                    }
                    MCLcore.MountCard.ShowOnHover(mountData, frame, 0.2)  -- Reduced from 0.8 to 0.2
                end
            end)
            frame:HookScript("OnLeave", function()
                GameTooltip:Hide()
                -- Note: MountCard is now persistent, so we don't hide it on hover end
            end)
            MCLcore.Function:SetMouseClickFunctionality(frame, mountID, mountName, itemLink, _, isSteadyFlight, pin)
        end
    end
     
end


function MCL_functions:CompareMountJournal()
    local mounts = {}
    local i = 1
    for k,v in pairs(C_MountJournal.GetMountIDs()) do
        mounts[i] = v
        for kk,vv in pairs(MCLcore.mounts) do
            if vv.id == mounts[i] then
                mounts[i] = nil
            end
        end
    end
    for x,y in ipairs(mounts) do
        if y ~= nil then
            local mountName, spellID, icon, _, _, _, _, isFactionSpecific, faction, _, isCollected, mountID, _ = C_MountJournal.GetMountInfoByID(y)
        end
    end
end


-- Cached lookup table for O(1) pin checks. Rebuilt whenever MCL_PINNED changes.
local pinnedLookup = nil

function MCL_functions:RebuildPinnedLookup()
    pinnedLookup = {}
    if MCL_PINNED then
        for k, v in pairs(MCL_PINNED) do
            if v and v.mountID then
                pinnedLookup[v.mountID] = k
            end
        end
    end
end

function MCL_functions:CheckIfPinned(mountID)
    if MCL_PINNED == nil then
        MCL_PINNED = {}
    end
    if not pinnedLookup then
        self:RebuildPinnedLookup()
    end
    local idx = pinnedLookup[mountID]
    if idx then
        return true, idx
    end
    return false, nil
end

function MCL_functions:CleanupInvalidPinnedMounts()
    if not MCL_PINNED then
        MCL_PINNED = {}
        return
    end
    
    local validPinnedMounts = {}
    local removedCount = 0
    
    for k, v in pairs(MCL_PINNED) do
        if v and v.mountID then
            local mountId = v.mountID
            local mount_Id = nil
            
            -- Extract numeric ID from string format (e.g., "m517" -> 517)
            if string.sub(tostring(mountId), 1, 1) == "m" then
                mount_Id = tonumber(string.sub(tostring(mountId), 2, -1))
            else
                mount_Id = tonumber(mountId)
            end
            
            -- Check if this mount ID is valid by trying to get mount info
            if mount_Id then
                local mountName, spellID, icon = C_MountJournal.GetMountInfoByID(mount_Id)
                
                if mountName and mountName ~= "" then
                    -- Mount is valid, keep it
                    table.insert(validPinnedMounts, v)
                else
                    -- Mount is invalid, remove it
                    removedCount = removedCount + 1
                end
            else
                -- Invalid format, remove it
                removedCount = removedCount + 1
            end
        else
            -- Invalid entry structure, remove it
            removedCount = removedCount + 1
        end
    end
    
    -- Replace MCL_PINNED with cleaned version
    MCL_PINNED = validPinnedMounts
    self:RebuildPinnedLookup()
end

-- =========================================================
-- Hidden mounts: mirrors the Pinned system. A hidden mount is
-- excluded from its category and from all collection counts, and
-- lives only in the "Hidden" tab until the player un-hides it.
-- MCL_HIDDEN uses the same shape as MCL_PINNED:
--   { { mountID = "m123", category = "...", section = "..." }, ... }
-- =========================================================
local hiddenLookup = nil

function MCL_functions:RebuildHiddenLookup()
    hiddenLookup = {}
    if MCL_HIDDEN then
        for k, v in pairs(MCL_HIDDEN) do
            if v and v.mountID then
                hiddenLookup[v.mountID] = k
            end
        end
    end
end

function MCL_functions:CheckIfHidden(mountID)
    -- The hidden-mounts feature is opt-in via settings; when off, nothing counts as hidden.
    if not (MCL_SETTINGS and MCL_SETTINGS.enableHiddenMounts) then
        return false, nil
    end
    if MCL_HIDDEN == nil then
        MCL_HIDDEN = {}
    end
    if not hiddenLookup then
        self:RebuildHiddenLookup()
    end
    local idx = hiddenLookup[mountID]
    if idx then
        return true, idx
    end
    return false, nil
end

-- Toggle a mount's hidden state. `mountID` is the numeric mount journal ID;
-- `frame` (optional) is the clicked mount frame, used for category/section context.
function MCL_functions:ToggleHidden(mountID, frame)
    if not MCL_HIDDEN then MCL_HIDDEN = {} end
    local key = "m" .. mountID
    local isHidden, idx = self:CheckIfHidden(key)
    if isHidden then
        table.remove(MCL_HIDDEN, idx)
    else
        -- A mount can't be both pinned and hidden — un-pin it first.
        local isPinned, pIdx = self:CheckIfPinned(key)
        if isPinned and pIdx then
            table.remove(MCL_PINNED, pIdx)
            self:RebuildPinnedLookup()
            if frame and frame.pin then frame.pin:SetAlpha(0) end
        end
        table.insert(MCL_HIDDEN, {
            mountID  = key,
            category = (frame and frame.category) or "Unknown",
            section  = (frame and frame.section) or "Unknown",
        })
    end
    self:RebuildHiddenLookup()
    MCLcore.hiddenMountsChanged = true
    -- Recompute counts and rebuild so the mount leaves (or returns to) its category.
    if self.CalculateSectionStats then self:CalculateSectionStats() end
    if MCLcore.Frames and MCLcore.Frames.RefreshLayout then
        MCLcore.Frames:RefreshLayout()
    end
end

-- Hide or un-hide every mount in one category, which is what the eye on
-- a category header does.  It goes through MCL_HIDDEN rather than
-- keeping a list of its own, so a category switched off behaves exactly
-- like a mount hidden by hand: it leaves the category, drops out of the
-- counts, and turns up in the Hidden tab.
function MCL_functions:SetCategoryHidden(mountIDs, sectionName, categoryName, hidden)
    if type(mountIDs) ~= "table" or #mountIDs == 0 then return 0 end
    if not MCL_HIDDEN then MCL_HIDDEN = {} end

    -- Reaching for the eye is asking for hidden mounts, so turn the
    -- feature on rather than quietly doing nothing with the click.
    if hidden and MCL_SETTINGS then
        MCL_SETTINGS.enableHiddenMounts = true
    end

    local wanted = {}
    for _, id in ipairs(mountIDs) do wanted["m" .. id] = true end

    local changed = 0
    if hidden then
        -- Read the table directly rather than through CheckIfHidden,
        -- which answers "no" whenever the feature is switched off.
        local already = {}
        for _, v in pairs(MCL_HIDDEN) do
            if v and v.mountID then already[v.mountID] = true end
        end
        for key in pairs(wanted) do
            if not already[key] then
                -- A mount can't be both pinned and hidden.
                local isPinned, pIdx = self:CheckIfPinned(key)
                if isPinned and pIdx then
                    table.remove(MCL_PINNED, pIdx)
                    self:RebuildPinnedLookup()
                end
                table.insert(MCL_HIDDEN, {
                    mountID  = key,
                    category = categoryName or "Unknown",
                    section  = sectionName or "Unknown",
                })
                changed = changed + 1
            end
        end
    else
        for i = #MCL_HIDDEN, 1, -1 do
            local v = MCL_HIDDEN[i]
            if v and v.mountID and wanted[v.mountID] then
                table.remove(MCL_HIDDEN, i)
                changed = changed + 1
            end
        end
    end

    self:RebuildHiddenLookup()
    MCLcore.hiddenMountsChanged = true
    if self.CalculateSectionStats then self:CalculateSectionStats() end
    if MCLcore.Frames and MCLcore.Frames.RefreshLayout then
        MCLcore.Frames:RefreshLayout()
    end
    return changed
end

-- Clear all hidden mounts (used by the /mcl unhide command during the mockup;
-- the Hidden tab will offer per-mount un-hiding once built).
function MCL_functions:UnhideAll()
    local n = MCL_HIDDEN and #MCL_HIDDEN or 0
    MCL_HIDDEN = {}
    self:RebuildHiddenLookup()
    if self.CalculateSectionStats then self:CalculateSectionStats() end
    if MCLcore.Frames and MCLcore.Frames.RefreshLayout then
        MCLcore.Frames:RefreshLayout()
    end
    return n
end

function MCL_functions:CreateMountsForCategory(set, relativeFrame, frame_size, tab, skip_total, pin)
    -- Clean up invalid pinned mounts if this is for the pinned section
    if pin and set == MCL_PINNED then
        MCLcore.Function:CleanupInvalidPinnedMounts()
        -- Update the set to use the cleaned pinned mounts
        set = MCL_PINNED
    end
    
    local category = relativeFrame
    local previous_frame = relativeFrame
    local count = 0
    local first_frame
    local overflow = 0
    local mountFrames = {}
    local val
    local mountName, spellID, icon, _, _, sourceType, _, isFactionSpecific, faction, _, isCollected, mountID, sourceText, isSteadyFlight
    local invalidMounts = {}  -- Track invalid mounts

    for kk,vv in pairs(set) do
        local mount_Id
        local shouldProcessMount = true  -- Control flag
        
        if pin then
            val = vv.mountID
        else
            val = vv
        end

        -- Use a simpler mount ID extraction
        if pin then
            val = vv.mountID
            -- For pinned mounts, extract the numeric ID
            if string.sub(tostring(val), 1, 1) == "m" then
                mount_Id = tonumber(string.sub(tostring(val), 2, -1))
            else
                mount_Id = tonumber(val)
            end
        else
            val = vv
            mount_Id = MCLcore.Function:GetMountID(val)
        end
        
        if not mount_Id then
            -- Mount is invalid, skip it and track for debugging
            table.insert(invalidMounts, {id = val, context = "CreateMountsForCategory"})
            shouldProcessMount = false
        end

        if shouldProcessMount then
            local success = false
            
            if string.sub(tostring(val), 1, 1) == "m" then
                -- mount_Id was already extracted above, don't override it
                mountName, spellID, icon, _, _, sourceType, _, isFactionSpecific, faction, _, isCollected, mountID, isSteadyFlight = C_MountJournal.GetMountInfoByID(mount_Id)
                if mountName then
                    -- Get the source text from the extra info
                    local _, description, source = C_MountJournal.GetMountInfoExtraByID(mount_Id)
                    sourceText = source or L["Unknown"]
                    success = true
                else
                    table.insert(invalidMounts, {id = val, context = "Mount info retrieval failed"})
                    shouldProcessMount = false
                end
            else
                -- mount_Id was already resolved by GetMountID() above (which checks
                -- the session cache). Only fall back to GetMountFromItem if it's nil.
                if not mount_Id then
                    if MCLcore.itemToMountCache and MCLcore.itemToMountCache[val] then
                        mount_Id = MCLcore.itemToMountCache[val]
                    else
                        mount_Id = C_MountJournal.GetMountFromItem(val)
                        if mount_Id and MCLcore.itemToMountCache then
                            MCLcore.itemToMountCache[val] = mount_Id
                        end
                    end
                end
                if mount_Id then
                    mountName, spellID, icon, _, _, sourceType, _, isFactionSpecific, faction, _, isCollected, mountID, isSteadyFlight = C_MountJournal.GetMountInfoByID(mount_Id)
                    if mountName then
                        -- Get the source text from the extra info
                        local _, description, source = C_MountJournal.GetMountInfoExtraByID(mount_Id)
                        sourceText = source or L["Unknown"]
                        success = true
                    else
                        table.insert(invalidMounts, {id = val, context = "Item-based mount info retrieval failed"})
                        shouldProcessMount = false
                    end
                else
                    table.insert(invalidMounts, {id = val, context = "No mount from item"})
                    shouldProcessMount = false
                end
            end
        end

        if shouldProcessMount then
            local faction, faction_specific = IsMountFactionSpecific(val)
            if faction then
                if faction == 0 then
                    faction = "Horde"
                elseif faction == 1 then
                    faction = "Alliance"
                end
            end
            
            -- For pinned mounts, don't apply hiding filters since user specifically wants to see them
            local shouldHideCollected = false
            local factionAllowed = true
            
            if not pin then
                -- Only apply filters for non-pinned mounts
                shouldHideCollected = MCL_SETTINGS.hideCollectedMounts and IsMountCollected(mount_Id)
                factionAllowed = (faction_specific == false) or (faction_specific == true and faction == UnitFactionGroup("player"))
            end
            
            if not shouldHideCollected and factionAllowed then
                local mountsPerRow = MCL_SETTINGS.mountsPerRow or 12
                if count == mountsPerRow then
                    overflow = overflow + frame_size + 10
                end            
                local frame = CreateFrame("Button", nil, relativeFrame, "BackdropTemplate");
                frame:SetWidth(frame_size);
                frame:SetHeight(frame_size);

                frame:SetBackdrop({
                    edgeFile = [[Interface\Buttons\WHITE8x8]],
                    edgeSize = MCL_PixelEdge(frame),
                    bgFile = [[Interface\Buttons\WHITE8x8]],
                })

                frame.pin = frame:CreateTexture(nil, "OVERLAY")
                frame.pin:SetWidth(16)
                frame.pin:SetHeight(16)
                frame.pin:SetTexture("Interface\\AddOns\\MCL\\icons\\pin.blp")
                frame.pin:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -2, -2)
                frame.pin:SetAlpha(0)

                -- Handle category and section assignment based on context
                if pin and vv.category and vv.section then
                    frame.category = vv.category
                    frame.section = vv.section
                elseif category and category.category and category.section then
                    frame.category = category.category
                    frame.section = category.section
                else
                    frame.category = "Unknown"
                    frame.section = "Unknown"
                end

                frame.dragonRidable = isSteadyFlight

                frame:SetBackdropBorderColor(unpack(MCLcore.C.COLORS.BORDER_SUBTLE))
                frame:SetBackdropColor(MCL_SHADE("OVERLAY_SCRIM", MCL_SETTINGS.opacity))

                frame.tex = frame:CreateTexture()
                frame.tex:SetSize(frame_size, frame_size)
                frame.tex:SetPoint("LEFT", frame, "LEFT", 8, 0)

                if string.sub(tostring(val), 1, 1) == "m" then
                    frame.tex:SetTexture(icon)
                else
                    frame.tex:SetTexture(GetItemIcon(val))
                end
        
                frame.tex:SetVertexColor(MCL_SHADE("TEXT_BODY", 0.3));

                frame.mountID = mount_Id
                frame.itemID = val            

                local pin_check = MCLcore.Function:CheckIfPinned("m"..frame.mountID)
                if pin_check == true then
                    frame.pin:SetAlpha(1)
                else
                    frame.pin:SetAlpha(0)
                end              

                if pin then
                    local y = 30
                    if previous_frame == category then
                        y = 0
                    end

                    -- Mount Name - Primary text (aligned to frame edge, not icon)
                    frame.mountName = frame:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
                    frame.mountName:SetPoint("TOPLEFT", frame, "TOPLEFT", 46, -8)
                    frame.mountName:SetText(mountName)
                    
                    -- Section line (below pin icon on the right)
                    frame.sectionLine = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
                    frame.sectionLine:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -30, -8)
                    frame.sectionLine:SetText(L[vv.section])

                    -- Category line (under section on the right)
                    frame.categoryLine = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
                    frame.categoryLine:SetPoint("TOPRIGHT", frame.sectionLine, "BOTTOMRIGHT", 0, -2)
                    frame.categoryLine:SetText(L[vv.category])
                    
                    -- Acquisition line (under mount name, full width)
                    frame.acquisitionLine = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
                    frame.acquisitionLine:SetPoint("TOPLEFT", frame.mountName, "BOTTOMLEFT", 0, -4)
                    frame.acquisitionLine:SetText(sourceText or L["Unknown"])
                    frame.acquisitionLine:SetJustifyH("LEFT")
                    frame.acquisitionLine:SetWordWrap(true)
                    frame.acquisitionLine:SetWidth(600)
                    
                    -- Use WoW standard tooltip border and background
                    frame:SetBackdrop({
                        bgFile = "Interface\\Tooltips\\UI-Tooltip-Background",
                        edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
                        edgeSize = 16,
                        insets = { left = 4, right = 4, top = 4, bottom = 4 }
                    })
                    
                    -- Bottom border line for separation
                    frame.border = frame:CreateLine(nil, "BACKGROUND", nil, 0)
                    frame.border:SetThickness(1)
                    frame.border:SetColorTexture(MCL_SHADE("BORDER_STRONG", 0.5))
                    frame.border:SetStartPoint("BOTTOMLEFT", 4, 4)
                    frame.border:SetEndPoint("BOTTOMRIGHT", -4, 4)
                    
                    -- Was a hardcoded 815px inside a window that resizes to
                    -- 1600, which left 745px of dead space to the right of
                    -- every pinned row. Derived from the container instead.
                    -- Width rather than a LEFT/RIGHT anchor pair, because
                    -- the rows are positioned by BOTTOMLEFT below and a
                    -- second horizontal anchor would over-constrain them.
                    local rowWidth = (category and category:GetWidth() or 0) - 20
                    if rowWidth < 400 then rowWidth = 815 end
                    frame:SetWidth(rowWidth)
                    frame:SetHeight(75)
                    
                    local positionRelativeTo = previous_frame
                    local isFirstFrame = (previous_frame == category)
                    
                    C_Timer.After(0, function()
                        local mountNameHeight = frame.mountName:GetStringHeight()
                        local acquisitionHeight = frame.acquisitionLine:GetStringHeight()
                        
                        local contentHeight = 8 + mountNameHeight + 4 + acquisitionHeight + 20
                        local finalHeight = math.max(contentHeight, 75)
                        frame:SetHeight(finalHeight)
                        
                        if isFirstFrame then
                            frame:SetPoint("BOTTOMLEFT", positionRelativeTo, "BOTTOMLEFT", 10, -finalHeight + 20)
                        else
                            frame:SetPoint("BOTTOMLEFT", positionRelativeTo, "BOTTOMLEFT", 0, -finalHeight - 10)
                        end
                    end)
                    
                    -- Apply collection status styling
                    if IsMountCollected(mount_Id) then
                        frame:SetBackdropBorderColor(unpack(MCL_COLORS.BORDER_SUCCESS))
                        frame:SetBackdropColor(MCL_SHADE("SURFACE_SUCCESS", 0.15))
                        frame.tex:SetVertexColor(unpack(MCL_COLORS.TINT_NONE))
                        frame.mountName:SetTextColor(unpack(MCLcore.C.COLORS.STATUS_HIGH))
                    else
                        frame:SetBackdropBorderColor(unpack(MCL_COLORS.BORDER_DANGER))
                        frame:SetBackdropColor(MCL_SHADE("SURFACE_DANGER", 0.15))
                        frame.tex:SetVertexColor(unpack(MCL_COLORS.TINT_DIM))
                        frame.mountName:SetTextColor(unpack(MCL_COLORS.TEXT_PRIMARY))
                    end

                    frame.pin:SetSize(20, 20)
                    frame.pin:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -8, -8)
                    
                    -- Add hover effects
                    frame:SetScript("OnEnter", function(self)
                        self:SetBackdropColor(MCL_SHADE("HIGHLIGHT_WHITE", 0.1))
                        if self.mountName then
                            self.mountName:SetTextColor(unpack(MCL_COLORS.TEXT_PRIMARY))
                        end
                    end)
                    
                    frame:SetScript("OnLeave", function(self)
                        if IsMountCollected(mount_Id) then
                            self:SetBackdropColor(MCL_SHADE("SURFACE_SUCCESS", 0.15))
                            if self.mountName then
                                self.mountName:SetTextColor(unpack(MCLcore.C.COLORS.STATUS_HIGH))
                            end
                        else
                            self:SetBackdropColor(MCL_SHADE("SURFACE_DANGER", 0.15))
                            if self.mountName then
                                self.mountName:SetTextColor(unpack(MCL_COLORS.TEXT_PRIMARY))
                            end
                        end
                    end)

                    previous_frame = frame
                elseif count == (MCL_SETTINGS.mountsPerRow or 12) then
                    frame:SetPoint("BOTTOMLEFT", first_frame, "BOTTOMLEFT", 0, -overflow);
                    count = 0           
                elseif relativeFrame == category then
                    frame:SetPoint("BOTTOMLEFT", category, "BOTTOMLEFT", 10, -35);
                    first_frame = frame
                else
                    frame:SetPoint("RIGHT", relativeFrame, "RIGHT", frame_size+10, 0);
                end          

                MCLcore.Function:LinkMountItem(val, frame, pin)

                relativeFrame = frame
                count = count + 1
                if skip_total == true then
                else
                    if tab then
                        MCL_functions:TableMounts(mount_Id, frame, tab, category)
                    end
                end
                table.insert(mountFrames, frame)
            end  
        end  -- End of shouldProcessMount condition
    end
        
    return overflow, mountFrames
end


function MCL_functions:CreatePinnedMount(mount_Id, category, section)

    local frame_size = 30
    local mountFrames = {}
    
    -- Initialize MCLcore.mountFrames[1] if it doesn't exist
    if not MCLcore.mountFrames[1] then
        MCLcore.mountFrames[1] = {}
    end
    
    local total_pinned = #MCLcore.mountFrames[1]
    if total_pinned == 0 then
        -- Initialize MCL_PINNED if it doesn't exist
        if not MCL_PINNED then
            MCL_PINNED = {}
        end
        
        -- Clean up invalid pinned mounts before creating
        MCLcore.Function:CleanupInvalidPinnedMounts()
        
        local overflow, mountFrame = MCLcore.Function:CreateMountsForCategory(MCL_PINNED, MCLcore.pinnedFrame, 30, MCLcore.pinnedTab, true, true)
        MCLcore.mountFrames[1] = mountFrame
    else
        local relativeFrame = MCLcore.mountFrames[1][total_pinned]

        local mountName, spellID, icon, _, _, sourceType, _, isFactionSpecific, faction, _, isCollected, mountID, _ = C_MountJournal.GetMountInfoByID(mount_Id)
        
        -- Get the actual source from the game API
        local _, _, sourceText = C_MountJournal.GetMountInfoExtraByID(mount_Id)
        sourceText = sourceText or L["Unknown"]

        -- Create frame parented to the Pinned section, not to the previous frame
        local frame = CreateFrame("Button", nil, MCLcore.pinnedFrame, "BackdropTemplate");
        frame:SetWidth(frame_size);
        frame:SetHeight(frame_size);
        frame:SetBackdrop({
            -- edgeFile = [[Interface\Buttons\WHITE8x8]],
            -- edgeSize = frame_size + 2,
            bgFile = [[Interface\Buttons\WHITE8x8]],    
        })

        frame.pin = frame:CreateTexture(nil, "OVERLAY")
        frame.pin:SetWidth(16)
        frame.pin:SetHeight(16)
        frame.pin:SetTexture("Interface\\AddOns\\MCL\\icons\\pin.blp")
        frame.pin:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -2, -2)
        frame.pin:SetAlpha(1)

        -- Icon with horizontal padding
        frame.tex = frame:CreateTexture()
        frame.tex:SetSize(frame_size, frame_size)
        frame.tex:SetPoint("LEFT", frame, "LEFT", 8, 0)  -- 8px horizontal padding from left edge
        local mountName, spellID, icon, _, _, _, _, isFactionSpecific, faction, _, isCollected, mountID, _ = C_MountJournal.GetMountInfoByID(mount_Id)
        frame.tex:SetTexture(icon)

        frame.tex:SetVertexColor(MCL_SHADE("TEXT_BODY", 0.3));        

        frame.category = category
        frame.section = section

        -- Mount Name - Primary text (aligned to frame edge, not icon)
        frame.mountName = frame:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
        frame.mountName:SetPoint("TOPLEFT", frame, "TOPLEFT", 46, -8)  -- Aligned to frame edge with padding
        frame.mountName:SetText(mountName)
        
        -- Section line (below pin icon on the right)
        frame.sectionLine = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        frame.sectionLine:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -30, -8)  -- Below pin icon area
        frame.sectionLine:SetText(L[section])

        -- Category line (under section on the right)
        frame.categoryLine = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        frame.categoryLine:SetPoint("TOPRIGHT", frame.sectionLine, "BOTTOMRIGHT", 0, -2)  -- Under section
        frame.categoryLine:SetText(L[category])
        
        -- Acquisition line (under mount name, full width)
        frame.acquisitionLine = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        frame.acquisitionLine:SetPoint("TOPLEFT", frame.mountName, "BOTTOMLEFT", 0, -4)
        frame.acquisitionLine:SetText(sourceText or L["Unknown"])  -- Removed "Acquisition:" label
        frame.acquisitionLine:SetJustifyH("LEFT")
        frame.acquisitionLine:SetWordWrap(true)  -- Allow wrapping to show full text
        frame.acquisitionLine:SetWidth(600)  -- Adjust width to not overlap with category section

        -- Use WoW standard tooltip border and background
        frame:SetBackdrop({
            bgFile = "Interface\\Tooltips\\UI-Tooltip-Background",
            edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
            edgeSize = 16,
            insets = { left = 4, right = 4, top = 4, bottom = 4 }
        })
        
        -- Bottom border line for separation
        frame.border = frame:CreateLine(nil, "BACKGROUND", nil, 0)
        frame.border:SetThickness(1)
        frame.border:SetColorTexture(MCL_SHADE("BORDER_STRONG", 0.5))
        frame.border:SetStartPoint("BOTTOMLEFT", 4, 4)
        frame.border:SetEndPoint("BOTTOMRIGHT", -4, 4)
        
        frame:SetWidth(800)  -- Increased width to match pinned instruction bar
        
        -- Set a reasonable minimum height first so text can be laid out
        frame:SetHeight(75)  -- Start with minimum height
        
        -- Force text layout by getting dimensions after initial setup
        C_Timer.After(0, function()
            -- Calculate height based on actual rendered content
            local mountNameHeight = frame.mountName:GetStringHeight()
            local acquisitionHeight = frame.acquisitionLine:GetStringHeight()
            
            local contentHeight = 8 + -- Top padding to mount name
                                mountNameHeight + 4 + -- Mount name + spacing
                                acquisitionHeight + -- Acquisition text (can be multiple lines)
                                20  -- Bottom padding - increased for better spacing
            
            local finalHeight = math.max(contentHeight, 75)  -- Minimum height of 75 for better padding
            -- Set the final calculated height
            frame:SetHeight(finalHeight)
            
            -- Position the frame after height is finalized
            frame:SetPoint("BOTTOMLEFT", relativeFrame, "BOTTOMLEFT", 0, -finalHeight - 10)  -- No x-offset since this is not the first frame
        end)
        
        -- Apply collection status styling - more subtle approach
        if IsMountCollected(mount_Id) then
            -- Collected mount styling
            frame:SetBackdropBorderColor(unpack(MCL_COLORS.BORDER_SUCCESS))  -- Green border
            frame:SetBackdropColor(MCL_SHADE("SURFACE_SUCCESS", 0.15))       -- Subtle green background
            frame.tex:SetVertexColor(unpack(MCL_COLORS.TINT_NONE))          -- Full color icon
            frame.mountName:SetTextColor(unpack(MCLcore.C.COLORS.STATUS_HIGH))         -- Green mount name
        else
            -- Uncollected mount styling
            frame:SetBackdropBorderColor(unpack(MCL_COLORS.BORDER_DANGER))  -- Red border
            frame:SetBackdropColor(MCL_SHADE("SURFACE_DANGER", 0.15))     -- Subtle red background
            frame.tex:SetVertexColor(unpack(MCL_COLORS.TINT_DIM))      -- Slightly dimmed icon
            frame.mountName:SetTextColor(unpack(MCL_COLORS.TEXT_PRIMARY))       -- Light gray mount name
        end

        -- Enhance pin icon
        frame.pin:SetSize(20, 20)  -- Slightly larger
        frame.pin:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -8, -8)
        frame.pin:SetAlpha(0)

        -- Add hover effects
        frame:SetScript("OnEnter", function(self)
            self:SetBackdropColor(MCL_SHADE("HIGHLIGHT_WHITE", 0.1))  -- Subtle white highlight on hover
            if self.mountName then
                self.mountName:SetTextColor(unpack(MCL_COLORS.TEXT_PRIMARY))  -- White text on hover
            end
        end)
        
        frame:SetScript("OnLeave", function(self)
            -- Restore original colors based on collection status
            if IsMountCollected(mount_Id) then
                self:SetBackdropColor(MCL_SHADE("SURFACE_SUCCESS", 0.15))
                if self.mountName then
                    self.mountName:SetTextColor(unpack(MCLcore.C.COLORS.STATUS_HIGH))
                end
            else
                self:SetBackdropColor(MCL_SHADE("SURFACE_DANGER", 0.15))
                if self.mountName then
                    self.mountName:SetTextColor(unpack(MCL_COLORS.TEXT_PRIMARY))
                end
            end
        end)

        frame.mountID = mount_Id

        MCLcore.Function:LinkMountItem("m"..tostring(mount_Id), frame, true)

        table.insert(MCLcore.mountFrames[1], frame)
  
    end
end

-- Function to force load mount data and handle delayed mount journal loading
function MCL_functions:ForceLoadMountData(itemId)
    -- First try to get the item info to ensure it's cached
    local itemName, itemLink = GetItemInfo(itemId)
    
    -- If item info isn't available, request it and return false to retry later
    if not itemName then
        -- This will cache the item data for future calls
        C_Item.RequestLoadItemDataByID(itemId)
        -- For persistent debugging, create a delayed retry
        C_Timer.After(0.1, function()
            local retryItemName = GetItemInfo(itemId)
            if retryItemName then
                -- Force a mount journal update if item becomes available
                C_MountJournal.GetMountFromItem(itemId)
            end
        end)
        return false, "Item data not cached yet"
    end
    
    -- Try to get mount from item
    local mountId = C_MountJournal.GetMountFromItem(itemId)
    
    if not mountId then
        -- For some old items, they might not be directly associated with mounts
        -- but still exist in the game. Try a different approach.
        return false, "No mount associated with item"
    end
    
    -- Try to get mount info
    local mountName, spellID, icon = C_MountJournal.GetMountInfoByID(mountId)
    
    if not mountName then
        -- Try to force refresh the mount journal
        C_MountJournal.ClearSearchFilters()
        C_Timer.After(0.1, function()
            local retryMountName = C_MountJournal.GetMountInfoByID(mountId)
        end)
        return false, "Mount data not available yet"
    end
    
    return true, {
        mountId = mountId,
        mountName = mountName,
        spellID = spellID,
        icon = icon,
        itemId = itemId,
        itemName = itemName
    }
end

-- Enhanced GetMountID function with force loading
function MCL_functions:GetMountIDWithForceLoad(id)
    local mount_Id
    local inputType = type(id)
    local isStringWithM = (inputType == "string" and string.sub(tostring(id), 1, 1) == "m")
    local isNumber = (inputType == "number")
    
    if isStringWithM then
        mount_Id = tonumber(string.sub(tostring(id), 2, -1))
    elseif isNumber and id > 100000 then
        -- Likely an item ID (large number)
        local success, result = MCLcore.Function:ForceLoadMountData(id)
        if success then
            mount_Id = result.mountId
        else
            -- Fallback to original method
            mount_Id = C_MountJournal.GetMountFromItem(id)
        end
    elseif isNumber and id < 10000 then
        -- Could be either a mount ID or an old item ID
        -- First try as direct mount ID
        local mountName = C_MountJournal.GetMountInfoByID(id)
        if mountName then
            mount_Id = id
        else
            -- Try as item ID
            local success, result = MCLcore.Function:ForceLoadMountData(id)
            if success then
                mount_Id = result.mountId
            else
                -- Last resort - try original item lookup
                mount_Id = C_MountJournal.GetMountFromItem(id)
            end
        end
    else
        -- Default to item lookup with force loading
        local success, result = MCLcore.Function:ForceLoadMountData(id)
        if success then
            mount_Id = result.mountId
        else
            mount_Id = C_MountJournal.GetMountFromItem(id)
        end
    end
    
    return mount_Id
end

-- Main GetMountID function that uses force-load logic for problematic item IDs
function MCL_functions:GetMountID(id)
    local problematicItemIds = {8563, 8595}  -- Add more IDs here as needed
    
    -- Check if this is one of the problematic item IDs that need force loading
    if type(id) == "number" then
        for _, problematicId in ipairs(problematicItemIds) do
            if id == problematicId then
                local mount_Id = MCLcore.Function:GetMountIDWithForceLoad(id)
                if mount_Id then
                    return mount_Id
                else
                    -- If force loading fails, still return the item ID
                    -- This allows the mount to be processed even if the API can't find it
                    -- Use a negative ID to indicate this is a fallback case
                    return -id
                end
            end
        end
    end
    
    -- For non-problematic IDs, resolve in a more robust way.
    -- Inputs can be:
    -- - "m1234" (direct mount journal ID)
    -- - itemID (learned from an item)
    -- - spellID (some sources report mount spell IDs)
    -- - rarely, a direct mount journal ID as a number
    local mount_Id
    local inputType = type(id)
    local isStringWithM = (inputType == "string" and string.sub(tostring(id), 1, 1) == "m")

    if isStringWithM then
        return tonumber(string.sub(tostring(id), 2, -1))
    end

    if inputType == "number" then
        -- ============================================================
        -- Session cache: check itemToMountCache first for instant
        -- resolution of previously-resolved item IDs.  This is the key
        -- fix for mounts that were missed on first pass because the
        -- item data wasn't cached yet.
        -- ============================================================
        if MCLcore.itemToMountCache and MCLcore.itemToMountCache[id] then
            return MCLcore.itemToMountCache[id]
        end
        
        -- If the number is already a valid mount journal ID, use it.
        -- Use MountCache when available for cached lookups
        if MCLcore.MountCache then
            local name = MCLcore.MountCache:GetMountInfo(id)
            if name then return id end

            -- Try item -> mount (cached)
            mount_Id = MCLcore.MountCache:GetMountFromItem(id)

            -- Fallback: spell -> mount (cached)
            if not mount_Id or mount_Id == 0 then
                mount_Id = MCLcore.MountCache:GetMountFromSpell(id)
            end
        else
            -- Direct API fallback (before MountCache loads)
            local ok, mountName = pcall(C_MountJournal.GetMountInfoByID, id)
            if ok and mountName then return id end

            mount_Id = C_MountJournal.GetMountFromItem(id)

            if (not mount_Id or mount_Id == 0) and C_MountJournal.GetMountFromSpell then
                mount_Id = C_MountJournal.GetMountFromSpell(id)
            end
        end
        
        -- Persist successful resolution in session cache
        if mount_Id and mount_Id ~= 0 and MCLcore.itemToMountCache then
            MCLcore.itemToMountCache[id] = mount_Id
        end
    else
        -- Non-number inputs (defensive): try as item
        if MCLcore.MountCache then
            mount_Id = MCLcore.MountCache:GetMountFromItem(id)
        else
            mount_Id = C_MountJournal.GetMountFromItem(id)
        end
    end

    return mount_Id
end

-- Namespaced version: MCLcore.Function:IsMountCollected
-- Uses MountCache when available, falls back to direct API call.
function MCL_functions:IsMountCollected(id)
    -- Handle negative IDs (fallback cases for problematic items)
    local numericId = tonumber(id)
    if numericId and numericId < 0 then
        return false
    end
    if not id or id == 0 then
        return false
    end
    -- Prefer cached lookup
    if MCLcore.MountCache then
        return MCLcore.MountCache:IsMountCollected(id)
    end
    -- Direct API fallback
    local success, mountName, spellID, icon, _, _, _, _, isFactionSpecific, faction, _, isCollected, mountID = pcall(C_MountJournal.GetMountInfoByID, id)
    if not success or not mountName then
        return false
    end
    return isCollected or false
end

-- Global alias for backward compatibility (used in 20+ call sites)
function IsMountCollected(id)
    return MCLcore.Function:IsMountCollected(id)
end

-- Namespaced version of UpdateBackground
function MCL_functions:UpdateBackground(frame)
    local pinned, pin = MCLcore.Function:CheckIfPinned("m"..tostring(frame.mountID))
    if pinned == true then
        table.remove(MCL_PINNED, pin)
        MCLcore.Function:RebuildPinnedLookup()
    end
    frame:SetBackdropBorderColor(MCL_SHADE("BORDER_SUCCESS", 0.4))
    frame.tex:SetVertexColor(unpack(MCL_COLORS.TINT_NONE))
end

-- Global alias for backward compatibility
function UpdateBackground(frame)
    return MCLcore.Function:UpdateBackground(frame)
end


-- Namespaced progress bar update; delegates to Widgets when available.
function MCL_functions:UpdateProgressBar(frame, total, collected)
    if MCLcore.Widgets then
        return MCLcore.Widgets:UpdateProgressBar(frame, total, collected)
    end
    -- Inline fallback (should rarely be needed after Widgets.lua loads)
    return UpdateProgressBar(frame, total, collected)
end

-- Global UpdateProgressBar kept for backward compatibility.
function UpdateProgressBar(frame, total, collected)
    if not frame then
        return
    end    
    
    if total == nil and collected == nil then
        return frame
    else
        if total == 0 then
            -- Handle zero total case properly
            if MCLcore.Anim then MCLcore.Anim:Cancel(frame, "barvalue") end
            frame.val = nil
            frame:SetValue(0)
            frame.Text:SetText("0/0 (0%)")
            frame:SetStatusBarColor(0.3, 0.3, 0.3)  -- Dark gray for no data
            return frame
        end
        local previousPct = frame.val
        frame.collected = collected
        frame.total = total
        local pct = (collected/total)*100
        frame.Text:SetText(collected.."/"..total.." ("..math.floor(pct).."%)")
        frame.val = pct

        -- Ease the fill toward its new value. A bar with no previous value
        -- snaps, so only genuine progress animates.
        if MCLcore.Anim and previousPct ~= nil and MCLcore.Anim:CanAnimateBar(frame) then
            MCLcore.Anim:BarTo(frame, pct)
            if pct > previousPct + 0.01 then
                MCLcore.Anim:BarSweep(frame)
            end
        else
            if MCLcore.Anim then MCLcore.Anim:Cancel(frame, "barvalue") end
            frame:SetValue(pct)
        end
    end
    
    if frame.val == nil then
        return frame
    end
    
    if not MCL_SETTINGS or not MCL_SETTINGS.progressColors then
        -- Fallback colors
        if frame.val < 33 then
            frame:SetStatusBarColor(1, 0, 0) -- red
        elseif frame.val < 66 then
            frame:SetStatusBarColor(1, 0.65, 0) -- orange
        elseif frame.val < 100 then
            frame:SetStatusBarColor(0, 1, 0) -- green
        else
            frame:SetStatusBarColor(0, 0.5, 1) -- blue
        end
        return frame
    end
    
    if frame.val < 33 then
        frame:SetStatusBarColor(MCL_SETTINGS.progressColors.low.r, MCL_SETTINGS.progressColors.low.g, MCL_SETTINGS.progressColors.low.b) -- red
    elseif frame.val < 66 then
        frame:SetStatusBarColor(MCL_SETTINGS.progressColors.medium.r, MCL_SETTINGS.progressColors.medium.g, MCL_SETTINGS.progressColors.medium.b) -- orange
    elseif frame.val < 100 then
        frame:SetStatusBarColor(MCL_SETTINGS.progressColors.high.r, MCL_SETTINGS.progressColors.high.g, MCL_SETTINGS.progressColors.high.b) -- green
    elseif frame.val == 100 then
        frame:SetStatusBarColor(MCL_SETTINGS.progressColors.complete.r, MCL_SETTINGS.progressColors.complete.g, MCL_SETTINGS.progressColors.complete.b) -- blue
    end
    
    -- Ensure we have a good texture for coloring (use Widgets helper when available)
    local textureToUse
    if MCLcore.Widgets then
        textureToUse = MCLcore.Widgets:GetStatusBarTexture()
    else
        textureToUse = "Interface\\TargetingFrame\\UI-StatusBar"
        if MCL_SETTINGS and MCL_SETTINGS.statusBarTexture and MCLcore.media then
            local settingsTexture = MCLcore.media:Fetch("statusbar", MCL_SETTINGS.statusBarTexture)
            if settingsTexture then
                textureToUse = settingsTexture
            end
        end
    end
    
    -- Set the texture
    frame:SetStatusBarTexture(textureToUse)
    local texture = frame:GetStatusBarTexture()
    if texture then
        texture:SetHorizTile(false)
        texture:SetVertTile(false)
    end
    
    return frame
end

function MCL_functions:UpdateProgressBarColor(frame)
	frame:SetStatusBarColor(0, 0.5, 0.9)
end

-- Global alias
function UpdateProgressBarColor(frame)
	return MCLcore.Function:UpdateProgressBarColor(frame)
end

local function clearOverviewStats()
    for k in pairs (MCLcore.overviewStats) do
        MCLcore.overviewStats[k] = nil
    end
end

local function IsMountPinned(id)
    for k,v in pairs(MCLcore.mountFrames[1]) do
        if v.mountID == id then
            return true 
        end
    end
end

local function UpdatePin(frame)
    if not frame.pin then
        return  -- Exit early if pin doesn't exist
    end
    local pinned, pin = MCLcore.Function:CheckIfPinned("m"..tostring(frame.mountID))
    if pinned == true then
        frame.pin:SetAlpha(1)
    else
        frame.pin:SetAlpha(0)
    end
end   


function MCL_functions:UpdateCollection()
    clearOverviewStats()
    if MCLcore.MCL_MF.Bg then
        MCLcore.MCL_MF.Bg:SetVertexColor(MCL_SHADE("OVERLAY_SCRIM", MCL_SETTINGS.opacity))
    end
    MCLcore.total = 0
    MCLcore.collected = 0

    -- Count mounts from MCLcore.mounts
    for k, v in pairs(MCLcore.mounts) do
        local mountID = v.id
        MCLcore.total = MCLcore.total + 1
        if IsMountCollected(mountID) then
            table.insert(MCLcore.mountCheck, mountID)
            UpdateBackground(v.frame)
            MCLcore.collected = MCLcore.collected + 1
            -- Note: No longer automatically removing collected mounts from pinned list
            -- as users should be able to pin collected mounts for favorites/tracking
            UpdatePin(v.frame)
        else
            UpdatePin(v.frame)
        end
    end

    -- Update section stats with validation
    for k, v in pairs(MCLcore.stats) do
        local section_total = 0
        local section_collected = 0
        local section_name
        for kk, vv in pairs(v) do
            local collected = 0
            local total = 0
            if type(vv) == "table" then
                if vv["mounts"] then
                    for kkk, vvv in pairs(vv.mounts) do
                        local faction, faction_specific = IsMountFactionSpecific(vvv)
                        if faction then
                            if faction == 1 then faction = "Alliance" else faction = "Horde" end
                        end
                        if (faction_specific == false) or (faction_specific == true and faction == UnitFactionGroup("player")) then
                            local mountID
                            if string.sub(vvv, 1, 1) == "m" then
                                mountID = tonumber(string.sub(vvv, 2, -1))
                            else
                                -- Use session cache first, then API
                                if MCLcore.itemToMountCache and MCLcore.itemToMountCache[vvv] then
                                    mountID = MCLcore.itemToMountCache[vvv]
                                else
                                    mountID = C_MountJournal.GetMountFromItem(vvv)
                                    if mountID and MCLcore.itemToMountCache then
                                        MCLcore.itemToMountCache[vvv] = mountID
                                    end
                                end
                            end
                            if mountID then
                                local isCollected = IsMountCollected(mountID)
                                if isCollected == nil then
                                    C_Item.RequestLoadItemDataByID(vvv) -- Force load if item-based
                                end
                                total = total + 1
                                if isCollected then
                                    collected = collected + 1
                                end
                            end
                        end
                    end
                    if vv.pBar then
                        vv.pBar = UpdateProgressBar(vv.pBar, total, collected)
                    end
                    section_total = section_total + total
                    section_collected = section_collected + collected
                else
                    if vv.pBar then
                        vv.pBar = UpdateProgressBar(vv.pBar, section_total, section_collected)
                    end
                end
                if vv["rel"] then
                    for q, e in pairs(MCLcore.overviewFrames) do
                        if e.name == vv.rel.name and e.frame then
                            e.frame = UpdateProgressBar(e.frame, section_total, section_collected)
                            section_name = e.name
                        end
                    end
                end
            end
        end
        if section_name == MCLcore.L["Unobtainable"] then
            MCLcore.total = MCLcore.total + section_collected - section_total
        end
    end

    -- Validate and update overall progress
    if MCLcore.total < 0 then
        MCLcore.total = 0
    end
    
    -- Only update overview progress bar if it exists
    if MCLcore.overview and MCLcore.overview.pBar then
        MCLcore.overview.pBar = UpdateProgressBar(MCLcore.overview.pBar, MCLcore.total, MCLcore.collected)
    end
end

function MCL_functions:updateFromSettings(setting, val)
    for k,v in pairs(MCLcore.statusBarFrames) do
        if setting == "texture" then
            v:SetStatusBarTexture(MCLcore.media:Fetch("statusbar", MCL_SETTINGS.statusBarTexture))
        elseif setting == "progressColor" then
            -- Call UpdateProgressBar with proper parameters to refresh colors
            if v.total and v.collected then
                v = UpdateProgressBar(v, v.total, v.collected)
            end
        end
    end
    if setting == "opacity" then
        -- Colours come from C.Surface so the slider and the initial paint
        -- can never disagree about what a surface looks like.
        local Surface = MCLcore.C.Surface
        if MCL_mainFrame and MCL_mainFrame.SetBackdropColor then
            MCL_mainFrame:SetBackdropColor(Surface("SURFACE_1"))
        end
        if MCL_mainFrame and MCL_mainFrame.headerBar then
            MCL_mainFrame.headerBar:SetBackdropColor(Surface("CHROME_BAR"))
        end
        if MCLcore.MCL_MF_Nav then
            MCLcore.MCL_MF_Nav:SetBackdropColor(Surface("SURFACE_0"))
            if MCLcore.MCL_MF_Nav.headerBar then
                MCLcore.MCL_MF_Nav.headerBar:SetBackdropColor(Surface("CHROME_BAR"))
            end
        end
    elseif setting:lower() == "unobtainable" then
        for k,v in pairs(MCLcore.overviewFrames) do
            if v.name:lower() == setting:lower() then
                if val == true then
                    v.frame:GetParent():Hide()
                    v.frame.unobtainable = true
                else 
                    v.frame.unobtainable = false
                    v.frame:GetParent():Show()
                end
            end
        end
    end
end

--------------------------------------------------
-- Minimap Icon
--------------------------------------------------

function MCL_functions:test()
end


local MCL_MM = LibStub("AceAddon-3.0"):NewAddon("MCL_MM", "AceConsole-3.0")
local MCL_LDB = LibStub("LibDataBroker-1.1"):NewDataObject("MCL!", {
type = "data source",
text = "MCL!",
icon = "Interface\\AddOns\\MCL\\mcl-logo-32",
OnTooltipShow = function(tooltip)
    tooltip:SetText("MCL")
    tooltip:AddLine(L["Mount Collection Log"], 1, 1, 1)
    tooltip:Show()
end,
OnClick = function(_, button) 
	MCLcore.Main:Toggle() 
end,
})
local icon = LibStub("LibDBIcon-1.0")

-- Expose minimap references so the settings panel can toggle them
MCLcore.minimapAddon = MCL_MM
MCLcore.minimapIcon  = icon

function MCL_MM:OnInitialize()
    -- Store minimap state in MCL_SETTINGS (account-wide) rather than AceDB's
    -- default per-character profile, which caused the icon to re-enable on
    -- every character after each update.
    MCL_SETTINGS = MCL_SETTINGS or {}

    if not MCL_SETTINGS.minimap then
        local migrated = { hide = false }
        if type(MCL_DB) == "table" and type(MCL_DB.profiles) == "table" then
            for _, profile in pairs(MCL_DB.profiles) do
                if type(profile) == "table" and type(profile.minimap) == "table" then
                    migrated.minimapPos = migrated.minimapPos or profile.minimap.minimapPos
                    migrated.radius     = migrated.radius     or profile.minimap.radius
                    migrated.lock       = migrated.lock       or profile.minimap.lock
                    if profile.minimap.hide then migrated.hide = true end
                end
            end
        end
        MCL_SETTINGS.minimap = migrated
    end

    -- Legacy alias so existing callsites (settings UI, toggle) keep working.
    self.db = { profile = { minimap = MCL_SETTINGS.minimap } }

    if icon and type(icon.Register) == "function" then
        icon:Register("MCL!", MCL_LDB, MCL_SETTINGS.minimap)
    end
end

function MCL_MM:MCL_MM()
	self.db.profile.minimap.hide = not self.db.profile.minimap.hide
	if self.db.profile.minimap.hide then
		icon:Hide("MCL!")
	else
		icon:Show("MCL!")
	end
end

function MCL_functions:MCL_MM()
	MCL_MM:MCL_MM()
end


function MCL_functions:updateFromDefaults(setting)
    MCLcore.Function:resetToDefault(setting)
    MCLcore.Function:updateFromSettings("opacity")
    MCLcore.Function:updateFromSettings("texture")
    MCLcore.Function:updateFromSettings("progressColor")
    MCLcore.Function:updateFromSettings("unobtainable", false)
end

function MCL_functions:CalculateSectionStats()
    MCLcore.stats = {}
    
    for _, section in ipairs(MCLcore.sections or {}) do
        local sectionTotal = 0
        local sectionCollected = 0
        
        if section.mounts and section.mounts.categories then
            for categoryName, categoryData in pairs(section.mounts.categories) do
                -- Combine both mounts and mountID arrays
                local mountList = {}
                if categoryData.mounts then
                    for _, mount in ipairs(categoryData.mounts) do
                        table.insert(mountList, mount)
                    end
                end
                if categoryData.mountID then
                    for _, mount in ipairs(categoryData.mountID) do
                        table.insert(mountList, mount)
                    end
                end
                
                for _, mountId in ipairs(mountList) do
                    local mount_Id = MCLcore.Function:GetMountID(mountId)
                    if mount_Id then
                        -- Apply the same faction filtering as the display logic
                        local faction, faction_specific = MCLcore.Function.IsMountFactionSpecific(mountId)
                        local playerFaction = UnitFactionGroup("player")
                        local allowed = false
                        if faction_specific == false then
                            allowed = true
                        elseif faction_specific == true then
                            if faction == 0 then faction = "Horde" elseif faction == 1 then faction = "Alliance" end
                            allowed = (faction == playerFaction)
                        end
                        
                        -- Only count mounts that pass faction restrictions and are not user-hidden
                        if allowed and not MCLcore.Function:CheckIfHidden("m" .. mount_Id) then
                            sectionTotal = sectionTotal + 1
                            if IsMountCollected(mount_Id) then
                                sectionCollected = sectionCollected + 1
                            end
                        end
                    end
                end
            end
        end
        
        MCLcore.stats[section.name] = {
            total = sectionTotal,
            collected = sectionCollected
        }
    end
end

-- Function to update pin icons for a specific mount across all frames
function MCL_functions:UpdateAllPinIcons(mountID)
    local isPinned = MCLcore.Function:CheckIfPinned("m"..mountID)
    
    -- Update pin icons in all mount frames
    for k, v in pairs(MCLcore.mounts) do
        if v.frame and v.frame.pin and tostring(v.id) == tostring(mountID) then
            if isPinned then
                v.frame.pin:SetAlpha(1)
            else
                v.frame.pin:SetAlpha(0)
            end
        end
    end
    
    -- Also update pin icons in pinned section frames
    if MCLcore.mountFrames[1] then
        for k, v in pairs(MCLcore.mountFrames[1]) do
            if v.pin and tostring(v.mountID) == tostring(mountID) then
                if isPinned then
                    v.pin:SetAlpha(1)
                else
                    v.pin:SetAlpha(0)
                end
            end
        end
    end
end

function MCL_functions:UpdatePinnedMountStyling(mountID)
    -- Update styling for a specific pinned mount when its collection status changes
    if not MCLcore.mountFrames[1] then
        return
    end
    
    for k, frame in pairs(MCLcore.mountFrames[1]) do
        if frame.mountID and tostring(frame.mountID) == tostring(mountID) then
            if IsMountCollected(mountID) then
                -- Collected mount styling
                frame:SetBackdropBorderColor(unpack(MCL_COLORS.BORDER_SUCCESS))  -- Green border
                frame:SetBackdropColor(MCL_SHADE("SURFACE_SUCCESS", 0.15))       -- Subtle green background
                frame.tex:SetVertexColor(unpack(MCL_COLORS.TINT_NONE))          -- Full color icon
                if frame.mountName then
                    frame.mountName:SetTextColor(unpack(MCLcore.C.COLORS.STATUS_HIGH))     -- Green mount name
                end
            else
                -- Uncollected mount styling
                frame:SetBackdropBorderColor(unpack(MCL_COLORS.BORDER_DANGER))  -- Red border
                frame:SetBackdropColor(MCL_SHADE("SURFACE_DANGER", 0.15))     -- Subtle red background
                frame.tex:SetVertexColor(unpack(MCL_COLORS.TINT_DIM))      -- Slightly dimmed icon
                if frame.mountName then
                    frame.mountName:SetTextColor(unpack(MCL_COLORS.TEXT_PRIMARY))   -- Light gray mount name
                end
            end
            break
        end
    end
end

-- Function to check if we need to refresh layout after pinned mount changes
function MCL_functions:CheckAndRefreshAfterPinnedChanges(newSectionName)
    -- If we're switching away from the Pinned section and pinned mounts were modified
    if MCLcore.pinnedMountsChanged and newSectionName ~= "Pinned" then
        MCLcore.pinnedMountsChanged = false  -- Reset the flag
        
        -- Use a small delay to ensure the new section is fully loaded before refreshing
        C_Timer.After(0.1, function()
            if MCL_frames and MCL_frames.RefreshLayout then
                MCL_frames:RefreshLayout()
            elseif MCLcore.Frames and MCLcore.Frames.RefreshLayout then
                MCLcore.Frames:RefreshLayout()
            end
        end)
    end
end

-- Add this debugging function to functions.lua
function MCL_functions:DebugMountLoading(id, context)
    local mount_Id = nil
    local mountName = nil
    local errorInfo = {}
    
    -- Store original ID for reference
    errorInfo.originalId = id
    errorInfo.context = context or "Unknown"
    
    if string.sub(tostring(id), 1, 1) == "m" then
        mount_Id = tonumber(string.sub(tostring(id), 2, -1))
        errorInfo.type = "Mount ID"
        errorInfo.processedId = mount_Id
        
        if mount_Id then
            local success, mountName, spellID, icon = pcall(C_MountJournal.GetMountInfoByID, mount_Id)
            if success and mountName then
                errorInfo.status = "Valid"
            else
                errorInfo.status = "Invalid Mount ID"
                errorInfo.error = "Mount ID not found in journal"
            end
        else
            errorInfo.status = "Invalid Format"
            errorInfo.error = "Could not extract mount ID from string"
        end
    else
        errorInfo.type = "Item ID"
        errorInfo.processedId = id
        
        -- First check if item exists
        local itemName = GetItemInfo(id)
        if not itemName then
            -- Try to force load the item
            C_Item.RequestLoadItemDataByID(id)
            C_Timer.After(0.5, function()
                local retryItemName = GetItemInfo(id)
                if not retryItemName then
                    print(string.format("|cffFF0000[MCL Debug]|r Item ID %s does not exist in game", tostring(id)))
                end
            end)
            errorInfo.status = "Item Not Found"
            errorInfo.error = "Item does not exist or not cached"
        else
            -- Item exists, check if it has an associated mount
            mount_Id = C_MountJournal.GetMountFromItem(id)
            if mount_Id then
                local success, mountName, spellID, icon = pcall(C_MountJournal.GetMountInfoByID, mount_Id)
                if success and mountName then
                    errorInfo.status = "Valid"
                    errorInfo.mountId = mount_Id
                else
                    errorInfo.status = "Invalid Mount Association"
                    errorInfo.error = "Item exists but associated mount ID is invalid"
                    errorInfo.mountId = mount_Id
                end
            else
                errorInfo.status = "No Mount Association"
                errorInfo.error = "Item exists but has no associated mount"
            end
        end
    end
    
    -- Log the result
    if errorInfo.status ~= "Valid" then
        print(string.format("|cffFF0000[MCL Debug]|r %s: %s (Original: %s, Type: %s, Context: %s)", 
            errorInfo.status, 
            errorInfo.error or "Unknown error", 
            tostring(errorInfo.originalId), 
            errorInfo.type, 
            errorInfo.context))
        return false, errorInfo
    end
    
    return true, {originalId = id, mountId = mount_Id, mountName = mountName}
end

-- Enhanced GetMountID function with better error handling
function MCL_functions:GetMountIDSafe(id, context)
    local success, isValid, data = pcall(function()
        return MCLcore.Function:DebugMountLoading(id, context)
    end)
    
    if not success then
        print(string.format("|cffFF0000[MCL Debug]|r Critical error processing mount %s: %s", tostring(id), tostring(isValid)))
        return nil
    end
    
    if isValid and data and data.mountId then
        return data.mountId
    else
        -- Return nil for invalid mounts instead of breaking
        return nil
    end
end
