if (global.world == world or world == 0) {
    visible = true;
    // Ativa a colisão usando o sprite
    mask_index = sprite_index;
} else {
    visible = false;
    // Remove a colisão
    mask_index = spr_empty;
}