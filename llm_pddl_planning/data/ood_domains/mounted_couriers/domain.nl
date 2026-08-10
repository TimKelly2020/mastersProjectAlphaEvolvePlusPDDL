The `cour_riderlog` domain is a logistics domain where couriers (riders) must deliver objects (scrolls) using trucks to various locations. The domain includes actions for loading and unloading trucks, boarding and disembarking trucks, driving trucks between locations, and walking between locations.

The actions defined in this domain include:

1. cour_LOAD-cour_TRUCK: This action allows a courier to load an object onto a truck at a specific location. The preconditions are that the object and the truck must be at the same location. The effect is that the object is no longer at the location and is now in the truck.

2. UNLOAD-cour_TRUCK: This action allows a courier to unload an object from a truck at a specific location. The preconditions are that the object must be in the truck and the truck must be at the location. The effect is that the object is now at the location and is no longer in the truck.

3. cour_BOARD-cour_TRUCK: This action allows a courier to board a truck at a specific location. The preconditions are that the courier and the truck must be at the same location and the truck must be empty. The effect is that the courier is now driving the truck and the truck is no longer empty.

4. cour_DISEMBARK-cour_TRUCK: This action allows a courier to disembark from a truck at a specific location. The preconditions are that the courier must be driving the truck and the truck must be at the location. The effect is that the courier is now at the location, no longer driving the truck, and the truck is empty.

5. cour_DRIVE-cour_TRUCK: This action allows a courier to drive a truck from one location to another. The preconditions are that the courier must be driving the truck, the truck must be at the starting location, and there must be a road between the starting location and the destination. The effect is that the truck is no longer at the starting location and is now at the destination.

6. cour_WALK: This action allows a courier to walk from one location to another. The preconditions are that the courier must be at the starting location and there must be a trail between the starting location and the destination. The effect is that the courier is no longer at the starting location and is now at the destination.

These actions enable the couriers to move around the environment, transport objects, and fulfill delivery tasks as specified in the problem instance.