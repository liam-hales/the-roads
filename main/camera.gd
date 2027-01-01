## Used to track and follow a chosen vehicle (most likely the player)
## with the ability to zoom out at high speed

class_name Camera
extends Camera2D

## The vehicle for the camera
## to track and follow
@export
var vehicle: Vehicle

## How tightly the camera
## follows the vehicle
@export
var follow_rate: float = 0.0

## How much to look
## ahead of the vehicle
@export
var look_ahead: float = 0.0

@export_group("Zoom")

## The initial camera zoom while the
## vehicle is below the start speed
@export
var initial_zoom: float = 0.0

## The final camera zoom once the
## vehicle has reached the end speed
@export
var final_zoom: float = 0.0

## The vehicle speed to trigger
## the camera to start zooming
@export
var zoom_start_speed: float = 0.0

## The vehicle speed to trigger
## the camera to stop zooming
@export
var zoom_end_speed: float = 0.0

## The rate the camera
## should zoom
@export
var zoom_rate: float = 0.0

func _ready() -> void:
  assert(vehicle != null, "The camera requires a vehicle to follow.")

  # Set the camera global position to the same
  # as the vehicle and set the initial zoom
  global_position = vehicle.global_position
  zoom = Vector2.ONE * initial_zoom

func _physics_process(delta: float) -> void:
  var speed := absf(vehicle.speed)

  # Calculate the target position
  # just ahead of the vehicle
  var target_position := vehicle.global_position + vehicle.velocity * look_ahead

  # Calculate the the target zoom and how fast
  # to zoom based on the speed of the vehicle
  var how_fast := clampf(inverse_lerp(zoom_start_speed, zoom_end_speed, speed), 0, 1)
  var target_zoom := Vector2.ONE * lerpf(initial_zoom, final_zoom, how_fast)

  # Set the new camera global position and zoom
  # based on the target values and defined rate
  global_position = global_position.lerp(target_position, follow_rate * delta)
  zoom = zoom.lerp(target_zoom, zoom_rate * delta)
