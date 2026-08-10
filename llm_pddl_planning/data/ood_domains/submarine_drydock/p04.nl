You are managing operations in a dockyard where submarines and artifacts are manipulated using winches and platforms.

The dockyard consists of berths, submarines, racks (platforms), artifacts, and winches. Submarines can sail between berths, artifacts can be hoisted up and lowered onto platforms, and artifacts can be stowed inside submarines or unstowed from them.

Initially:
- There are three racks: dock_rack0, dock_rack1, and dock_rack2, which are also platforms.
- Rack dock_rack0 is at berth dock_drydock0.
- Rack dock_rack1 is at berth dock_pier0.
- Rack dock_rack2 is at berth dock_pier1.
- Artifacts dock_artifact7, dock_artifact2, and dock_artifact6 are on vacant platforms.
- There are two submarines: dock_submarine0 and dock_submarine1, both at berth dock_pier1.
- There are three winches: dock_winch0 at berth dock_drydock0, dock_winch1 at berth dock_pier0, and dock_winch2 at berth dock_pier1. All winches are available.
- Artifacts dock_artifact0, dock_artifact1, dock_artifact4, and dock_artifact7 are at berth dock_drydock0, with dock_artifact0 on rack dock_rack0, dock_artifact1 on dock_artifact0, dock_artifact4 on dock_artifact1, and dock_artifact7 on dock_artifact4.
- Artifacts dock_artifact2 and dock_artifact3 are at berths dock_pier0 and dock_pier1, respectively, each on their corresponding racks.
- Artifacts dock_artifact5 and dock_artifact6 are at berth dock_pier1, with dock_artifact5 on dock_artifact3 and dock_artifact6 on dock_artifact5.
- Berths dock_drydock0, dock_pier0, and dock_pier1 are defined as such.

Your goal is to achieve the following configuration:
- Artifact dock_artifact0 should be on top of dock_artifact4.
- Artifact dock_artifact2 should be on top of dock_artifact6.
- Artifact dock_artifact4 should be on top of dock_artifact7.
- Artifact dock_artifact5 should be on rack dock_rack2.
- Artifact dock_artifact6 should be on rack dock_rack1.
- Artifact dock_artifact7 should be on rack dock_rack0.