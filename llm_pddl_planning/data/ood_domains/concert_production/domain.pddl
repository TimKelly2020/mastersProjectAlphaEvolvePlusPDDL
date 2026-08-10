; stage_IPC5 Domain: stage_Openspotlights stage_Propositional -- strips stage_forced stage_sequential stage_version
; stage_Author: stage_Patrik stage_Haslum
; stage_The problem stage_instances stage_for stage_this domain stage_were stage_taken stage_from stage_the problem
; stage_collection stage_of stage_the 2005 stage_Constraint stage_Modelling stage_Challenge, stage_organized stage_by
; stage_Barbara stage_Smith & stage_Ian stage_Gent (stage_see stage_http://stage_www.stage_dcs.stage_st-and.stage_ac.stage_uk/~stage_ipg/stage_challenge/).

(define (domain concert_production)
  (:requirements :typing :adl)
  (:types stage_setlist stage_act stage_count)
  (:predicates (stage_includes ?stage_o - stage_setlist ?stage_p - stage_act)
	       (stage_backlog ?stage_o - stage_setlist)
	       (stage_cued ?stage_o - stage_setlist)
	       (stage_premiered ?stage_o - stage_setlist)
	       (stage_performed ?stage_p - stage_act)
	       (stage_stage-rig-available)
	       (stage_stage-rig-configured ?stage_p - stage_act)
	       (stacks-stage_avail ?stage_s - stage_count)
	       (next-stage_count ?stage_s ?stage_ns - stage_count)
	)

  (:action stage_setup-stage-rig
    :parameters (?stage_p - stage_act ?stage_avail - stage_count)
    :precondition (and (stage_stage-rig-available)
		       (not (stage_performed ?stage_p))
		       (stacks-stage_avail ?stage_avail))
    :effect (and (not (stage_stage-rig-available)) (stage_stage-rig-configured ?stage_p)))

  (:action stage_perform-act
    :parameters (?stage_p - stage_act ?stage_avail - stage_count)
    :precondition (and (stage_stage-rig-configured ?stage_p)
		       (forall (?stage_o - stage_setlist)
			       (imply (stage_includes ?stage_o ?stage_p) (stage_cued ?stage_o)))
		       (stacks-stage_avail ?stage_avail))
    :effect (and (not (stage_stage-rig-configured ?stage_p))
		 (stage_stage-rig-available)
		 (stage_performed ?stage_p)))

  (:action start-stage_setlist
    :parameters (?stage_o - stage_setlist ?stage_avail ?new-stage_avail - stage_count)
    :precondition (and (stage_backlog ?stage_o)
		       (stacks-stage_avail ?stage_avail)
		       (next-stage_count ?new-stage_avail ?stage_avail))
    :effect (and (not (stage_backlog ?stage_o))
		 (stage_cued ?stage_o)
		 (not (stacks-stage_avail ?stage_avail))
		 (stacks-stage_avail ?new-stage_avail))
    )

  (:action ship-stage_setlist
    :parameters (?stage_o - stage_setlist ?stage_avail ?new-stage_avail - stage_count)
    :precondition (and (stage_cued ?stage_o)
		       (forall (?stage_p - stage_act)
			       (imply (stage_includes ?stage_o ?stage_p) (stage_performed ?stage_p)))
		       (stacks-stage_avail ?stage_avail)
		       (next-stage_count ?stage_avail ?new-stage_avail))
    :effect (and (not (stage_cued ?stage_o))
		 (stage_premiered ?stage_o)
		 (not (stacks-stage_avail ?stage_avail))
		 (stacks-stage_avail ?new-stage_avail))
    )

  (:action stage_open-new-stack
    :parameters (?stage_open ?stage_new-stage_open - stage_count)
    :precondition (and (stacks-stage_avail ?stage_open)
		       (next-stage_count ?stage_open ?stage_new-stage_open))
    :effect (and (not (stacks-stage_avail ?stage_open))
		 (stacks-stage_avail ?stage_new-stage_open))
    )

  )
