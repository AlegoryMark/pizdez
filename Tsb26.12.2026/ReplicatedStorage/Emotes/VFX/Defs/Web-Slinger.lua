-- ModuleScript: Web-Slinger
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Web-Slinger

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local _ = p1.script;

    return {
        CanRotate = true,

        StartupFunction = function(p2) -- Line: 5, Name: StartupFunction
            local Bind = p2.Bind;

            if not Bind then
                return;
            end;

            task.spawn(function() -- Line: 10
                -- upvalues: Bind (copy)
                local Props = Bind:WaitForChild("Props", 3);
                local v3;

                if Props then
                    v3 = Props:FindFirstChildWhichIsA("Beam", true);
                else
                    v3 = Props;
                end;

                if not (v3 and (v3.Attachment0 and v3.Attachment1)) then
                    return;
                end;

                local Attachment0 = v3.Attachment0;
                local Attachment1 = v3.Attachment1;
                local u4 = Props:FindFirstChild("web1") and Props.web1:FindFirstChild("web2");
                local Part = Instance.new("Part");
                Part.Name = "WebSkyAnchor";
                Part.Transparency = 1;
                Part.Size = Vector3.new(1, 1, 1);
                Part.Anchored = true;
                Part.CanCollide = false;
                Part.CanTouch = false;
                Part.CanQuery = false;
                Part.Parent = workspace.Thrown;
                local Attachment = Instance.new("Attachment");
                Attachment.Parent = Part;
                v3.Attachment1 = Attachment;
                v3.FaceCamera = true;

                local function update() -- Line: 31
                    -- upvalues: Bind (ref), Attachment0 (copy), Attachment1 (copy), u4 (copy), Part (copy)
                    if not (Bind.Parent and (Attachment0.Parent and Attachment1.Parent)) then
                        return;
                    end;

                    local WorldPosition = Attachment0.WorldPosition;
                    local v5 = Attachment0.Parent.CFrame:VectorToWorldSpace(u4 and u4.C0.Position or Vector3.new(0, 0, 0));
                    Part.Position = WorldPosition + v5 + (Attachment1.WorldPosition - WorldPosition - v5) * (Bind:GetAttribute("WebHeightScale") or 80);
                end;

                update();
                local u6 = game:GetService("RunService").PreRender:Connect(update);
                Bind.Destroying:Once(function() -- Line: 41
                    -- upvalues: u6 (copy), Part (copy)
                    u6:Disconnect();
                    Part:Destroy();
                end);
            end);
        end
    };
end;