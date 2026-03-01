draw_self();
draw_set_font(fnt_dialog);
draw_set_halign(0);
draw_set_valign(0);
var _marg = 3;
var _x = x - sprite_width / 2 + _marg;
var _larg = (sprite_width * 5) - (_marg * 5);
draw_text_ext_transformed(_x, y, text, 60, _larg, 0.2, 0.2, 0);
draw_set_font(-1);