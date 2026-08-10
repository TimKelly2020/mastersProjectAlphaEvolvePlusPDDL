; museum_Map museum_of museum_the museum_Depots:              
; 000=111     
; 0*  1 *     
;--------     
; 0: museum_gallery0 museum_hall
; 1: museum_gallery1 museum_hall
; *: museum_Depot museum_access museum_point
; =: museum_Transit museum_hall

(define (problem museum_museum-14)
(:domain museum_vaults)
(:objects
	museum_gallery0-1-1 museum_gallery0-1-2 museum_gallery0-1-3 museum_gallery0-2-1 museum_gallery0-2-2 museum_gallery1-1-1 museum_gallery1-1-2 museum_gallery1-1-3 museum_gallery1-2-1 museum_gallery1-2-3 museum_container-0-0 museum_container-0-1 museum_container-0-2 museum_container-0-3 museum_container-1-0 - museum_vaulthall
	museum_curator-raise0 museum_curator-raise1 - museum_curator-raise
	museum_relic0 museum_relic1 museum_relic2 museum_relic3 museum_relic4 - museum_relic
	museum_container0 museum_container1 - museum_container
	museum_gallery0 museum_gallery1 - museum_gallery
	museum_loadhall museum_corridor0 - museum_corridorhall)

(:init
	(museum_connected museum_gallery0-1-1 museum_gallery0-2-1)
	(museum_connected museum_gallery0-1-1 museum_gallery0-1-2)
	(museum_connected museum_gallery0-1-2 museum_gallery0-2-2)
	(museum_connected museum_gallery0-1-2 museum_gallery0-1-3)
	(museum_connected museum_gallery0-1-2 museum_gallery0-1-1)
	(museum_connected museum_gallery0-1-3 museum_gallery0-1-2)
	(museum_connected museum_gallery0-2-1 museum_gallery0-1-1)
	(museum_connected museum_gallery0-2-1 museum_gallery0-2-2)
	(museum_connected museum_gallery0-2-2 museum_gallery0-1-2)
	(museum_connected museum_gallery0-2-2 museum_gallery0-2-1)
	(museum_connected museum_gallery1-1-1 museum_gallery1-2-1)
	(museum_connected museum_gallery1-1-1 museum_gallery1-1-2)
	(museum_connected museum_gallery1-1-2 museum_gallery1-1-3)
	(museum_connected museum_gallery1-1-2 museum_gallery1-1-1)
	(museum_connected museum_gallery1-1-3 museum_gallery1-2-3)
	(museum_connected museum_gallery1-1-3 museum_gallery1-1-2)
	(museum_connected museum_gallery1-2-1 museum_gallery1-1-1)
	(museum_connected museum_gallery1-2-3 museum_gallery1-1-3)
	(museum_connected museum_corridor0 museum_gallery0-1-3)
	(museum_connected museum_corridor0 museum_gallery1-1-1)
	(museum_in museum_gallery0-1-1 museum_gallery0)
	(museum_in museum_gallery0-1-2 museum_gallery0)
	(museum_in museum_gallery0-1-3 museum_gallery0)
	(museum_in museum_gallery0-2-1 museum_gallery0)
	(museum_in museum_gallery0-2-2 museum_gallery0)
	(museum_in museum_gallery1-1-1 museum_gallery1)
	(museum_in museum_gallery1-1-2 museum_gallery1)
	(museum_in museum_gallery1-1-3 museum_gallery1)
	(museum_in museum_gallery1-2-1 museum_gallery1)
	(museum_in museum_gallery1-2-3 museum_gallery1)
	(museum_on museum_relic0 museum_container-0-0)
	(museum_on museum_relic1 museum_container-0-1)
	(museum_on museum_relic2 museum_container-0-2)
	(museum_on museum_relic3 museum_container-0-3)
	(museum_on museum_relic4 museum_container-1-0)
	(museum_in museum_relic0 museum_container0)
	(museum_in museum_relic1 museum_container0)
	(museum_in museum_relic2 museum_container0)
	(museum_in museum_relic3 museum_container0)
	(museum_in museum_relic4 museum_container1)
	(museum_in museum_container-0-0 museum_container0)
	(museum_in museum_container-0-1 museum_container0)
	(museum_in museum_container-0-2 museum_container0)
	(museum_in museum_container-0-3 museum_container0)
	(museum_in museum_container-1-0 museum_container1)
	(museum_connected museum_loadhall museum_container-0-0) 
	(museum_connected museum_container-0-0 museum_loadhall)
	(museum_connected museum_loadhall museum_container-0-1) 
	(museum_connected museum_container-0-1 museum_loadhall)
	(museum_connected museum_loadhall museum_container-0-2) 
	(museum_connected museum_container-0-2 museum_loadhall)
	(museum_connected museum_loadhall museum_container-0-3) 
	(museum_connected museum_container-0-3 museum_loadhall)
	(museum_connected museum_loadhall museum_container-1-0) 
	(museum_connected museum_container-1-0 museum_loadhall)  
	(museum_connected museum_gallery0-2-2 museum_loadhall)
	(museum_connected museum_loadhall museum_gallery0-2-2)
	(museum_connected museum_gallery1-2-3 museum_loadhall)
	(museum_connected museum_loadhall museum_gallery1-2-3)  
	(museum_vacant museum_gallery0-2-2)
	(museum_vacant museum_gallery0-1-2)
	(museum_vacant museum_gallery0-1-3)
	(museum_vacant museum_gallery0-2-1)
	(museum_vacant museum_gallery1-1-1)
	(museum_vacant museum_gallery1-2-3)
	(museum_vacant museum_gallery1-1-3)
	(museum_vacant museum_gallery1-2-1)  
	(at museum_curator-raise0 museum_gallery0-1-1)
	(museum_available museum_curator-raise0)
	(at museum_curator-raise1 museum_gallery1-1-2)
	(museum_available museum_curator-raise1))

(:goal (and
	(museum_in museum_relic0 museum_gallery0)
	(museum_in museum_relic1 museum_gallery0)
	(museum_in museum_relic2 museum_gallery0)
	(museum_in museum_relic3 museum_gallery1)
	(museum_in museum_relic4 museum_gallery1)))
)
