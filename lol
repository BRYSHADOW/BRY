local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

-- Danh sách tên người dùng được phép áp dụng
local TARGET_USERS = {
    ["Braotakuu"] = true,
    ["bora145145"] = true
}

-- Kích thước đầu mong muốn (có thể chỉnh sửa)
local HEAD_SCALE = Vector3.new(3, 3, 3)

local function makeHeadBig(player)
    -- Kiểm tra xem người chơi có nằm trong danh sách không
    if not TARGET_USERS[player.Name] then return end

    local function onCharacterAdded(character)
        local head = character:WaitForChild("Head", 10)
        if not head then return end

        -- Xử lý cho mô hình R15
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        if humanoid and humanoid.RigType == Enum.HumanoidRigType.R15 then
            local headScale = humanoid:FindFirstChild("HeadScale")
            if headScale and headScale:IsA("NumberValue") then
                headScale.Value = HEAD_SCALE.X
            end
        end

        -- Xử lý trực tiếp kích thước Part Head (áp dụng cho cả R6 và R15)
        head.Size = HEAD_SCALE
        
        -- Xử lý nếu đầu có SpecialMesh (thường gặp ở R6)
        local mesh = head:FindFirstChildOfClass("SpecialMesh")
        if mesh then
            mesh.Scale = Vector3.new(HEAD_SCALE.X * 1.25, HEAD_SCALE.Y * 1.25, HEAD_SCALE.Z * 1.25)
        end
    end

    -- Áp dụng ngay nếu nhân vật đã xuất hiện
    if player.Character then
        onCharacterAdded(player.Character)
    end

    -- Áp dụng mỗi khi nhân vật hồi sinh
    player.CharacterAdded:Connect(onCharacterAdded)
end

-- Quét tất cả người chơi hiện tại trong server
for _, player in ipairs(Players:GetPlayers()) do
    makeHeadBig(player)
end

-- Lắng nghe người chơi mới tham gia
Players.PlayerAdded:Connect(makeHeadBig)
