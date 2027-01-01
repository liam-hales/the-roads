@tool
class_name MotorwayGantry
extends Node2D

enum Direction {
  LEFT = 0,
  RIGHT = 1,
}

enum SpeedLimit {
  NONE = 0,
  FORTY = 40,
  FIFTY = 50,
  SIXTY = 60,
}

const SIGN_TRANSFORMS: Dictionary = {
  Direction.LEFT: Transform2D(Vector2(0.5, 0.375), Vector2(0, 0.5), Vector2(0, 0)),
  Direction.RIGHT: Transform2D(Vector2(0.5, -0.375), Vector2(0, 0.5), Vector2(0, 62)),
}

const SIGN_OFFSETS: Dictionary = {
  Direction.LEFT: Vector2(-107, -157),
  Direction.RIGHT: Vector2(-102, -61),
}

const SIGN_COLOURS: Dictionary = {
  Direction.LEFT: Color("e8e3d4"),
  Direction.RIGHT: Color("cfccc1"),
}

## The direction the gantry
## is facing, e.g. Left
@export
var direction: Direction = Direction.LEFT:
  set(value):
    direction = value
    _refresh()

## The speed limit shown below
## the gantry sign, e.g. 50
@export
var speed_limit: SpeedLimit = SpeedLimit.NONE:
  set(value):
    speed_limit = value
    _refresh()

## The signs large region
## text, e.g. The North
@export
var region: String = "The North":
  set(value):
    region = value
    _refresh()

## The signs road name
## text, e.g. M6
@export
var road: String = "M6":
  set(value):
    road = value
    _refresh()

## The signs small destination
## text, e.g. The Town
@export
var destination: String = "Town":
  set(value):
    destination = value
    _refresh()

## The signs junction
## text, e.g. J2
@export
var junction: String = "J2":
  set(value):
    junction = value
    _refresh()

@onready var _shadow: Sprite2D = $Shadow
@onready var _centre_pillar: Sprite2D = $CentrePillar
@onready var _top: Sprite2D = $Top
@onready var _sign_viewport: SubViewport = $Top/SignViewport
@onready var _text_labels: Node2D = $Top/SignViewport/TextLabels
@onready var _region_label: Label = $Top/SignViewport/TextLabels/Region
@onready var _road_label: Label = $Top/SignViewport/TextLabels/Road
@onready var _destination_label: Label = $Top/SignViewport/TextLabels/Destination
@onready var _junction_label: Label = $Top/SignViewport/TextLabels/Junction
@onready var _sign_text: Sprite2D = $Top/SignText
@onready var _speed_signs: Sprite2D = $SpeedSigns

func _ready() -> void:
  _refresh()

## Used to refresh the node and
## update the sprites
func _refresh() -> void:
  var has_speed_limit := (speed_limit != SpeedLimit.NONE)

  if (is_node_ready() == false):
    return

  # Update the frame coords for each
  # sprite to display the correct frame
  _top.frame_coords = Vector2i(0, direction)
  _centre_pillar.frame_coords = Vector2i(0, direction)
  _shadow.frame_coords = Vector2i(1, direction)

  # Set the transform and colour of the sign text
  # so it matches the direction of the sign
  _text_labels.transform = SIGN_TRANSFORMS[direction]
  _text_labels.modulate = SIGN_COLOURS[direction]

  # Set the sign text values
  # to the text labels
  _region_label.text = region
  _road_label.text = road
  _destination_label.text = destination
  _junction_label.text = junction

  # Update the sign text sprite texture from the
  # sign viewport and set the correct offset
  _sign_text.texture = _sign_viewport.get_texture()
  _sign_text.offset = SIGN_OFFSETS[direction]

  if direction == Direction.LEFT:
    _speed_signs.offset = Vector2(-56, -68)

  if direction == Direction.RIGHT:
    _speed_signs.offset = Vector2(-50, 11)

  # Show the speed limit signs if
  # a speed limit has been set
  _speed_signs.visible = has_speed_limit

  # If a speed limit has been set then calculate the x
  # frame coord to display the correct speed limit
  if (has_speed_limit == true):
    var x := SpeedLimit.values().find(speed_limit)
    _speed_signs.frame_coords = Vector2i(x, direction)
