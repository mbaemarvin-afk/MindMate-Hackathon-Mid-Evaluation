# Architecture — MindMate Harmony Space

## Components
- **Jac backend**: OSP nodes (osp_nodes.jac) + walkers (walkers.jac)
- **Frontend demo**: simple static page (index.html) that shows how to run walkers
- **Seed generator**: scripts/generate_seed.py
- **Prompts**: backend/byllm_prompts.txt (describes planned byLLM roles)

## Agent diagram (simple)
1. UI -> (instruct judge to run) `log_mood(user_id,text)`
2. `log_mood` creates `JournalEntry` node and `spawn analyze_emotion_local`
3. `analyze_emotion_local` creates Emotion, Trigger, Suggestion nodes
4. `detect_pattern` traverses recent JournalEntry nodes to find patterns
