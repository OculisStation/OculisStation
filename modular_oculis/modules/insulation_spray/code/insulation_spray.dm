/obj/item/insulation_spray
	name = "insulation spray"
	desc = "A spray can filled with liquid rubber, a good coating will make your gloves insulated."
	icon = 'modular_oculis/modules/insulation_spray/icons/insulation_spray.dmi'
	lefthand_file = 'icons/mob/inhands/equipment/hydroponics_lefthand.dmi'
	righthand_file = 'icons/mob/inhands/equipment/hydroponics_righthand.dmi'
	icon_state = "insulation_spray"
	resistance_flags = FIRE_PROOF
	custom_price = PAYCHECK_CREW * 12
	custom_premium_price = PAYCHECK_COMMAND * 7
	/// the number of uses left in the spray
	var/uses = 1

/obj/item/insulation_spray/interact_with_atom(atom/interacting_with, mob/living/user, list/modifiers)
	. = ..()
	if(. & ITEM_INTERACT_ANY_BLOCKER)
		return .
	if(uses <= 0)
		to_chat(user, span_warning("The spraycan is empty!"))
		return ITEM_INTERACT_BLOCKING
	var/obj/item/clothing/gloves/gloves = interacting_with // checks if what we're spraying is actually something that can be worn, no fireproof welding tanks
	if(!istype(gloves))
		to_chat(user, span_warning("The spray only works on gloves!"))
		return ITEM_INTERACT_BLOCKING
	if(istype(gloves, /obj/item/clothing/gloves/mod))
		to_chat(user, span_warning("The spray would peel off of the gauntlets when retracted, so you wisely don't waste the spray"))
		return ITEM_INTERACT_BLOCKING
	if(gloves.siemens_coefficient == 0)
		to_chat(user, span_warning("[gloves] is already insulated so you don't want to waste the spray."))
		return ITEM_INTERACT_BLOCKING
	to_chat(user, span_notice("You spray all over [gloves], ensuring it'll protect you from shocks."))
	playsound(src, 'sound/effects/spray.ogg', 5, TRUE, 5)
	gloves.siemens_coefficient = 0
	gloves.name = "insulated " + gloves.name
	uses--
	return ITEM_INTERACT_SUCCESS

/obj/item/insulation_spray/examine(mob/user) //shows uses back to the user when examined
	. = ..()
	if(uses > 0)
		. += span_notice("It has [(uses)] use\s left.")
	else
		. += span_warning("It is empty.")
