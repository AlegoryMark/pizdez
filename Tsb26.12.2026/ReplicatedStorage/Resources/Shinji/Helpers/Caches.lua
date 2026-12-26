-- ModuleScript: Caches
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/Caches

-- Decompiled with Potassium's decompiler.

local Folder = Instance.new("Folder");
Folder.Name = "ShinjiCaches";
local v1 = {};

for _, v in { "Parts", "Beams", "Sparks" } do
    local Folder2 = Instance.new("Folder");
    Folder2.Name = v;
    Folder2.Parent = Folder;
    v1[v] = Folder2;
end;

Folder.Parent = workspace:WaitForChild("Thrown");

return v1;