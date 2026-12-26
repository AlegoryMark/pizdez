-- ModuleScript: Flames Of Atar
-- Path: ReplicatedStorage/Emotes/Defs/Flames Of Atar

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local SoundService = game:GetService("SoundService");
local u1 = {
    { 626, { "Body", "Left Arm", "AuraSpecs1" } },
    { 626, { "Body", "Left Arm", "AuraSpecs2" } },
    { 626, { "Body", "Left Arm", "AuraSpecs2V" } },
    { 626, { "Body", "Left Arm", "C", "FireAura2" } },
    { 626, { "Body", "Left Arm", "FireAura1" } },
    { 626, { "Body", "Left Arm", "FireAura2" } },
    { 626, { "Body", "Left Arm", "XX1", "Fire1" } },
    { 626, { "Body", "Left Arm", "XX1", "Specs1" } },
    { 626, { "Body", "Left Arm", "XX1", "Specs1V" } },
    { 626, { "Body", "Left Arm", "XXX1", "Fire1" } },
    { 626, { "Body", "Left Arm", "XXX1", "Specs1" } },
    { 626, { "Body", "Left Arm", "XXX1", "Specs1V" } },
    { 627, { "Body", "Left Arm", "XXX2", "BeamOU1" } },
    { 627, { "Body", "Left Arm", "XXX1", "BeamUU1" } },
    { 627, { "Body", "Left Arm", "XXX1", "BeamOU3" } },
    { 627, { "Body", "Left Arm", "XXX1", "BeamOU2" } },
    { 627, { "Body", "Left Arm", "XXX1", "BeamOU1" } },
    { 627, { "Body", "Left Arm", "XX2", "BeamO1" } },
    { 627, { "Body", "Left Arm", "XX1", "BeamU1" } },
    { 627, { "Body", "Left Arm", "XX1", "BeamO3" } },
    { 627, { "Body", "Left Arm", "XX1", "BeamO2" } },
    { 627, { "Body", "Left Arm", "XX1", "BeamO1" } },
    { 627, { "Body", "Left Arm", "Glow" } },
    { 713, { "Body", "Right Arm", "AuraSpecs1" } },
    { 713, { "Body", "Right Arm", "AuraSpecs2" } },
    { 713, { "Body", "Right Arm", "AuraSpecs2V" } },
    { 713, { "Body", "Right Arm", "C", "FireAura2" } },
    { 713, { "Body", "Right Arm", "FireAura1" } },
    { 713, { "Body", "Right Arm", "FireAura2" } },
    { 713, { "Body", "Right Arm", "XX1", "Fire1" } },
    { 713, { "Body", "Right Arm", "XX1", "Specs1" } },
    { 713, { "Body", "Right Arm", "XX1", "Specs1V" } },
    { 713, { "Body", "Right Arm", "XXX1", "Fire1" } },
    { 713, { "Body", "Right Arm", "XXX1", "Specs1" } },
    { 713, { "Body", "Right Arm", "XXX1", "Specs1V" } },
    { 713, { "Body", "Right Arm", "XXX2", "BeamOU1" } },
    { 713, { "Body", "Right Arm", "XXX1", "BeamUU1" } },
    { 713, { "Body", "Right Arm", "XXX1", "BeamOU3" } },
    { 713, { "Body", "Right Arm", "XXX1", "BeamOU2" } },
    { 713, { "Body", "Right Arm", "XXX1", "BeamOU1" } },
    { 713, { "Body", "Right Arm", "XX2", "BeamO1" } },
    { 713, { "Body", "Right Arm", "XX1", "BeamU1" } },
    { 713, { "Body", "Right Arm", "XX1", "BeamO3" } },
    { 713, { "Body", "Right Arm", "XX1", "BeamO2" } },
    { 713, { "Body", "Right Arm", "XX1", "BeamO1" } },
    { 713, { "Body", "Right Arm", "Glow" } }
};
local u2 = 0;

local function find(p3, p4, p5, p6) -- Line: 55
    -- upvalues: find (copy)
    if #p4 < p5 then
        return p3;
    end;

    for _, child in p3:GetChildren() do
        if child.Name == p4[p5] and (not p6 or child:GetAttribute("FlamesOfAtar") == p6) then
            local v7 = find(child, p4, p5 + 1);

            if v7 then
                return v7;
            end;
        end;
    end;
end;

local function clearFists(p8, p9) -- Line: 69
    for _, descendant in p8:GetDescendants() do
        local Attribute = descendant:GetAttribute("FlamesOfAtar");

        if Attribute and Attribute ~= p9 then
            descendant:Destroy();
        end;
    end;

    local FlamesOfAtarFire = p8:FindFirstChild("FlamesOfAtarFire", true);

    if FlamesOfAtarFire and not p9 then
        FlamesOfAtarFire:Destroy();
    end;
end;

