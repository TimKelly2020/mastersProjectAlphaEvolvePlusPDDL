You control a fleet of satellites, each equipped with instruments to take images of celestial and terrestrial objects in various modes.

Initially:
- There are four satellites (satellite0 to satellite3) with associated instruments.
- Satellite0 has instruments instrument0, instrument1, and instrument2 on board.
  - Instrument0 supports image1 and image3 and has Star1 as its calibration target.
  - Instrument1 supports image3 and has GroundStation0 as its calibration target.
  - Instrument2 supports image0 and has GroundStation2 as its calibration target.
- Satellite1 has instrument3 on board, which supports image0 and image2 and has GroundStation4 as its calibration target.
- Satellite2 has instruments instrument4 and instrument5 on board.
  - Instrument4 supports image1 and image0 and has Star1 as its calibration target.
  - Instrument5 supports image2, image0, and image1 and has Star1 as its calibration target.
- Satellite3 has instruments instrument6 and instrument7 on board.
  - Instrument6 supports image2, image1, and image0 and has GroundStation4 as its calibration target.
  - Instrument7 supports image3, image0, and image1 and has GroundStation0 as its calibration target.
- All satellites have power available and are pointing to specific directions:
  - Satellite0 is pointing to Star6.
  - Satellite1 is pointing to GroundStation0.
  - Satellite2 is pointing to Star6.
  - Satellite3 is pointing to GroundStation2.
- There are various modes (image0 to image3) and directions (Star3, GroundStation2, Star1, GroundStation4, GroundStation0, Phenomenon5, Star6, Star7, Planet8, Planet9, Planet10, Planet11).

Your goal is to achieve the following:
- Satellite1 must be pointing to Star1.
- Satellite2 must be pointing to Phenomenon5.
- Images must be taken in the following modes and of the following directions:
  - An image of Phenomenon5 in image0 mode.
  - An image of Star6 in image1 mode.
  - An image of Star7 in image0 mode.
  - An image of Planet8 in image0 mode.
  - An image of Planet9 in image3 mode.
  - An image of Planet10 in image0 mode.
  - An image of Planet11 in image2 mode.