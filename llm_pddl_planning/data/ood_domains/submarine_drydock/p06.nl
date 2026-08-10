You are managing operations in a dockyard where submarines and artifacts are manipulated using winches and platforms.

Initially:
- There are three berths: dock_drydock0, dock_pier0, and dock_pier1.
- There are three racks/platforms: dock_rack0 at dock_drydock0, dock_rack1 at dock_pier0, and dock_rack2 at dock_pier1.
- There are two submarines: dock_submarine0 at dock_pier1 and dock_submarine1 at dock_drydock0.
- There are three winches: dock_winch0 at dock_drydock0, dock_winch1 at dock_pier0, and dock_winch2 at dock_pier1, all of which are available.
- There are fifteen artifacts (dock_artifact0 to dock_artifact14), each at a specific berth and on a platform or another artifact:
  - dock_artifact0 is on dock_rack2 at dock_pier1.
  - dock_artifact1 is on dock_rack0 at dock_drydock0.
  - dock_artifact2 is on dock_artifact0 at dock_pier1.
  - dock_artifact3 is on dock_rack1 at dock_pier0.
  - dock_artifact4 is on dock_artifact3 at dock_pier0.
  - dock_artifact5 is on dock_artifact2 at dock_pier1.
  - dock_artifact6 is on dock_artifact1 at dock_drydock0.
  - dock_artifact7 is on dock_artifact4 at dock_pier0.
  - dock_artifact8 is on dock_artifact7 at dock_pier0.
  - dock_artifact9 is on dock_artifact8 at dock_pier0.
  - dock_artifact10 is on dock_artifact5 at dock_pier1.
  - dock_artifact11 is on dock_artifact6 at dock_drydock0.
  - dock_artifact12 is on dock_artifact9 at dock_pier0.
  - dock_artifact13 is on dock_artifact12 at dock_pier0.
  - dock_artifact14 is on dock_artifact13 at dock_pier0.
- Each berth is defined as a dock_berth.

Your goal is to achieve the following configuration:
- dock_artifact0 must be on dock_artifact8.
- dock_artifact1 must be on dock_artifact9.
- dock_artifact2 must be on dock_artifact1.
- dock_artifact3 must be on dock_artifact12.
- dock_artifact4 must be on dock_artifact11.
- dock_artifact5 must be on dock_artifact0.
- dock_artifact8 must be on dock_rack0.
- dock_artifact9 must be on dock_rack1.
- dock_artifact10 must be on dock_artifact4.
- dock_artifact11 must be on dock_artifact5.
- dock_artifact12 must be on dock_rack2.

To achieve these goals, you can sail submarines between berths, hoist up and lower artifacts using winches, and stow or unstow artifacts in submarines.