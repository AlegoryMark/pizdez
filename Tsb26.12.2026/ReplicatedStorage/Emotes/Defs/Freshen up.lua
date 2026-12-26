-- ModuleScript: Freshen up
-- Path: ReplicatedStorage/Emotes/Defs/Freshen up

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
game:GetService("TweenService");

local function own(p1, u2) -- Line: 4
    if typeof(u2) == "Instance" and u2:IsA("AnimationTrack") then
        local Accessory = Instance.new("Accessory");
        Accessory.Destroying:Once(function() -- Line: 7
            -- upvalues: u2 (copy)
            u2:Stop(0.15);
        end);
        table.insert(p1, Accessory);
    elseif typeof(u2) == "Instance" then
        u2:SetAttribute("EmoteProperty", true);
    end;

    table.insert(p1, u2);

    return u2;
end;

local function loadTrack(p3, p4) -- Line: 18
    -- upvalues: own (copy)
    local v5 = p3.play((tonumber(p4.AnimationId:match("%d+"))));
    v5.Priority = Enum.AnimationPriority.Action4;
    own(p3.cleanup, v5);

    return v5;
end;

local function sound(p6, p7, p8) -- Line: 25
    -- upvalues: own (copy)
    local u9 = p6.asset[p7]:Clone();
    u9.Name = "October_" .. p7;
    u9.Looped = p8 or false;
    u9.SoundGroup = game.SoundService:FindFirstChild("Sounds");
    u9.Parent = p6.char:FindFirstChild("Torso") or p6.char.HumanoidRootPart;
    own(p6.cleanup, u9);

    if not p8 then
        u9.Ended:Once(function() -- Line: 33
            -- upvalues: u9 (copy)
            u9:Destroy();
        end);
    end;

    return u9;
end;

local function attach(p10, p11) -- Line: 40
    -- upvalues: own (copy)
    local char = p10.char;
    local asset = p10.asset;
    local v12 = own(p10.cleanup, Instance.new("Accessory"));
    v12.Name = p10.name .. "Props";
    local v13 = asset.Prop:Clone();
    v13.Name = p11;
    local v14 = asset.Joints:GetChildren()[1];
    local Attribute = v14:GetAttribute("SourceLimb");
    local v15 = char[v14:GetAttribute("LimbName")].CFrame * Attribute:Inverse();
    local Descendants = v13:GetDescendants();

    if v13:IsA("BasePart") then
        table.insert(Descendants, v13);
    end;

    local v16;

    if p10.name == "Run ones" then
        v16 = v13:FindFirstChild("Television");
    else
        v16 = false;
    end;

    if v16 then
        p10.hiddenTV = {};
    end;

    for _, v in ipairs(Descendants) do
        if v:IsA("BasePart") then
            v.CFrame = v15 * v.CFrame;
            v.Anchored = false;
            v.Massless = true;
            v.CanCollide = false;
            v.CanQuery = false;
            v.CanTouch = false;

            if v16 and v:IsDescendantOf(v16) then
                p10.hiddenTV[v] = v.Transparency;
                v.Transparency = 1;
            end;
        end;
    end;

    v13.Parent = v12;

    for _, child in ipairs(asset.Joints:GetChildren()) do
        local v17 = child:Clone();
        v17.Part0 = char[v17:GetAttribute("LimbName")];
        v17.Part1 = v13:FindFirstChild(v17:GetAttribute("PartName"), true);

        if v13:IsA("BasePart") and v13.Name == v17:GetAttribute("PartName") then
            v17.Part1 = v13;
        end;

        own(p10.cleanup, v17);
        v17.Parent = v17.Part0;
        p10.joints = p10.joints or {};
        table.insert(p10.joints, v17);
    end;

    v12.Parent = char;
    p10.holder = v12;
    p10.prop = v13;

    return v12, v13;
end;

return function(p18, u19, p20, p21, p22, p23, u24) -- Line: 87
    -- upvalues: own (copy), attach (copy), RunService (copy)
    local script = p18.script;

    return {
        Animation = 81123370089573,
        Looped = false,
        Stun = "Freeze",
        HideWeapon = true,
        Sounds = { {
                SoundId = "rbxassetid://136864040436564",
                ParentTorso = true,
                Volume = 1
            } },

        Startup = function(p25, u26, p27, p28, u29) -- Line: 98, Name: Startup
            -- upvalues: u19 (copy), script (copy), u24 (copy), own (ref), attach (ref), RunService (ref)
            local u30 = {
                name = "Freshen up",
                char = u19,
                asset = script.VFX.RealAssets.OctoberEmotes["Freshen up"],
                track = u26,
                cleanup = p25,
                intcheck = u29,
                play = u24
            };
            u26.Priority = Enum.AnimationPriority.Action4;
            own(p25, u26);
            own(p25, u19.Humanoid.Died:Once(function() -- Line: 102
                -- upvalues: u29 (copy)
                u29();
            end));
            attach(u30, "Deodorant");
            u26.Looped = false;
            local u31 = false;

            local function throw() -- Line: 108
                -- upvalues: u31 (ref), u29 (copy), u30 (copy), u19 (ref)
                if u31 or u29.interrupted then
                    return;
                end;

                u31 = true;
                local prop = u30.prop;
                local main = prop.main;

                for _, v in ipairs(u30.joints) do
                    v:Destroy();
                end;

                prop.Name = "FreshenUpThrownDeodorant";
                prop.Parent = workspace.Thrown;
                main.Massless = false;
                main.CanCollide = true;
                main.CollisionGroup = "nocol";
                main:SetNetworkOwner(nil);
                main.AssemblyLinearVelocity = u19.HumanoidRootPart.CFrame.LookVector * 9 + Vector3.new(0, 9, 0);
                main.AssemblyAngularVelocity = Vector3.new(6, 2, 4);
                game:GetService("Debris"):AddItem(prop, 2);
            end;

            own(p25, u26:GetMarkerReachedSignal("Constant"):Connect(throw));
            own(p25, u26.KeyframeReached:Connect(function(p32) -- Line: 127
                -- upvalues: throw (copy)
                if p32:lower() == "constant" then
                    throw();
                end;
            end));
            own(p25, RunService.Heartbeat:Connect(function() -- Line: 132
                -- upvalues: u26 (copy), throw (copy)
                if u26.TimePosition >= 3.5666666 then
                    throw();
                end;
            end));
            u30.holder.Destroying:Once(function() -- Line: 137
                -- upvalues: u29 (copy), u19 (ref), u31 (ref), u30 (copy)
                local v33;

                if u29.interrupted == true then
                    v33 = u19.Humanoid.Health > 0;
                else
                    v33 = false;
                end;

                if u31 and not v33 then
                    u30.prop:Destroy();
                end;
            end);
        end
    };
end;