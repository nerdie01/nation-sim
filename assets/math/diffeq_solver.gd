class_name DiffEqSolver extends Node

func rk_stepforward(kf, step:float):
	var k1: float = kf.call(0.0)
	var k2: float = kf.call(0.5*step*k1)
	var k3: float = kf.call(0.5*step*k2)
	var k4: float = kf.call(step*k3)
	
	return (1/6)*step*(k1 + 2*k2 + 2*k3 + k4)
