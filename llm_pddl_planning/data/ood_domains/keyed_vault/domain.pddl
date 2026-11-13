(define (domain keyed_vault)
  (:requirements :strips :typing)
  (:types place key door)
  (:predicates
    (at ?p - place)
    (link ?from - place ?to - place ?d - door)
    (open ?d - door)
    (key-at ?k - key ?p - place)
    (carrying ?k - key)
    (fits ?k - key ?d - door)
    (relic-at ?p - place)
    (has-relic))
  (:action move
    :parameters (?from - place ?to - place ?d - door)
    :precondition (and (at ?from) (link ?from ?to ?d) (open ?d))
    :effect (and (not (at ?from)) (at ?to)))
  (:action take-key
    :parameters (?k - key ?p - place)
    :precondition (and (at ?p) (key-at ?k ?p))
    :effect (and (not (key-at ?k ?p)) (carrying ?k)))
  (:action unlock
    :parameters (?k - key ?d - door ?from - place ?to - place)
    :precondition (and (at ?from) (link ?from ?to ?d) (carrying ?k) (fits ?k ?d))
    :effect (open ?d))
  (:action take-relic
    :parameters (?p - place)
    :precondition (and (at ?p) (relic-at ?p))
    :effect (and (not (relic-at ?p)) (has-relic)))
)
