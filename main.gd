extends Node3D

@export var arena_size := 30.0
@export var wall_height := 4.0

func _ready():
    create_arena()
    create_lighting()
    create_player()
    create_enemies()

func create_arena():
    var floor = MeshInstance3D.new()
    var mesh = BoxMesh.new()
    mesh.size = Vector3(arena_size, 1, arena_size)
    floor.mesh = mesh
    floor.position.y = -0.5
    add_child(floor)

    var material = StandardMaterial3D.new()
    material.albedo_color = Color(0.18, 0.22, 0.20)
    floor.material_override = material

    for i in range(4):
        var wall = StaticBody3D.new()
        var wall_mesh = MeshInstance3D.new()
        var box = BoxMesh.new()

        if i < 2:
            box.size = Vector3(arena_size, wall_height, 1)
            wall.position = Vector3(0, wall_height / 2, -15 if i == 0 else 15)
        else:
            box.size = Vector3(1, wall_height, arena_size)
            wall.position = Vector3(-15 if i == 2 else 15, wall_height / 2, 0)

        wall_mesh.mesh = box
        wall.add_child(wall_mesh)

        var collision = CollisionShape3D.new()
        var shape = BoxShape3D.new()
        shape.size = box.size
        collision.shape = shape
        wall.add_child(collision)
        add_child(wall)

func create_lighting():
    var light = DirectionalLight3D.new()
    light.rotation_degrees = Vector3(-50, -30, 0)
    light.light_energy = 1.5
    add_child(light)

func create_player():
    var player = CharacterBody3D.new()
    player.name = "Player"
    player.position = Vector3(0, 1, 0)

    var camera = Camera3D.new()
    camera.position.y = 0.6
    player.add_child(camera)

    add_child(player)

func create_enemies():
    for i in range(3):
        var enemy = MeshInstance3D.new()
        var mesh = CapsuleMesh.new()
        enemy.mesh = mesh
        enemy.position = Vector3(-5 + i * 5, 1, -8)

        var material = StandardMaterial3D.new()
        material.albedo_color = Color(0.8, 0.1, 0.1)
        enemy.material_override = material

        add_child(enemy)
