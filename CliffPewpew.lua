-- Sends Pewpew message in guildchat when you level up.

CliffPewpew = CreateFrame("Frame")
CliffPewpew_VERSION = GetAddOnMetadata("CliffPewpew", "Version") or "Unknown"

CliffPewpew:RegisterEvent("ADDON_LOADED")
CliffPewpew:RegisterEvent("PLAYER_LEVEL_UP")

local function printMsg(msg)
    if msg then
        DEFAULT_CHAT_FRAME:AddMessage("|cffFF7D0ACliff|cff00ff00Pewpew|r - "..msg)
    end
end

CliffPewpew:SetScript("OnEvent", function()
    if event == "ADDON_LOADED" and arg1 == "CliffPewpew" then
        printMsg("Loaded!")
        printMsg("Version: |cff00ccff"..CliffPewpew_VERSION.."|r")

    elseif event == "PLAYER_LEVEL_UP" then
        SendChatMessage("Pewpew, level "..arg1.."!", "GUILD")
    end
end)
