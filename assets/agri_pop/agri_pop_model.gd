extends Node

@export var r: float = 0.02
@export var rho_0: float = 1.0
@export var beta: float = 0.25
@export var k_0: float = 1.0
@export var k_max: float = 4.0
@export var s_0 : float= 10.0

@export var N_0: float = 0.5
@export var S_0: float = 0.0

@export var tf: int = 500
@export var dt: float = 1.0

func k(S: float) -> float:
	var c: float = k_max - k_0
	return k_0 + c*S / (s_0 + S)
	
