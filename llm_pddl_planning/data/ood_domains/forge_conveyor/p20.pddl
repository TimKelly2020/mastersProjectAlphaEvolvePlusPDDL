(define (problem forge_forge-line3d-42)
  (:domain forge_conveyor)
  (:objects
    forge_ingot-in-1 - forge_ingot
    forge_ingot-in-2 - forge_ingot
    forge_ingot-in-3 - forge_ingot
    forge_ingot-in-4 - forge_ingot
    forge_ingot-in-5 - forge_ingot
    forge_ingot-in-6 - forge_ingot
    forge_ingot-in-7 - forge_ingot
    forge_ingot-in-8 - forge_ingot
    forge_ingot-in-9 - forge_ingot
    forge_ingot-out-1 - forge_ingot
    forge_ingot-out-2 - forge_ingot
    forge_ingot-out-3 - forge_ingot
    forge_ingot-out-4 - forge_ingot
    forge_ingot-out-5 - forge_ingot
    forge_ingot-out-6 - forge_ingot
    forge_ingot-out-7 - forge_ingot
    forge_ingot-out-8 - forge_ingot
    forge_ingot-out-9 - forge_ingot
    forge_seg-in-1 - forge_anvil-lane
    forge_seg-in-2 - forge_anvil-lane
    forge_seg-in-3 - forge_anvil-lane
    forge_seg-in-4 - forge_anvil-lane
    forge_seg-in-5 - forge_anvil-lane
    forge_seg-in-6 - forge_anvil-lane
    forge_seg-in-7 - forge_anvil-lane
    forge_seg-in-8 - forge_anvil-lane
    forge_seg-in-9 - forge_anvil-lane
    forge_seg-out-1 - forge_anvil-lane
    forge_seg-out-2 - forge_anvil-lane
    forge_seg-out-3 - forge_anvil-lane
    forge_seg-out-4 - forge_anvil-lane
    forge_seg-out-5 - forge_anvil-lane
    forge_seg-out-6 - forge_anvil-lane
    forge_seg-out-7 - forge_anvil-lane
    forge_seg-out-8 - forge_anvil-lane
    forge_seg-out-9 - forge_anvil-lane
  )
  (:init
    (= (forge_total-cost) 0)
    (forge_CYCLE-2 forge_seg-in-1 forge_seg-out-1)
    (forge_CYCLE-2 forge_seg-in-1 forge_seg-out-2)
    (forge_CYCLE-2 forge_seg-in-1 forge_seg-out-3)
    (forge_CYCLE-2 forge_seg-in-1 forge_seg-out-4)
    (forge_CYCLE-2 forge_seg-in-1 forge_seg-out-5)
    (forge_CYCLE-2 forge_seg-in-1 forge_seg-out-6)
    (forge_CYCLE-2 forge_seg-in-1 forge_seg-out-7)
    (forge_CYCLE-2 forge_seg-in-1 forge_seg-out-8)
    (forge_CYCLE-2 forge_seg-in-1 forge_seg-out-9)
    (forge_CYCLE-2 forge_seg-in-2 forge_seg-out-1)
    (forge_CYCLE-2 forge_seg-in-2 forge_seg-out-2)
    (forge_CYCLE-2 forge_seg-in-2 forge_seg-out-3)
    (forge_CYCLE-2 forge_seg-in-2 forge_seg-out-4)
    (forge_CYCLE-2 forge_seg-in-2 forge_seg-out-5)
    (forge_CYCLE-2 forge_seg-in-2 forge_seg-out-6)
    (forge_CYCLE-2 forge_seg-in-2 forge_seg-out-7)
    (forge_CYCLE-2 forge_seg-in-2 forge_seg-out-8)
    (forge_CYCLE-2 forge_seg-in-2 forge_seg-out-9)
    (forge_CYCLE-2 forge_seg-in-3 forge_seg-out-1)
    (forge_CYCLE-2 forge_seg-in-3 forge_seg-out-2)
    (forge_CYCLE-2 forge_seg-in-3 forge_seg-out-3)
    (forge_CYCLE-2 forge_seg-in-3 forge_seg-out-4)
    (forge_CYCLE-2 forge_seg-in-3 forge_seg-out-5)
    (forge_CYCLE-2 forge_seg-in-3 forge_seg-out-6)
    (forge_CYCLE-2 forge_seg-in-3 forge_seg-out-7)
    (forge_CYCLE-2 forge_seg-in-3 forge_seg-out-8)
    (forge_CYCLE-2 forge_seg-in-3 forge_seg-out-9)
    (forge_CYCLE-2 forge_seg-in-4 forge_seg-out-1)
    (forge_CYCLE-2 forge_seg-in-4 forge_seg-out-2)
    (forge_CYCLE-2 forge_seg-in-4 forge_seg-out-3)
    (forge_CYCLE-2 forge_seg-in-4 forge_seg-out-4)
    (forge_CYCLE-2 forge_seg-in-4 forge_seg-out-5)
    (forge_CYCLE-2 forge_seg-in-4 forge_seg-out-6)
    (forge_CYCLE-2 forge_seg-in-4 forge_seg-out-7)
    (forge_CYCLE-2 forge_seg-in-4 forge_seg-out-8)
    (forge_CYCLE-2 forge_seg-in-4 forge_seg-out-9)
    (forge_CYCLE-2 forge_seg-in-5 forge_seg-out-1)
    (forge_CYCLE-2 forge_seg-in-5 forge_seg-out-2)
    (forge_CYCLE-2 forge_seg-in-5 forge_seg-out-3)
    (forge_CYCLE-2 forge_seg-in-5 forge_seg-out-4)
    (forge_CYCLE-2 forge_seg-in-5 forge_seg-out-5)
    (forge_CYCLE-2 forge_seg-in-5 forge_seg-out-6)
    (forge_CYCLE-2 forge_seg-in-5 forge_seg-out-7)
    (forge_CYCLE-2 forge_seg-in-5 forge_seg-out-8)
    (forge_CYCLE-2 forge_seg-in-5 forge_seg-out-9)
    (forge_CYCLE-2 forge_seg-in-6 forge_seg-out-1)
    (forge_CYCLE-2 forge_seg-in-6 forge_seg-out-2)
    (forge_CYCLE-2 forge_seg-in-6 forge_seg-out-3)
    (forge_CYCLE-2 forge_seg-in-6 forge_seg-out-4)
    (forge_CYCLE-2 forge_seg-in-6 forge_seg-out-5)
    (forge_CYCLE-2 forge_seg-in-6 forge_seg-out-6)
    (forge_CYCLE-2 forge_seg-in-6 forge_seg-out-7)
    (forge_CYCLE-2 forge_seg-in-6 forge_seg-out-8)
    (forge_CYCLE-2 forge_seg-in-6 forge_seg-out-9)
    (forge_CYCLE-2 forge_seg-in-7 forge_seg-out-1)
    (forge_CYCLE-2 forge_seg-in-7 forge_seg-out-2)
    (forge_CYCLE-2 forge_seg-in-7 forge_seg-out-3)
    (forge_CYCLE-2 forge_seg-in-7 forge_seg-out-4)
    (forge_CYCLE-2 forge_seg-in-7 forge_seg-out-5)
    (forge_CYCLE-2 forge_seg-in-7 forge_seg-out-6)
    (forge_CYCLE-2 forge_seg-in-7 forge_seg-out-7)
    (forge_CYCLE-2 forge_seg-in-7 forge_seg-out-8)
    (forge_CYCLE-2 forge_seg-in-7 forge_seg-out-9)
    (forge_CYCLE-2 forge_seg-in-8 forge_seg-out-1)
    (forge_CYCLE-2 forge_seg-in-8 forge_seg-out-2)
    (forge_CYCLE-2 forge_seg-in-8 forge_seg-out-3)
    (forge_CYCLE-2 forge_seg-in-8 forge_seg-out-4)
    (forge_CYCLE-2 forge_seg-in-8 forge_seg-out-5)
    (forge_CYCLE-2 forge_seg-in-8 forge_seg-out-6)
    (forge_CYCLE-2 forge_seg-in-8 forge_seg-out-7)
    (forge_CYCLE-2 forge_seg-in-8 forge_seg-out-8)
    (forge_CYCLE-2 forge_seg-in-8 forge_seg-out-9)
    (forge_CYCLE-2 forge_seg-in-9 forge_seg-out-1)
    (forge_CYCLE-2 forge_seg-in-9 forge_seg-out-2)
    (forge_CYCLE-2 forge_seg-in-9 forge_seg-out-3)
    (forge_CYCLE-2 forge_seg-in-9 forge_seg-out-4)
    (forge_CYCLE-2 forge_seg-in-9 forge_seg-out-5)
    (forge_CYCLE-2 forge_seg-in-9 forge_seg-out-6)
    (forge_CYCLE-2 forge_seg-in-9 forge_seg-out-7)
    (forge_CYCLE-2 forge_seg-in-9 forge_seg-out-8)
    (forge_CYCLE-2 forge_seg-in-9 forge_seg-out-9)
    (forge_CYCLE-2-WITH-ANALYSIS forge_seg-in-1 forge_seg-out-1)
    (forge_CYCLE-2-WITH-ANALYSIS forge_seg-in-2 forge_seg-out-1)
    (forge_CYCLE-2-WITH-ANALYSIS forge_seg-in-3 forge_seg-out-1)
    (forge_CYCLE-2-WITH-ANALYSIS forge_seg-in-4 forge_seg-out-1)
    (forge_CYCLE-2-WITH-ANALYSIS forge_seg-in-5 forge_seg-out-1)
    (forge_CYCLE-2-WITH-ANALYSIS forge_seg-in-6 forge_seg-out-1)
    (forge_CYCLE-2-WITH-ANALYSIS forge_seg-in-7 forge_seg-out-1)
    (forge_CYCLE-2-WITH-ANALYSIS forge_seg-in-8 forge_seg-out-1)
    (forge_CYCLE-2-WITH-ANALYSIS forge_seg-in-9 forge_seg-out-1)
    (forge_positioned-on forge_ingot-in-1 forge_seg-in-1)
    (forge_positioned-on forge_ingot-in-2 forge_seg-in-2)
    (forge_positioned-on forge_ingot-in-3 forge_seg-in-3)
    (forge_positioned-on forge_ingot-in-4 forge_seg-in-4)
    (forge_positioned-on forge_ingot-in-5 forge_seg-in-5)
    (forge_positioned-on forge_ingot-in-6 forge_seg-in-6)
    (forge_positioned-on forge_ingot-in-7 forge_seg-in-7)
    (forge_positioned-on forge_ingot-in-8 forge_seg-in-8)
    (forge_positioned-on forge_ingot-in-9 forge_seg-in-9)
    (forge_positioned-on forge_ingot-out-1 forge_seg-out-1)
    (forge_positioned-on forge_ingot-out-2 forge_seg-out-2)
    (forge_positioned-on forge_ingot-out-3 forge_seg-out-3)
    (forge_positioned-on forge_ingot-out-4 forge_seg-out-4)
    (forge_positioned-on forge_ingot-out-5 forge_seg-out-5)
    (forge_positioned-on forge_ingot-out-6 forge_seg-out-6)
    (forge_positioned-on forge_ingot-out-7 forge_seg-out-7)
    (forge_positioned-on forge_ingot-out-8 forge_seg-out-8)
    (forge_positioned-on forge_ingot-out-9 forge_seg-out-9)
  )
  (:goal (and
    (forge_heat-treatd forge_ingot-in-1)
    (forge_heat-treatd forge_ingot-in-2)
    (forge_heat-treatd forge_ingot-in-3)
    (forge_heat-treatd forge_ingot-in-4)
    (forge_heat-treatd forge_ingot-in-5)
    (forge_heat-treatd forge_ingot-in-6)
    (forge_heat-treatd forge_ingot-in-7)
    (forge_heat-treatd forge_ingot-in-8)
    (forge_heat-treatd forge_ingot-in-9)
    (forge_heat-treatd forge_ingot-out-1)
    (forge_heat-treatd forge_ingot-out-2)
    (forge_heat-treatd forge_ingot-out-3)
    (forge_heat-treatd forge_ingot-out-4)
    (forge_heat-treatd forge_ingot-out-5)
    (forge_heat-treatd forge_ingot-out-6)
    (forge_heat-treatd forge_ingot-out-7)
    (forge_heat-treatd forge_ingot-out-8)
    (forge_heat-treatd forge_ingot-out-9)
    (forge_positioned-on forge_ingot-in-1 forge_seg-in-1)
    (forge_positioned-on forge_ingot-in-2 forge_seg-in-2)
    (forge_positioned-on forge_ingot-in-3 forge_seg-in-3)
    (forge_positioned-on forge_ingot-in-4 forge_seg-in-4)
    (forge_positioned-on forge_ingot-in-5 forge_seg-in-5)
    (forge_positioned-on forge_ingot-in-6 forge_seg-in-6)
    (forge_positioned-on forge_ingot-in-7 forge_seg-in-7)
    (forge_positioned-on forge_ingot-in-8 forge_seg-in-8)
    (forge_positioned-on forge_ingot-in-9 forge_seg-in-9)
    (forge_positioned-on forge_ingot-out-1 forge_seg-out-1)
    (forge_positioned-on forge_ingot-out-2 forge_seg-out-2)
    (forge_positioned-on forge_ingot-out-3 forge_seg-out-3)
    (forge_positioned-on forge_ingot-out-4 forge_seg-out-4)
    (forge_positioned-on forge_ingot-out-5 forge_seg-out-5)
    (forge_positioned-on forge_ingot-out-6 forge_seg-out-6)
    (forge_positioned-on forge_ingot-out-7 forge_seg-out-7)
    (forge_positioned-on forge_ingot-out-8 forge_seg-out-8)
    (forge_positioned-on forge_ingot-out-9 forge_seg-out-9)
  ))
  (:metric minimize (forge_total-cost))
)
