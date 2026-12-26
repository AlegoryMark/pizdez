-- ModuleScript: King of Curses
-- Path: ReplicatedStorage/Emotes/VFX/Defs/King of Curses

-- Decompiled with Potassium's decompiler.

local u1 = {
    [134215540866417] = 2.5,
    [78084630495984] = 0.7
};

return function(u2) -- Line: 6
    -- upvalues: u1 (copy)
    local script = u2.script;

    return {
        CutsceneData = {
            Anim = 92851175279950,
            From = "HumanoidRootPart",
            ActualPart = "CamPart",
            NoLerp = true,
            smoothin = true,
            smoothinTime = 0.55,
            smoothinFov = true,
            EnableShakeAfter = 0,
            smooth = true,
            Time = true,
            Offset = CFrame.new(0, -3, 0),
            SpecificRig = script.Assets.KingOfCursesCam
        },

        StartupFunction = function(p3) -- Line: 25, Name: StartupFunction
            -- upvalues: u1 (ref), u2 (copy)
            local Character = game.Players.LocalPlayer.Character;

            if Character then
                local _ = Character.PrimaryPart;
            end;

            local v4 = 4;
            local v5;

            if Character == p3.Char then
                v5 = game.Players.LocalPlayer.PlayerGui;
                v4 = 2;
            else
                v5 = p3.Char.PrimaryPart;
            end;

            local u6 = {};

            for _, v in ipairs({ 134215540866417, 78084630495984 }) do
                if v ~= 0 then
                    local shared_sfx_ret = shared.sfx({
                        RollOffMaxDistance = 120,
                        SoundId = "rbxassetid://" .. v,
                        Parent = v5,
                        Volume = v4 * u1[v]
                    });
                    shared_sfx_ret:Play();
                    table.insert(u6, shared_sfx_ret);
                    task.delay(26, function() -- Line: 48
                        -- upvalues: shared_sfx_ret (copy)
                        shared_sfx_ret:Destroy();
                    end);
                end;
            end;

            local RealAnim = p3.RealAnim;
            local Bind = p3.Bind;

            if RealAnim and Bind then
                task.spawn(function() -- Line: 56
                    -- upvalues: Bind (copy), RealAnim (copy), u6 (copy), u2 (ref)
                    local v7 = 0;

                    while Bind.Parent and RealAnim.IsPlaying do
                        v7 = math.max(v7, RealAnim.TimePosition);
                        task.wait();
                    end;

                    if v7 >= 16.666666666666668 then
                        return;
                    end;

                    for _, v in ipairs(u6) do
                        if v.Parent then
                            u2.ts:Create(v, TweenInfo.new(0.2), {
                                Volume = 0
                            }):Play();
                            task.delay(0.25, function() -- Line: 66
                                -- upvalues: v (copy)
                                v:Destroy();
                            end);
                        end;
                    end;
                end);

                return;
            end;

            for _, v in ipairs(u6) do
                table.insert(p3.cleanup, v);
            end;
        end,

        RealModule = script.VfxMods.KingOfCurses
    };
end;