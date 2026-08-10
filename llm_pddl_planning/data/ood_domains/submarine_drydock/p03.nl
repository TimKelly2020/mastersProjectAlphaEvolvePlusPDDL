You are managing operations in a dockyard with submarines, artifacts, winches, and platforms. The submarines can sail between berths, artifacts can be hoisted up or lowered using winches, and artifacts can be stowed inside submarines or unstowed from them.

Initially:
- There are three berths: dock_drydock0, dock_pier0, and dock_pier1.
- There are two submarines: dock_submarine0 is at dock_drydock0, and dock_submarine1 is at dock_pier0.
- There are three racks/platforms: dock_rack0 is at dock_drydock0, dock_rack1 is at dock_pier0, and dock_rack2 is at dock_pier1.
- There are six artifacts:
  - dock_artifact0 is on dock_rack1 at dock_pier0.
  - dock_artifact1 is on dock_rack0 at dock_drydock0 and is on a vacant platform.
  - dock_artifact2 is on dock_rack2 at dock_pier1.
  - dock_artifact3 is on dock_artifact0 at dock_pier0.
  - dock_artifact4 is on dock_artifact3 at dock_pier0 and is on a vacant platform.
  - dock_artifact5 is on dock_artifact2 at dock_pier1 and is on a vacant platform.
- There are three winches: dock_winch0 is at dock_drydock0, dock_winch1 is at dock_pier0, and dock_winch2 is at dock_pier1. All winches are available.

Your goal is to achieve the following configuration:
- dock_artifact0 must be on top of dock_artifact1.
- dock_artifact1 must be on dock_rack2.
- dock_artifact2 must be on dock_rack0.
- dock_artifact3 must be on top of dock_artifact2.
- dock_artifact4 must be on dock_rack1.
- dock_artifact5 must be on top of dock_artifact0.