#region Vars
velh = 0;
velv = 0;
left = 0;
right = 0;
jump = 0;
world = 0;

move_speed = 2;
jump_speed = 7;
grav = 0.5;
grounded = false;

global.world = 1;

_tilemap_world_1 = layer_tilemap_get_id("Tile_world_1");
_tilemap_world_2 = layer_tilemap_get_id("Tile_world_2");
collisions = [obj_block_1, _tilemap_world_1];

name_state = "idle"

#endregion

#region Functions
take_inputs = function () { 
    left = keyboard_check(ord("A")); 
    right = keyboard_check(ord("D"));
    jump = keyboard_check_pressed(vk_space);
    world = keyboard_check_pressed(vk_up);
}

calc_velocity = function() { 
    velh = (right - left) * move_speed;
    
    if (!grounded) {
        velv += grav;
    } else {
        velv = 0;
        
        //y = round(y);
        
        if (jump) {
            audio_play_sound(snd_jump, 1, false);
            velv = -jump_speed;
        }
    }
}

movement = function () {
    move_and_collide(velh, 0, collisions, 12);
    move_and_collide(0, velv, collisions, 12);
}

/* Altera sprite dos states */
change_sprite = function (_sprite) {
    if (sprite_index != _sprite) {
        sprite_index = _sprite;
        image_index = 0;
    }
}

check_ground = function () { 
    grounded = place_meeting(x, y+1, collisions);
}

update_world_layers = function (_world) {
    //var _tilemap_world_1 = layer_tilemap_get_id("Tile_world_1");
    //var _tilemap_world_2 = layer_tilemap_get_id("Tile_world_2");
    var _layer_1 = layer_get_id("Tile_world_1");
    var _layer_2 = layer_get_id("Tile_world_2");
    var _collisions = [obj_block_1];
    
    // Define a layer visivel inicial, sempre o mundo 1
    layer_set_visible(_layer_1, true);
    layer_set_visible(_layer_2, false);
    
    if (global.world == 1) {
        // Se eu estiver no mundo 1, mas no mundo 2 eu colidir, 
        // nao deve mudar de mundo.
        if (place_meeting(x, y, _tilemap_world_2)) {
            screenshake(30);
            return;
        }
    } else {
        // Se eu estiver no mundo 2, mas no mundo 1 eu colidir, 
        // nao deve mudar de mundo.
        if (place_meeting(x, y, _tilemap_world_1)) {
            screenshake(30);
            return;
        }
    }
    
    if (_world == 1) {
        layer_set_visible(_layer_1, true);
        layer_set_visible(_layer_2, false);
        array_push(_collisions, _tilemap_world_1);
    } else {
        layer_set_visible(_layer_1, false);
        layer_set_visible(_layer_2, true);
        array_push(_collisions, _tilemap_world_2);
    }
    
    collisions = _collisions;
    
    global.world = _world;
}


#endregion

#region States
idle_state = function () {
    name_state = "idle";
    change_sprite(spr_player_idle);
    calc_velocity();
    velh = 0;
    
    // pulando
    if (jump) {
        current_state = jump_state;
    }
    
    if (left != right) {
        current_state = run_state;
    }
    
    // caindo
    if (!grounded) {
        current_state = jump_state;
    }
}

run_state = function () {
    name_state = "run";
    calc_velocity();
    change_sprite(spr_player_run);
    
    if (jump) {
        current_state = jump_state;
    }
    
    if (velh == 0) {
        current_state = idle_state;
    }
}

jump_state = function () {
    name_state = "jump";
    calc_velocity();
    check_ground();
    
    if (velv < 0) {
        change_sprite(spr_player_jump);
    } else {
        current_state = fall_state;
    }
}

fall_state = function () {
    name_state = "fall";
    calc_velocity();
    check_ground();
    
    change_sprite(spr_player_fall);
    
    if (grounded) {
        current_state = idle_state;
    }
}
#endregion

// Atualiza layers
update_world_layers(1);

// Define o state inicial
current_state = idle_state;