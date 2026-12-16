// using a multitool on another multitool clones the buffer
/obj/item/multitool/multitool_act(mob/living/user, obj/item/multitool/target)
	if(isnull(src.buffer))
		balloon_alert(user, "no buffer to clone")
		return ITEM_INTERACT_FAILURE
	else
		target.set_buffer(src.buffer)
		balloon_alert(user, "multitool buffer cloned")
		return ITEM_INTERACT_SUCCESS

// clear the multitool buffer when microwaved
/obj/item/multitool/microwave_act(obj/machinery/microwave/microwave_source, mob/microwaver, randomize_pixel_offset)
	if(!isnull(src.buffer))
		src.set_buffer(null)

	return ..() | COMPONENT_MICROWAVE_SUCCESS
