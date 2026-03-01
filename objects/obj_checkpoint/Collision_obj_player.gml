if (checked) exit;
checked = true;
global.checkpoint_index = index;
global.checkpoint_x = x;
global.checkpoint_y = y;
audio_play_sound(snd_checkpoint, 0, false, 0.2);