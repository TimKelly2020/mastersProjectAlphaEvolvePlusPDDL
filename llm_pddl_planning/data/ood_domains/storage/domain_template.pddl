(define (domain Storage-Propositional)
  (:requirements :typing)
  (:types hoist surface place area - object
          container depot - place
          storearea transitarea - area
          area crate - surface)

  (:predicates)

  (:action lift
    :parameters (?h - hoist ?c - crate ?a1 - storearea ?a2 - area ?p - place)
    :precondition ()
    :effect ()
  )

  (:action drop
    :parameters (?h - hoist ?c - crate ?a1 - storearea ?a2 - area ?p - place)
    :precondition ()
    :effect ()
  )

  (:action move
    :parameters (?h - hoist ?from ?to - storearea)
    :precondition ()
    :effect ()
  )

  (:action go-out
    :parameters (?h - hoist ?from - storearea ?to - transitarea)
    :precondition ()
    :effect ()
  )

  (:action go-in
    :parameters (?h - hoist ?from - transitarea ?to - storearea)
    :precondition ()
    :effect ()
  )
)