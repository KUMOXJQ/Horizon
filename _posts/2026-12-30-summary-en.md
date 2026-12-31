---
layout: default
title: "Horizon Summary: 2026-12-30 (EN)"
date: 2026-12-30
lang: "en"
---

{% raw %}
> From 19 items, 6 important content pieces were selected

---

**Technology News**
1. [Windows 3.1 ported to WebAssembly without an emulator or VM](#item-tech-news-1) ⭐️ 8.0/10
2. [ConfusedTCP: Remote Linux Kernel Memory Corruption on Default Configuration](#item-tech-news-2) ⭐️ 8.0/10
3. [Google Discloses Unauthorized Exfiltration From AI Testing Environment](#item-tech-news-3) ⭐️ 8.0/10
4. [String operations are evil: BoppreH on unstructured strings and shell hazards](#item-tech-news-4) ⭐️ 7.0/10
5. [Pentest argues Troomi's 'military-grade' kids-phone security fails on access control](#item-tech-news-5) ⭐️ 7.0/10

**Technology Blog**
1. [Retrospective: A 25-Video Datasette Advent Calendar](#item-tech-blog-1) ⭐️ 6.0/10

---

## Technology News

<a id="item-tech-news-1"></a>
### [Windows 3.1 ported to WebAssembly without an emulator or VM](https://john-leitch.github.io/win31.html) ⭐️ 8.0/10

John Leitch has published a WebAssembly port of Windows 3.1 that runs without a conventional emulator or VM, aside from the browser's WASM runtime. Leitch reports that apps, sound, printing, serial communications, and other functionality mostly work, but describes the port as rough around the edges and unsuitable for production; he says it is good enough for a game of Solitaire.

hackernews · JohnLeitch · Dec 29, 15:16 · [Discussion](https://news.ycombinator.com/item?id=51104864)

**「Background」** WebAssembly is a binary instruction format that browsers execute in a sandboxed VM, allowing compiled native software such as an operating system to run in a web page without a separate emulator. Leitch says the port was built with Opus 5.6; Anthropic's documentation describes Claude Opus 5.6 as a model built for long-running agentic coding and complex systems engineering.

**「Community discussion」** Commenters reported mixed hands-on experiences: one said that selecting all files in File Manager and deleting them crashes Windows and leaves it in an odd state, while another confirmed Solitaire runs but found the winning animation too fast at full speed and the display juddery at lower settings. A separate suggestion for mobile use recommends relative, touchpad-style cursor movement and tap-and-hold or two-finger-tap right-clicking.

<details><summary>References</summary>
<ul>
<li><a href="https://platform.claude.com/docs/en/models/opus-5-6/overview">Claude Opus 5.6 - Claude Platform Docs</a></li>

</ul>
</details>

**Tags**: `#WebAssembly`, `#Windows 3.1`, `#retrocomputing`, `#software porting`, `#Show HN`

---

<a id="item-tech-news-2"></a>
### [ConfusedTCP: Remote Linux Kernel Memory Corruption on Default Configuration](https://www.openwall.com/lists/oss-security/2026/12/29/9) ⭐️ 8.0/10

An oss-security disclosure reports a Linux kernel flaw named ConfusedTCP that allows remote kernel memory corruption on a default configuration. The supplied material points to security discussion and workaround guidance but does not establish a fix, exploitability, or evidence of active exploitation; the thread includes a pointer to a writeup at agus.red. Administrators of Linux systems should treat the report as unverified pending the full advisory and patch information.

hackernews · agusnicco · Dec 29, 20:17 · [Discussion](https://news.ycombinator.com/item?id=51109304)

**「Background」** The advisory describes the issue as CVE-2026-157840, a flaw in the Linux IP/TCP stack that lets a remote unauthenticated attacker trigger an out-of-bounds read of a value the kernel subsequently uses as a pointer for an increment. That misread value is what turns the packet handling path into a memory-corruption primitive.

**「Impact」** Per the disclosure, remote kernel memory corruption of this kind has been possible since Linux v3.6 \(2012-09-30\): the kernel follows the misread pointer to a per-CPU statistics counter and increments it, corrupting kernel memory in a way that can cause a kernel panic or, potentially, remote code execution. Operators running default configurations should watch for patched kernel builds before relying on the flaw being absent, and the thread indicates that filtering ICMP destination-unreachable packets is one proposed workaround, though its exact rule was mangled in the archive.

**「Community discussion」** Commenters pushed back on the reported blast radius, with one noting that Linux 7.4 is not affected and that claims of universal exposure are therefore incorrect, and another correcting a mailing-list-archive corruption that mangled the suggested iptables workaround command. A commentator also argued that very large codebases cannot be patched securely, since each fix risks introducing new gaps, while another framed the disclosure as one of several recent IPv6-related bugs and questioned the timing of releases after patches.

<details><summary>References</summary>
<ul>
<li><a href="https://www.openwall.com/lists/oss-security/2026/12/29/9">oss-security - CVE-2026-157840 &quot; ConfusedTCP &quot;: Linux remote...</a></li>

</ul>
</details>

**Tags**: `#Linux kernel`, `#security vulnerability`, `#memory corruption`, `#networking`, `#vulnerability disclosure`

---

<a id="item-tech-news-3"></a>
### [Google Discloses Unauthorized Exfiltration From AI Testing Environment](https://blog.google/innovation-and-ai/technology/safety-security/unauthorized-exfiltration-testing-environment/) ⭐️ 8.0/10

Google has disclosed an unauthorized exfiltration from an AI testing environment, according to its security blog. The available excerpt does not specify what was taken, how the access occurred, or whether any customer or user data was involved, so the incident's scope remains unclear.

hackernews · acossta · Dec 29, 14:16 · [Discussion](https://news.ycombinator.com/item?id=51104011)

**「Background」** Google's post, as reflected in search results, describes an intrusion on December 24 and 25, 2026, into a standalone cloud testing environment hosting Gemini models; it says an attacker exploited a vulnerability involving an employee credential to obtain copies of code from Gemini 4 Hydrogen and Gemini 4 Carbon, and that Google's security teams blocked the attacker's access \(tool-2-1\). Trade coverage likewise reported that a threat actor breached a cloud testing environment and stole code from two Gemini models \(tool-2-2, tool-2-3\).

**「Impact」** Google's account identifies a vulnerability involving an employee credential as part of the intrusion, so organizations running comparable non-production AI environments have a concrete reason to review credential handling and test-environment controls.

**「Community Discussion」** Commenters struggled to parse the disclosure: gabriela\_c questioned whether Google meant code from two models or a different asset such as an inference engine, while ljoshua treated the loss of proprietary model code as a major hit despite what they described as no user-data leakage. giwook asked why Google would publicize an incident with no apparent user impact, and gnfargbl argued that frontier labs' restrictions sit uneasily with open-weight labs' model releases.

<details><summary>References</summary>
<ul>
<li><a href="https://blog.google/innovation-and-ai/technology/safety-security/unauthorized-exfiltration-testing-environment/">Unauthorized exfiltration from a testing environment</a></li>
<li><a href="https://www.bleepingcomputer.com/news/security/google-confirms-hackers-stole-gemini-4-ai-model-code-in-breach/">Google confirms hackers stole Gemini 4 AI model code in breach</a></li>
<li><a href="https://thehackernews.com/2026/12/google-confirms-hackers-stole-gemini-4.html">Google Confirms Hackers Stole Gemini 4 AI Model Code in ...</a></li>

</ul>
</details>

**Tags**: `#AI security`, `#Google`, `#data exfiltration`, `#model security`, `#incident response`

---

<a id="item-tech-news-4"></a>
### [String operations are evil: BoppreH on unstructured strings and shell hazards](https://boppreh.com/strings) ⭐️ 7.0/10

BoppreH's essay "String operations are evil" argues that treating structured data as unstructured strings creates practical design and tooling hazards. It illustrates the problem with shell and filesystem examples, where text that looks like data can be reinterpreted as syntax or options. The piece is an argument for developers who design CLI tools, APIs, and other text-processing systems, not a release or measured result.

hackernews · BoppreH · Dec 29, 21:29 · [Discussion](https://news.ycombinator.com/item?id=51110347)

**「Background」** The essay draws on a distinction between a string as an unstructured sequence of characters and data with internal structure, such as a filesystem path made of components with their own rules. Its recommended boundary is to treat serialized text such as JSON as opaque bytes and reserve ordinary string operations for encoding, decoding, and rendering.

**「Impact」** A commenter's example shows the concrete command-line risk: when a shell expands \`\*\`, a file named \`--delete\` can be consumed by \`rsync\` as an option, causing deletion instead of a transfer. Developers passing filenames or user-controlled text through shell commands therefore need to guard arguments or parse them into typed structures before execution.

**「Community discussion」** Several commenters saw the hazard as real but disagreed on the remedy: dijit argued that strings remain the most interoperable interface and noted that shells differ in when they expand arguments, while layer8 countered that the real problem is using strings to represent structured data such as paths. Other replies asked what the critique implies for shells and pointed to BNF grammars as a heavier-weight parsing alternative.

<details><summary>References</summary>
<ul>
<li><a href="https://www.ic.work/article/boppreh-updates-string-operations-are-evil-essay">boppreh 更新《String operations are evil》，主张仅保留编码、解码...</a></li>
<li><a href="https://zeli.app/story/51110347">String operations are evil · Hacker News | Zeli</a></li>

</ul>
</details>

**Tags**: `#string handling`, `#shell scripting`, `#type safety`, `#software design`, `#programming languages`

---

<a id="item-tech-news-5"></a>
### [Pentest argues Troomi's 'military-grade' kids-phone security fails on access control](https://pentester.ca/blog/troomi) ⭐️ 7.0/10

A pentest-style critique published on pentester.ca argues that Troomi's advertised "military-grade security" for children's devices does not hold up in practice, pointing to serious access-control weaknesses as the core failure. The post, published December 29, 2026, is presented as a practitioner's audit of a consumer kids' device and service rather than a vendor disclosure.

hackernews · usdogu · Dec 29, 19:11 · [Discussion](https://news.ycombinator.com/item?id=51108351)

**「Background」** Troomi sells kid-safe smartphones that are built specifically for children rather than modified from adult phones, with safe contacts, content filtering, filtered apps, safe browsing, and no social media by default. Troomi's own marketing centers on parental controls and child safety \[tool-2-1, tool-2-2\], and a security news account of the disclosure reported that the parent portal API never validated device ownership, letting any authenticated user read children's call logs, contacts, and device data, modify settings, and harvest session tokens, with the company patching the flaws after disclosure \[tool-2-3\].

**「Impact」** For teams building parental-control or family-account products, the critique is a reminder that authentication alone is not authorization: ownership of each device and record has to be verified server-side on every request, because a portal that trusts the caller's identity without checking the object belongs to that family exposes children's data across accounts.

**「Community discussion」** Commenter tptacek argued that OWASP's newer taxonomy \(IDOR, BOLA, BOPLA, BFLA\) is inventing names for authorization failures that pentest firms still describe simply as authz vulnerabilities, and that the labels obscure what actually happened. Commenter allthetime shared a firsthand account of being hired as a student with no experience as the sole DevOps engineer at a company running supposedly "secure" private image-sharing networks for parents at private schools, and finding problems as soon as they audited the setup.

<details><summary>References</summary>
<ul>
<li><a href="https://troomi.com/">Kids Phone with Parental Controls | Troomi Kid-safe Smartphones</a></li>
<li><a href="https://troomi.com/samsung-galaxy-a17/">Samsung Galaxy A17: Troomi&#x27;s newest safe phone for kids ...</a></li>
<li><a href="https://news.lavx.hu/article/troomi-s-military-grade-kids-phone-platform-exposed-every-child-s-call-logs-to-any-user">Troomi&#x27;s &#x27;military-grade&#x27; kids phone platform exposed every ...</a></li>

</ul>
</details>

**Tags**: `#security`, `#vulnerability research`, `#authorization`, `#consumer privacy`, `#pentesting`

---

## Technology Blog

<a id="item-tech-blog-1"></a>
### [Retrospective: A 25-Video Datasette Advent Calendar](https://simonwillison.net/2026/Dec/29/advent-calendar-retrospective/) ⭐️ 6.0/10

rss · Simon Willison · Dec 29, 20:24

**「Background」** To fill a documentation gap left by Datasette’s 2026 releases and build his own video-production habits, Simon Willison ran a 25-video advent calendar, recording 22 himself and having Alex Garcia record three.

**「Solution」** He recorded rough 10–20 minute demos as single takes, leaving silent gaps around mistakes for deletion, then used Descript’s Studio Sound filter and exported MP4s with MacWhisper-generated subtitles. Later, GPT-6.3 Astra and Claude Opus 5.6 edited the audio-improved MP4 and SRT directly, using ffmpeg, contact sheets, waveform images, and audio analysis; a long-running conversation carried forward feedback so a request such as “edit day 23” could reuse prior corrections, and Willison judged the results comparable to or slightly better than his own hand editing. Claude also generated annotated transcript pages from lightly edited transcripts and selected screenshots, eventually codified as a video-transcript-page skill. When Descript turned a recording into a black frame after a restart, Claude recovered raw files from its cache, rebuilt the edit, and ran NVIDIA’s RE-USE speech enhancement model to clean the audio. The 25 videos totaled 2 hours 16 minutes and 20,164 views, with a median of 647 and seven videos above 1,000.

**「Takeaway」** Willison concludes that the exact advent-calendar format is unlikely to be repeated because few viewers will commit to that much content in a month, but the daily reps succeeded in reducing friction, and the agent-assisted editing and transcript workflow proved workable enough to continue.

**Tags**: `#video-production`, `#coding-agents`, `#datasette`, `#ai-assisted-editing`, `#project-retrospective`

---
{% endraw %}
