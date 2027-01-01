## Used to define the spec for each vehicle,
## the appearance, size, speed and handling

class_name VehicleSpec
extends Resource

@export_group("Appearance")

## The vehicle body sprite, 16 pictures across and 20 down
## with 64 directions for each of the 5 wheel positions
@export
var body: Texture2D

## The vehicle brake lights sprite, 16 pictures
## across and 4 down with one for each direction
@export
var brake_lights: Texture2D

@export_group("Size")

## The width of the vehicle
## collision box in meters
@export
var width: float = 0.0

## The length of the vehicle
## collision box in meters
@export
var length: float = 0.0

@export_group("Speed")

## The vehicles max
## speed in mph
@export
var max_speed: int = 0

## The vehicles max reverse
## speed in mph
@export
var max_reverse_speed: int = 0

## How much speed the vehicle gains
## each second with the pedal down
@export
var acceleration: float = 0.0

## How much speed the vehicle loses
## each second when braking
@export
var braking: float = 0.0

## How much speed the vehicle loses each
## second when no pedals are pressed
@export
var coasting: float = 0.0

@export_group("Handling")

## The tightest turn the
## vehicle can make in meters
@export var turning_radius: float = 0.0

## How well the vehicle
## corners at speed
@export var grip: float = 0.0

## How quickly the vehicles wheels turn
## for either lighter or heavier steering
@export var steering_speed: float = 0.0
