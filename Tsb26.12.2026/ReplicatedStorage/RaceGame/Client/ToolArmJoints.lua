-- LocalScript: ToolArmJoints
-- Path: ReplicatedStorage/RaceGame/Client/ToolArmJoints

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local CollectionService = game:GetService("CollectionService");
local LocalPlayer = Players.LocalPlayer;

local function join(p1) -- Line: 7
    -- upvalues: LocalPlayer (copy)
    local v2 = p1:FindFirstAncestorOfClass("Tool");
    local Character = LocalPlayer.Character;
    local v3 = v2 and (Character and (v2.Parent == Character and Character:FindFirstChild(p1:GetAttribute("Arm") or "Right Arm")));

    if v3 then
        p1.Part0 = v3;
    end;
end;

CollectionService:GetInstanceAddedSignal("ArmJoint"):Connect(function(u4) -- Line: 18, Name: track
    -- upvalues: LocalPlayer (copy)
    if not u4:IsA("Motor6D") then
        return;
    end;

    u4.AncestryChanged:Connect(function() -- Line: 22
        -- upvalues: u4 (copy), LocalPlayer (ref)
        if u4:IsDescendantOf(game) then
            local v5 = u4;
            local v6 = v5:FindFirstAncestorOfClass("Tool");
            local Character = LocalPlayer.Character;
            local v7 = v6 and (Character and (v6.Parent == Character and Character:FindFirstChild(v5:GetAttribute("Arm") or "Right Arm")));

            if v7 then
                v5.Part0 = v7;
            end;
        end;
    end);
    local v8 = u4:FindFirstAncestorOfClass("Tool");
    local Character = LocalPlayer.Character;
    local v9 = v8 and (Character and (v8.Parent == Character and Character:FindFirstChild(u4:GetAttribute("Arm") or "Right Arm")));

    if v9 then
        u4.Part0 = v9;
    end;
end);

for _, v in CollectionService:GetTagged("ArmJoint") do
    if v:IsA("Motor6D") then
        v.AncestryChanged:Connect(function() -- Line: 22
            -- upvalues: v (copy), LocalPlayer (copy)
            if v:IsDescendantOf(game) then
                local v10 = v;
                local v11 = v10:FindFirstAncestorOfClass("Tool");
                local Character = LocalPlayer.Character;
                local v12 = v11 and (Character and (v11.Parent == Character and Character:FindFirstChild(v10:GetAttribute("Arm") or "Right Arm")));

                if v12 then
                    v10.Part0 = v12;
                end;
            end;
        end);
        local v13 = v:FindFirstAncestorOfClass("Tool");
        local Character = LocalPlayer.Character;

        if v13 and (Character and v13.Parent == Character) then
            local v14 = Character:FindFirstChild(v:GetAttribute("Arm") or "Right Arm");

            if v14 then
                v.Part0 = v14;
            end;
        end;
    end;
end;