-- ModuleScript: Sure Hit
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Sure Hit

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local emitAll = p1.emitAll;
    local parentBeams = p1.parentBeams;
    local realAssets = p1.realAssets;
    local returnAsset = p1.returnAsset;
    local ts = p1.ts;

    return {
        TransparencyData = {
            DoTransparency = true,
            TransparencyTime = 0.7
        },
        CutsceneData = {
            Anim = 108626770482262,
            NoLerpAfter = true,
            From = "HumanoidRootPart",
            Offset = CFrame.new(0, 1, 0) * CFrame.Angles(0, 3.141592653589793, 0)
        },

        Startup = function(p2) -- Line: 16, Name: Startup
            local shared_sfx_ret = shared.sfx({
                SoundId = "rbxassetid://92024165829141",
                Volume = 2,
                RollOffMaxDistance = 85,
                Parent = p2.targChar.Torso
            });
            shared_sfx_ret:Play();
            table.insert(p2.cleanup, shared_sfx_ret);
        end,

        ManualVfxMarkers = {
            rip = function(u3) -- Line: 28
                -- upvalues: realAssets (copy), emitAll (copy), parentBeams (copy), returnAsset (copy), ts (copy)
                local Char = u3.Char;
                local Character = game.Players.LocalPlayer.Character;
                local v4 = Character == Char and true or Character == u3.targChar;
                local v5 = realAssets["Head Rip"].Background:Clone();
                v5.Parent = workspace.Thrown;
                v5.Anchored = true;
                v5.CFrame = Char.PrimaryPart.CFrame * CFrame.new(0, 1, -2) * CFrame.Angles(0, 1.5707963267948966, 0);
                emitAll(v5);
                parentBeams(u3.targChar.Torso, realAssets["Head Rip"].Beams, 1.75);
                local u6 = returnAsset("DomainRipEmote", u3.Char);
                ts:Create(u6, TweenInfo.new(0.1), {
                    Color = Color3.fromRGB(255, 255, 255)
                }):Play();
                local v7 = {};

                if v4 then
                    for _, v in pairs({ Char, u3.targChar }) do
                        local Highlight = Instance.new("Highlight");
                        Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop;
                        Highlight.FillColor = Color3.fromRGB(0, 0, 0);
                        Highlight.FillTransparency = 0;
                        Highlight.OutlineTransparency = 1;
                        Highlight.Parent = v;
                        game.Debris:AddItem(Highlight, 5);
                        table.insert(u3.cleanup, Highlight);
                        table.insert(v7, Highlight);
                    end;
                end;

                wait(1.8);

                for _, v in pairs(v7) do
                    game:GetService("TweenService"):Create(v, TweenInfo.new(0.15), {
                        FillTransparency = 1
                    }):Play();
                end;

                if not u6 then
                    return;
                end;

                if u6 then
                    table.remove(u3.cleanup, table.find(u3.cleanup, u6));
                end;

                pcall(function() -- Line: 83
                    -- upvalues: u6 (copy), u3 (copy), ts (ref)
                    shared.sfx({
                        SoundId = "rbxassetid://103104416579539",
                        Volume = 4,
                        RollOffMaxDistance = 85,
                        CFrame = u6.CFrame
                    }):Play();
                    local Callback = u3.Callback;
                    u6:SetAttribute("DelayDeletion", 4);
                    shared.smartEmit(u6.Attachment["1"], 60);
                    ts:Create(u6, TweenInfo.new(0.1), {
                        Transparency = 1
                    }):Play();

                    if Callback[1] then
                        Callback[1]();
                    end;
                end);
            end,

            touch = function(p8) -- Line: 102
                -- upvalues: realAssets (copy), ts (copy)
                local cleanup = p8.cleanup;
                local Char = p8.Char;
                local Character = game.Players.LocalPlayer.Character;
                local v9 = Character == Char and true or Character == p8.targChar;
                local v10 = realAssets["Head Rip"].DomainRipEmote:Clone();
                game.Debris:AddItem(v10, 8);
                v10.Anchored = true;

                if not v9 then
                    v10.Size = v10.Size * 1.5;
                end;

                v10.Parent = workspace.Thrown;
                v10:SetAttribute("Ownership", (tostring(Char)));
                table.insert(cleanup, v10);
                v10.CFrame = Char.PrimaryPart.CFrame * CFrame.new(0, 4, 0);
                ts:Create(v10, TweenInfo.new(0.35), {
                    Transparency = 0
                }):Play();
            end
        }
    };
end;