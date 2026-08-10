(define (domain arcade_questnight)
  (:predicates (arcade_quest-rewound)
               (arcade_timer-at-two-arcade_hours)
	       (arcade_timer-at-other-than-two-arcade_hours)
               (arcade_timer-at-zero)
               (have-arcade_tokens)
               (have-arcade_boost)
               (arcade_have-soda-orb)
               (have-arcade_amber-snack)
               (have-arcade_rune-crisps)
               (arcade_tokens ?arcade_x)
               (arcade_boost ?arcade_x)
               (arcade_soda-orb ?arcade_x)
               (arcade_amber-snack ?arcade_x)
               (arcade_rune-crisps ?arcade_x))
  
  (:action rewind-arcade_quest-2
           :parameters ()
	   :precondition (arcade_timer-at-two-arcade_hours)
           :effect (arcade_quest-rewound))
  
  (:action rewind-arcade_quest
           :parameters ()
	   :precondition (arcade_timer-at-other-than-two-arcade_hours)
           :effect (and (arcade_quest-rewound)
                        ;; arcade_Let'arcade_s arcade_assume arcade_that arcade_the arcade_quest arcade_is 2 arcade_hours arcade_long
                        (not (arcade_timer-at-zero))))

  (:action arcade_reset-timer
           :parameters ()
           :precondition (and)
           :effect (arcade_timer-at-zero))


  ;;; arcade_Get arcade_the arcade_food and arcade_snacks arcade_for arcade_the arcade_quest
  (:action get-arcade_tokens

           :parameters (?arcade_x)
           :precondition (arcade_tokens ?arcade_x)
           :effect (have-arcade_tokens))
  
  (:action get-arcade_boost
           :parameters (?arcade_x)
           :precondition (arcade_boost ?arcade_x)
           :effect (have-arcade_boost))

  (:action arcade_collect-soda-orb
           :parameters (?arcade_x)
           :precondition (arcade_soda-orb ?arcade_x)
           :effect (arcade_have-soda-orb))
  
  (:action get-arcade_amber-snack
           :parameters (?arcade_x)
           :precondition (arcade_amber-snack ?arcade_x)
           :effect (have-arcade_amber-snack))
  
  (:action get-arcade_rune-crisps
           :parameters (?arcade_x)
           :precondition (arcade_rune-crisps ?arcade_x)
           :effect (have-arcade_rune-crisps)))