@tool
extends CSGPolygon3D

# Our exact physics variables from the calculations
const H = 20000.0                # 20 km tall
const D_HEX = 2000.0             # 2 km between pillars
const RHO_CITY = 300.0           # Density of the city above
const RHO_STEEL = 7800.0         # Density of High-Strength Steel
const SIGMA_STEEL = 500000000.0  # Yield strength of the steel
const G = 9.81                   # Gravity
const R_INNER = 200.0 

func _ready():
	generate_exponential_profile()

func generate_exponential_profile():
	var a_cell = (sqrt(3.0) / 2.0) * pow(D_HEX, 2)
	var points = PackedVector2Array()
	var num_points = 50
	
	# 1. Draw the Outer Wall (Top down to the ground)
	for i in range(num_points + 1):
		var h = H * (1.0 - float(i) / num_points)
		var y_depth = H - h
		
		var area = a_cell * (RHO_CITY / RHO_STEEL) * (exp(RHO_STEEL * G * y_depth / SIGMA_STEEL) - 1.0)
		var r_solid = sqrt(area / PI)
		
		if r_solid < 20.0:
			r_solid = 20.0
			
		# The physical transformation: push the required steel outward
		var r_outer = sqrt(pow(r_solid, 2) + pow(R_INNER, 2))
		points.append(Vector2(r_outer, h))
		
	# 2. Draw the Inner Wall (Ground back up to the top)
	# Instead of going to 0, we stop at R_INNER to leave a massive hole
	points.append(Vector2(R_INNER, 0)) # Bottom-inner corner
	points.append(Vector2(R_INNER, H)) # Top-inner corner
	
	self.polygon = points
