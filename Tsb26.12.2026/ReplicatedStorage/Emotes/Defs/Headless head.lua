-- ModuleScript: Headless head
-- Path: ReplicatedStorage/Emotes/Defs/Headless head

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local u1 = {
    ["Headless head"] = {
        Animation = 80816724464994,
        Sound = 92933401798524,
        Limb = "Head",
        Attribute = "DismemberedHead",
        ThrownTime = 2.45,
        ReleaseCamera = true
    },
    ["Legless leg"] = {
        Animation = 127738540348674,
        Sound = 75973646909682,
        Limb = "Right Leg",
        Attribute = "DismemberedRightLeg",
        ThrownTime = 1.933,
        Korblox = true
    }
};
local u2 = {
    Head = true,
    Torso = true,
    HumanoidRootPart = true,
    ["Left Arm"] = true,
    ["Right Arm"] = true,
    ["Left Leg"] = true,
    ["Right Leg"] = true
};

local function attachedParts(p3, p4) -- Line: 14
    -- upvalues: u2 (copy)
    local u5 = {};

    local function link(p6, p7) -- Line: 16
        -- upvalues: u5 (copy)
        if p6 and p7 then
            u5[p6] = u5[p6] or {};
            u5[p7] = u5[p7] or {};
            table.insert(u5[p6], p7);
            table.insert(u5[p7], p6);
        end;
    end;

    for _, descendant in p3:GetDescendants() do
        if descendant:IsA("JointInstance") or descendant:IsA("WeldConstraint") then
            link(descendant.Part0, descendant.Part1);
        end;
    end;

    local v8 = { p4 };
    local v9 = {
        [p4] = true
    };
    local v10 = { p4 };

    while #v8 > 0 do
        for _, v in u5[table.remove(v8)] or {} do
            if not (v9[v] or not (v:IsDescendantOf(p3) and (v.Parent ~= p3 or not u2[v.Name])) or (v:GetAttribute("DismemberKeep") or v.Parent ~= p3 and (v.Parent:IsA("Model") and v.Parent:FindFirstChildOfClass("Humanoid")))) then
                v9[v] = true;
                table.insert(v10, v);
                table.insert(v8, v);
            end;
        end;
    end;

    return v10;
end;

local function hideForLife(u11, p12) -- Line: 44
    local u13 = p12 or 1;

    if u13 <= u11.Transparency then
        return;
    end;

    u11:SetAttribute("DismemberTransparency", u11.Transparency);
    u11.Transparency = u13;
    u11:GetPropertyChangedSignal("Transparency"):Connect(function() -- Line: 51
        -- upvalues: u11 (copy), u13 (ref)
        if u11.Transparency < u13 then
            u11.Transparency = u13;
        end;
    end);
end;

local function dismember(p14, p15) -- Line: 58
    -- upvalues: attachedParts (copy), hideForLife (copy)
    local v16 = p14:FindFirstChild(p15.Limb);

    if not v16 or p14:GetAttribute(p15.Attribute) then
        return false;
    end;

    p14:SetAttribute(p15.Attribute, true);

    for _, v in attachedParts(p14, v16) do
        hideForLife(v, v == v16 and v16.Name == "Head" and 0.99 or nil);

        for _, child in v:GetChildren() do
            if child:IsA("Decal") then
                hideForLife(child);
            end;
        end;
    end;

    return true;
end;

local function attachKorblox(p17, p18) -- Line: 75
    local v19 = p17:FindFirstChild("Right Leg");

    if v19 then
        local KorbloxRightLeg = p17:FindFirstChild("KorbloxRightLeg");

        if not KorbloxRightLeg then
            KorbloxRightLeg = p18:Clone();
            KorbloxRightLeg.Anchored = false;
            KorbloxRightLeg.CanCollide = false;
            KorbloxRightLeg.CanTouch = false;
            KorbloxRightLeg.CanQuery = false;
            KorbloxRightLeg.Massless = true;
            KorbloxRightLeg.Color = v19.Color;
            KorbloxRightLeg.CFrame = v19.CFrame;
            KorbloxRightLeg:SetAttribute("DismemberKeep", true);
            local Weld = Instance.new("Weld");
            Weld.Part0 = v19;
            Weld.Part1 = KorbloxRightLeg;
            Weld.Parent = KorbloxRightLeg;
            KorbloxRightLeg.Parent = p17;
        end;

        return KorbloxRightLeg, KorbloxRightLeg:FindFirstChildOfClass("Weld");
    end;
end;

