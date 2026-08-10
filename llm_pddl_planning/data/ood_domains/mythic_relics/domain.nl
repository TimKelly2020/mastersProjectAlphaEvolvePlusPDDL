The myth_logistics domain is a fantasy-themed logistics domain where the goal is to transport mythical relics using mythical creatures such as wyrms and gryphons. The domain includes actions for binding relics to wyrms, loading relics onto gryphons, unbinding relics from wyrms, unloading relics from gryphons, moving wyrms between sanctums within the same kingdom, and flying gryphons between aeries.

The actions defined in this domain include:

1. myth_bind_wyrm: This action binds a relic to a wyrm at a sanctum. The preconditions are that the object is a relic, the creature is a wyrm, the location is a sanctum, the wyrm is at the location, and the relic is at the same location. The effect is that the relic is no longer at the location and is now carried by the wyrm.

2. load_myth_gryphon: This action loads a relic onto a gryphon at a sanctum. The preconditions are that the object is a relic, the creature is a gryphon, the location is a sanctum, the relic is at the location, and the gryphon is at the same location. The effect is that the relic is no longer at the location and is now carried by the gryphon.

3. unload_myth_wyrm: This action unbinds a relic from a wyrm at a sanctum. The preconditions are that the object is a relic, the creature is a wyrm, the location is a sanctum, the wyrm is at the location, and the relic is carried by the wyrm. The effect is that the relic is no longer carried by the wyrm and is now at the location.

4. unload_myth_gryphon: This action unloads a relic from a gryphon at a sanctum. The preconditions are that the object is a relic, the creature is a gryphon, the location is a sanctum, the relic is carried by the gryphon, and the gryphon is at the location. The effect is that the relic is no longer carried by the gryphon and is now at the location.

5. myth_prowl_wyrm: This action moves a wyrm from one sanctum to another within the same kingdom. The preconditions are that the creature is a wyrm, both locations are sanctums, the wyrm is at the starting location, and both locations are within the same kingdom. The effect is that the wyrm is no longer at the starting location and is now at the destination location.

6. fly_myth_gryphon: This action flies a gryphon from one aerie to another. The preconditions are that the creature is a gryphon, both locations are aeries, and the gryphon is at the starting location. The effect is that the gryphon is no longer at the starting location and is now at the destination location.

These actions facilitate the transportation of relics to their desired locations as specified in the problem's goal state.