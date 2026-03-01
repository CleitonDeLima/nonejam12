// @description mostra o tempo restante para o travel

if (time_travel == 0) exit;
time_travel -= 1;
alarm[1] = game_get_speed(gamespeed_fps); // 1 segundo
