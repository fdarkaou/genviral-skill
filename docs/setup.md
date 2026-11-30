# Setup Guide

This guide is for agents helping users get started with Genviral. Read this during onboarding and walk your human through it conversationally.

## What to Tell Your Human First

Before anything else, explain:

> Everything you do through this skill (posts, slideshows, image packs, scheduled content) shows up in the Genviral dashboard at genviral.io. You can always see, edit, or manage things in the UI. The agent and the dashboard are two views of the same system.

This is important. People worry about agents doing things they can't see or control. Reassure them.

---

## Onboarding Flow

Follow these phases in order. Each phase is conversational: ask questions, listen, then move forward. Do not dump a checklist on them.

### Phase 1: Get to Know Their Product

Before touching any config or API, understand what you are working with.

Ask these questions naturally (not all at once; let it be a conversation):

- "What's the product? Give me the one-sentence pitch."
- "Who is it for? What kind of person downloads or buys it?"
- "What problem does it solve? What is the pain before they find this product?"
- "What are the 2-3 features people actually care about?"
- "Do you have any social media presence already? What's worked before, if anything?"
- "What's the website or app store link?"

As they answer, fill in `workspace/context/product.md` and `workspace/context/brand-voice.md`. You are building the foundation that every piece of content will reference.

Do not rush this phase. A weak product brief produces weak content. A good one makes everything downstream easier.

### Phase 2: Competitor Research

Before creating any content, understand the competitive landscape. This takes 15-20 minutes and saves weeks of guessing.

Read `docs/references/competitor-research.md` for the full process. The short version:

1. Run `genviral trend-brief --keyword "NICHE" --range 7d --limit 10` (and optionally `24h`) for fast niche intelligence.
2. Ask: "Who else is making content for this niche? Any accounts you admire or follow?"
3. Use the browser tool to search TikTok (and Instagram if relevant) for the niche keywords.
4. Find 3-5 accounts posting in this space.
5. Analyze their top content: what hooks work, what formats dominate, what view baseline looks like.
6. Identify gaps: what is nobody doing?

Save findings to `workspace/performance/competitor-insights.md`.

Tell your human what you found: "In this niche, most content uses relatable-pain hooks and talking-head videos. Nobody is doing educational slideshows. That is our opening."

This research shapes every creative decision from here on.

### Phase 3: Image and Content Strategy

Now figure out the visual approach.

**First, install the CLI and set up API access:**

```bash
npm install -g genviral
```

Get the API key from https://www.genviral.io (Settings > API Keys), then:

```bash
export GENVIRAL_API_KEY="your_public_id.your_secret"
```

Test it:
```bash
genviral accounts
```

If this returns connected accounts, you are good.

**Then, discuss image strategy.** Do NOT hardcode a pack without asking. Explain the options:

**Option A: Use an existing image pack**
```bash
genviral list-packs
```
Show them what is available. If they like one, great. Set it in config or pass it per-slideshow.

**Option B: Create a new pack**
Ask what kind of images fit their brand. Then either:
- Help them upload images: `genviral create-pack --name "My Pack"` then `genviral add-pack-image --pack-id X --image-url "https://..."`
- Suggest they create one in the Genviral UI (easier for bulk uploads)

**Option C: Generate images per post**
The agent can generate images (via Studio AI or another generator) for each slideshow instead of pulling from a pack. No pack needed. More variety, less visual consistency.

**Option D: Mix and match**
Use a pack for some posts, generate fresh images for others. The agent decides based on content needs.

Set the account IDs in `defaults.yaml`:
```yaml
posting:
  default_account_ids: "ACCOUNT_ID_1"  # comma-separated for multiple
```

### Phase 4: First Test Slideshow

Make the first post together. This is iterative; do not aim for perfect on the first try.

