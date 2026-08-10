(define (domain garden_plots)
  (:requirements :typing :action-costs)
  (:types garden_gardener garden_plot garden_species - garden_object)
  (:predicates)
  (:functions (garden_total-cost))

  (:action garden_switch-seed
    :parameters (?garden_r - garden_gardener ?garden_c - garden_species ?garden_c2 - garden_species)
    :precondition ()
    :effect ()
  )

  (:action garden_seed-north
    :parameters (?garden_r - garden_gardener ?garden_y - garden_plot ?garden_x - garden_plot ?garden_c - garden_species)
    :precondition ()
    :effect ()
  )

  (:action paint-garden_south
    :parameters (?garden_r - garden_gardener ?garden_y - garden_plot ?garden_x - garden_plot ?garden_c - garden_species)
    :precondition ()
    :effect ()
  )

  (:action garden_north
    :parameters (?garden_r - garden_gardener ?garden_x - garden_plot ?garden_y - garden_plot)
    :precondition ()
    :effect ()
  )

  (:action garden_south
    :parameters (?garden_r - garden_gardener ?garden_x - garden_plot ?garden_y - garden_plot)
    :precondition ()
    :effect ()
  )

  (:action garden_east
    :parameters (?garden_r - garden_gardener ?garden_x - garden_plot ?garden_y - garden_plot)
    :precondition ()
    :effect ()
  )

  (:action garden_west
    :parameters (?garden_r - garden_gardener ?garden_x - garden_plot ?garden_y - garden_plot)
    :precondition ()
    :effect ()
  )
)