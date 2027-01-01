## Used to control a vehicle which is static by default
## or can be driven by a player or traffic driver

class_name Vehicle
extends CharacterBody2D

enum Direction {
  DOWN_RIGHT = 0,
  DOWN_LEFT = 1,
  UP_LEFT = 2,
  UP_RIGHT = 3,
}

const METRE: float = 5.5            # Pixel count in a metre
const MPH: float = 0.447 * METRE    # 1 mph in pixels per second
const SQUASH: float = 0.75          # Amount to squash for isometric view, calculated from tile size
const DIRECTIONS: int = 64          # Sprite image count in a full vehicle turn

## The vehicle spec used to define its
## appearance, size, speed and handling
@export
var spec: VehicleSpec

## The start direction the vehicle
## is facing, e.g. Up Right
@export
var start_direction: Direction = Direction.UP_RIGHT

## The current speed
## of the vehicle
var speed: float:
  get:
    return _speed

var _speed: float = 0.0       # Vehicle speed in mph, negative value for reverse
var _heading: float = 0.0     # Vehicle heading
var _steering: float = 0.0    # Vehicle steering, -1 for full left, 1 for full right

var _physics_delta: float:
  get:
    return get_physics_process_delta_time()

@onready var _body: Sprite2D = $Body
@onready var _brake_lights: Sprite2D = $BrakeLights

func _ready() -> void:
  assert(spec != null, "This vehicle requires a spec to render")

  # Set the body and brake lights
  # texture from the vehicle spec
  _body.texture = spec.body
  _brake_lights.texture = spec.brake_lights

  _heading = start_direction * PI / 2
  _update_sprites(false)

## Used to drive the vehicle using the
## [param pedal] and [param wheel] controls
func drive(pedal: float, wheel: float) -> void:
  var is_braking := (pedal * _speed) < 0

  _apply_pedal(pedal, is_braking)
  _steer(wheel)
  _move()
  _update_sprites(is_braking)

## Used to apply a given pedal [param value]
## to the vehicle to adjust its speed
func _apply_pedal(value: float, is_braking: bool) -> void:

  # If braking then the pedal is being pushed against the direction of
  # travel so we need to slow the vehicle down by the rate from the spec
  if (is_braking == true):
    _speed = move_toward(_speed, 0, (spec.braking * absf(value) * _physics_delta))
    return

  # If the value is positive then we need to increase the
  # vehicle speed by the acceleration rate from the spec
  if (value > 0):
    _speed = move_toward(_speed, spec.max_speed, (spec.acceleration * value * _physics_delta))
    return

  # If the value is negative then we need to increase the vehicle
  # speed in reverse by the acceleration rate from the spec
  if (value < 0):
    _speed = move_toward(_speed, -spec.max_reverse_speed, (spec.acceleration * -value * _physics_delta))
    return

  # If the value is 0 then the vehicle is coasting so we
  # slow it to a stop by the coasting rate from the spec
  _speed = move_toward(_speed, 0, spec.coasting * _physics_delta)


## Used to steer the vehicle using
## a given wheel [param value]
func _steer(value: float) -> void:
  var metres_per_second := absf(_speed) * 0.447

  # Calculate the steer and grip limit for
  # the vehicle based on the spec values
  var steer_limit := metres_per_second / spec.turning_radius
  var grip_limit := spec.grip / maxf(metres_per_second, 0.1)

  _steering = move_toward(_steering, value, spec.steering_speed * _physics_delta)
  _heading += (_steering * minf(steer_limit, grip_limit) * signf(_speed) * _physics_delta)

## Used to move the vehicle by calculating its new
## velocity and return if the body collided or not
func _move() -> bool:
  var going := Vector2.from_angle(_heading) * _speed

  # Calculate and set the new velocity and
  # return if the body collided or not
  velocity = _to_isometric(going) * MPH
  return move_and_slide()

## Used to update the vehicle sprites and set the correct frame
## to display based on the vehicle heading and steering
func _update_sprites(is_braking: bool) -> void:
  var direction_index := posmod(roundi(_heading / TAU * DIRECTIONS), DIRECTIONS)
  var wheel_index := roundi(_steering * 2) + 2

  _body.frame = wheel_index * DIRECTIONS + direction_index
  _brake_lights.frame = direction_index
  _brake_lights.visible = is_braking

## The vehicle driving is calculated on flat ground as if seen from above.
## This converts the point vector taking ito account the isometric angle
func _to_isometric(point: Vector2) -> Vector2:
  return Vector2(point.x - point.y, (point.x + point.y) * SQUASH)
