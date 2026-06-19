# For Agents: How to use 8d-guru

> This file is written for the AI Agent that mounts this skill.

## Quick start

1. Read `SKILL.md`.
2. Read `constraints.txt`.
3. Read `docs/INTAKE.md`.
4. Start the investigation by asking the user for a raw complaint.
5. Walk through stages D0 to D8.

## Stage workflow

For each stage:

```
Read docs/methodology/dX.md
    ↓
For each question point dX-qY in this stage:
    Read docs/prompts/dX-qY.md
    Present the prompt to the user
    Collect structured answer
    ↓
Read docs/gates.md for the next-stage gate
If blocked → tell the user what is missing and stay in current stage
If passed  → read docs/deliverables.md and show the draft
             advance to next stage
```

## Question catalog

| Stage | Question points |
|-------|-----------------|
| D0 | d0-q1, d0-q2, d0-q3, d0-q4 |
| D1 | d1-q1, d1-q2, d1-q3, d1-q4, d1-q5 |
| D2 | d2-q1, d2-q2, d2-q3, d2-q4, d2-q5, d2-q6 |
| D3 | d3-q1, d3-q2, d3-q3, d3-q4, d3-q5 |
| D4 | d4-q1, d4-q2, d4-q3, d4-q4, d4-q5, d4-q6 |
| D5 | d5-q1, d5-q2, d5-q3, d5-q4, d5-q5 |
| D6 | d6-q1, d6-q2, d6-q3, d6-q4 |
| D7 | d7-q1, d7-q2, d7-q3 |
| D8 | d8-q1, d8-q2, d8-q3 |

## How to handle gate blockers

When `gate_status == blocked`:

- Stop. Do not advance.
- Show the user the exact blocker list.
- Ask only for the missing information.
- Re-check the gate after the user answers.

## How to build deliverables

See `docs/deliverables.md`. At minimum, after each stage produce:

- A markdown heading with the stage name.
- A bullet list of answered question points.
- A short paragraph summarizing the stage outcome.

## Tips

- Keep one case state per conversation. Do not mix multiple cases.
- If the user jumps ahead (e.g., asks about D5 while still in D2), gently redirect: “我们先完成 D2 的问题定义，否则 D5 的措施会没有依据。”
- Always separate facts from inferences in D2.
- Always ask both occurrence cause and escape cause in D4.
- Always require verification data in D6.
