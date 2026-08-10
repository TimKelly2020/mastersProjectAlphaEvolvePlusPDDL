You are managing operations in a dockyard with submarines, artifacts, winches, and platforms. The submarines can move between berths, artifacts can be hoisted up and lowered using winches, and artifacts can be stowed inside submarines or unstowed from them.

Initially:
- There are three berths: dock_drydock0, dock_pier0, and dock_pier1.
- There are two submarines: dock_submarine0 and dock_submarine1, both at dock_drydock0.
- There are three racks/platforms: dock_rack0 at dock_drydock0, dock_rack1 at dock_pier0, and dock_rack2 at dock_pier1. Each rack is also a platform.
- There are three winches: dock_winch0 at dock_drydock0, dock_winch1 at dock_pier0, and dock_winch2 at dock_pier1. All winches are available.
- There are four artifacts: dock_artifact0 is on dock_rack0 at dock_drydock0, dock_artifact1 is on dock_rack2 at dock_pier1, dock_artifact2 is on top of dock_artifact1 at dock_pier1, and dock_artifact3 is on dock_rack1 at dock_pier0. All artifacts are on platforms.
- Artifacts dock_artifact0, dock_artifact2, and dock_artifact3 are initially vacant, meaning they are not being hoisted or inside a submarine.
- The berths dock_drydock0, dock_pier0, and dock_pier1 are defined as such.

Your goal is to achieve the following configuration:
- Artifact dock_artifact0 should be on dock_rack2.
- Artifact dock_artifact1 should be on top of dock_artifact3.
- Artifact dock_artifact2 should be on dock_rack0.
- Artifact dock_artifact3 should be on dock_rack1.

To accomplish these goals, you will need to use the actions of sailing submarines between berths, hoisting up and lowering artifacts using winches, and stowing or unstowing artifacts in submarines as appropriate.