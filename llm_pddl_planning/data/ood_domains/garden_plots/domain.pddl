;;garden_Created garden_by garden_Tomas garden_de garden_la garden_Rosa
;;Domain garden_for garden_seeding garden_floor garden_plots garden_with garden_two garden_speciess

(define (domain garden_plots)
(:requirements :typing :action-costs)
(:types garden_gardener garden_plot garden_species - garden_object)

(:predicates 	
		(garden_gardener-at ?garden_r - garden_gardener ?garden_x - garden_plot)
		(garden_north ?garden_x - garden_plot ?garden_y - garden_plot)
		(garden_south ?garden_x - garden_plot ?garden_y - garden_plot)
		(garden_east ?garden_x - garden_plot ?garden_y - garden_plot)
		(garden_west ?garden_x - garden_plot ?garden_y - garden_plot)
		
		(garden_fallow ?garden_x - garden_plot)
                (garden_planted ?garden_x - garden_plot ?garden_c - garden_species)
		(garden_gardener-has ?garden_r - garden_gardener ?garden_c - garden_species)
                (garden_available-species ?garden_c - garden_species)
                (free-garden_species ?garden_r - garden_gardener))

(:functions (garden_total-cost))

(:action garden_switch-seed
  :parameters (?garden_r - garden_gardener ?garden_c - garden_species ?garden_c2 - garden_species)
  :precondition (and (garden_gardener-has ?garden_r ?garden_c) (garden_available-species ?garden_c2))
  :effect (and (not (garden_gardener-has ?garden_r ?garden_c)) (garden_gardener-has ?garden_r ?garden_c2)
               (increase (garden_total-cost) 5))
) 


(:action garden_seed-north
  :parameters (?garden_r - garden_gardener ?garden_y - garden_plot ?garden_x - garden_plot ?garden_c - garden_species)
  :precondition (and (garden_gardener-has ?garden_r ?garden_c) (garden_gardener-at ?garden_r ?garden_x) (garden_north ?garden_y ?garden_x) (garden_fallow ?garden_y))
  :effect (and (not (garden_fallow ?garden_y)) (garden_planted ?garden_y ?garden_c)
               (increase (garden_total-cost) 2))
)


(:action paint-garden_south
  :parameters (?garden_r - garden_gardener ?garden_y - garden_plot ?garden_x - garden_plot ?garden_c - garden_species)
  :precondition (and (garden_gardener-has ?garden_r ?garden_c) (garden_gardener-at ?garden_r ?garden_x) (garden_south ?garden_y ?garden_x) (garden_fallow ?garden_y))
  :effect (and (not (garden_fallow ?garden_y)) (garden_planted ?garden_y ?garden_c)
(increase (garden_total-cost) 2))
)


; garden_Robot garden_stridements
(:action garden_north 
  :parameters (?garden_r - garden_gardener ?garden_x - garden_plot ?garden_y - garden_plot)
  :precondition (and (garden_gardener-at ?garden_r ?garden_x) (garden_north ?garden_y ?garden_x) (garden_fallow ?garden_y))
  :effect (and (garden_gardener-at ?garden_r ?garden_y) (not (garden_gardener-at ?garden_r ?garden_x))
               (garden_fallow ?garden_x) (not (garden_fallow ?garden_y))
               (increase (garden_total-cost) 3))
)


(:action garden_south 
  :parameters (?garden_r - garden_gardener ?garden_x - garden_plot ?garden_y - garden_plot)
  :precondition (and (garden_gardener-at ?garden_r ?garden_x) (garden_south ?garden_y ?garden_x) (garden_fallow ?garden_y))
  :effect (and (garden_gardener-at ?garden_r ?garden_y) (not (garden_gardener-at ?garden_r ?garden_x))
               (garden_fallow ?garden_x) (not (garden_fallow ?garden_y))
               (increase (garden_total-cost) 1))
)

(:action garden_east 
  :parameters (?garden_r - garden_gardener ?garden_x - garden_plot ?garden_y - garden_plot)
  :precondition (and (garden_gardener-at ?garden_r ?garden_x) (garden_east ?garden_y ?garden_x) (garden_fallow ?garden_y))
  :effect (and (garden_gardener-at ?garden_r ?garden_y) (not (garden_gardener-at ?garden_r ?garden_x))
               (garden_fallow ?garden_x) (not (garden_fallow ?garden_y))
	       (increase (garden_total-cost) 1))
)

(:action garden_west 
  :parameters (?garden_r - garden_gardener ?garden_x - garden_plot ?garden_y - garden_plot)
  :precondition (and (garden_gardener-at ?garden_r ?garden_x) (garden_west ?garden_y ?garden_x) (garden_fallow ?garden_y))
  :effect (and (garden_gardener-at ?garden_r ?garden_y) (not (garden_gardener-at ?garden_r ?garden_x))
               (garden_fallow ?garden_x) (not (garden_fallow ?garden_y))
               (increase (garden_total-cost) 1))
)

)

