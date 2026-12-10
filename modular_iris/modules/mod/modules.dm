
/obj/item/mod/module/storage/holding/prebuilt/locked/proto_bluespace_storage
	//Only the printable version is adjusted, as this used to be admin-only gear where I feel this restriction is less necessary.
	name = "\improper MOD prototype bluespace storage module"
	desc = "A storage system developed by Nanotrasen, these compartments employ \
		miniaturized bluespace pockets for the ultimate in storage technology; regardless of the weight of objects put inside. \
		Unfortunately, these prototypes suffer from similar drawbacks as regular bag of holding storage, \
		including <b>tearing catastrophic rifts in reality</b> when nested inside bluespace pockets produced through similar means."
	icon_state = "storage_bluespace"
	complexity = 3
	storage_type = /datum/storage/bag_of_holding/mod_proto_bs_storage
	custom_materials = list(
		/datum/material/uranium = SHEET_MATERIAL_AMOUNT * 2.5,
		/datum/material/gold = SHEET_MATERIAL_AMOUNT * 1.5,
		/datum/material/diamond = SHEET_MATERIAL_AMOUNT * 1.5,
		/datum/material/bluespace = SHEET_MATERIAL_AMOUNT * 1.5,
		)

/datum/storage/bag_of_holding/mod_proto_bs_storage
	max_total_storage = 30
	max_slots = 25

// Same as the Syndie version, but with has higher power drain, complexity and takes longer to charge. Also can't be used with armor modules.
/obj/item/mod/module/energy_shield/nanotrasen
	desc = "A prototype, previously classified by Nanotrasen's R&D, made to mimic the Syndicate's own Energy Shield Module. \
		It is capable of blocking nearly any incoming attack, but only once every few seconds. \
		Due to it's weird design, it can not be used alongside any retractable armor plates."
	/// 2 more complexity.
	complexity = 5
	/// Double the power usage.
	idle_power_cost = DEFAULT_CHARGE_DRAIN * 1
	use_energy_cost = DEFAULT_CHARGE_DRAIN * 4
	incompatible_modules = list(/obj/item/mod/module/energy_shield)
	/// 5 seconds longer delay.
	recharge_start_delay = 15 SECONDS
	/// Double the delay.
	charge_increment_delay = 2 SECONDS
	shield_icon = "shield-old"
	custom_materials = list(/datum/material/diamond = SHEET_MATERIAL_AMOUNT * 4, /datum/material/gold = SHEET_MATERIAL_AMOUNT * 3.5, /datum/material/plasma = SHEET_MATERIAL_AMOUNT * 3.5, /datum/material/titanium = SHEET_MATERIAL_AMOUNT * 2)

// Same as nukie version but has double the complexity and triple the power cost.
/obj/item/mod/module/medbeam/nanotrasen
	desc = "A compact, integrated version of the Automated First Aid Device, \
		a revolutionary device meant for fixing scrapes and bruises, and totally not a knockoff of the legendary medibeam. \
		Due to it's compact design, it has a shorter range."
	complexity = 2
	active_power_cost = DEFAULT_CHARGE_DRAIN * 3
	device = /obj/item/gun/medbeam/afad/mod
	cooldown_time = 1
	custom_materials = list(/datum/material/bluespace = SHEET_MATERIAL_AMOUNT * 3.5, /datum/material/titanium = SHEET_MATERIAL_AMOUNT * 3, /datum/material/plastic = SHEET_MATERIAL_AMOUNT * 2, /datum/material/diamond = SHEET_MATERIAL_AMOUNT * 2)

// Automated First Aid Device version with half the range.
/obj/item/gun/medbeam/afad/mod
	max_range = 4
