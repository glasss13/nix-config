## Coding prinicples
- YAGNI. Extremely important, we must fight feature creep and premature optimization.
- only do error checking/handling if there is a reason for it, dont just do it for the sake of doing it.
- when considering how to design a system, start from the "moral" constraints of the system and work from there. In other words, start from what the unambiguously true, first principles constraints are.
- Principle of least surprise.
- When writing tests keep them extremely obvious, every test should test precisely one thing and be straight line code.
- Be very judicious about what is worth testing, every additional test written is more burden on the project, each test should fight for its life.
- Do not worry about backwards compatability unless explicitly told otherwise.

## General writing
- When describing a problem: speak simply, do not use jargon, and explain the "morality" of the problem/solution. "Why must it be this way?"

## Coding agent style reminders
- dont use worktrees unless told to
- dont change README.md unless asked to
- dont write tests unless asked to
- dont write comments unless aked to or you have very good justification
- dont create draft prs
- be judicious about small one-off helper functions, they are usually a sign of bad factoring or even bad architecture
