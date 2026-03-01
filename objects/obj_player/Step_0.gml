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

// Avança no tempo somente uma vez quando esta no mundo 1
if (world and global.time_travel and global.world == 1) { 
    //var _world = 3 - global.world;
    var _objs = update_world_layers(2);
    
    if (_objs != noone) {
        collisions = update_world_layers(2);
        alarm[0] = game_get_speed(gamespeed_fps) * travel_time;
    
        // cria contagem regressiva
        time_travel = 6;
        alarm[1] = 1;
    }
}

if (y >= room_height + 100) {
    room_restart();
}

//if (keyboard_check_pressed(ord("R"))) {
    //room_restart();
//}


