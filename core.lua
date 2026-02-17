--------------------------------------------------------------------------------
-- SoloRaidFrames: Midnight API Fix
--------------------------------------------------------------------------------

local f = CreateFrame("Frame")

local function SetupSoloRaid()
if InCombatLockdown() then return end

    -- 1. Verify Raid-Style Party Frames are enabled in Settings
    if not GetCVarBool("raidOptionUseRaidStylePartyFrames") then return end

        -- 2. Target the Secure Header
        -- In Midnight, setting these attributes is the 'Golden Path' for solo frames
        if CompactPartyFrame then
            CompactPartyFrame:SetAttribute("showSolo", true)
            CompactPartyFrame:SetAttribute("showPlayer", true)
            CompactPartyFrame:SetAttribute("showParty", true)

            -- Force the frame to exist and show
            CompactPartyFrame:Show()
            end

            -- 3. Force the Container visibility
            if CompactRaidFrameContainer then
                CompactRaidFrameContainer:Show()
                -- Midnight uses the new Layout method instead of the old global function
                if CompactRaidFrameContainer.Layout then
                    CompactRaidFrameContainer:Layout()
                    end
                    end
                    end

                    -- Hook the Manager's update to ensure it doesn't hide our work
                    -- This function is still global but we check if it exists first
                    if CompactRaidFrameManager_UpdateShown then
                        hooksecurefunc("CompactRaidFrameManager_UpdateShown", function()
                        if not InCombatLockdown() and not IsInGroup() then
                            if CompactRaidFrameContainer then
                                CompactRaidFrameContainer:Show()
                                end
                                if CompactPartyFrame then
                                    CompactPartyFrame:Show()
                                    end
                                    end
                                    end)
                        end

                        -- Event Handling
                        f:RegisterEvent("PLAYER_LOGIN")
                        f:RegisterEvent("PLAYER_REGEN_ENABLED")
                        f:RegisterEvent("GROUP_ROSTER_UPDATE")

                        f:SetScript("OnEvent", function(self, event)
                        if event == "PLAYER_LOGIN" then
                            -- 2-second delay to let Midnight's EditMode load server-side settings
                            C_Timer.After(2, SetupSoloRaid)
                            else
                                SetupSoloRaid()
                                end
                                end)