local function pinKorblox(u20, u21, u22, u23, p24) -- Line: 96
    -- upvalues: RunService (copy), TweenService (copy)
    local Torso = u20:FindFirstChild("Torso");
    local u25 = u20:FindFirstChild("Right Leg");
    local v26;

    if Torso then
        v26 = Torso:FindFirstChild("Right Hip");
    else
        v26 = Torso;
    end;

    if not (u23 and (Torso and (u25 and v26))) then
        return;
    end;

    local u27 = v26.C0 * v26.C1:Inverse();
    u23.Part0 = Torso;
    u23.C0 = u27;
    p24.Destroying:Once(function() -- Line: 105
        -- upvalues: u20 (copy), u21 (copy), u22 (copy), RunService (ref), u23 (copy), Torso (copy), u25 (copy), u27 (copy), TweenService (ref)
        if not u20:GetAttribute(u21.Attribute) then
            u22:Destroy();

            return;
        end;

        local os_clock_ret = os.clock();
        local u28 = nil;
        u28 = RunService.Heartbeat:Connect(function() -- Line: 112
            -- upvalues: u23 (ref), Torso (ref), u25 (ref), u28 (ref), u27 (ref), os_clock_ret (copy), u22 (ref), TweenService (ref)
            if not (u23.Parent and (Torso.Parent and u25.Parent)) then
                return u28:Disconnect();
            end;

            if (Torso.CFrame * u27):ToObjectSpace(u25.CFrame).Position.Magnitude < 0.1 or os.clock() - os_clock_ret > 1.5 then
                u28:Disconnect();
                local v29 = u25.CFrame:ToObjectSpace(u22.CFrame);
                u23.Part0 = u25;
                u23.C0 = v29;
                TweenService:Create(u23, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    C0 = CFrame.identity
                }):Play();
            end;
        end);
    end);
end;

return function(p30, u31, p32, p33, p34, u35, p36) -- Line: 126
    -- upvalues: u1 (copy), attachKorblox (copy), pinKorblox (copy), dismember (copy), RunService (copy)
    local script = p30.script;
    local cmshk = p30.cmshk;
    local u37 = u1[u35] or u1["Headless head"];

    return {
        Looped = false,
        HideWeapon = true,
        Stun = "Freeze",
        Animation = u37.Animation,
        Sounds = {
            {
                Volume = 1,
                ParentTorso = true,
                SoundId = "rbxassetid://" .. u37.Sound
            }
        },

        Startup = function(p38, u39, p40, p41, u42) -- Line: 139, Name: Startup
            -- upvalues: script (copy), u31 (copy), u37 (copy), attachKorblox (ref), pinKorblox (ref), dismember (ref), cmshk (copy), RunService (ref), u35 (copy)
            local hideWeapons = require(script.EmoteHelpers).hideWeapons;
            table.insert(p38, hideWeapons(u31));
            local Accessory = Instance.new("Accessory");
            Accessory.Name = "#EmoteHolder_" .. math.random(1, 100000);
            Accessory:SetAttribute("EmoteProperty", true);
            Accessory:SetAttribute("Limb", u37.Limb);
            Accessory:SetAttribute("ReleaseCamera", u37.ReleaseCamera or nil);
            table.insert(p38, Accessory);
            Accessory.Parent = u31;

            if u37.Korblox then
                local v43, v44 = attachKorblox(u31, script.VFX.RealAssets["Legless leg"].KorbloxRightLeg);

                if v43 then
                    pinKorblox(u31, u37, v43, v44, Accessory);
                end;
            end;

            local u45 = false;
            local u46 = {};

            local function thrown() -- Line: 159
                -- upvalues: Accessory (copy), u46 (copy), u45 (ref), u42 (copy), dismember (ref), u31 (ref), u37 (ref), cmshk (ref)
                if not Accessory.Parent then
                    for _, v in u46 do
                        v:Disconnect();
                    end;

                    return;
                end;

                if u45 or u42.interrupted then
                    return;
                end;

                u45 = true;

                for _, v in u46 do
                    v:Disconnect();
                end;

                if dismember(u31, u37) then
                    Accessory:SetAttribute("Thrown", workspace:GetServerTimeNow());
                    cmshk({ u31 }, 1);
                end;
            end;

            table.insert(u46, u39.KeyframeReached:Connect(function(p47) -- Line: 178
                -- upvalues: thrown (copy)
                if p47 == "Thrown" then
                    thrown();
                end;
            end));
            local MarkerReachedSignal = u39:GetMarkerReachedSignal("Thrown");
            table.insert(u46, MarkerReachedSignal:Connect(thrown));
            table.insert(u46, RunService.Heartbeat:Connect(function() -- Line: 184
                -- upvalues: u39 (copy), u37 (ref), thrown (copy)
                if u39.IsPlaying and u39.TimePosition >= u37.ThrownTime then
                    thrown();
                end;
            end));

            for _, v in u46 do
                table.insert(p38, v);
            end;

            game.ReplicatedStorage.Replication:FireAllClients({
                Type = "ReplicateEmoteVfx",
                Character = u31,
                vfxName = u35,
                AnimSent = u37.Animation,
                RealBind = Accessory
            });
        end
    };
end;