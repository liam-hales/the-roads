## Allows a vehicle to be driven by the player using the
## arrow keys by adding as a child node to the vehicle

class_name PlayerDriver
extends Node

func _physics_process(_delta: float) -> void:
  var vehicle: Vehicle = get_parent()

  # Get the current pedal and wheel controls
  # as axis input values between 0 and 1
  var pedal := Input.get_axis("ui_down", "ui_up")
  var wheel := Input.get_axis("ui_left", "ui_right")

  # Drive the vehicle using the
  # control axis input values
  vehicle.drive(pedal, wheel)
