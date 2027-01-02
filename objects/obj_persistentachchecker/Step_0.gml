/// @description Insert description here
// You can write your code in this editor
if global.inlevel && !global.inboss && !global.inhub && !instance_exists(obj_enemy)
{
	obtainachievement(1)
}
switch (room)
{
	case room_chillfields_2b:
		if !instance_exists(obj_coin)
			obtainachievement(5)
		break;
	case room_mysticmanor_1:
		{
			var alltalked = true
			with (obj_npc_basic)
			{
				if (!talked)
					alltalked = false
			}
			if (alltalked)
				obtainachievement(6)
		}
		break;
	case room_mysticmanor_2:
		{
			var alltalked = true
			with (obj_npc_basic)
			{
				if (!talked)
					alltalked = false
			}
			if (alltalked)
				obtainachievement(7)
		}
		break;
}
if instance_exists(obj_stageclear)
{
	if obj_stageclear.rank=4
	{
		obtainachievement(9)
	}
}