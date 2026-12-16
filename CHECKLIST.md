# Roblox Voxel-to-Pro Pre-Import Checklist

Run through these 8 checks before calling any AI-built Roblox `.glb` model finished:

1. **Zero Floating Primitives:** Torso, limbs, and paws form one continuous welded closed shell (`0` open edges, `0` non-manifold edges).
2. **Real Silhouette Depth:** Armor plates step cleanly in tiers with visible undersides; fur/mane locks taper to sharp points rather than smooth round tubes.
3. **Three-View Match:** Front, side, and overhead orthographic renders match target proportions with no flat pancake torso or stick legs.
4. **360-Degree Rear Nape Seal:** Elevated rear orbit shows zero bald gap behind the ears or collar across the full idle cycle.
5. **35-to-90 Degree Profile Check:** Stacked shoulder/body armor plates stay cleanly tucked with no rear gold/trim edges poking above upper tiers.
6. **Front and Hind Paw UVs:** Close-up on all four paws confirms crisp stud/surface texture right up to the cuffs with zero stretched seam patches.
7. **Grounded at Y = 0:** All standing paws, claws, or treads sit flat on the floor plane with zero hover or floor sink.
8. **Studio Verification:** Imported `.glb` passes `scripts/CheckImportedModel.luau` in Roblox Studio with clean `MeshPart` render fidelity, valid bones, and expected stud height.
