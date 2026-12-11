local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

-- Danh sách Username (@) viết thường toàn bộ để tránh sai chữ hoa/thường
local TARGET_USERS = {
    ["BraOtakuu"] = true,
    ["bora145145"] = true
}

-- Kích thước đầu mong muốn
local HEAD_SCALE = Vector3.new(5, 5, 5)

RunService.RenderStepped:Connect(function()
    for _, player in ipairs(Players:GetPlayers()) do
        -- So sánh tên người dùng (@) không phân biệt hoa thường
        if TARGET_USERS[string.lower(player.Name)] then
            local character = player.Character
            if character then
                local head = character:FindFirstChild("Head")
                if head and head:IsA("BasePart") then
                    head.CanCollide = false
                    head.Size = HEAD_SCALE

                    -- Hỗ trợ thêm cho nhân vật R6 dùng SpecialMesh
                    local mesh = head:FindFirstChildOfClass("SpecialMesh")
                    if mesh then
                        mesh.Scale = Vector3.new(HEAD_SCALE.X * 1.25, HEAD_SCALE.Y * 1.25, HEAD_SCALE.Z * 1.25)
                    end
                end
            end
        end
    end
end)
