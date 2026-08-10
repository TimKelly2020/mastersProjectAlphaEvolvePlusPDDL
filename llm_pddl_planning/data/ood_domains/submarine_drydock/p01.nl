You are managing operations in a dockyard with submarines, artifacts, winches, and platforms. The goal is to move and stow artifacts using the available equipment.

Initially:
- There are three racks: dock_rack0, dock_rack1, and dock_rack2, which are also platforms.
- Rack dock_rack0 is at berth dock_drydock0.
- Rack dock_rack1 is at berth dock_pier0.
- Rack dock_rack2 is at berth dock_pier1 and is vacant.
- There are two submarines: dock_submarine0 is at berth dock_pier1, and dock_submarine1 is at berth dock_drydock0.
- There are three winches: dock_winch0 at berth dock_drydock0, dock_winch1 at berth dock_pier0, and dock_winch2 at berth dock_pier1. All winches are available.
- There are two artifacts: dock_artifact0 is on platform dock_rack1 at berth dock_pier0, and dock_artifact1 is on platform dock_rack0 at berth dock_drydock0. Both artifacts are considered to be on their respective platforms.
- Berths dock_drydock0, dock_pier0, and dock_pier1 are defined as such.

Your goal is to achieve the following configuration:
- Artifact dock_artifact0 must be on rack dock_rack2.
- Artifact dock_artifact1 must be on rack dock_rack1.