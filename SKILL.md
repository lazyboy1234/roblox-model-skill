---
name: roblox-voxel-to-pro-model
description: Turn blocky AI Roblox prototypes into welded, layered, game-ready 3D .glb creatures and props without Blender. Enforces three geometry laws, three-view orthographic silhouette checks, continuous rear-orbit mantle coverage, and Roblox Studio import verification.
---

# Roblox Voxel-to-Pro Modeling Skill

Use this skill whenever generating procedural or script-built 3D creatures, bosses, or stylized props (`.glb`) for Roblox Studio in Three.js or Python.

## Core Mindset

Single-shot prompts almost always output floating primitive cubes because the model is sculpting blind from code without checking its silhouette. Treat every build as a disciplined engineering loop:

1. Build clean manifold geometry from math and splines (never stack unjoined boxes).
2. Render multiple orthographic and 3/4 views automatically in headless Chrome (Three.js WebGL).
3. Inspect the actual rendered pixels from every angle (including rear-orbit and macro close-ups) and fix every visible flaw before declaring the asset done.

---

## The Three Geometry Laws

### Law 1: Ban Loose Block Piles (One Welded Body Shell)
- Never build a creature out of floating spheres, boxes, or intersecting cylinder tubes.
- Loft torso, neck, upper limbs, lower limbs, and paws as **one continuous closed manifold mesh** (`0 open edges`, `0 non-manifold edges`, outward-facing normals).
- Keep ring loops aligned at elbows, knees, wrists, and ankles so vertex weights blend cleanly when bent.
- Separate rigid decorative accessories (layered shoulder plates, floating necklaces, crystal horns) only when they are real solid closed pieces anchored cleanly to a parent bone.

### Law 2: Layered Armor, Fur, and Faceted Silhouettes
- Stylized Roblox assets read from silhouette clarity and deliberate facets, never blobby subdivided spheres or plain grey boxes.
- Build armor as **shingled stepped plates** with beveled trim edges and dark recessed undersides so each layer casts a crisp shadow on the layer below it.
- Build manes, feathers, and tails as **tapered directional blades** with a solid back plane, beveled ridge keel, and sharp pointed tips rather than soft round tubes.
- Tuck rear edges of lower armor tiers cleanly underneath upper tiers so rotating 35 to 90 degrees off-front never exposes raw edges poking above the top plate.

### Law 3: Grounded Contacts and Clean UV Mapping
- Plant the lowest contact plane of all standing paws, claws, talons, or treads flush at **`Y = 0.0`**.
- Keep leg girth athletic and grounded, avoiding pencil-thin tubes or hovering ankles.
- Never let a circumference limb unwrap smear texture across the top of a paw or instep. Switch cleanly to a planar top-down paw projection hidden underneath the wrist or ankle cuff on **both front and hind paws**.

---

## Visual Verification Gates (Never Skip)

### Gate 1: Three-View Orthographic Contour Check
Before moving to final materials or lighting, render flat orthographic views:
- **Front (0 deg)**
- **Side profile (90 deg)**
- **Overhead (top-down)**

Verify that limb lengths, stance width, torso depth, head-to-body ratio, and silhouette contour match your target concept (aim for under 2% silhouette drift). Fix structural proportions here before adding small ornaments.

### Gate 2: The 360-Degree Rear-Orbit and Macro Close-Up Audit
Front portraits hide broken game assets. Third-person Roblox players stare at the back and sides of every boss and pet.

Always render and inspect:
1. **Elevated Rear-Oblique View (135 to 180 deg):** Check the nape behind the ears and collar. Never fake a mane using only left/right paired side locks that leave a bald split down the spine. Seal the neck with **one continuous inner undercoat lining** plus **staggered overlapping locks** bound to the neck/head bones, and ray-probe the nape across the idle animation for **0 bare-skin hits**.
2. **35-Degree and 90-Degree Shoulder Profile Turns:** Confirm every stacked armor plate stays cleanly shingled from front to back with no stray trim poking through the top crown.
3. **Macro Close-Ups (3x zoom):** Inspect eye masks, teeth/claws, paw tops under cuffs (front and hind), and inner knee/elbow bends. Eliminate smooth untextured patches, stretched UVs, and clipping meshes.

---

## Topology and Export Checklist

Before exporting `.glb` for Roblox Studio:
- [ ] Primary body mesh is **1 closed shell** (`0` open boundary edges, `0` non-manifold edges).
- [ ] Every tail, armor plate, bead, and claw is a closed manifold piece with valid outward normals.
- [ ] Triangle count fits Roblox performance budgets (hero boss: 10,000 to 25,000 triangles; standard mob/pet: 3,000 to 10,000 triangles).
- [ ] All standing contacts sit flush at `Y = 0.0`.
- [ ] Skin weights per vertex are normalized (sum = `1.0`, max 4 influences per vertex).
- [ ] Embedded PBR textures (`albedo`, `normal`, `roughness`) or clean vertex colors render cleanly in neutral daylight and dramatic rim light.

---

## Importing Into Roblox Studio

1. Open Roblox Studio and click **Home -> Import 3D** (or **Avatar -> 3D Importer**).
2. Select your exported `.glb` file.
3. In the Import Preview:
   - Check **Import as Rig** if the `.glb` includes a skeleton/bones.
   - Check **Use Scene Scale** or verify the bounding height in studs matches your game scale.
   - Inspect all four orbit angles in the importer preview before clicking **Import**.
4. Select the imported `Model` in the Explorer and run `scripts/CheckImportedModel.luau` in the **Command Bar** to verify scale, ground contact, skinned `MeshPart` status, and `SurfaceAppearance` bindings.
