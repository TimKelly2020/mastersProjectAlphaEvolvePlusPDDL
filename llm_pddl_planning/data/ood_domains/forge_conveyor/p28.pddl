(define (problem forge_forge-line3d-64)
  (:domain forge_conveyor)
  (:objects
    forge_ingot-in-1a - forge_ingot
    forge_ingot-in-1b - forge_ingot
    forge_ingot-in-2a - forge_ingot
    forge_ingot-in-2b - forge_ingot
    forge_ingot-in-3a - forge_ingot
    forge_ingot-in-3b - forge_ingot
    forge_ingot-out-1a - forge_ingot
    forge_ingot-out-1b - forge_ingot
    forge_ingot-out-2a - forge_ingot
    forge_ingot-out-2b - forge_ingot
    forge_ingot-out-3a - forge_ingot
    forge_ingot-out-3b - forge_ingot
    forge_seg-in-1a - forge_anvil-lane
    forge_seg-in-1b - forge_anvil-lane
    forge_seg-in-2a - forge_anvil-lane
    forge_seg-in-2b - forge_anvil-lane
    forge_seg-in-3a - forge_anvil-lane
    forge_seg-in-3b - forge_anvil-lane
    forge_seg-out-1a - forge_anvil-lane
    forge_seg-out-1b - forge_anvil-lane
    forge_seg-out-2a - forge_anvil-lane
    forge_seg-out-2b - forge_anvil-lane
    forge_seg-out-3a - forge_anvil-lane
    forge_seg-out-3b - forge_anvil-lane
  )
  (:init
    (= (forge_total-cost) 0)
    (forge_CYCLE-4 forge_seg-in-1a forge_seg-in-1b forge_seg-out-1a forge_seg-out-1b)
    (forge_CYCLE-4 forge_seg-in-1a forge_seg-in-1b forge_seg-out-2a forge_seg-out-2b)
    (forge_CYCLE-4 forge_seg-in-1a forge_seg-in-1b forge_seg-out-3a forge_seg-out-3b)
    (forge_CYCLE-4 forge_seg-in-2a forge_seg-in-2b forge_seg-out-1a forge_seg-out-1b)
    (forge_CYCLE-4 forge_seg-in-2a forge_seg-in-2b forge_seg-out-2a forge_seg-out-2b)
    (forge_CYCLE-4 forge_seg-in-2a forge_seg-in-2b forge_seg-out-3a forge_seg-out-3b)
    (forge_CYCLE-4 forge_seg-in-3a forge_seg-in-3b forge_seg-out-1a forge_seg-out-1b)
    (forge_CYCLE-4 forge_seg-in-3a forge_seg-in-3b forge_seg-out-2a forge_seg-out-2b)
    (forge_CYCLE-4 forge_seg-in-3a forge_seg-in-3b forge_seg-out-3a forge_seg-out-3b)
    (forge_CYCLE-4-WITH-ANALYSIS forge_seg-in-1a forge_seg-in-1b forge_seg-out-1a forge_seg-out-1b)
    (forge_CYCLE-4-WITH-ANALYSIS forge_seg-in-1a forge_seg-in-1b forge_seg-out-2a forge_seg-out-2b)
    (forge_CYCLE-4-WITH-ANALYSIS forge_seg-in-1a forge_seg-in-1b forge_seg-out-3a forge_seg-out-3b)
    (forge_CYCLE-4-WITH-ANALYSIS forge_seg-in-2a forge_seg-in-2b forge_seg-out-1a forge_seg-out-1b)
    (forge_CYCLE-4-WITH-ANALYSIS forge_seg-in-2a forge_seg-in-2b forge_seg-out-2a forge_seg-out-2b)
    (forge_CYCLE-4-WITH-ANALYSIS forge_seg-in-2a forge_seg-in-2b forge_seg-out-3a forge_seg-out-3b)
    (forge_CYCLE-4-WITH-ANALYSIS forge_seg-in-3a forge_seg-in-3b forge_seg-out-1a forge_seg-out-1b)
    (forge_CYCLE-4-WITH-ANALYSIS forge_seg-in-3a forge_seg-in-3b forge_seg-out-2a forge_seg-out-2b)
    (forge_CYCLE-4-WITH-ANALYSIS forge_seg-in-3a forge_seg-in-3b forge_seg-out-3a forge_seg-out-3b)
    (forge_positioned-on forge_ingot-in-1a forge_seg-in-1a)
    (forge_positioned-on forge_ingot-in-1b forge_seg-in-1b)
    (forge_positioned-on forge_ingot-in-2a forge_seg-in-2a)
    (forge_positioned-on forge_ingot-in-2b forge_seg-in-2b)
    (forge_positioned-on forge_ingot-in-3a forge_seg-in-3a)
    (forge_positioned-on forge_ingot-in-3b forge_seg-in-3b)
    (forge_positioned-on forge_ingot-out-1a forge_seg-out-1a)
    (forge_positioned-on forge_ingot-out-1b forge_seg-out-1b)
    (forge_positioned-on forge_ingot-out-2a forge_seg-out-2a)
    (forge_positioned-on forge_ingot-out-2b forge_seg-out-2b)
    (forge_positioned-on forge_ingot-out-3a forge_seg-out-3a)
    (forge_positioned-on forge_ingot-out-3b forge_seg-out-3b)
  )
  (:goal (and
    (forge_heat-treatd forge_ingot-in-1a)
    (forge_heat-treatd forge_ingot-in-1b)
    (forge_heat-treatd forge_ingot-in-2a)
    (forge_heat-treatd forge_ingot-in-2b)
    (forge_heat-treatd forge_ingot-in-3a)
    (forge_heat-treatd forge_ingot-in-3b)
    (forge_heat-treatd forge_ingot-out-1a)
    (forge_heat-treatd forge_ingot-out-1b)
    (forge_heat-treatd forge_ingot-out-2a)
    (forge_heat-treatd forge_ingot-out-2b)
    (forge_heat-treatd forge_ingot-out-3a)
    (forge_heat-treatd forge_ingot-out-3b)
    (forge_positioned-on forge_ingot-in-1a forge_seg-out-1b)
    (forge_positioned-on forge_ingot-in-1b forge_seg-in-1a)
    (forge_positioned-on forge_ingot-in-2a forge_seg-out-3b)
    (forge_positioned-on forge_ingot-in-2b forge_seg-in-2a)
    (forge_positioned-on forge_ingot-in-3a forge_seg-out-2b)
    (forge_positioned-on forge_ingot-in-3b forge_seg-in-3a)
    (forge_positioned-on forge_ingot-out-1a forge_seg-in-1b)
    (forge_positioned-on forge_ingot-out-1b forge_seg-out-1a)
    (forge_positioned-on forge_ingot-out-2a forge_seg-in-3b)
    (forge_positioned-on forge_ingot-out-2b forge_seg-out-2a)
    (forge_positioned-on forge_ingot-out-3a forge_seg-in-2b)
    (forge_positioned-on forge_ingot-out-3b forge_seg-out-3a)
  ))
  (:metric minimize (forge_total-cost))
)
