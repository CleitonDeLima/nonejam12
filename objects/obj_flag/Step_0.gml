if (type == "time_travel") {
    show_flag = global.time_travel;
}


if (show_flag) {
    if (place_meeting(x , y, obj_player)) {
       if (!instance_exists(dialog)) {
           dialog = instance_create_layer(x, y - 100, "Dialogs", obj_dialog);
           dialog.text = text;
       }
   } else {
       if (instance_exists(dialog)) {
           instance_destroy(dialog);
       }
   }
}


visible = show_flag;