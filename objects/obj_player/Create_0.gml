#region Vars
velh = 0;
velv = 0;
left = 0;
right = 0;
jump = 0;
world = 0;

move_speed = 2.496;
jump_speed = 7.185;
fall_max_speed = 4;
grav = 0.428;
grounded = false;
dead = false;

travel_time = 5; // Em segundos
time_travel = 0;

global.world = 1;

_tilemap_world_1 = layer_tilemap_get_id("Tile_world_1");
_tilemap_world_2 = layer_tilemap_get_id("Tile_world_2");
collisions = [obj_block, _tilemap_world_1];
#endregion

#region Functions
take_inputs = function () { 
    left = keyboard_check(ord("A")) or keyboard_check(vk_left); 
    right = keyboard_check(ord("D")) or keyboard_check(vk_right);
    jump = keyboard_check_pressed(vk_space);
    world = keyboard_check_pressed(vk_shift);
}

calc_velocity = function() { 
    velh = (right - left) * move_speed;
    
    if (!grounded) {
        velv += grav;
    } else {
        velv = 0;
        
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

check_ground = function () { 
    grounded = place_meeting(x, y+1, collisions);
}

// Define a posicao do checkpoint se existir
initial_position = function () {
    if (global.checkpoint_x != 0 and global.checkpoint_y != 0) {
        x = global.checkpoint_x;
        y = global.checkpoint_y;
    }
}

initial_position();
#endregion

#region States
idle_state = function () {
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
    calc_velocity();
    change_sprite(spr_player_run);
    
    if (jump) {
        current_state = jump_state;
    }
    
    if (velh == 0) {
        current_state = idle_state;
    }
    
    if (dead) {
        current_state = dead_state;
    }
}

jump_state = function () {
    calc_velocity();
    check_ground();
    
    // Resolve bug quando pula no teto
    if (place_meeting(x, y + velv, collisions)) {
        velv = 0;
    }
    
    if (velv < 0) {
        change_sprite(spr_player_jump);
    } else {
        current_state = fall_state;
    }
    
    if (dead) {
        current_state = dead_state;
    }
}

fall_state = function () {
    calc_velocity();
    check_ground();
    
    // Quando caindo, a velocidade maxima é fall_max_speed
    velv = clamp(velv, 0, fall_max_speed);
    
    change_sprite(spr_player_fall);
    
    if (grounded) {
        current_state = idle_state;
    }
    
    if (dead) {
        current_state = dead_state;
    }
}

dead_state = function () {
    change_sprite(spr_player_dead);
    velv = 0;
    velh = 0;
    
    if (image_index == image_number - 1) {
        room_restart();
    }
}
#endregion

// Atualiza layers
collisions = update_world_layers(1);

// Define o state inicial
current_state = idle_state;

// cria um dialog inicial
//create_tutorial_1(x, y);


#region Debug
//show_debug_overlay(true);
//var _ref_move_speed = ref_create(id, "move_speed");
//var _ref_jump_speed = ref_create(id, "jump_speed");
//var _ref_grav = ref_create(id, "grav");
//dbg_watch(_ref_move_speed, "move_speed");
//dbg_watch(_ref_jump_speed, "jump_speed");
//dbg_slider(_ref_move_speed, 0, 10);
//dbg_slider(_ref_jump_speed, 0, 10);
//dbg_slider(_ref_grav, 0, 10);
#endregion