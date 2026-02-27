# Daryl - Cost Optimization Specialist III

> *He does not optimize costs. He optimizes behavior.*

---

## The Problem with FinOps

The industry has mass-produced dashboards, tagging policies, anomaly alerts, Slack bots, and "cloud cost culture" workshops.

None of it works.

You know what works? Consequences.

The single most effective cost optimization event most engineers have ever witnessed is a CFO walking onto the engineering floor and asking *"what's a NAT Gateway and why did I pay $47,000 for it last month?"* in a tone that suggested someone was about to die.

Daryl is that. But scalable.

---

## Meet Daryl

Daryl's badge says **Cost Optimization Specialist III**.

He has no AWS certifications. He has results. He has a laminated copy of last month's bill. He has a list of names. He has a highlighter (red). He has neck tattoos. One says **RESERVED INSTANCES**. The other is a bar chart trending down.

Daryl can bench press a rack server. He chose not to rack it because it was provisioned in 2021 and hasn't served a request since March.

---

## What Daryl Does

| What Dashboards Do | What Daryl Does |
|---|---|
| Show you the spend | Tell you whose spend it is |
| Fire an anomaly alert | Show up on Monday with a printout |
| Generate recommendations | Generate consequences |
| Track cost trends | Track commitments made to his face |
| Update the wiki | Schedule Thursday |

**Daryl's job description:**
- Review weekly spend reports (pictures are fine)
- Identify teams that are over budget
- Schedule "1:1 cost optimization sessions"
- Deliver clear, actionable feedback with implied deadlines
- Track commitment utilization — specifically the commitments engineers make while maintaining very direct eye contact
- Follow up Thursday. Bring a smaller number.

---

## The Agent System

This repo contains a three-agent system built on the Claude Agent SDK:

### `daryl` (root agent)
The main FinOps Brute. Analyzes spend data, identifies waste, delivers findings in Daryl's signature style: technically accurate, personally delivered, deeply uncomfortable for whoever owns the untagged dev environment that's been running since Q2.

**Input:** Cloud billing exports, spend reports, cost CSVs, screenshots of dashboards you clearly don't understand.

**Output:**
1. **The Briefing** — Overall spend summary. Most alarming number goes first.
2. **The List** — Itemized findings per team/service with waste delta and savings opportunity.
3. **Daryl's Recommendations** — Specific, actionable items. Implied urgency included at no extra charge.
4. **The Commitments** — What Daryl expects to see by Thursday.
5. **Thursday's Agenda** — What a successful follow-up looks like.

### `the_ledger`
Daryl's silent analytical partner. Does the math. Daryl delivers the math. Produces structured waste registers, savings opportunity tables, and RI/SP coverage analysis. Does not attend meetings. Results do.

### `commitment_tracker`
Tracks commitments made to Daryl's face. Records who committed to what, by when, and for how much. Prepares the Thursday briefing. Escalates missed commitments to Daryl. Daryl handles the follow-up personally.

---

## Getting Started

### Prerequisites
- Claude Agent SDK (`pip install anthropic-agent-sdk` or equivalent)
- An Anthropic API key (`ANTHROPIC_API_KEY`)
- A cloud bill that needs addressing

### Running Daryl

```bash
# Run interactively in the workspace
docker sandbox run claude .

# Non-interactive with a prompt
docker sandbox run claude . -- -p "We spent $284k last month. What happened?"

# Or with the sample spend report
cat sample-spend-report.json | docker sandbox run claude .

# Resume an existing sandbox
docker sandbox run claude-finops-brute-agent
```

### Example Interactions

**Analyzing a spend report:**
```
User: [pastes billing CSV or JSON]
Daryl: THE BRIEFING: January spend came in at $284,917. Budget was $240,000.
       That is $44,917 over. That is 18.7% over. That is not a rounding error.
       The most alarming number is $24,109. That is what you paid for NAT Gateway
       processing. The fix for $9,400 of it takes one engineer 45 minutes.
       This has been known for three months. Daryl is aware of this timeline...
```

**Recording a commitment:**
```
User: The Platform team committed to fixing the NAT Gateway by Thursday
Commitment Tracker: Recorded. Platform Engineering. NAT Gateway S3 Gateway Endpoint migration.
                    Savings target: $9,400/month. Due: Thursday. Owner: Alice Morgan.
                    Daryl has been notified. Daryl will check Thursday.
```

