--!strict
-- CheckImportedModel.luau
-- Paste into the Roblox Studio Command Bar with your imported .glb Model selected.
-- Audits scale, ground contact (Y = 0), MeshPart count, skinned bones, RenderFidelity, and SurfaceAppearance.

local Selection = game:GetService("Selection")

local selected = Selection:Get()
if #selected == 0 then
	warn("[ModelAudit] Select an imported Model in the Explorer first, then re-run.")
	return
end

local target = selected[1]
if not target:IsA("Model") then
	warn(string.format("[ModelAudit] Selected instance '%s' is a %s, expected a Model.", target.Name, target.ClassName))
	return
end

local bboxCFrame, bboxSize = target:GetBoundingBox()
local bottomY = bboxCFrame.Position.Y - (bboxSize.Y * 0.5)

local meshParts = 0
local skinnedMeshes = 0
local totalBones = 0
local surfaceAppearances = 0
local doubleSidedCount = 0
local nonPreciseFidelity = 0
local issues: { string } = {}

for _, descendant in ipairs(target:GetDescendants()) do
	if descendant:IsA("MeshPart") then
		meshParts += 1
		if descendant.HasSkinnedMesh then
			skinnedMeshes += 1
		end
		if descendant.DoubleSided then
			doubleSidedCount += 1
		end
		if descendant.RenderFidelity ~= Enum.RenderFidelity.Precise then
			nonPreciseFidelity += 1
		end
		if descendant:FindFirstChildOfClass("SurfaceAppearance") ~= nil then
			surfaceAppearances += 1
		end
	elseif descendant:IsA("Bone") then
		totalBones += 1
	end
end

if meshParts == 0 then
	table.insert(issues, "No MeshPart instances found inside Model (looks like primitive Parts).")
end

if math.abs(bottomY) > 0.15 then
	table.insert(
		issues,
		string.format("Bottom of bounding box sits at Y = %.3f studs (target ~0.000 for grounded contacts).", bottomY)
	)
end

if bboxSize.Y < 1.0 or bboxSize.Y > 40.0 then
	table.insert(
		issues,
		string.format("Unusual model height: %.2f studs (check 3D Importer scale settings).", bboxSize.Y)
	)
end

if nonPreciseFidelity > 0 then
	table.insert(
		issues,
		string.format("%d MeshPart(s) not set to RenderFidelity.Precise (close-up silhouettes may soften).", nonPreciseFidelity)
	)
end

print("========================================")
print(string.format("[ModelAudit] Model: %s", target.Name))
print(string.format("  Dimensions (studs): %.2f W x %.2f H x %.2f D", bboxSize.X, bboxSize.Y, bboxSize.Z))
print(string.format("  Lowest Point (Y):   %.3f studs", bottomY))
print(string.format("  MeshParts:          %d (%d skinned, %d with SurfaceAppearance)", meshParts, skinnedMeshes, surfaceAppearances))
print(string.format("  Bones:              %d", totalBones))
print(string.format("  DoubleSided parts:  %d", doubleSidedCount))

if #issues == 0 then
	print("[ModelAudit] PASS: Clean Studio import. Check 360-degree orbit and paw cuffs up close.")
else
	warn(string.format("[ModelAudit] %d item(s) to check:", #issues))
	for i, msg in ipairs(issues) do
		warn(string.format("  %d. %s", i, msg))
	end
end
print("========================================")
