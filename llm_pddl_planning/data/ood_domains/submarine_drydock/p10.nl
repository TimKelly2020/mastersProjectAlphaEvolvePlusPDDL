You are managing operations in a dockyard with submarines, artifacts, winches, and platforms. The submarines can sail between berths, artifacts can be hoisted up or lowered using winches, and artifacts can be stowed inside submarines or unstowed from them.

Initially:
- There are six berths: dock_drydock0, dock_drydock1, dock_drydock2, dock_pier0, dock_pier1, and dock_pier2.
- There are six racks/platforms: dock_rack0 to dock_rack5, each located at one of the berths.
- There are six artifacts: dock_artifact0 to dock_artifact5. Artifacts 0, 1, 2, 4, and 5 are on platforms at various berths, while artifact 3 is on top of artifact 2.
- There are six winches: dock_winch0 to dock_winch5, each located at one of the berths and available for use.
- There are two submarines: dock_submarine0 is at dock_drydock1, and dock_submarine1 is at dock_drydock2.
- The racks/platforms at dock_drydock0, dock_drydock1, dock_drydock2, dock_pier0, and dock_pier2 are vacant, while the platform at dock_pier1 is occupied by dock_rack4.

Your goal is to achieve the following configuration:
- Artifact dock_artifact0 must be on top of dock_artifact4.
- Artifact dock_artifact2 must be on rack dock_rack3.
- Artifact dock_artifact3 must be on rack dock_rack0.
- Artifact dock_artifact4 must be on rack dock_rack5.

To accomplish these goals, you will need to use the winches to hoist and lower artifacts, sail submarines to the correct berths if necessary, and stow or unstow artifacts within submarines as required by the goal configuration.