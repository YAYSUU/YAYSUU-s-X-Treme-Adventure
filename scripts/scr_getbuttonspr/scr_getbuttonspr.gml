function scr_getbuttonspr(){
	if (global.inputtype == inputtype_mobile)
		return spr_mobilebuttons
	switch (global.buttonsprite)
	{
		case 0:
			return spr_xboxbuttons;
		case 1:
			return spr_playstationbuttons;
		case 2:
			return spr_snesbuttons;
		default:
			return spr_yan_AKJDHSAUUAIOFSDIHJDHGV; //skill issue
	}
}