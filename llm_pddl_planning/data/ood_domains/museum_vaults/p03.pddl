; museum_Map museum_of museum_the museum_Depots:      
; 0*0 
;---- 
; 0: museum_gallery0 museum_hall
; *: museum_Depot museum_access museum_point
; =: museum_Transit museum_hall

(define (problem museum_museum-3)
(:domain museum_vaults)
(:objects
	museum_gallery0-1-1 museum_gallery0-1-2 museum_gallery0-1-3 museum_container-0-0 - museum_vaulthall
	museum_curator-raise0 museum_curator-raise1 museum_curator-raise2 - museum_curator-raise
	museum_relic0 - museum_relic
	museum_container0 - museum_container
	museum_gallery0 - museum_gallery
	museum_loadhall - museum_corridorhall)

(:init
	(museum_connected museum_gallery0-1-1 museum_gallery0-1-2)
	(museum_connected museum_gallery0-1-2 museum_gallery0-1-3)
	(museum_connected museum_gallery0-1-2 museum_gallery0-1-1)
	(museum_connected museum_gallery0-1-3 museum_gallery0-1-2)
	(museum_in museum_gallery0-1-1 museum_gallery0)
	(museum_in museum_gallery0-1-2 museum_gallery0)
	(museum_in museum_gallery0-1-3 museum_gallery0)
	(museum_on museum_relic0 museum_container-0-0)
	(museum_in museum_relic0 museum_container0)
	(museum_in museum_container-0-0 museum_container0)
	(museum_connected museum_loadhall museum_container-0-0) 
	(museum_connected museum_container-0-0 museum_loadhall)  
	(museum_connected museum_gallery0-1-2 museum_loadhall)
	(museum_connected museum_loadhall museum_gallery0-1-2)    
	(at museum_curator-raise0 museum_gallery0-1-2)
	(museum_available museum_curator-raise0)
	(at museum_curator-raise1 museum_gallery0-1-3)
	(museum_available museum_curator-raise1)
	(at museum_curator-raise2 museum_gallery0-1-1)
	(museum_available museum_curator-raise2))

(:goal (and
	(museum_in museum_relic0 museum_gallery0)))
)