return function(p10, u11, p12, p13, p14, u15, p16) -- Line: 82
    -- upvalues: u2 (ref), RunService (copy), u1 (copy), find (copy), clearFists (copy), SoundService (copy)
    local script = p10.script;
    local cs = p10.cs;
    local u17 = nil;
    u17 = {
        Animation = 113953144229428,
        CameraAnimation = 126936033216517,
        Looped = false,
        Limited = true,
        AuraEffect = true,
        HideWeapon = true,
        Stun = "Freeze",
        NoRotate = true,

        Startup = function(p18, u19) -- Line: 86, Name: Startup
            -- upvalues: script (copy), u11 (copy), u2 (ref), cs (copy), RunService (ref), u1 (ref), find (ref), clearFists (ref), SoundService (ref), u15 (copy), u17 (ref)
            local FlamesOfAtar = script.VFX.RealAssets.FlamesOfAtar;
            local u20 = u11:FindFirstChildOfClass("Humanoid");
            local Torso = u11:FindFirstChild("Torso");

            if not (u20 and Torso) then
                return;
            end;

            u19.Looped = false;
            u19.Priority = Enum.AnimationPriority.Action4;
            u2 = u2 + 1;
            local u21 = u2;

            local function dress(p22, p23) -- Line: 98
                -- upvalues: FlamesOfAtar (copy), u11 (ref)
                local v24 = {};

                for _, child in FlamesOfAtar.Body:GetChildren() do
                    local v25 = u11:FindFirstChild(child.Name);

                    if v25 and (not p23 or p23[child.Name]) then
                        local v26 = child:Clone();

                        for _, child2 in v26:GetChildren() do
                            child2:SetAttribute("FlamesOfAtar", p22);
                            child2.Parent = v25;
                            table.insert(v24, child2);
                        end;

                        v26:Destroy();
                    end;
                end;

                return v24;
            end;

            local u27 = dress(u21);
            local Accessory = Instance.new("Accessory");
            Accessory.Name = "#EmoteHolder_" .. math.random(1, 100000);
            Accessory:SetAttribute("EmoteProperty", true);
            Accessory:SetAttribute("Run", u21);
            table.insert(p18, Accessory);
            cs:AddTag(Accessory, "emoteendstuff" .. u11.Name);
            Accessory.Parent = u11;
            local u28 = {};
            local u29 = 1;
            local u32 = RunService.Heartbeat:Connect(function() -- Line: 125
                -- upvalues: u19 (copy), u1 (ref), u29 (ref), u11 (ref), find (ref), u21 (copy), u28 (copy), clearFists (ref)
                while u1[u29] and u1[u29][1] <= u19.TimePosition * 60 do
                    local v30 = u1[u29][2];
                    local v31 = u11:FindFirstChild(v30[2]);

                    if v31 then
                        v31 = find(v31, v30, 3, u21);
                    end;

                    if v31 then
                        if not next(u28) then
                            clearFists(u11, u21);
                        end;

                        v31.Enabled = true;
                        u28[v30[2]] = true;
                    end;

                    u29 = u29 + 1;
                end;
            end);

            local function startLoop() -- Line: 142
                -- upvalues: u20 (copy), u11 (ref), SoundService (ref), u15 (ref), Torso (copy)
                if u20.Health <= 0 or u11:FindFirstChild("FlamesOfAtarFire", true) then
                    return;
                end;

                local Sound = Instance.new("Sound");
                Sound.Name = "FlamesOfAtarFire";
                Sound.SoundId = "rbxassetid://" .. 98103261541840;
                Sound.Looped = true;
                Sound.Volume = 0.6;
                Sound.RollOffMaxDistance = 60;
                Sound.SoundGroup = SoundService:FindFirstChild("Sounds");
                Sound:SetAttribute("EmoteAura", u15);
                Sound.Parent = Torso;
                Sound:Play();
            end;

            function u17.EndState(p33) -- Line: 158
                -- upvalues: u28 (copy), u2 (ref), clearFists (ref), u11 (ref), dress (copy), u15 (ref), u1 (ref), find (ref), startLoop (copy)
                if not p33 or u28["Left Arm"] and u28["Right Arm"] then
                    return;
                end;

                u2 = u2 + 1;
                local v34 = u2;
                clearFists(u11, v34);

                for _, v in dress(v34, {
                    ["Left Arm"] = true,
                    ["Right Arm"] = true
                }) do
                    v:SetAttribute("EmoteAura", u15);
                end;

                for _, v in u1 do
                    local v35 = u11:FindFirstChild(v[2][2]);

                    if v35 then
                        v35 = find(v35, v[2], 3, v34);
                    end;

                    if v35 then
                        v35.Enabled = true;
                    end;
                end;

                startLoop();
            end;

            Accessory.Destroying:Once(function() -- Line: 178
                -- upvalues: u32 (copy), u27 (copy), u28 (copy), u15 (ref), startLoop (copy)
                u32:Disconnect();

                for _, v in u27 do
                    if v.Parent then
                        if u28[v.Parent.Name] then
                            v:SetAttribute("EmoteAura", u15);
                        else
                            v:Destroy();
                        end;
                    end;
                end;

                if next(u28) then
                    startLoop();
                end;
            end);

            if not u11:GetAttribute("FlamesOfAtarDeathHooked") then
                u11:SetAttribute("FlamesOfAtarDeathHooked", true);
                u20.Died:Once(function() -- Line: 195
                    -- upvalues: clearFists (ref), u11 (ref)
                    clearFists(u11);
                end);
            end;

            game.ReplicatedStorage.Replication:FireAllClients({
                Type = "ReplicateEmoteVfx",
                vfxName = "Flames Of Atar",
                AnimSent = 113953144229428,
                Character = u11,
                RealBind = Accessory
            });
        end
    };

    return u17;
end;