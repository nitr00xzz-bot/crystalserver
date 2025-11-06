local MAX_TIER = 10

local forgeTier10 = Action()

function forgeTier10.onUse(player, item, fromPosition, target, toPosition, isHotkey)
    -- Diagnostyka
    print("[FORGE T10] Użycie: " .. player:getName() .. " | Item ID: " .. item:getId())

    if not target then
        print("[FORGE T10] BŁĄD: target = nil")
        player:sendCancelMessage("Nie ma przedmiotu docelowego!")
        return false
    end

    if not target:isItem() then
        print("[FORGE T10] BŁĄD: target nie jest przedmiotem")
        player:sendCancelMessage("Użyj na przedmiocie!")
        return false
    end

    local targetId = target:getId()
    local targetName = target:getName()
    print("[FORGE T10] Target: " .. targetId .. " (" .. targetName .. ")")

    -- Sprawdź tier
    local currentTier = target:getCustomAttribute("tier") or 0
    print("[FORGE T10] Aktualny tier: " .. currentTier)

    if currentTier >= MAX_TIER then
        player:sendCancelMessage("Ten przedmiot ma już Tier 10!")
        return false
    end

    -- UPGRADE
    target:setCustomAttribute("tier", MAX_TIER)
    target:setAttribute(ITEM_ATTRIBUTE_INSPECT, 1)

    player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Tier 10 ustawiony na: " .. targetName .. "!")
    item:remove(1)
    target:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)

    print("[FORGE T10] SUKCES: Tier 10 na " .. targetName)
    return true
end

-- REJESTRACJA
forgeTier10:id(34094)
forgeTier10:allowFarUse(true)
forgeTier10:register()