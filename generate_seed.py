

import json, time, random, os

users = ["u1","u2","u3"]
phrases = [
    "I feel anxious about work and slept poorly",
    "I am happy today because I finished a task",
    "Tired and worried about bills",
    "I am stressed about exams",
    "I feel calm after walking in the morning",
    "I am worried about my job security"
]

outp = []
ts = int(time.time())
for u in users:
    for i in range(10):
        outp.append({
            "user_id": u,
            "text": random.choice(phrases),
            "timestamp": ts - i*3600
        })

os.makedirs("data", exist_ok=True)
with open("data/seed_entries.json","w") as f:
    json.dump(outp, f, indent=2)
print("Wrote data/seed_entries.json with", len(outp), "entries")
