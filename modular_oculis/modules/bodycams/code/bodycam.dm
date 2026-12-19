/obj/item/clothing/accessory/bodycam
	name = "body camera"
	desc = "An attachable camera that broadcasts to the entertainment channel."
	icon = 'icons/obj/clothing/accessories.dmi'
	worn_icon = null // no worn state
	icon_state = "pocketprotector"
	inhand_icon_state = "" //no inhands
	icon_state_is_worn = FALSE
	above_suit = FALSE
	attachment_slot = NONE
	/// The "virtual" radio inside of the the physical camera, a la microphone
	var/obj/item/radio/entertainment/microphone/internal_radio
	/// Are we active?
	var/active = FALSE

/obj/item/clothing/accessory/bodycam/click_alt(mob/user)
	active = !active
	if(active)
		activate_camera()
	else
		deactivate_camera()
	return CLICK_ACTION_SUCCESS

/obj/item/clothing/accessory/bodycam/proc/activate_camera()
	if(!iscarbon(loc))
		return

	var/mob/worn_on = loc
	worn_on.AddComponent( \
		/datum/component/simple_bodycam, \
		camera_name = "bodycam", \
		c_tag = "[worn_on.name]", \
		network = BODYCAMERA_CAMERA_NET, \
		emp_proof = TRUE, \
	)

	start_broadcasting_network(BODYCAMERA_CAMERA_NET, "New stream feed detected!")

	// INTERNAL RADIO
	internal_radio = new(src)
	/// Sets the state of the microphone
	internal_radio.set_broadcasting(TRUE)

	set_light_on(TRUE)
	playsound(source = src, soundin = 'sound/machines/terminal/terminal_processing.ogg', vol = 20, vary = FALSE, ignore_walls = FALSE)
	balloon_alert_to_viewers("online!")

/// When deactivating the camera
/obj/item/clothing/accessory/bodycam/proc/deactivate_camera()
	if(!iscarbon(loc))
		return

	var/mob/worn_on = loc
	qdel(worn_on.GetComponent(/datum/component/simple_bodycam))

	QDEL_NULL(internal_radio)

	stop_broadcasting_network(BODYCAMERA_CAMERA_NET, "Stream feed lost connection!")

	set_light_on(FALSE)
	playsound(source = src, soundin = 'sound/machines/terminal/terminal_prompt_deny.ogg', vol = 20, vary = FALSE, ignore_walls = FALSE)
	balloon_alert_to_viewers("offline")
