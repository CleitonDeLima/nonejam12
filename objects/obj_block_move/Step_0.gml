// Inherit the parent event
event_inherited();

if (global.world == 1) {
    velh = dir * 1;
} else {
    velh = 0;
}

//velh = dir * 1;

var _collisions = collisions_blocks();

if (instance_place(x+velh, y, _collisions)) {
    dir = dir * -1;
}


var _colide = place_meeting(x + velh, y, obj_player) or place_meeting(x, y-1, obj_player);

if (_colide) {
    with (obj_player) {
        if (!place_meeting(x+other.velh, y, collisions)) {
            x += other.velh;
        }
    }
}


x += velh