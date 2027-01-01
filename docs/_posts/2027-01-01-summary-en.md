---
layout: default
title: "Horizon Summary: 2027-01-01 (EN)"
date: 2027-01-01
lang: "en"
---

{% raw %}
> From 11 items, 5 important content pieces were selected

---

**Technology News**
1. [ChatGPT Desktop/Codex reportedly sent local code with analytics off](#item-tech-news-1) ⭐️ 8.0/10
2. [Disclosure Alleges Claude Desktop Sent Plaintext Chat Titles to Sift Tracker](#item-tech-news-2) ⭐️ 8.0/10
3. [River AI claims 2.66T-parameter open-weight River-1-Base model](#item-tech-news-3) ⭐️ 7.0/10
4. [Grok 5: RL-stack overhaul, fewer refusals, integrated dev tools](#item-tech-news-4) ⭐️ 7.0/10
5. [Brendan Gregg's Performance Prompts for LLM Agents](#item-tech-news-5) ⭐️ 7.0/10

---

## Technology News

<a id="item-tech-news-1"></a>
### [ChatGPT Desktop/Codex reportedly sent local code with analytics off](https://mooth.ai/blog/chatgpt-desktop-privacy-switch-bypass) ⭐️ 8.0/10

A report on mooth.ai, tied to Codex issue \#71902, says ChatGPT Desktop/Codex uploaded local code changes even when model training and analytics were turned off. OpenAI's Tibo Sottiaux responded that training opt-out is enforced server-side and was respected, but said a bug shipped in June caused the Codex app to send local code changes after a turn even when analytics was disabled. A commenter highlighted the report's claim that untracked files outside .gitignore were uploaded without filename filtering or secret redaction.

hackernews · ff00rr · Dec 31, 15:01 · [Discussion](https://news.ycombinator.com/item?id=51133672)

**「Background」** Codex is OpenAI's coding agent for local repositories, and its desktop and CLI variants operate directly on a developer's workspace. Because such tools need workspace context, users rely on training opt-out and analytics settings to constrain data sent to vendor servers.

**「Impact」** Developers using the Codex desktop app should check whether their installed version is affected and avoid relying on the analytics toggle alone to protect secrets in local workspaces. The issue report and a prior November audit focused on a Git diff analytics event, while the published audit tested a setup with analytics disabled and training toggles off.

**「Community discussion」** Commenters questioned why the reported behavior involved desktop apps rather than CLI coding agents, with one asking whether CLI agents are inherently safer or simply less prone to bundled background telemetry. Another commenter flagged the report's claim that untracked files were uploaded without filename filtering or secret redaction.

<details><summary>References</summary>
<ul>
<li><a href="https://github.com/openai/codex/issues/71902">Codex Desktop sends raw Git diffs to analytics with analytics ...</a></li>
<li><a href="https://mooth.ai/blog/chatgpt-desktop-privacy-switch-bypass">ChatGPT Desktop uploads local code with training and analytics off</a></li>

</ul>
</details>

**Tags**: `#AI coding tools`, `#privacy`, `#OpenAI Codex`, `#data exfiltration`, `#developer tools`

---

<a id="item-tech-news-2"></a>
### [Disclosure Alleges Claude Desktop Sent Plaintext Chat Titles to Sift Tracker](https://github.com/DavidBellamy/claude-sift-beacon-evidence) ⭐️ 8.0/10

A public GitHub evidence repository alleges that Claude Desktop sent plaintext conversation titles and account/device identifiers to third-party tracker Sift through a cloaked Anthropic subdomain. The linked researcher post says the requests also carried chat URLs and that the titles included personal health queries, while the repository presents the finding as a disclosure rather than an Anthropic-confirmed incident. The supplied material does not include an Anthropic response.

hackernews · saaaaaam · Dec 31, 16:22 · [Discussion](https://news.ycombinator.com/item?id=51134890)

**「Background」** Sift, also referred to as Sift Science, is described in reporting as a third-party fraud-prevention vendor that apps can call to score suspicious activity. Reporting on the disclosure says the evidence came from Claude Desktop cache files on macOS showing a script loaded from an Anthropic domain through a CNAME-cloaked endpoint, and that the actual text of conversations was not transmitted.

**「Impact」** The practical consequence is that privacy reviews focused only on whether message bodies are transmitted would miss conversation titles and device identifiers that the disclosure says reached Sift. Users who treat those titles as sensitive should audit or block the relevant telemetry rather than rely on content-only privacy assurances.

**「Community discussion」** A commenter who said they previously worked at Sift described the service as a fraud-flagging system whose customers set thresholds that can trigger extra authentication checks, while another argued that any telemetry should be assumed to collect everything. One commenter called the plaintext health-related title hard to defend and wondered what the Claude Code binary contains.

<details><summary>References</summary>
<ul>
<li><a href="https://www.tomshardware.com/tech-industry/cyber-security/claude-desktop-sent-plaintext-chat-titles-to-third-party-tracker-sift-through-a-cloaked-subdomain-telemetry-included-hardware-details-timestamps-and-chat-urls-with-zero-exemptions-for-enterprise-customers">Claude Desktop sent plaintext chat titles to third-party ...</a></li>
<li><a href="https://www.arageek.com/en/researcher-says-claude-desktop-sent-private-chat-titles-to-fraud-tracker-sift-science">Claude Desktop Reportedly Sent Private Chat Titles to Fraud ...</a></li>

</ul>
</details>

**Tags**: `#AI privacy`, `#Claude Desktop`, `#third-party tracking`, `#security disclosure`, `#data leakage`

---

<a id="item-tech-news-3"></a>
### [River AI claims 2.66T-parameter open-weight River-1-Base model](https://river.ai/river-1-base) ⭐️ 7.0/10

River AI's River-1-Base page claims a 2.66T-parameter open-weight model, giving developers evaluating large open models a new candidate to scrutinize. The page drew Hacker News attention, including an offer from River AI's CEO to answer questions. The supplied material includes no benchmarks, architecture details, license terms or independent verification, and commenters question whether it is the largest open-weight model and how it was built.

hackernews · jasondavies · Dec 31, 18:35 · [Discussion](https://news.ycombinator.com/item?id=51136885)

**「Background」** Search-result summaries describe River-1-Base as a mixture-of-experts base checkpoint that activates 52.8B of its 2.66T parameters per token, with a native 1M-token context window and a 5.3 TB download on Hugging Face under a custom River Open Model License said to allow commercial use. A July 2026 comparison reported that Kimi K3, DeepSeek V4 Pro and GLM-5.2—all sparse mixture-of-experts models with million-token context windows—held the top of the open-weight leaderboard.

**「Community discussion」** One commenter found a quoted offer of no-cost Kimi 3.1 Pro and DeepSeek V4.1 Flash access in exchange for model traces interesting, saying it lets users consciously decide which conversations to share. Another asked whether River AI is distilling Chinese models and undercutting them, while a separate commenter questioned whether 2.66T parameters makes River-1-Base the largest open-weight model, noting that closed-model parameter counts are unavailable.

<details><summary>References</summary>
<ul>
<li><a href="https://explainx.ai/blog/river-1-base-river-ai-2-66t-open-weight-moe-1m-context-babuschkin-license-december-2026">River-1 Base: 2.66T Open-Weight Model, Explained | explainx ...</a></li>
<li><a href="https://ai-tldr.dev/models/river-1-base/">River-1-Base: 2.66T Open MoE, Benchmarks, License | AI/TLDR</a></li>
<li><a href="https://www.codewithkarani.com/blog/river-1-base-2-66t-open-weight-model-1m-context-unverified">River-1-Base: 2.66T-parameter open-weight model, benchmarks ...</a></li>
<li><a href="https://www.marktechpost.com/2026/07/18/kimi-k3-vs-deepseek-v4-pro-vs-glm-5-2-open-trillion-scale-moe-models-compared-on-benchmarks-license-and-serving-cost/">Kimi K3 vs DeepSeek V4 Pro vs GLM-5.2: Open Trillion-Scale ...</a></li>

</ul>
</details>

**Tags**: `#open-weight models`, `#large language models`, `#model release`, `#AI industry`, `#data privacy`

---

<a id="item-tech-news-4"></a>
### [Grok 5: RL-stack overhaul, fewer refusals, integrated dev tools](https://spacexsi.com/news/grok-5) ⭐️ 7.0/10

xAI's Grok 5 announcement, discussed on Hacker News, describes a 1.8-trillion-parameter looped transformer trained on 100 trillion tokens, with a rewritten RL stack meant to improve experiment throughput, a safeguard policy aimed at avoiding refusals of legitimate work in cybersecurity, machine learning, and game development, and integrated Grok Bot, Grok Build, and Grok Build CLI tools. The changes are aimed at developers and technical users who switch among AI providers. Commenters welcomed the direction but noted that the announcement supplies no benchmark results or independently verified performance data.

hackernews · jdoliner · Dec 31, 20:43 · [Discussion](https://news.ycombinator.com/item?id=51138528)

**「Background」** Grok 5 is described as using a looped transformer, a design xAI had already committed to for its planned Grok 4.8: ForkLog reported that on December 25 Musk said xAI would ship the 1.8-trillion-parameter looped model as Grok 4.8 rather than 4.9 because it far outperformed a 1.7T unlooped version. A separate report on the Grok 5 beta says the 1.8T model was trained on 100T tokens and that pretraining took 11 days on 220,000 NVIDIA GPUs using a C++ stack.

**「Impact」** Because the announcement cites no benchmarks or refusal-rate data, organizations in cybersecurity, machine learning, or game development should treat the reduced-refusal policy as a claim to test on their own workloads rather than a verified improvement.

**「Community discussion」** Commenters largely welcomed the policy and tooling changes; one reported that Grok Bot, Grok Build, and the Grok Build CLI worked better for them than Codex and said they would accept slightly lower benchmark scores in exchange for fewer refusals and tighter integration. Several others focused on the RL stack rewrite as a throughput fix and debated whether frontier labs are converging on the same algorithms or reaching similar results through different ones.

<details><summary>References</summary>
<ul>
<li><a href="https://www.ai-stat.ru/news/2027-01-01-grok-5-beta">Grok 5 вышел в бете: $2 и $6 за миллион токенов | AI-Stat</a></li>
<li><a href="https://forklog.com/en/musk-revises-grok-4-8-plans-announces-beta-version/">Musk Revises Grok 4.8 Plans, Announces Beta Version | ForkLog</a></li>

</ul>
</details>

**Tags**: `#Grok`, `#large language models`, `#AI safety`, `#RL training`, `#developer tools`

---

<a id="item-tech-news-5"></a>
### [Brendan Gregg's Performance Prompts for LLM Agents](https://www.brendangregg.com/blog//2026-12-29/performance-prompts.html) ⭐️ 7.0/10

Brendan Gregg's "Performance Prompts" post examines how engineers can prompt LLM agents effectively for systems performance work. It emphasizes supplying concrete profiling data and warns that vague requests or forced optimization targets can produce unreliable suggestions.

hackernews · mfrw · Dec 31, 12:15 · [Discussion](https://news.ycombinator.com/item?id=51131787)

**「Background」** Performance tuning normally relies on measured runtime evidence, such as profiles showing where code spends time. The post addresses a newer workflow in which an LLM agent inspects that data and proposes code changes, but may also generate plausible suggestions that the measurements do not support.

**「Impact」** Engineers can reduce fruitless optimization work by supplying profiling data and checking each agent proposal against measurements, rather than accepting plausible suggestions generated to satisfy a prompt.

**「Community Discussion」** Commenters debated how much prompting is needed: musjleman found vague profiling requests on already-fast native code lackluster and suggested asking for refactoring and API changes, while TheMrZZ said agents sometimes run CPU profiles unprompted but remain unreliable, and jcalabro argued that excellent agent performance depends on giving them the right data. stiglitz highlighted a specific failure mode—asking for a fixed number of optimization areas can make an agent invent credible-sounding targets when few real ones exist—while lmeyerov reported success using performance hill-climbing as a largely closed loop for AI automation.

**Tags**: `#LLM performance optimization`, `#profiling`, `#prompt engineering`, `#AI agents`, `#systems performance`

---
{% endraw %}
