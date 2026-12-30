@tool
class_name CountdownSign
extends Node2D

enum RoadType {
  MOTORWAY = 0,
}

enum Direction {
  LEFT = 0,
  RIGHT = 1,
}

enum Display {
  REAR = 3,
  ONE_BAR = 2,
  TWO_BARS = 1,
  THREE_BARS = 0,
}

const SIGN_TEXTURES: Dictionary = {
  RoadType.MOTORWAY: preload("motorway_countdown_sign.png"),
}

## The type of road the sign
## is for, e.g. Motorway
@export()
var road_type: RoadType = RoadType.MOTORWAY:
  set(value):
    road_type = value
    _refresh()

## The direction the gantry
## is facing, e.g. Left
@export()
var direction: Direction = Direction.LEFT:
  set(value):
    direction = value
    _refresh()

## What the sign should display. Either the countdown
## marker or the rear of the sign, e.g. Three Bars
@export()
var display: Display = Display.THREE_BARS:
  set(value):
    display = value
    _refresh()

@onready var _sign: Sprite2D = $Sign

func _ready() -> void:
  _refresh()

## Used to refresh the node and
## update the sprites
func _refresh() -> void:

  if (is_node_ready() == false):
    return

  # Set the sign texture and update the frame
  # coords to display the correct frame
  _sign.texture = SIGN_TEXTURES[road_type]
  _sign.frame_coords = Vector2i(display, direction)
