show_debug_message(target);
if (target != noone) { 
    room_goto(target);
    global.player_x = target_x;
    global.player_y = target_y;
    show_debug_message(global.player_x);
    show_debug_message(global.player_y);
}