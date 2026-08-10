You are managing operations in a dockyard where submarines and artifacts are moved using winches and platforms.

The environment consists of berths, submarines, racks (platforms), artifacts, and winches. Submarines can sail between berths, artifacts can be hoisted up and lowered onto platforms, and artifacts can be stowed inside submarines or unstowed from them.

Initially:
- There are two berths: dock_drydock0 and dock_pier1.
- There are two submarines: dock_submarine0 is at dock_pier1, and dock_submarine1 is at dock_drydock0.
- There are six racks (platforms): dock_rack0 at dock_drydock0, dock_rack1 at dock_pier0, dock_rack2 at dock_pier1, dock_rack3 at dock_pier0, dock_rack4 at dock_pier0, and dock_rack5 at dock_pier1. All racks are vacant except for dock_rack1, dock_rack3, and dock_rack5, which are occupied by dock_artifact5, dock_artifact3, and dock_artifact1, respectively.
- There are six artifacts: dock_artifact0 is on dock_rack4 at dock_pier0, dock_artifact1 is on dock_rack5 at dock_pier1, dock_artifact2 is on dock_rack2 at dock_pier1, dock_artifact3 is on dock_artifact2 at dock_pier1, dock_artifact4 is on dock_artifact0 at dock_pier0, and dock_artifact5 is on dock_rack0 at dock_drydock0.
- There are three winches: dock_winch0 at dock_drydock0, dock_winch1 at dock_pier0, and dock_winch2 at dock_pier1. All winches are available.

Your goal is to achieve the following configuration:
- dock_artifact0 must be on dock_rack3.
- dock_artifact1 must be on top of dock_artifact4.
- dock_artifact3 must be on dock_rack1.
- dock_artifact4 must be on dock_rack5.
- dock_artifact5 must be on top of dock_artifact1.

To accomplish these goals, you will need to use the actions available in the domain to move submarines, hoist and lower artifacts, and stow or unstow artifacts as necessary.