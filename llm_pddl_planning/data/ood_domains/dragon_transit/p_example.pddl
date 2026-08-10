(define (problem wyrm_ZTRAVEL-5-25)
(:domain dragon_transit)
(:objects
	wyrm_plane1
	wyrm_plane2
	wyrm_plane3
	wyrm_plane4
	wyrm_plane5
	wyrm_rider1
	wyrm_rider2
	wyrm_rider3
	wyrm_rider4
	wyrm_rider5
	wyrm_rider6
	wyrm_rider7
	wyrm_rider8
	wyrm_rider9
	wyrm_rider10
	wyrm_rider11
	wyrm_rider12
	wyrm_rider13
	wyrm_rider14
	wyrm_rider15
	wyrm_rider16
	wyrm_rider17
	wyrm_rider18
	wyrm_rider19
	wyrm_rider20
	wyrm_rider21
	wyrm_rider22
	wyrm_rider23
	wyrm_rider24
	wyrm_rider25
	wyrm_citadel0
	wyrm_citadel1
	wyrm_citadel2
	wyrm_citadel3
	wyrm_citadel4
	wyrm_citadel5
	wyrm_citadel6
	wyrm_citadel7
	wyrm_citadel8
	wyrm_citadel9
	wyrm_citadel10
	wyrm_citadel11
	wyrm_citadel12
	wyrm_citadel13
	wyrm_citadel14
	wyrm_citadel15
	wyrm_citadel16
	wyrm_citadel17
	wyrm_citadel18
	wyrm_citadel19
	wyrm_citadel20
	wyrm_citadel21
	wyrm_fl0
	wyrm_fl1
	wyrm_fl2
	wyrm_fl3
	wyrm_fl4
	wyrm_fl5
	wyrm_fl6
	)
(:init
	(at wyrm_plane1 wyrm_citadel0)
	(wyrm_dragon wyrm_plane1)
	(wyrm_mana-level wyrm_plane1 wyrm_fl6)
	(at wyrm_plane2 wyrm_citadel6)
	(wyrm_dragon wyrm_plane2)
	(wyrm_mana-level wyrm_plane2 wyrm_fl0)
	(at wyrm_plane3 wyrm_citadel18)
	(wyrm_dragon wyrm_plane3)
	(wyrm_mana-level wyrm_plane3 wyrm_fl0)
	(at wyrm_plane4 wyrm_citadel11)
	(wyrm_dragon wyrm_plane4)
	(wyrm_mana-level wyrm_plane4 wyrm_fl6)
	(at wyrm_plane5 wyrm_citadel9)
	(wyrm_dragon wyrm_plane5)
	(wyrm_mana-level wyrm_plane5 wyrm_fl4)
	(at wyrm_rider1 wyrm_citadel12)
	(wyrm_rider wyrm_rider1)
	(at wyrm_rider2 wyrm_citadel13)
	(wyrm_rider wyrm_rider2)
	(at wyrm_rider3 wyrm_citadel12)
	(wyrm_rider wyrm_rider3)
	(at wyrm_rider4 wyrm_citadel1)
	(wyrm_rider wyrm_rider4)
	(at wyrm_rider5 wyrm_citadel20)
	(wyrm_rider wyrm_rider5)
	(at wyrm_rider6 wyrm_citadel13)
	(wyrm_rider wyrm_rider6)
	(at wyrm_rider7 wyrm_citadel13)
	(wyrm_rider wyrm_rider7)
	(at wyrm_rider8 wyrm_citadel4)
	(wyrm_rider wyrm_rider8)
	(at wyrm_rider9 wyrm_citadel7)
	(wyrm_rider wyrm_rider9)
	(at wyrm_rider10 wyrm_citadel7)
	(wyrm_rider wyrm_rider10)
	(at wyrm_rider11 wyrm_citadel8)
	(wyrm_rider wyrm_rider11)
	(at wyrm_rider12 wyrm_citadel14)
	(wyrm_rider wyrm_rider12)
	(at wyrm_rider13 wyrm_citadel1)
	(wyrm_rider wyrm_rider13)
	(at wyrm_rider14 wyrm_citadel14)
	(wyrm_rider wyrm_rider14)
	(at wyrm_rider15 wyrm_citadel2)
	(wyrm_rider wyrm_rider15)
	(at wyrm_rider16 wyrm_citadel21)
	(wyrm_rider wyrm_rider16)
	(at wyrm_rider17 wyrm_citadel8)
	(wyrm_rider wyrm_rider17)
	(at wyrm_rider18 wyrm_citadel4)
	(wyrm_rider wyrm_rider18)
	(at wyrm_rider19 wyrm_citadel8)
	(wyrm_rider wyrm_rider19)
	(at wyrm_rider20 wyrm_citadel17)
	(wyrm_rider wyrm_rider20)
	(at wyrm_rider21 wyrm_citadel5)
	(wyrm_rider wyrm_rider21)
	(at wyrm_rider22 wyrm_citadel21)
	(wyrm_rider wyrm_rider22)
	(at wyrm_rider23 wyrm_citadel15)
	(wyrm_rider wyrm_rider23)
	(at wyrm_rider24 wyrm_citadel6)
	(wyrm_rider wyrm_rider24)
	(at wyrm_rider25 wyrm_citadel5)
	(wyrm_rider wyrm_rider25)
	(wyrm_citadel wyrm_citadel0)
	(wyrm_citadel wyrm_citadel1)
	(wyrm_citadel wyrm_citadel2)
	(wyrm_citadel wyrm_citadel3)
	(wyrm_citadel wyrm_citadel4)
	(wyrm_citadel wyrm_citadel5)
	(wyrm_citadel wyrm_citadel6)
	(wyrm_citadel wyrm_citadel7)
	(wyrm_citadel wyrm_citadel8)
	(wyrm_citadel wyrm_citadel9)
	(wyrm_citadel wyrm_citadel10)
	(wyrm_citadel wyrm_citadel11)
	(wyrm_citadel wyrm_citadel12)
	(wyrm_citadel wyrm_citadel13)
	(wyrm_citadel wyrm_citadel14)
	(wyrm_citadel wyrm_citadel15)
	(wyrm_citadel wyrm_citadel16)
	(wyrm_citadel wyrm_citadel17)
	(wyrm_citadel wyrm_citadel18)
	(wyrm_citadel wyrm_citadel19)
	(wyrm_citadel wyrm_citadel20)
	(wyrm_citadel wyrm_citadel21)
	(wyrm_next-rune wyrm_fl0 wyrm_fl1)
	(wyrm_next-rune wyrm_fl1 wyrm_fl2)
	(wyrm_next-rune wyrm_fl2 wyrm_fl3)
	(wyrm_next-rune wyrm_fl3 wyrm_fl4)
	(wyrm_next-rune wyrm_fl4 wyrm_fl5)
	(wyrm_next-rune wyrm_fl5 wyrm_fl6)
	(wyrm_flevel wyrm_fl0)
	(wyrm_flevel wyrm_fl1)
	(wyrm_flevel wyrm_fl2)
	(wyrm_flevel wyrm_fl3)
	(wyrm_flevel wyrm_fl4)
	(wyrm_flevel wyrm_fl5)
	(wyrm_flevel wyrm_fl6)
)
(:goal (and
	(at wyrm_rider1 wyrm_citadel5)
	(at wyrm_rider2 wyrm_citadel0)
	(at wyrm_rider3 wyrm_citadel18)
	(at wyrm_rider4 wyrm_citadel7)
	(at wyrm_rider5 wyrm_citadel8)
	(at wyrm_rider6 wyrm_citadel4)
	(at wyrm_rider7 wyrm_citadel12)
	(at wyrm_rider8 wyrm_citadel16)
	(at wyrm_rider9 wyrm_citadel20)
	(at wyrm_rider10 wyrm_citadel5)
	(at wyrm_rider11 wyrm_citadel18)
	(at wyrm_rider12 wyrm_citadel10)
	(at wyrm_rider13 wyrm_citadel0)
	(at wyrm_rider14 wyrm_citadel1)
	(at wyrm_rider15 wyrm_citadel0)
	(at wyrm_rider16 wyrm_citadel13)
	(at wyrm_rider17 wyrm_citadel4)
	(at wyrm_rider18 wyrm_citadel9)
	(at wyrm_rider19 wyrm_citadel16)
	(at wyrm_rider20 wyrm_citadel1)
	(at wyrm_rider21 wyrm_citadel10)
	(at wyrm_rider22 wyrm_citadel2)
	(at wyrm_rider23 wyrm_citadel4)
	(at wyrm_rider24 wyrm_citadel18)
	(at wyrm_rider25 wyrm_citadel21)
	))

)