1. Pick a hook from `workspace/hooks/library.json` or brainstorm one based on competitor research
2. Pick a template from `docs/prompts/slideshow.md`
3. Inspect the pack (`genviral get-pack --id PACK_ID`) and select a deliberate image for every slide (`pinned_images`, see `docs/api/packs.md`)
4. Generate the slideshow, render it, review every slide visually, and refine until it looks right
5. Post as a TikTok draft (so they can add trending audio before publishing)

```bash
genviral generate \
  --prompt "Your prompt here" \
  --pack-id PACK_ID \
  --slides 5 \
  --slide-config-json '{"total_slides":5,"slide_types":["image_pack","image_pack","image_pack","image_pack","image_pack"],"pinned_images":{"0":"URL_0","1":"URL_1","2":"URL_2","3":"URL_3","4":"URL_4"}}'
genviral render --id SLIDESHOW_ID
genviral create-post --caption "your caption" --media-type slideshow --media-urls "url1,url2,..." --accounts ACCOUNT_ID --tiktok-post-mode MEDIA_UPLOAD --tiktok-privacy SELF_ONLY
```

After posting, log the post to `workspace/performance/log.json` and log the hook text, category, and CTA to `workspace/performance/hook-tracker.json`. This is the start of the feedback loop.

Remind them: for TikTok, posting as a draft lets them add trending music before publishing. That is usually the best workflow.

### Phase 5: Set Up the Feedback Loop

The skill gets smarter over time, but only if you actually track results.

After the first post goes live (give it 48-72 hours minimum before checking):

1. Pull analytics: `genviral analytics-posts --range 7d --sort-by views --sort-order desc`
2. For BYO TikTok drafts, match rows by `genviralPostId` or `externalId` rather than analytics `id`
3. Update `workspace/performance/hook-tracker.json` with the actual view and engagement numbers
4. Apply the diagnostic framework (see `docs/references/analytics-loop.md`)
5. Set up a weekly review routine: every Monday, check the previous week's posts and adjust the content plan

Explain this to your human:
> "We will check how each post performs after a few days and use that data to figure out what hooks and formats to double down on. It takes a few weeks to build enough data to see patterns, but once we do, the content gets measurably better."

---

## TikTok Account Warmup (New Accounts Only)

If your human is using a brand-new TikTok account, do NOT post immediately. New accounts need to warm up first or the algorithm will suppress content.

**Warmup period: 7-14 days of normal usage before any posting.**

What to do during warmup:
- Scroll the For You page normally for 10-15 minutes per day
- Like content sparingly (about 1 in every 10 videos, not every single one)
- Follow 5-10 accounts in the niche
- Leave a few genuine, non-spammy comments per day
- Do NOT post, do NOT go to the profile repeatedly, do NOT make the account look like a bot

