---
layout: default
title: "Horizon Summary: 2027-01-01 (ZH)"
date: 2027-01-01
lang: "zh"
---

{% raw %}
> 从 11 条内容中筛选出 5 条重要资讯。

---

**科技新闻**
1. [Codex 桌面版被指在关闭分析与训练后上传本地代码](#item-tech-news-1) ⭐️ 8.0/10
2. [Claude Desktop 被指向 Sift 发送明文聊天标题](#item-tech-news-2) ⭐️ 8.0/10
3. [River-1-Base：River AI 的 2.66T 参数开放权重模型](#item-tech-news-3) ⭐️ 7.0/10
4. [Grok 5 公布训练栈改进并减少误拒](#item-tech-news-4) ⭐️ 7.0/10
5. [Brendan Gregg 谈 LLM 性能调优提示词](#item-tech-news-5) ⭐️ 7.0/10

---

## 科技新闻

<a id="item-tech-news-1"></a>
### [Codex 桌面版被指在关闭分析与训练后上传本地代码](https://mooth.ai/blog/chatgpt-desktop-privacy-switch-bypass) ⭐️ 8.0/10

一篇报告称，OpenAI Codex 桌面应用即使用户关闭模型训练、并把产品分析设为关闭，仍会在编码回合结束后把本地代码变更发送到 OpenAI 服务器。报道称，上传内容包含 .gitignore 之外的未跟踪文件，测试示例包括 .env.local 等合成文件，且没有进行文件名过滤或密钥脱敏。OpenAI 的 Tibo Sottiaux 回应说，训练偏好由服务端强制执行，本次也得到遵守；但他确认 Codex 应用中存在一个 6 月引入的 bug，导致本地代码变更在分析关闭时仍被发送。

hackernews · ff00rr · 12月31日 15:01 · [社区讨论](https://news.ycombinator.com/item?id=51133672)

**「背景」** Codex 桌面应用在本地工作区执行编码任务，并把相关上下文发送给 OpenAI 的模型；账户设置中另有两类开关，分别控制是否允许用数据训练模型，以及是否启用产品分析。理解此次问题的关键，是区分模型推理所需的代码传输与训练、分析这两类可选数据用途。

**「影响」** 对使用 Codex 桌面版的开发者而言，最直接的风险是工作区里本应留在本地的未跟踪文件——例如 .env.local——可能进入上传内容且未被过滤或脱敏；团队应检查这些环境中是否存有密钥，必要时轮换凭据，并把敏感文件移出项目目录。

**「社区讨论」** 评论中，amluto 将上传 .gitignore 之外的未跟踪文件且不做文件名过滤或密钥脱敏称为“很糟糕”的问题；otsaloma 则追问为何类似问题似乎集中在桌面应用、CLI 编码代理是否因此更安全，讨论并未给出定论。

<details><summary>参考链接</summary>
<ul>
<li><a href="https://blog.gridinsoft.com/codex-sent-code-analytics-off/">OpenAI Confirms Codex Sent Code With Analytics Off</a></li>
<li><a href="https://mooth.ai/blog/chatgpt-desktop-privacy-switch-bypass">ChatGPT Desktop uploads local code with training and analytics off</a></li>

</ul>
</details>

**标签**: `#AI coding tools`, `#privacy`, `#OpenAI Codex`, `#data exfiltration`, `#developer tools`

---

<a id="item-tech-news-2"></a>
### [Claude Desktop 被指向 Sift 发送明文聊天标题](https://github.com/DavidBellamy/claude-sift-beacon-evidence) ⭐️ 8.0/10

一份 12 月 31 日公开的披露称，研究者从 macOS 本地缓存发现，Claude Desktop 通过看似属于 Anthropic 的子域 s-cdn.anthropic.com 加载第三方追踪器 Sift，并在数百次后台请求中向其发送了明文私人聊天标题、Claude 账户 ID、具体聊天 URL 和详细的设备硬件指纹。披露称，这些标题包含个人健康查询等私人内容。该发现来自研究者公布的记录，尚未得到 Anthropic 确认或独立验证，披露也未说明受影响版本和修复状态。

hackernews · saaaaaam · 12月31日 16:22 · [社区讨论](https://news.ycombinator.com/item?id=51134890)

**「背景」** Sift（原 Sift Science）是一家第三方欺诈检测与风控服务商。据相关报道，Claude Desktop 通过 s-cdn.anthropic.com 加载一个脚本，而该端点采用 CNAME 伪装，使其在请求中呈现为 Anthropic 域名；研究者的缓存记录正是用来追踪这条链路。

**「影响」** 使用 macOS 版 Claude Desktop 的用户可以检查本地缓存中是否存在发往 s-cdn.anthropic.com 的请求；由于披露没有给出受影响版本、关闭方式或修复状态，管理员目前无法仅凭该报告确定需要排查的范围。

**「社区讨论」** 一名自称曾在 Sift 工作的评论者称，Sift 类服务会让客户设定欺诈标记阈值，触发后可能追加身份验证，但他明确表示不偏袒争议双方。r\_lee 质疑在追踪器被伪装的情况下这种行为难以辩护，并担心 Claude Code 二进制中也可能存在类似逻辑；matltc 则主张只要存在遥测，就应假定所有数据都会被收集。

<details><summary>参考链接</summary>
<ul>
<li><a href="https://www.tomshardware.com/tech-industry/cyber-security/claude-desktop-sent-plaintext-chat-titles-to-third-party-tracker-sift-through-a-cloaked-subdomain-telemetry-included-hardware-details-timestamps-and-chat-urls-with-zero-exemptions-for-enterprise-customers">Claude Desktop sent plaintext chat titles to third-party ...</a></li>
<li><a href="https://www.arageek.com/en/researcher-says-claude-desktop-sent-private-chat-titles-to-fraud-tracker-sift-science">Claude Desktop Reportedly Sent Private Chat Titles to Fraud ...</a></li>

</ul>
</details>

**标签**: `#AI privacy`, `#Claude Desktop`, `#third-party tracking`, `#security disclosure`, `#data leakage`

---

<a id="item-tech-news-3"></a>
### [River-1-Base：River AI 的 2.66T 参数开放权重模型](https://river.ai/river-1-base) ⭐️ 7.0/10

River AI 推出名为 River-1-Base 的开放权重模型，宣称参数规模达 2.66 万亿，公司在 Hacker News 上由 CEO 亲自回应提问。所给材料中没有基准测试结果、模型架构或许可条款，因此规模声称与权重开放程度都尚未得到独立证实。评论区的核心疑问集中在两处：它是否真的是目前最大的开放权重模型，以及它与现有中国模型之间是否存在蒸馏或价格竞争关系。

hackernews · jasondavies · 12月31日 18:35 · [社区讨论](https://news.ycombinator.com/item?id=51136885)

**「背景」** 据第三方报道，River-1-Base 是稀疏混合专家（MoE）结构的预训练基座模型：总参数 2.66T、每 token 激活约 52.8B，原生上下文约 100 万 token，训练数据量为 15.42T token，权重以约 5.3TB 的 checkpoint 形式放在 Hugging Face，采用自定的 River Open Model License，并允许商用；River AI 由 xAI 联合创始人 Igor Babuschkin 创办。在此之前，开放权重的万亿级稀疏 MoE 赛道主要由中国实验室占据，例如 Moonshot AI 的 Kimi K3、DeepSeek V4 Pro 和 Zhipu AI 的 GLM-5.2，它们同样配备百万 token 级上下文，这也解释了评论区为何追问“是否最大”。

**「实际影响」** 对希望自行部署的团队而言，2.66T 参数意味着远超常规工作站的存储与推理门槛，下载前应先核实实际权重体积、可用的量化或低精度版本，以及自定许可下的商用与再分发条件。评论中“趁现在能下载就赶紧下载”的说法反映的是对访问条件可能收紧的担忧，并非已确认的政策变化。

**「社区讨论」** 用户 simonw 表示没见过接近 2.66T 的其他模型，并询问这是否是当前最大的开放权重模型；flowerlad 则质疑 River AI 是否在蒸馏中国模型后反过来低价竞争。knhash 认为，“免费使用 Kimi 3.1 Pro 与 DeepSeek V4.1 Flash、代价是共享调用 trace”的方案可以接受，因为这让使用者能自己决定交出哪些对话；potsandpans 则建议尽快下载权重，以免日后需要提交生物识别数据。以上均为个人判断或推测，材料中没有任何一方给出证据，也不存在共识。

<details><summary>参考链接</summary>
<ul>
<li><a href="https://explainx.ai/blog/river-1-base-river-ai-2-66t-open-weight-moe-1m-context-babuschkin-license-december-2026">River-1 Base: 2.66T Open-Weight Model, Explained | explainx ...</a></li>
<li><a href="https://ai-tldr.dev/models/river-1-base/">River-1-Base: 2.66T Open MoE, Benchmarks, License | AI/TLDR</a></li>
<li><a href="https://www.codewithkarani.com/blog/river-1-base-2-66t-open-weight-model-1m-context-unverified">River-1-Base: 2.66T-parameter open-weight model, benchmarks ...</a></li>
<li><a href="https://www.marktechpost.com/2026/07/18/kimi-k3-vs-deepseek-v4-pro-vs-glm-5-2-open-trillion-scale-moe-models-compared-on-benchmarks-license-and-serving-cost/">Kimi K3 vs DeepSeek V4 Pro vs GLM-5.2: Open Trillion-Scale ...</a></li>

</ul>
</details>

**标签**: `#open-weight models`, `#large language models`, `#model release`, `#AI industry`, `#data privacy`

---

<a id="item-tech-news-4"></a>
### [Grok 5 公布训练栈改进并减少误拒](https://spacexsi.com/news/grok-5) ⭐️ 7.0/10

Hacker News 上关于 Grok 5 公告的讨论聚焦三点：重写强化学习训练栈、减少对网络安全、机器学习、游戏开发、生物医学研究等正当工作的误拒，以及把 Grok Bot、Grok Build 和 Grok Build CLI 等开发工具整合起来。评论者引用的公告称，Grok 5 是 1.8 万亿参数的循环 Transformer，使用 100 万亿 token 训练；现有材料没有提供基准分数或独立验证。对这些专业用户而言，直接变化是更少误拒和更集中的工具链，但训练效果和拒绝边界仍只能按公告与社区体验理解。

hackernews · jdoliner · 12月31日 20:43 · [社区讨论](https://news.ycombinator.com/item?id=51138528)

**「背景」** 循环 Transformer 通过重复使用同一组层来增加有效计算量，是这次公告被讨论的架构基础；强化学习训练栈则决定后训练实验的迭代速度。此前 xAI 曾宣布把 1.8 万亿参数的循环模型用于 Grok 4.8（最初计划为 4.9），并称其表现优于 1.7 万亿参数的非循环版本；AI-Stat 报道 Grok 5 延续 1.8 万亿参数循环架构、使用 100 万亿 token，并在约 22 万块 NVIDIA GPU 上训练 11 天。

**「影响」** 对在网络安全、机器学习、游戏开发或生物医学研究中调用模型的开发者，直接影响是正当请求更少被误拒，且 Grok Bot、Grok Build 与 Grok Build CLI 的工作流更集中；但公告没有给出可验证的基准或明确的拒绝边界，依赖严格护栏的团队在迁移前仍需测试高风险请求是否会被拦截及工具兼容性。

**「社区讨论」** 评论者总体肯定减少误拒与工具集成：z3z1ma 认为在供应商容易切换时，尊重用户自主权本身就是差异化；george\_max 称 Grok Bot、Grok Build 和 Grok Build CLI 体验很好，愿意在模型略逊时接受这一取舍。programjames 认为重写 RL 训练栈以提高实验吞吐抓住了瓶颈，但 piinbinary 提出，还不清楚各实验室是发现相同优化，还是不同路径收敛到相似结果。

<details><summary>参考链接</summary>
<ul>
<li><a href="https://www.ai-stat.ru/news/2027-01-01-grok-5-beta">Grok 5 вышел в бете: $2 и $6 за миллион токенов | AI-Stat</a></li>
<li><a href="https://forklog.com/en/musk-revises-grok-4-8-plans-announces-beta-version/">Musk Revises Grok 4.8 Plans, Announces Beta Version | ForkLog</a></li>

</ul>
</details>

**标签**: `#Grok`, `#large language models`, `#AI safety`, `#RL training`, `#developer tools`

---

<a id="item-tech-news-5"></a>
### [Brendan Gregg 谈 LLM 性能调优提示词](https://www.brendangregg.com/blog//2026-12-29/performance-prompts.html) ⭐️ 7.0/10

Brendan Gregg 发表《Performance Prompts》，讨论如何向 LLM 代理有效提问以开展性能工作。条目提供的分析摘要指出，文章与讨论强调应让代理基于具体剖析数据，并警告泛泛的性能分析请求和强行指定优化目标会带来不可靠建议。由于原文正文未随条目提供，摘要无法核实文中的具体案例或操作步骤。

hackernews · mfrw · 12月31日 12:15 · [社区讨论](https://news.ycombinator.com/item?id=51131787)

**「背景」** 系统性能优化通常依赖剖析器采集运行时数据，先定位真正的热点，再决定改动。让 LLM 代理参与时，提示词的关键因此不是笼统地说“优化性能”，而是明确要采集哪些数据、如何验证瓶颈，以及哪些重构或接口改动可以接受。

**「社区讨论」** 评论者对提示词需要多具体存在分歧：musjleman 认为对已经较快的原生代码泛泛要求剖析效果有限，建议改为要求重构与 API/抽象层面的改进，并明确允许破坏兼容性；TheMrZZ 则报告代理已能自行采集 CPU 剖析，简单请求通常够用，尽管可靠性仍不足。stiglitz 另警告，“找出 10 个可优化点”这类定额会迫使代理凑数，即使只有 3 个有依据的优化点，也可能补出其余看似可信但无效的建议。

**标签**: `#LLM performance optimization`, `#profiling`, `#prompt engineering`, `#AI agents`, `#systems performance`

---
{% endraw %}
