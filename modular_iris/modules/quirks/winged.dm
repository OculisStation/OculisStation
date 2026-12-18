/datum/quirk/winged
	name = "Functional Wings"
	desc = "Your wings are not just for show, fly and hover with ease!"
	icon = FA_ICON_FEATHER
	value = 10
	gain_text = span_notice("You feel like the sky's the limit!")
	lose_text = span_danger("You feel a little bit more grounded.")
	medical_record_text = "Patient excels at aerial movement."
	mail_goodies = list(/obj/item/storage/fancy/nugget_box)
//OCULIS EDIT CHANGE BEGIN - CHANGE FUNCTION FROM ADD_UNIQUE() TO ADD()
/datum/quirk/winged/add()
//OCULIS EDIT CHANGE END
	var/obj/item/organ/wings/existing_wings = quirk_holder.get_organ_slot(ORGAN_SLOT_EXTERNAL_WINGS)
	if(existing_wings)
		existing_wings.flight_level = WINGS_AIRWORTHY
		qdel(existing_wings.GetComponent(/datum/component/jetpack))
		existing_wings.setup_jetpack()
		existing_wings.update_flight(quirk_holder)
		existing_wings.use_stamina = TRUE
	else
		/* // OCLUS EDIT REMOVAL BEGIN
		var/obj/item/organ/wings/gizzard/gizzard_wings = new()
		gizzard_wings.Insert(quirk_holder)
		*/ // OCULIS EDIT REMOVAL END
		//OCULIS EDIT ADDITION BEGIN - REPLACE GIZZARD WINGS WITH INVISIBLE WINGS
		var/obj/item/organ/wings/hidden/new_wings = new()
		new_wings.Insert(quirk_holder)
		new_wings.flight_level = WINGS_AIRWORTHY
		qdel(new_wings.GetComponent(/datum/component/jetpack))
		new_wings.setup_jetpack()
		new_wings.update_flight(quirk_holder)
		new_wings.use_stamina = TRUE
		//OCULIS EDIT ADDITION END


//OCULIS EDIT ADDITION BEGIN - REMOVAL HANDLING
/datum/quirk/winged/remove()
	var/obj/item/organ/wings/existing_wings = quirk_holder.get_organ_slot(ORGAN_SLOT_EXTERNAL_WINGS)
	if(existing_wings)
		existing_wings.flight_level = WINGS_FLIGHTLESS
		qdel(existing_wings.GetComponent(/datum/component/jetpack))
		existing_wings.setup_jetpack()
//OCULIS EDIT ADDITION END
