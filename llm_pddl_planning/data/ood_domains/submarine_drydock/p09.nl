You are in charge of a dockyard operation involving submarines, artifacts, and winches. The goal is to move and stow artifacts using submarines and winches at various berths and drydocks.

Initially:
- There are two berths (dock_pier0 and dock_pier1) and one drydock (dock_drydock0), all of which are defined as dock berths.
- There are two submarines (dock_submarine0 and dock_submarine1) located at dock_pier0.
- There are six racks (dock_rack0 to dock_rack5), each with a platform, located as follows:
  - dock_rack0 and dock_rack5 are at dock_drydock0.
  - dock_rack1 and dock_rack4 are at dock_pier0.
  - dock_rack2 and dock_rack3 are at dock_pier1.
- There are three winches (dock_winch0 to dock_winch2), each available and located as follows:
  - dock_winch0 is at dock_drydock0.
  - dock_winch1 is at dock_pier0.
  - dock_winch2 is at dock_pier1.
- There are fifteen artifacts (dock_artifact0 to dock_artifact14), each on a platform, located as follows:
  - dock_artifact0 and dock_artifact4 are at dock_pier1, with dock_artifact0 on dock_rack2 and dock_artifact4 on dock_artifact0.
  - dock_artifact1 and dock_artifact8 are at dock_drydock0, with dock_artifact1 on dock_rack0 and dock_artifact8 on dock_rack5.
  - dock_artifact2 is at dock_drydock0 on dock_artifact1.
  - dock_artifact3, dock_artifact6, dock_artifact7, dock_artifact9, dock_artifact11, and dock_artifact12 are at dock_pier0, with dock_artifact3 on dock_rack1, dock_artifact6 on dock_artifact3, dock_artifact7 on dock_artifact6, dock_artifact9 on dock_artifact7, dock_artifact11 on dock_rack4, and dock_artifact12 on dock_artifact11.
  - dock_artifact5 and dock_artifact10 are at dock_pier1, with dock_artifact5 on dock_rack3 and dock_artifact10 on dock_artifact5.
  - dock_artifact13 is at dock_pier1 on dock_artifact4.
  - dock_artifact14 is at dock_pier0 on dock_artifact9.
- Each artifact is also marked as vacant, indicating that it can be moved.

Your goal is to achieve the following configuration:
- dock_artifact0 must be on dock_artifact5.
- dock_artifact1 must be on dock_artifact2.
- dock_artifact2 must be on dock_artifact10.
- dock_artifact3 must be on dock_rack0.
- dock_artifact4 must be on dock_artifact6.
- dock_artifact5 must be on dock_rack5.
- dock_artifact6 must be on dock_rack4.
- dock_artifact9 must be on dock_artifact1.
- dock_artifact10 must be on dock_rack2.
- dock_artifact11 must be on dock_rack1.
- dock_artifact12 must be on dock_artifact14.
- dock_artifact13 must be on dock_artifact3.
- dock_artifact14 must be on dock_rack3.