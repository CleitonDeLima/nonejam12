check_ground();
take_inputs();
current_state();
movement();

if (left) {
    image_xscale = -1;
}
if (right) {
    image_xscale = 1;
}

if (world) { 
    var _world = 3 - global.world;
    update_world_layers(_world);
}

if (y >= room_height + 100) {
    room_restart();
}


