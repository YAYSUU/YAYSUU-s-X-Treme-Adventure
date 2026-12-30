function zoneinit(zoneid){
	switch zoneid {
	case 0: // EXTRA STAGES
		maxsel=global.indev?2:1
		// Glowstick City
		lvlindex[0]=room_glowstickcity
		endlvlindex[0]=room_glowstickcity
		lvlnameindex[0]="GLOWSTICK CITY"
		actnameindex[0]="from Uncanny Cat Golf"
		lvlsprindex[0]=spr_glowstickcityscroll
		lvlisboss[0]=false
		// Chili Fields
		lvlindex[1]=room_chilifields_a
		endlvlindex[1]=room_chilifields_e
		lvlnameindex[1]="CHILI FIELDS"
		actnameindex[1]="Hard Mode"
		lvlsprindex[1]=spr_chilifieldsscroll
		lvlisboss[1]=false
		// Fun Dev Room
		lvlindex[2]=room_dev
		endlvlindex[2]=room_dev
		lvlnameindex[2]="FUN DEV ROOM!"
		actnameindex[2]="YOU SHOULDN'T BE HERE..."
		lvlsprindex[2]=spr_devroomscroll
		lvlisboss[2]=false
	break;
	case 1: // CHILL FIELDS
		maxsel=global.savestage<3?global.savestage:4
		// Tutorial
		lvlindex[0]=room_tutorial
		endlvlindex[0]=room_tutorial
		lvlnameindex[0]="TUTORIAL"
		actnameindex[0]="Stage"
		lvlsprindex[0]=spr_tutorialscroll
		lvlisboss[0]=false
		// Chill Fields Stage 1
		lvlindex[1]=room_chillfields_1
		endlvlindex[1]=room_chillfields_1
		lvlnameindex[1]="CHILL FIELDS"
		actnameindex[1]="Stage 1"
		lvlsprindex[1]=spr_chillfields1scroll
		lvlisboss[1]=false
		// Chill Fields Stage 2
		lvlindex[2]=room_chillfields_2
		endlvlindex[2]=room_chillfields_2d
		lvlnameindex[2]="CHILL FIELDS"
		actnameindex[2]="Stage 2"
		lvlsprindex[2]=spr_chillfields2scroll
		lvlisboss[2]=false
		// Vs. Electro-Bot
		lvlindex[3]=room_chillfields_boss
		endlvlindex[3]=room_chillfields_boss
		lvlnameindex[3]="VS. ELECTRO-BOT"
		actnameindex[3]="Boss"
		lvlsprindex[3]=spr_chillfieldsbossscroll
		lvlisboss[3]=true
		// Chill Fields Hub
		lvlindex[4]=room_chillfields_hub
		endlvlindex[4]=room_chillfields_hub
		lvlnameindex[4]="CHILL FIELDS"
		actnameindex[4]="Hub"
		lvlsprindex[4]=spr_chillfields1scroll
		lvlisboss[4]=true
	break;
	case 2: // MYSTIC MANOR
		maxsel=global.savestage<5?global.savestage-3:1
		// Mystic Manor Stage 1
		lvlindex[0]=room_mysticmanor_1
		endlvlindex[0]=room_mysticmanor_1c
		lvlnameindex[0]="MYSTIC MANOR"
		actnameindex[0]="Stage 1"
		lvlsprindex[0]=spr_mysticmanor1scroll
		lvlisboss[0]=false
		// Mystic Manor Stage 2
		lvlindex[1]=room_mysticmanor_2
		endlvlindex[1]=room_mysticmanor_2d
		lvlnameindex[1]="MYSTIC MANOR"
		actnameindex[1]="Stage 2"
		lvlsprindex[1]=spr_mysticmanor2scroll
		lvlisboss[1]=false
		// Vs. Skelly
		lvlindex[2]=room_dev
		endlvlindex[2]=room_dev
		lvlnameindex[2]="VS. SKELLY"
		actnameindex[2]="Boss"
		lvlsprindex[2]=spr_mysticmanor2scroll
		lvlisboss[2]=true
	break;
	default: // PLACEHOLDER
		maxsel=0
		// PLACEHOLDER
		lvlindex[0]=room_jasperror
		endlvlindex[0]=room_jasperror
		lvlnameindex[0]="LOCKED"
		actnameindex[0]=""
		lvlsprindex[0]=spr_lockedscroll
		lvlisboss[0]=true
	break;
	}
}