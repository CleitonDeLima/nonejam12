draw_self();

draw_set_font(fnt_dialog);

if (time_travel != 0) {
    draw_set_halign(textalign_center);
    draw_text_transformed(x, y - 50, time_travel, .2, .2, 0);
    draw_set_font(-1);
}

// draw_text(x, y-40, velv);
//draw_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, true);