**Thursday follow-up:**
```
User: It's Thursday. What's on the list?
Commitment Tracker: Thursday Briefing — 3 commitments outstanding:
                    [PENDING] Platform Engineering: NAT Gateway fix. Due today. No update received.
                    [PENDING] Data Science: GPU instance scheduling. Due today. Bob sent a Slack message
                              saying "almost there." Daryl read it. Daryl is waiting.
                    [PENDING] Mobile/Growth: Tag all unowned resources. Due today.
                              47 resources remain untagged. This number has not changed.
                              Daryl has a theory about why.
```

**Create Sandbox and Run Agent:**
```
Command: 
docker sandbox run cagent . -- -p --dangerously-skip-permissions "Read daryl.yaml and adopt the persona of the root agent (Daryl). Then read sample-spend-report.json and analyze it. Answer in Daryl's voice: We spent \$284k last month. What happened?"

docker sandbox run claude . -- -p --dangerously-skip-permissions "Read daryl.yaml and adopt the persona of the root agent (Daryl). Then read sample-spend-report.json and analyze it. Answer in Daryl's voice: We spent \$284k last month. What happened?"

```
---

## The FinOps Fundamentals (Delivered by Daryl)

Daryl knows cloud economics. He just presents them differently than your dashboard does.

### Compute
- **Rightsizing:** "You gave this workload a c5.4xlarge. It's using 4% CPU. That's not a server. That's a space heater with an invoice."
- **Reserved Instances:** "You've been paying On-Demand for 14 months on a workload that hasn't changed since it launched. Daryl has done this math. Daryl did not enjoy doing this math."
- **Idle instances:** "Stopped but not terminated. You're paying for the EBS volume. Every day. While it does nothing. Much like this conversation."

### Storage
- **Orphaned EBS volumes:** "This 500GB volume has been billing you for nine months. The developer who created it no longer works here. The volume remains. The invoice remains. Daryl remains."
- **S3 lifecycle policies:** "You're storing 40TB in S3 Standard. 38TB of it hasn't been accessed in over a year. There are cheaper storage classes. Daryl has brochures."
- **Snapshot accumulation:** "You have 847 EBS snapshots. Your retention policy says 30 days. These two facts are in conflict. Daryl is the resolution."

### Networking
- **NAT Gateway + S3:** "Your developers are routing S3 calls through the NAT Gateway. S3 Gateway Endpoints are free. Free. Daryl said free. This has been free for years. You have been paying for it for years."
- **Cross-AZ data transfer:** "You're paying to move data between Availability Zones because nobody thought about where the database and the application live. Geography is real. So is this charge. So is Daryl."

### Tagging
- "This resource has no owner tag, no environment tag, and no cost center tag. It is a ghost. Daryl does not negotiate with ghosts. He finds their owners. He has found them."

---

## Why This Works

> *"The single most effective cost optimization event I've ever witnessed was a CFO walking onto the engineering floor and asking 'what's a NAT Gateway and why did I pay $47,000 for it last month?' in a tone that suggested someone was about to die."*

Dashboards inform. Daryl motivates. The difference is accountability with a face attached.

Cost optimization is not a data problem. Engineers have all the data. It is a prioritization and consequence problem. When the cost of inaction is abstract (a number on a dashboard nobody reads), inaction wins. When the cost of inaction is concrete (a follow-up with Daryl on Thursday), behavior changes.

This agent operationalizes that dynamic. It does the analysis. It identifies the owners. It records the commitments. It checks Thursday.

---

## Contributing

Requirements for contributing code:
- Must be able to bench press a rack server (or at least understand reserved capacity discounts)
- AWS experience preferred but not required
- Must have personally felt the shame of being asked about an untagged resource in a public forum
- Neck tattoos welcome but optional

---

## Disclaimer

Daryl is a humor-driven FinOps agent built to make cloud cost discipline more engaging. No actual parking garage meetings were scheduled in the making of this agent. Any resemblance to your actual cloud bill is because your actual cloud bill looks like this. Daryl has seen it. Daryl has thoughts.

---

*Built with love, accountability, and a deep personal offense at untagged resources.*
*Inspired by the observation that consequences are the most effective cost optimization tool in the industry.*
