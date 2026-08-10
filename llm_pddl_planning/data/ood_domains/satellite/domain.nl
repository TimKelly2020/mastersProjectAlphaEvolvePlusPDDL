The satellite domain is designed to control satellites equipped with various instruments to take images of different types in various directions. The domain includes actions for turning the satellite, switching instruments on and off, calibrating instruments, and taking images.

The actions defined in this domain include:

1. turn_to: This action changes the direction the satellite is pointing. The preconditions are that the satellite must be pointing to the previous direction, and both the new and previous directions are valid. The effect is that the satellite is now pointing to the new direction, and it is no longer pointing to the previous direction.

2. switch_on: This action turns on an instrument on board the satellite. The preconditions are that the instrument must be on board the satellite, and there must be power available on the satellite. The effect is that the instrument is powered on, it is no longer calibrated, and the satellite no longer has power available.

3. switch_off: This action turns off an instrument on board the satellite. The preconditions are that the instrument must be on board the satellite and powered on. The effect is that the satellite has power available, and the instrument is no longer powered on.

4. calibrate: This action calibrates an instrument on board the satellite. The preconditions are that the satellite must be pointing to the calibration target direction, the instrument must be on board the satellite, the calibration target for the instrument must be the direction the satellite is pointing to, and the instrument must be powered on. The effect is that the instrument is calibrated.

5. take_image: This action takes an image in a specific mode with an instrument on board the satellite. The preconditions are that the satellite must be pointing to the direction of the image, the instrument must be on board the satellite, the instrument must support the mode of the image, the instrument must be calibrated and powered on. The effect is that the image has been taken in the specified mode.

These actions allow the satellite to perform tasks such as taking images of stars, planets, and other phenomena in various modes, provided the instruments are properly calibrated and the satellite is pointing in the correct direction.