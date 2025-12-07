
walker log_mood(user_id, text) {
    je = spawn_here -> JournalEntry;
    je.user_id = user_id;
    je.text = text;
    je.timestamp = now();
    print("Created JournalEntry:", je.text);
    spawn analyze_emotion(entry_id=je.id);
    return je.id;
}

walker analyze_emotion(entry_id) {
    ent = node(entry_id);
    txt = ent.text;

    emotion = "neutral";
    triggers = [];

    if (txt.find("anx") >= 0 or txt.find("worried") >= 0) {
        emotion = "anxious";
        triggers.push("work");
    }

    if (txt.find("sleep") >= 0 or txt.find("tired") >= 0) {
        triggers.push("sleep");
    }

    print("Emotion detected:", emotion);
    print("Triggers:", triggers);

    em = spawn_here -> Emotion;
    em.name = emotion;

    for (t in triggers) {
        tr = spawn_here -> Trigger;
        tr.name = t;
    }

    sg = spawn_here -> Suggestion;
    sg.content = "Try a short breathing exercise: in 4s, hold 4s, out 6s.";
    sg.evidence = "Rule based";
    sg.created_at = now();

    print("Suggestion created:", sg.content);
    return true;
}

walker list_recent() {
    for (n in nodes_of_type("JournalEntry")) {
        print("Entry:", n.id, "user:", n.user_id, "text:", n.text);
    }
    return true;
}

