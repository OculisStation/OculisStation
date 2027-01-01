// replay_recorder.dm and byond_tracy.dm are copied from byond-re's crates/replay-recorder and
// crates/byond-tracy, copy them again to update

GLOBAL_VAR_INIT(replay_recorder_running, FALSE)

/proc/replay_recorder_begin()
#ifndef DISABLE_REPLAYS
	if(GLOB.replay_recorder_running)
		return "Already recording"
	// a failed call_ext is a runtime, and one at the top of /world/New would
	// keep the server from booting
	if(!fexists(REPLAY_RECORDER_DLL))
		return "Not starting, [REPLAY_RECORDER_DLL] is missing"
	// no database means no round id, so the time is all that tells files apart
	var/name = GLOB.round_id ? "round-[GLOB.round_id]" : "[rustg_unix_timestamp()]"
	var/path = "[REPLAY_RECORDER_DIR][name].replay"
	// stopping and starting again in one round must not overwrite the first file
	var/copy = 1
	while(fexists(path))
		path = "[REPLAY_RECORDER_DIR][name]-[++copy].replay"
	var/failure
	try
		// our planes are tgstation's, so the viewer can draw with its tgstation cube
		failure = replay_recorder_start(path, "oculisstation", ckey_key = null, icon_pack = "icons.pack", budget_mib = "2500") // These recordings are admin only.
	catch(var/exception/error)
		return "FAILED to load: [error]"
	if(failure)
		return "FAILED to start: [failure]"
	GLOB.replay_recorder_running = TRUE
	for(var/client/client as anything in GLOB.clients)
		replay_record_client("login", client.ckey)
		replay_record_client("mob", client.ckey, client.mob)
	for(var/mob/living/carbon/human/human as anything in GLOB.human_list)
		replay_record_mob_name(human)
	return "Recording to [path]"
#else
	return "Replays are disabled at compile time"
#endif

/proc/replay_recorder_end()
#ifndef DISABLE_REPLAYS
	if(!GLOB.replay_recorder_running)
		return "Not recording"
	GLOB.replay_recorder_running = FALSE
	return replay_recorder_stop() || "Recording written"
#endif

/// Puts `html` in the replay's feed that everyone can read, for messages that
/// go to every player one to_chat at a time (OOC, announcements).
/proc/replay_record_global_chat(html, type)
#ifndef DISABLE_REPLAYS
	if(!GLOB.replay_recorder_running)
		return
	replay_recorder_chat(null, type, "", html, TRUE)
#endif

/// Tells the recorder which resource an asset URL is, so chat showing it (icon2html) gets its
/// picture in a replay. Runs whether or not anything records: most assets are registered before a
/// recording starts.
/proc/replay_record_asset(url, resource)
#ifndef DISABLE_REPLAYS
	var/static/dll_present
	// a failed call_ext is a runtime, and assets get registered from the first ticks of init
	if(isnull(dll_present))
		dll_present = !!fexists(REPLAY_RECORDER_DLL)
	if(dll_present)
		replay_recorder_asset(url, resource)
#endif

/// `event` is "login", "logout" or "mob", which says `ckey` now controls `mob`.
/proc/replay_record_client(event, ckey, mob/mob)
#ifndef DISABLE_REPLAYS
	if(!GLOB.replay_recorder_running)
		return
	var/failure = replay_recorder_client(event, ckey, mob)
	if(failure)
		CRASH("Replay recorder: [failure]")
#endif

/// Makes the replay viewer show `human`'s real_name rather than the "a tall man" name they walk around with.
/proc/replay_record_mob_name(mob/living/carbon/human/human)
#ifndef DISABLE_REPLAYS
	if(!GLOB.replay_recorder_running || isdummy(human))
		return
	// the placeholder real_name is worse than the description, so let that one through
	var/real_name = human.real_name == initial(human.real_name) ? null : human.real_name
	var/failure = replay_recorder_mob_name(human, real_name)
	if(failure)
		CRASH("Replay recorder: [failure]")
#endif

#ifndef DISABLE_REPLAYS
ADMIN_VERB(replay_start_verb, R_DEBUG, "Replay recorder: start", "Record what the map looks like every tick, plus chat, into data/replay/.", ADMIN_CATEGORY_DEBUG)
	var/result = replay_recorder_begin()
	message_admins("Replay recorder: [key_name_admin(user)] started it - [result]")
	SEND_TEXT(world.log, "Replay recorder: [result]")

ADMIN_VERB(replay_stop_verb, R_DEBUG, "replay recorder: stop", "Finish the replay recording and write the file.", ADMIN_CATEGORY_DEBUG)
	var/result = replay_recorder_end()
	message_admins("Replay recorder: [key_name_admin(user)] stopped it - [result]")
	SEND_TEXT(world.log, "Replay recorder: [result]")

ADMIN_VERB(replay_status_verb, R_DEBUG, "Replay recorder: status", "Show whether the replay recorder is recording, and how far behind it is.", ADMIN_CATEGORY_DEBUG)
	if(!GLOB.replay_recorder_running)
		to_chat(user, span_notice("Replay recorder: not recording"), confidential = TRUE)
		return
	var/status = json_encode(replay_recorder_status(), JSON_PRETTY_PRINT)
	to_chat(user, boxed_message("<pre>[html_encode(status)]</pre>"), confidential = TRUE)
#endif
