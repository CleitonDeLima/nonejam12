checked = global.checkpoint_index >= index;

noflag_state = function () {
    change_sprite(spr_checkpoint_no_flag);
    
    if (checked) {
        current_state = out_state;
    }
}

out_state = function () {
    change_sprite(spr_checkpoint_out);
    
    if (image_index == image_number - 1) {
        current_state = idle_state;
    }
}

idle_state = function () {
    change_sprite(spr_checkpoint_idle);
}

if (checked) {
    current_state = idle_state;    
} else {
    current_state = noflag_state;
}