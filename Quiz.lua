local _, P = ...
local atlas = P.Core

-- Correct gossip answers for quest-specific lore quizzes, keyed by QUEST ID rather
-- than by the shared localized title "Test of Lore".
-- Classic/Forever cross-checks:
-- https://warcraft.wiki.gg/wiki/Test_of_Lore_(3)
-- https://warcraft.wiki.gg/wiki/Test_of_Lore_(6)
-- https://db.icy-veins.com/wow-forever/npcs/4489
-- https://db.icy-veins.com/wow-forever/npcs/4488
-- Add only answers verified for the matching dialogue. Don't guess an option.
local ANSWERS = {
    [6627] = {npc=4489, answer={ru="Нелтарион", en="Neltharion"},
        npcName={ru="Брауг Тусклый Дух", en="Braug Dimspirit"}},
    [6628] = {npc=4488, answer={ru="Нер'зул", en="Ner'zhul"},
        npcName={ru="Парквел Финталлас", en="Parqual Fintallas"}},
}
local BEFORE_QUIZ = {[1154]=6627, [1160]=6628}
local russian = not GetLocale or GetLocale() == "ruRU"

local function answer(id)
    local row = ANSWERS[id]
    if not row then return end
    return row.answer[russian and "ru" or "en"], row.npcName[russian and "ru" or "en"]
end

function P.QuizAnswer(id)
    return answer(id)
end

-- Shown even when the quest is a later chain step: the player can read the
-- right answer before departing for a book or talking to its quest giver.
function P.QuizHint(id)
    local what, name = answer(id)
    if not what then return end
    if russian then
        return "ПРАВИЛЬНЫЙ ОТВЕТ: " .. what .. ". Выбери этот вариант у " .. name
            .. ". После ответа поговори с ним ещё раз и нажми жёлтый «?» для сдачи задания."
    end
    return "CORRECT ANSWER: " .. what .. ". Choose this option with " .. name
        .. ". Then speak to them again and click the yellow '?' to turn in the quest."
end

function P.QuizPreview(id)
    local nextID = BEFORE_QUIZ[id]
    if not nextID then return end
    local what, name = answer(nextID)
    if russian then
        local warning = id == 1154 and " Неверный ответ у Брауга телепортирует далеко!"
            or " У Парквела неверный ответ даёт временное наказание."
        return "После сдачи книги " .. name .. " задаст вопрос. Ответ: " .. what .. "." .. warning
    end
    local warning = id == 1154 and " A wrong answer to Braug teleports you away!"
        or " A wrong answer to Parqual imposes a temporary debuff."
    return "After returning the book, " .. name .. " asks a quiz question. Answer: "
        .. what .. "." .. warning
end

-- Find the actual gossip NPC, never infer the identity from an unrelated quest.
local function npcAtGossip()
    if not (atlas and atlas.NpcIDFromGUID and UnitGUID) then return end
    for _, unit in ipairs({"npc", "questnpc"}) do
        local ok, guid = pcall(UnitGUID, unit)
        if ok and type(guid) == "string" then
            local safe, npc = pcall(atlas.NpcIDFromGUID, guid)
            if safe and npc then return npc end
        end
    end
    -- Some Forever builds do not expose the special gossip unit. Fall back to
    -- the actual TARGET only if a quiz quest is active (checked below).
    local ok, guid = pcall(UnitGUID, "target")
    if ok and type(guid) == "string" then
        local safe, npc = pcall(atlas.NpcIDFromGUID, guid)
        if safe and npc then return npc end
    end
end

local notice
local function noticeFrame()
    if notice or not (CreateFrame and UIParent) then return notice end
    notice = CreateFrame("Frame", "DungeonQuestForeverQuizAnswer", UIParent)
    notice:SetSize(390, 62)
    notice:SetFrameStrata("DIALOG")
    notice:SetPoint("TOP", UIParent, "TOP", 0, -120)
    local bg = notice:CreateTexture(nil, "BACKGROUND")
    bg:SetAllPoints()
    bg:SetColorTexture(.07, .09, .14, .95)
    local stripe = notice:CreateTexture(nil, "ARTWORK")
    stripe:SetWidth(5)
    stripe:SetPoint("TOPLEFT", notice, "TOPLEFT", 0, 0)
    stripe:SetPoint("BOTTOMLEFT", notice, "BOTTOMLEFT", 0, 0)
    stripe:SetColorTexture(.18, .92, .36, 1)
    local label = notice:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    label:SetPoint("TOPLEFT", notice, "TOPLEFT", 13, -7)
    label:SetPoint("TOPRIGHT", notice, "TOPRIGHT", -10, -7)
    label:SetJustifyH("LEFT")
    local sub = notice:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    sub:SetPoint("BOTTOMLEFT", notice, "BOTTOMLEFT", 13, 9)
    sub:SetPoint("BOTTOMRIGHT", notice, "BOTTOMRIGHT", -10, 9)
    sub:SetJustifyH("LEFT")
    notice.label, notice.sub = label, sub
    notice:Hide()
    return notice
end

local lastNpc, lastShown = nil, -1e9
local function onGossip()
    local npc = npcAtGossip()
    if not npc then return end
    for id, row in pairs(ANSWERS) do
        if row.npc == npc and P.IsActive and P.IsActive(id) then
            local label = answer(id)
            local panel = noticeFrame()
            if panel then
                panel.label:SetText((russian and "ПРАВИЛЬНЫЙ ОТВЕТ: " or "CORRECT ANSWER: ") .. label)
                panel.sub:SetText(russian
                    and "Нажми вариант с этим именем. Затем поговори с NPC ещё раз."
                    or "Choose the option with this name. Talk to the NPC again afterwards.")
                panel:Show()
            end
            local now = GetTime and GetTime() or 0
            if npc ~= lastNpc or now - lastShown > 12 then
                lastNpc, lastShown = npc, now
                if DEFAULT_CHAT_FRAME then
                    DEFAULT_CHAT_FRAME:AddMessage("|cffedc36fDungeon Quest Forever|r • "
                        .. (P.QuizHint(id) or label))
                end
                if PlaySound then pcall(PlaySound, SOUNDKIT and SOUNDKIT.MAP_PING or 3175) end
            end
            return
        end
    end
end

if CreateFrame and UIParent then
    local listener = CreateFrame("Frame", "DungeonQuestForeverQuizWatcher", UIParent)
    for _, event in ipairs({"GOSSIP_SHOW", "QUEST_GREETING", "GOSSIP_CLOSED", "QUEST_FINISHED", "PLAYER_ENTERING_WORLD"}) do
        pcall(listener.RegisterEvent, listener, event)
    end
    listener:SetScript("OnEvent", function(_, event)
        if event == "GOSSIP_SHOW" or event == "QUEST_GREETING" then
            -- Wait one frame for gossip/quest UI and the NPC unit to populate.
            if C_Timer and C_Timer.After then C_Timer.After(.1, onGossip)
            else onGossip() end
        else
            if notice then notice:Hide() end
        end
    end)
end
