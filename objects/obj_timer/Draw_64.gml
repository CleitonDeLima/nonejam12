if (timer_end) {
    draw_set_font(fnt_dialog);
    draw_text(300, 200, "Seu tempo foi de " + string(global.game_timer) + " segundos!");
    draw_set_font(-1);
}