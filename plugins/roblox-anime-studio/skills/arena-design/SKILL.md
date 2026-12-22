---
name: arena-design
description: "Plan and test distinct last-survivor Roblox arenas for actual movement speed, camera reach, player count, spawn fairness and mobile performance."
---

# Prove the layout before dressing

Measure playable bounds, floor elevation, traversal speed, dash distance and recovery, effective reach, jump height, camera clearance and expected player count. Distinguish diameter, area and prop scale. Scaling the floor diameter by ten multiplies its area by one hundred. Keep human-scale steps and doors unless there is a specific reason.

## Geometry checks

For N evenly spaced starts at radius R, neighboring centers are 2R × sin(π/N) apart. Compare that chord minus the target extents against a dash plus the opening attack. Compare actual routes as well. A shortcut or obstructed spawn invalidates a purely mathematical pass. Example for 15 players at radius 430 gives about 179 studs between neighbors. At a hypothetical 16 studs/s, the center takes about 27 s to reach before dashes. Measure time to first contest and idle time.

Reserve two exits per start, normally a direct approach and a lateral choice. Keep the middle collision-simple. Break sightlines with low perimeter groups. Keep crest details flush and markers hidden in play. Avoid decorative collision or camping ledges. Maintain separate geometry, dressing and spawn groups.

## Identity test

Write the overhead route, landmark silhouette, cover rhythm and environmental motion for each map. Check grayscale thumbnails. If the maps remain interchangeable, revisit geometry.

| Example | Travel decision | Landmark and backdrop |
|---|---|---|
| Shrine bowl | Cut diagonally or rotate under short eaves | Hero gate, coiled dragon and a low entry overlook |
| Orchard terraces | Cross the clear lawn or follow staggered low orchard banks | Wind-bent ridge and descending ginkgo terraces |
| Bamboo crossing | Take an exposed straight route or break sight behind two offset courts | Illuminated timber lane, dense bamboo beyond the rim |
| Storm headland | Reach the central saddle or flank through paired stone approaches | Broken keep and distant surf below the cliffs |

Treat these as design examples. Keep changes isolated from the lobby and match code unless integration is requested. In a graybox review show marked overhead and player-height captures before final art. Test every spawn, center, cover edge, narrowest turn and ceiling with the real dash and a phone viewport. Record path times, camera collisions, snags and out-of-bounds exploits separately from visual notes.
