<h1 align="center">the-hardline</h1>

<p align="center">One owner, one ship, a small crew of AI agents, and every change made by pull request.</p>

---

**Nebuchadnezzar** is the ship: an [OpenClaw](https://github.com/openclaw/openclaw) gateway on a Raspberry Pi 5.
Its crew are OpenClaw agents, each holding one job and only the tools that job needs.

| Agent | Job |
| --- | --- |
| **Tank** | The operator: takes requests and runs the ship. |
| **ghost** | Web research. |
| **seraph** | Sorts incoming mail. |
| **keymaker** | Drafts and checks documents. |
| **link** | Bridges chat groups. |
| **niobe** | Household errands and recurring jobs. |
| **architect** | Keeps the gateway healthy. |

**The Construct** builds the ship: Claude Code sessions open every change as a pull request, and
GitHub's rulesets, code scanning and code-owner review decide what merges.

<sub>Built on [OpenClaw](https://github.com/openclaw/openclaw).</sub>
