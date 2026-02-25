x_speed = 0;
y_speed += .5;

if keyboard_check(vk_right) {
    x_speed = walk_speed;
	image_xscale = -1;
} else if keyboard_check(vk_left) {
    x_speed = -walk_speed;
	image_xscale = 1
}

if (place_meeting(x, y+1, oSolid)) {
	if (keyboard_check_pressed(vk_up)) {
		y_speed = -7;
	} else {
		y_speed = 0;
	}
}

if (place_meeting(x, y, oSpikes)) {
	room_restart();
}

if (place_meeting(x, y, oFlag)) {
	room_goto(game_over);
}

move_and_collide(x_speed, y_speed, oSolid);
if (x > room_width) x = 0;
if (x < 0) x = room_width;