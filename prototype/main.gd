extends Node3D
var boy: Node3D
var dog: Node3D
var limbs=[]
var paws=[]
var t=0.0
func part(p, pos, dim, color, roundness=false):
	var n=MeshInstance3D.new()
	var m=SphereMesh.new() if roundness else BoxMesh.new()
	if roundness:
		m.radius=0.5
		m.height=1.0
	n.mesh=m
	n.scale=dim
	n.position=pos
	var mat=StandardMaterial3D.new()
	mat.albedo_color=Color(color)
	n.material_override=mat
	p.add_child(n)
	return n
func joint(p,pos):
	var n=Node3D.new()
	p.add_child(n)
	n.position=pos
	return n
func _ready():
	var env=WorldEnvironment.new()
	env.environment=Environment.new()
	env.environment.background_mode=Environment.BG_COLOR
	env.environment.background_color=Color("#b9e4ff")
	env.environment.ambient_light_source=Environment.AMBIENT_SOURCE_COLOR
	env.environment.ambient_light_color=Color.WHITE
	env.environment.ambient_light_energy=0.65
	add_child(env)
	var sun=DirectionalLight3D.new()
	add_child(sun)
	sun.rotation_degrees=Vector3(-50,-30,0)
	sun.shadow_enabled=true
	part(self,Vector3(0,-0.15,0),Vector3(30,0.3,30),"#a5cf80")
	boy=joint(self,Vector3(-0.8,0,0))
	part(boy,Vector3(0,1.15,0),Vector3(.75,.8,.45),"#ffb62d")
	part(boy,Vector3(0,1.95,0),Vector3(.82,.85,.75),"#ffc59a",true)
	part(boy,Vector3(0,2.28,-.04),Vector3(.88,.4,.78),"#39251e",true)
	for x in [-.17,.17]:
		part(boy,Vector3(x,2.0,.35),Vector3(.13,.18,.08),"#ffffff",true)
		part(boy,Vector3(x,2.0,.39),Vector3(.07,.1,.04),"#30231d",true)
	part(boy,Vector3(0,1.77,.35),Vector3(.22,.08,.06),"#713e32",true)
	for x in [-.24,.24]:
		var j=joint(boy,Vector3(x,.78,0))
		part(j,Vector3(0,-.32,0),Vector3(.32,.64,.32),"#2855a0")
		part(j,Vector3(0,-.65,.09),Vector3(.36,.2,.48),"#f5f5f5")
		limbs.append(j)
	for x in [-.49,.49]:
		var j=joint(boy,Vector3(x,1.47,0))
		part(j,Vector3(0,-.28,0),Vector3(.23,.56,.25),"#ffc59a",true)
		limbs.append(j)
	dog=joint(self,Vector3(.8,0,0))
	part(dog,Vector3(0,.55,0),Vector3(.63,.65,1.05),"#f6e2bd",true)
	part(dog,Vector3(0,.9,.48),Vector3(.7,.68,.66),"#f6e2bd",true)
	for x in [-.28,.28]:
		part(dog,Vector3(x,1.15,.39),Vector3(.24,.45,.24),"#b97a40",true)
		part(dog,Vector3(x*.65,1,.76),Vector3(.1,.13,.06),"#30231d",true)
	part(dog,Vector3(0,.83,.8),Vector3(.35,.24,.28),"#fff6e8",true)
	part(dog,Vector3(0,.88,.95),Vector3(.18,.13,.1),"#30231d",true)
	for x in [-.22,.22]:
		for z in [-.32,.32]:
			var j=joint(dog,Vector3(x,.43,z))
			part(j,Vector3(0,-.2,0),Vector3(.22,.43,.22),"#f6e2bd",true)
			paws.append(j)
	part(dog,Vector3(0,.8,-.55),Vector3(.18,.55,.18),"#b97a40",true).rotation.x=-.7
	var cam=Camera3D.new()
	add_child(cam)
	cam.position=Vector3(3,2.5,7)
	cam.look_at(Vector3(0,1.2,0))
	cam.current=true
func _process(delta):
	t+=delta
	var a=sin(t*8)
	for i in range(4):
		limbs[i].rotation.x=a*.55*(1 if i%2==0 else -1)*(1 if i<2 else -1)
		paws[i].rotation.x=a*.5*(1 if i==0 or i==3 else -1)
	boy.position.y=abs(a)*.07
	dog.position.y=abs(a)*.05
	boy.rotation.y=sin(t*1.4)*.35
	dog.rotation.y=sin(t*1.4)*.35
