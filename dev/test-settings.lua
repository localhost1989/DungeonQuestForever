local file = assert(io.open("Journal.lua", "rb"))
local journal = file:read("*a"):gsub("\r\n", "\n")
file:close()

local function section(first, last)
    local start = assert(journal:find(first, 1, true))
    local finish = assert(journal:find(last, start, true))
    return journal:sub(start, finish - 1)
end

local menu = section("local minimapButton\n", "\n-- The owner, 20.11.2026:")
local notifications = section("local registeredSettings = {}", "\nlocal headNote")
local welcomeAuto = section('        local auto = CreateFrame("CheckButton"', "\n        frame.auto = auto")
local settings = section("local settingsMade = false", "\n-- And when what the game lights")
local filter = section("local function createFilterMenu()", "\nlocal function ")
local slash = section('SLASH_FOREVERDUNGEONPREP1 = "/dq"', "\n-- ------------------------------------------")
local test = [=[
local db = {}
local title = "Dungeon Quest Forever"
local L = function(s) return s end
local events, dirty, minimapChanges, lootChanges, flushes = 0, 0, 0, 0, 0
local tracker = {
    MarkDirty=function() dirty = dirty + 1 end,
    Skin=function() end,
    Dock=function(_, value) return value end,
}
local atlas = {ObjectGlow=function() return true end, Friendly=function() end}
local P = {char=db, Refresh=function() end, WalkReset=function() end}
P.QuestDoneFlush = function() flushes = flushes + 1 end
P.ToggleLootWindow = function()
    lootChanges = lootChanges + 1
    db.lootWindowOff = not db.lootWindowOff or nil
    return not db.lootWindowOff
end
P.MinimapButton = function() minimapChanges = minimapChanges + 1 end
local function say() events = events + 1 end
local SlashCmdList = {}
local filterSetup
local function CreateFrame()
    return {
        SetSize=function() end,
        SetPoint=function() end,
        CreateFontString=function() return {SetPoint=function() end, SetText=function() end} end,
        SetHighlightTexture=function() end,
        HookScript=function() end,
        SetupMenu=function(_, setup) filterSetup = setup end,
    }
end
local proxies, checks = {}, {}
local Settings = {
    VarType = {Boolean="boolean"},
    RegisterVerticalLayoutCategory = function(name) return {name=name} end,
    RegisterProxySetting = function(category, id, type, name, default, get, set)
        assert(not proxies[id] and type == "boolean")
        local proxy = {name=name, default=default, get=get, set=set, notifications=0}
        function proxy:IsLocked() return self.locked end
        function proxy:NotifyUpdate()
            self.displayed = self.get()
            self.notifications = self.notifications + 1
        end
        function proxy:SetValue(value)
            if self.get() ~= value then
                self.locked = true
                self.set(value)
                self.locked = false
            end
            self:NotifyUpdate()
        end
        proxies[id] = proxy
        return proxy
    end,
    CreateCheckbox = function(category, setting, tooltip)
        checks[setting.name] = {setting=setting, tooltip=tooltip}
    end,
    RegisterAddOnCategory = function(category) category.registered = true end,
}
]=] .. notifications .. "\n" .. menu .. "\n" .. settings .. "\n" .. filter .. "\n" .. slash .. [=[
db.noBis, db.boardBack, db.partyTips, db.minimapHidden = true, true, false, true
P.MinimapSettings()
P.MinimapSettings()
assert(not proxies.DQF_BIS.get() and proxies.DQF_BACK.get()
   and not proxies.DQF_TIPS.get() and not proxies.DQF_SHOW_MINIMAP_BUTTON.get(), "saved settings")
db.noBis, db.boardBack, db.partyTips, db.minimapHidden = nil, nil, nil, nil
local menuChecks = {}
local menu = {
    CreateTitle=function() end,
    CreateButton=function() end,
    CreateDivider=function() end,
    CreateCheckbox=function(_, name, get, set) menuChecks[name] = {get=get, set=set} end,
}
P.SettingsMenu(nil, menu)
local count = 0
for _, word in ipairs(settingsOrder) do
    count = count + 1
    local id = word == "minimap" and "DQF_SHOW_MINIMAP_BUTTON" or "DQF_" .. word:upper()
    local setting = assert(proxies[id], word)
    local item = assert(menuChecks[setting.name], word)
    local initial = word ~= "back"
    assert(setting.default == initial and setting.get() == initial and item.get() == initial, word .. " default")
    local before = events
    setting:SetValue(initial)
    assert(events == before, word .. " no-op")
    setting:SetValue(not initial)
    assert(events == before + 1 and setting.get() == not initial and item.get() == not initial, word .. " panel")
    assert(setting.displayed == not initial, word .. " panel display")
    local notices = setting.notifications
    item.set()
    assert(events == before + 2 and setting.get() == initial and item.get() == initial, word .. " menu")
    assert(setting.displayed == initial and setting.notifications == notices + 1, word .. " menu display")
    SlashCmdList.FOREVERDUNGEONPREP("  " .. word .. "  ")
    assert(setting.get() == not initial and item.get() == not initial, word .. " slash")
    assert(setting.displayed == not initial, word .. " slash display")
    setting:SetValue(initial)
    assert(setting.get() == initial and setting.displayed == initial, word .. " restore")
end
assert(count == 17)
assert(dirty == 8 and lootChanges == 4 and minimapChanges == 4 and flushes == 4, "toggle side effects")
assert(checks[proxies.DQF_LOOT.name].tooltip:find("/reload", 1, true))
createFilterMenu()
local filterChecks = {}
filterSetup(nil, {CreateCheckbox=function(_, name, get, set) filterChecks[name] = {get=get, set=set} end})
local tips = assert(filterChecks[L"Подсказки в пати"])
local before = events
tips.set()
assert(not tips.get() and not proxies.DQF_TIPS.displayed and events == before, "filter menu display")
tips.set()
assert(tips.get() and proxies.DQF_TIPS.displayed and events == before, "filter menu restore")
do
    local frame = {CreateFontString=function() return {SetPoint=function() end, SetText=function() end} end}
    local function CreateFrame()
        return {
            SetSize=function() end, SetPoint=function() end,
            SetScript=function(self, _, callback) self.onClick = callback end,
            GetChecked=function() return false end,
        }
    end
]=] .. welcomeAuto .. [=[
    auto.onClick(auto)
    assert(db.noAuto and not proxies.DQF_AUTO.displayed, "welcome checkbox display")
end
]=]

local run, err = loadstring(test, "settings regression")
assert(run, err)
run()
print("Settings panel, minimap menu, slash commands, and side effects passed.")
