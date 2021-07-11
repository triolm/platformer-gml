dx = 0;
dy = 0;
walkSpeed = 10;
usedDash = false;
dashing = false;
keys = [false,false,false,false];
trigger = false;

jumpPower = 10;
grav = .5;

keyboard_set_map(vk_up, ord("W"));
keyboard_set_map(vk_left, ord("A"));
keyboard_set_map(vk_down, ord("S"));
keyboard_set_map(vk_right, ord("D"));