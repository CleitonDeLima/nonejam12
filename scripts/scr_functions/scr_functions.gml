function screenshake(_shake = 1) { 
    with (obj_screenshake) {
        if (_shake > shake) {
            shake = _shake;
        }
    }
}

/* Altera sprite dos states */
function change_sprite(_sprite) {
    if (sprite_index != _sprite) {
        sprite_index = _sprite;
        image_index = 0;
    }
}

function update_world_layers(_world) {
    var _tilemap_world_1 = layer_tilemap_get_id("Tile_world_1");
    var _tilemap_world_2 = layer_tilemap_get_id("Tile_world_2");
    var _current_world = global.world;
    
    var _layer_1 = layer_get_id("Tile_world_1");
    var _layer_2 = layer_get_id("Tile_world_2");
    var _layer_clouds = layer_get_id("bg_clouds");
    var _collisions = [obj_block, _tilemap_world_1];
    
    // Define a layer visivel inicial, sempre o mundo 1
    layer_set_visible(_layer_1, true);
    layer_set_visible(_layer_2, false);
    layer_set_visible(_layer_clouds, false);
    
    if (_current_world == 1) {
        // Se eu estiver no mundo 1, mas no mundo 2 eu colidir, 
        // nao deve mudar de mundo.
        if (place_meeting(x, y, [obj_block, _tilemap_world_2])) {
            screenshake(30);
            return noone;
        }
    }
    if (_current_world == 2) {
        // Se eu estiver no mundo 2, mas no mundo 1 eu colidir, 
        // nao deve mudar de mundo.
        if (place_meeting(x, y, [obj_block, _tilemap_world_1])) {
            screenshake(30);
            return noone;
        }
    }
    
    // Não vou colidir, troco de mundo
    if (_world == 1) {
        //layer_set_visible(_layer_1, true);
        layer_set_visible(_layer_2, false);
        layer_set_visible(_layer_clouds, false);
        //array_push(_collisions, _tilemap_world_1);
    } else {
        //layer_set_visible(_layer_1, false);
        layer_set_visible(_layer_2, true);
        layer_set_visible(_layer_clouds, true);
        array_push(_collisions, _tilemap_world_2);
    }
    
    //collisions = _collisions;
    
    global.world = _world;
    return _collisions;
}

function collisions_blocks() {
    var _tilemap_world_1 = layer_tilemap_get_id("Tile_world_1");
    var _tilemap_world_2 = layer_tilemap_get_id("Tile_world_2");
    var _collisions = [obj_block, _tilemap_world_1];
    
    if (global.world == 2) {
        //layer_set_visible(_layer_1, false);
        array_push(_collisions, _tilemap_world_2);
    }
    
    return _collisions;
}
