-- ModuleScript: TweenMeshFlipbook
-- Path: ReplicatedStorage/Emotes/VFX/Lib2/TweenMeshFlipbook

-- Decompiled with Potassium's decompiler.

return function(u1: userdata, u2: any, p3: any, u4: any) -- Line: 1
    local v5 = p3 or TweenInfo.new(0.5, Enum.EasingStyle.Linear, Enum.EasingDirection.Out);
    u1:IsA("ImageLabel");

    local function updateTexture(p6) -- Line: 7
        -- upvalues: u1 (copy), u2 (copy)
        local v7;

        if u1:IsA("ImageLabel") then
            v7 = u1;
        else
            v7 = u1:FindFirstChildOfClass("Decal");
        end;

        local v8 = v7 and u2[p6];

        if v8 then
            if not u1:IsA("ImageLabel") then
                v7.Texture = v8;

                return;
            end;

            v7.Image = v8;
        end;
    end;

    local NumberValue = Instance.new("NumberValue");
    NumberValue.Value = 1;
    local v9 = game.TweenService:Create(NumberValue, v5, {
        Value = #u2
    });
    v9:Play();
    local u13 = NumberValue.Changed:Connect(function(p10) -- Line: 32
        -- upvalues: u1 (copy), u2 (copy)
        local math_floor_ret = math.floor(p10);
        local v11;

        if u1:IsA("ImageLabel") then
            v11 = u1;
        else
            v11 = u1:FindFirstChildOfClass("Decal");
        end;

        local v12 = v11 and u2[math_floor_ret];

        if v12 then
            if not u1:IsA("ImageLabel") then
                v11.Texture = v12;

                return;
            end;

            v11.Image = v12;
        end;
    end);
    local u14 = nil;
    u14 = v9.Completed:Connect(function() -- Line: 35
        -- upvalues: NumberValue (copy), u4 (copy), u13 (copy), u14 (ref)
        NumberValue:Destroy();

        if u4 then
            task.spawn(u4);
        end;

        u13:Disconnect();
        u14:Disconnect();
    end);

    return v9;
end;