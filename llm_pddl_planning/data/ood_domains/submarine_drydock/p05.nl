You are managing operations in a dockyard with submarines, artifacts, and winches. The goal is to move and stow artifacts in specific configurations using submarines, platforms, and winches.

Initially:
- There are three docks: dock_drydock0, dock_pier0, and dock_pier1, all defined as berths.
- There are three submarines: dock_submarine0 is at dock_drydock0, and dock_submarine1 is at dock_pier0.
- There are three racks/platforms: dock_rack0 is at dock_drydock0, dock_rack1 is at dock_pier0, and dock_rack2 is at dock_pier1. All racks are vacant.
- There are three winches: dock_winch0 is at dock_drydock0, dock_winch1 is at dock_pier0, and dock_winch2 is at dock_pier1. All winches are available.
- There are ten artifacts (dock_artifact0 to dock_artifact9). Their initial positions and relationships are as follows:
  - dock_artifact0 is on dock_rack2 at dock_pier1.
  - dock_artifact1 is on dock_rack0 at dock_drydock0.
  - dock_artifact2 is on dock_artifact0 at dock_pier1.
  - dock_artifact3 is on dock_artifact1 at dock_drydock0.
  - dock_artifact4 is on dock_artifact3 at dock_drydock0 and is on a vacant platform.
  - dock_artifact5 is on dock_artifact2 at dock_pier1.
  - dock_artifact6 is on dock_rack1 at dock_pier0.
  - dock_artifact7 is on dock_artifact6 at dock_pier0.
  - dock_artifact8 is on dock_artifact7 at dock_pier0 and is on a vacant platform.
  - dock_artifact9 is on dock_artifact5 at dock_pier1 and is on a vacant platform.

Your goal is to achieve the following configuration:
- dock_artifact0 must be on dock_artifact5.
- dock_artifact1 must be on dock_rack1.
- dock_artifact2 must be on dock_artifact0.
- dock_artifact3 must be on dock_rack2.
- dock_artifact4 must be on dock_artifact6.
- dock_artifact5 must be on dock_artifact4.
- dock_artifact6 must be on dock_artifact9.
- dock_artifact7 must be on dock_artifact1.
- dock_artifact8 must be on dock_artifact3.
- dock_artifact9 must be on dock_rack0.

To achieve these goals, you will need to use the actions defined in the domain to sail submarines between berths, hoist up and lower artifacts using winches, and stow or unstow artifacts in submarines.