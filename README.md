# Roblox Voxel-to-Pro AI Modeling Skill

Free AI modeling workflow from the Mr Deer video **"I Built an AI Skill That Fixes Roblox Models"**.

Stop letting AI dump floating plastic boxes onto a default Roblox baseplate. Give your AI coding agent strict geometry laws, three-view silhouette checks, and a 360-degree rear-orbit audit so it builds welded, game-ready `.glb` creatures you can drop straight into Roblox Studio without opening Blender.

## Quick Download (Subscribe to Unlock Page)

- **Download page:** [https://lazyboy1234.github.io/roblox-model-skill/](https://lazyboy1234.github.io/roblox-model-skill/)
- **Direct files in this repo:**
  - [`SKILL.md`](SKILL.md): Full AI modeling skill instructions (drop into your agent's skills folder or paste into a chat)
  - [`CHECKLIST.md`](CHECKLIST.md): Fast 1-page verification checklist before importing into Roblox Studio
  - [`scripts/CheckImportedModel.luau`](scripts/CheckImportedModel.luau): Roblox Studio Command Bar script that audits scale, grounding, `MeshPart` skinning, and `SurfaceAppearance` setup

## How to Use It (3 Steps)

1. **Load `SKILL.md`** into your AI coding tool (or paste it at the start of your prompt alongside a concept reference image).
2. **Enforce every visual gate** (front, side, top orthographic contour check + full 360-degree rear-orbit and close-up check). Never accept a model from a single front screenshot.
3. **Import the exported `.glb` into Roblox Studio** via **Avatar -> 3D Importer** (or **Home -> Import 3D**), select the imported `Model`, and run `scripts/CheckImportedModel.luau` in the Command Bar to verify grounding and mesh setup.

## The Three Geometry Laws + Two Visual Gates

| Step | Rule | What It Prevents |
|---|---|---|
| **Law 1** | **No Loose Block Piles** | Stops floating disconnected primitive cubes by welding torso, limbs, and paws into continuous closed tapered shells (0 open edges, 0 non-manifold edges). |
| **Law 2** | **Layered Armor & Fur Silhouettes** | Replaces flat smooth blobs with faceted stepped armor plates, overlapping collars/beads, and crisp directional fur blades. |
| **Law 3** | **Grounded Contacts & True Scale** | Pins every paw, talon, or tread flush to `Y = 0` so creatures stand solidly on studded Roblox ground instead of hovering or sinking. |
| **Gate 1** | **Three-View Orthographic Check** | Catches warped proportions from front, side, and overhead silhouettes before final export. |
| **Gate 2** | **360-Degree Rear-Orbit & Close-Up Audit** | Catches front-only illusions like bald rear neck seams, exposed armor edges at 35-90 degree turns, and stretched paw UVs under cuffs. |

## Community

Want full breakdowns, feedback on your Roblox models, and more dev workflows? Join my Skool community: https://www.skool.com/overclock