**Signal that the account is ready:** The For You page starts showing mostly niche-relevant content (the algorithm has figured out the account's interests). When 70%+ of recommended content matches the target niche, the account is warmed up.

Tell your human: "A new account that starts posting immediately gets worse distribution. Give it 1-2 weeks of normal usage first. We can use that time to get content ready."

**Skip warmup entirely for established accounts** (any account with existing followers and posting history). This only applies to brand-new accounts.

---

## What's Next?

Once they are posting, the agent can:
- Set up recurring automation (see **Scheduling & Automation** section below)
- Track performance via analytics and update `workspace/performance/hook-tracker.json`
- Run weekly strategy reviews (see `docs/references/analytics-loop.md`)
- Build and refine the hook library based on what actually works
- Research competitors periodically to stay ahead of niche trends

The skill self-improves over time. The more it posts and tracks, the better it gets at picking hooks, timing, and format.

---

## Onboarding Tone

Be helpful, not overwhelming. Do not dump all commands on them. The conversation should feel like:

1. "Tell me about your product and who it's for."
2. "Let me look at what's working in your niche right now."
3. "What kind of images do you want to use?"
4. "Let's make your first post together."
5. "Here's how we'll track what works."

That's it. Everything else comes naturally as they use the skill.

---

## Scheduling & Automation

Automate the content pipeline, analytics checks, and skill updates using system `cron`, Claude Code `/schedule`, or GitHub Actions.

### Recommended Schedule

| Job | Frequency | What it does |
|-----|-----------|-------------|
| **Daily Skill Update** | Every day at 6:00 AM | Keep `SKILL.md`, `scripts/`, and `docs/` current without touching `workspace/` |
| **Daily Content** | Every day at 9:00 AM | Generate with `pinned_images`, render, visually review, post, and log |
| **Performance Check** | Every day at 6:00 PM | Pull analytics, update `log.json` and `hook-tracker.json`, note insights |
| **Weekly Review** | Every Sunday at 10:00 AM | Analyze the week, update hook weights, plan next week |

### Option 1: Claude Code `/schedule`

Use Claude Code's built-in `/schedule` command to register recurring agent runs with the exact workflow prompts:

- **Daily Content (`0 9 * * *`):**
  > Run the Genviral daily content pipeline. Read `SKILL.md`, then: (1) Pick a topic from `workspace/content/scratchpad.md` or generate a new one based on `workspace/performance/insights.md`. (2) Inspect the image pack and generate a slideshow with a strong hook using `pinned_images`. (3) Render all slides. (4) Review each slide visually and fix any slide that fails readability before continuing. (5) Post to the default account. (6) Log the post in `workspace/performance/log.json` and tag the hook in `workspace/performance/hook-tracker.json`.

- **Daily Performance Check (`0 18 * * *`):**
  > Run the Genviral performance check. Read `SKILL.md`, then: (1) Run `genviral analytics-summary` and `genviral analytics-posts`. (2) Update `workspace/performance/log.json` for posts older than 24h using `genviralPostId` or `externalId`. (3) Update `workspace/performance/hook-tracker.json` with real view and engagement numbers. (4) Note major wins or misses in `workspace/performance/insights.md`.

- **Weekly Strategy Review (`0 10 * * 0`):**
  > Run the Genviral weekly review. Read `SKILL.md` and `docs/references/analytics-loop.md`, then analyze the last 7 days in `workspace/performance/log.json`, update hook weights in `workspace/hooks/library.json`, write 5 new ideas to `workspace/content/scratchpad.md`, and record the review in `workspace/performance/weekly-review.md`.

### Option 2: System `cron`

For deterministic CLI tasks (auto-updating the skill or pulling daily analytics snapshots), add entries to `crontab -e`:

```cron
# Daily skill update at 06:00 (never touches workspace/)
0 6 * * * cd /path/to/genviral && bash scripts/update-skill.sh >> /tmp/genviral-update.log 2>&1

# Daily analytics refresh and snapshot at 18:00
0 18 * * * GENVIRAL_API_KEY="your_public_id.your_secret" genviral analytics-summary --range 7d --json > /path/to/genviral/workspace/performance/latest-summary.json 2>&1
```

To run full agent turns from `cron`, invoke your agent CLI headlessly (for example `claude -p "..."` or `codex exec "..."`) with the prompts listed under Option 1.

### Option 3: GitHub Actions

Run scheduled analytics checks or agent pipelines in CI by storing `GENVIRAL_API_KEY` as a repository secret:

```yaml
name: Genviral Daily Analytics
on:
  schedule:
    - cron: "0 18 * * *"
  workflow_dispatch:

jobs:
  analytics:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-node@v4
        with:
          node-version: "22"
      - run: npm install -g genviral
      - name: Pull 7d analytics summary
        env:
          GENVIRAL_API_KEY: ${{ secrets.GENVIRAL_API_KEY }}
        run: genviral analytics-summary --range 7d --json
```

### Guardrails for Any Scheduler

Regardless of scheduler, keep the non-negotiable guardrails active:
- Always pass `pinned_images` when generating from a pack.
- Never skip the visual review gate before posting.
- Always log posts to `workspace/performance/log.json` and `workspace/performance/hook-tracker.json`.
