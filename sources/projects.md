# 近两年 AI 训练、推理、Agent 与记忆开源项目清单

## 2026-11-21 新增基线

- [Superfluid](https://github.com/basecompute/superfluid)，固定`32409889555198299938ef4b3b083b33fcc6666b`（11-19 UTC，合并rc-0.2.0）；异构本地fleet会话调度。代码Apache-2.0，BaseRT独立许可、模型权重另计。版本和复现条件见[11-21日报](../daily/2026-11-21.md)。

> 首次整理：2026-11-11（Asia/Shanghai）  
> 时间范围：约 2024-11 至 2026-11。  
> 说明：项目按“值得持续跟踪”筛选，链接优先指向官方 GitHub 或官方文档。热度和活跃度会快速变化，因此不把某一天的 star 数当作结论；每日更新时应记录新增 release、重大 PR、论文、基准或生态集成。

## 1. 训练与后训练

| 项目 | 方向 | 主要用途 | 近两年值得跟踪的信号 | 官方链接 | 为什么值得跟踪 |
|---|---|---|---|---|---|
| PyTorch TorchTitan | 大模型预训练 | PyTorch 原生的大规模训练参考实现，覆盖 FSDP2、张量/流水线/上下文/专家并行、量化训练等 | README 持续加入 Qwen、DeepSeek、MoE、Blackwell/NVFP4 等 recipe，并覆盖后训练工作流 | [GitHub](https://github.com/pytorch/torchtitan) | 观察 PyTorch 官方如何把前沿并行策略沉淀成可复用训练栈 |
| verl / HybridFlow | RL 后训练 | 面向 PPO、GRPO 等 LLM 强化学习的训练框架，连接 FSDP、Megatron、推理引擎与 rollout | 持续适配 Qwen、DeepSeek 等模型，并强化 trainer/generator 异步协同 | [GitHub](https://github.com/volcengine/verl) | 推理、采样、奖励和训练开始合并为统一系统，适合跟踪 reasoning model 训练基础设施 |
| DeepSpeed | 分布式训练/推理 | ZeRO、3D 并行、offload、checkpoint 等，降低大模型训练显存与通信成本 | 仍是大量训练项目的底层依赖，并持续维护 ZeRO-3、推理和 MoE 能力 | [GitHub](https://github.com/microsoft/DeepSpeed) | 适合观察“训练规模扩张”如何转化为内存、通信和容错工程 |
| Megatron-LM | 大规模预训练 | NVIDIA 生态中的张量、流水线、序列和专家并行训练参考实现 | 持续跟进新一代 dense/MoE 模型、FP8/FP4 和大集群训练 | [GitHub](https://github.com/NVIDIA/Megatron-LM) | 是多数 frontier 训练系统的基线之一，适合对照 TorchTitan/DeepSpeed 的取舍 |
| Hugging Face TRL | 对齐与后训练 | SFT、DPO、GRPO、奖励模型和 PEFT 等训练流程 | 2025–2026 持续加入 reasoning/RL 训练 recipe，和 Transformers、PEFT、vLLM 生态联动 | [GitHub](https://github.com/huggingface/trl) | 追踪开放模型从预训练到指令/偏好/推理能力的标准工具链 |
| Axolotl | 微调工程 | 用 YAML 配置完成 SFT、LoRA/QLoRA、DPO、RL 等多种微调 | 社区快速跟进新模型架构、量化和多 GPU 训练 | [GitHub](https://github.com/axolotl-ai-cloud/axolotl) | 适合观察研究方法如何被压缩成可复现实验配置 |
| Unsloth | 高效微调 | 通过自定义 kernel、显存优化和量化加速 LoRA/SFT/RL 训练 | 持续适配新模型与长上下文，并提供面向个人 GPU 的低门槛路径 | [GitHub](https://github.com/unslothai/unsloth) | 关注“单机可复现训练”与 kernel/量化优化的结合 |
| Liger Kernel | 训练 kernel | 为 Triton/PyTorch 提供 RMSNorm、RoPE、SwiGLU、cross-entropy 等融合 kernel | 持续被 TRL、Transformers 等训练栈集成，用于降低显存并提高吞吐 | [GitHub](https://github.com/linkedin/Liger-Kernel) | 适合跟踪训练性能从框架层下沉到 kernel 层的趋势 |
| OpenRLHF | RLHF/推理协同 | 将 actor、critic、reward、reference 与 vLLM/DeepSpeed 组合起来做 RLHF | 继续支持 PPO、DPO、GRPO 及多模型并行训练 | [GitHub](https://github.com/OpenRLHF/OpenRLHF) | 可作为研究 reasoning/RL pipeline 的另一套实现对照 |
| Hugging Face Open-R1 | 开放推理训练 | 提供复现和扩展 DeepSeek-R1 类推理模型的训练脚本、数据与评测配方 | 2025 起持续加入 SFT、GRPO、蒸馏和多模态推理 recipe | [GitHub](https://github.com/huggingface/open-r1) | 适合跟踪开放推理训练如何从论文走向可运行配方 |

## 2. 推理、服务与系统优化

| 项目 | 方向 | 主要用途 | 近两年值得跟踪的信号 | 官方链接 | 为什么值得跟踪 |
|---|---|---|---|---|---|
| vLLM | LLM 推理服务 | PagedAttention、连续批处理、分布式推理和 OpenAI 兼容 API | 已成为开放模型服务的事实基线之一，持续支持新模型、MoE、量化和多模态 | [GitHub](https://github.com/vllm-project/vllm) / [文档](https://docs.vllm.ai/) | 关注 KV cache、调度、并行和服务 API 的主流演进 |
| SGLang | 结构化推理/服务 | 用程序化生成与高性能 runtime 优化多轮、JSON、RAG、Agent 和多模态请求 | 2024–2025 连续发布 v0.2–v0.4，推进大规模专家并行和 prefill/decode 解耦 | [GitHub](https://github.com/sgl-project/sglang) | 特别适合跟踪 Agent/结构化输出场景下的端到端吞吐与延迟 |
| TensorRT-LLM | NVIDIA 推理优化 | Python/C++ runtime、量化、并行、投机解码和 disaggregated serving | 持续支持 FP8/NVFP4、EAGLE 类投机解码及新 GPU/模型 | [GitHub](https://github.com/NVIDIA/TensorRT-LLM) / [文档](https://nvidia.github.io/TensorRT-LLM/) | 代表硬件厂商如何把 kernel、编译器和服务整合在一起 |
| llama.cpp | 本地/边缘推理 | C/C++ 实现、GGUF 量化、CPU/GPU 混合推理和本地 HTTP 服务 | 持续适配新模型、Metal/CUDA/ROCm/风格后端与量化格式 | [GitHub](https://github.com/ggml-org/llama.cpp) | 观察“低成本本地推理”与硬件可移植性的长期路线 |
| LMDeploy | 压缩与部署 | TurboMind/PyTorch 推理后端、量化、批量推理和 OpenAI 兼容服务 | 持续支持 InternLM、Llama、Qwen、VLM 等模型与新量化方案 | [GitHub](https://github.com/InternLM/lmdeploy) / [文档](https://lmdeploy.readthedocs.io/) | 中国开源模型生态中较重要的部署和量化基线 |
| Text Generation Inference (TGI) | 生产级服务 | Hugging Face 的 Rust/Python/gRPC 推理服务器，含连续批处理、量化、流式输出和监控 | 仍是 Hugging Face 生产服务和大量部署文档中的核心组件；需同时留意项目维护策略变化 | [GitHub](https://github.com/huggingface/text-generation-inference) | 用于对照 vLLM/SGLang 的 API、硬件支持与生产运维设计 |
| FlashInfer | Attention kernel | 面向 LLM serving 的可组合 attention、采样和 KV cache kernel 库 | 2025 论文和工程持续优化长上下文、并行生成，并被 vLLM/SGLang 等集成 | [GitHub](https://github.com/flashinfer-ai/flashinfer) / [论文](https://arxiv.org/abs/2501.01005) | 连接算法、kernel 与服务框架，是推理性能优化的重要观察点 |
| MLC LLM | 编译与端侧部署 | 将模型编译到 CUDA、Metal、Vulkan、WebGPU、Android/iOS 等后端 | 持续推进跨硬件、浏览器和移动端部署 | [GitHub](https://github.com/mlc-ai/mlc-llm) | 关注模型服务从数据中心向端侧和浏览器迁移 |

## 3. Agent 编排与执行

| 项目 | 方向 | 主要用途 | 近两年值得跟踪的信号 | 官方链接 | 为什么值得跟踪 |
|---|---|---|---|---|---|
| LangGraph | 有状态 Agent runtime | 用图、检查点、持久化和人工介入构建长运行、可恢复的 Agent | 持续完善 Python/JS runtime、持久化和生产部署；官方文档明确定位为 long-running/stateful agents | [GitHub](https://github.com/langchain-ai/langgraph) / [文档](https://langchain-ai.github.io/langgraph/) | 适合跟踪 Agent 状态、恢复、可观测性和工作流化 |
| CrewAI | 多 Agent 编排 | 以 role/task/crew/flow 抽象多 Agent 协作和业务流程 | 社区活跃，持续扩展工具、流程和记忆能力 | [GitHub](https://github.com/crewAIInc/crewAI) | 代表“角色化多 Agent”在应用开发中的工程化路径 |
| Microsoft Agent Framework | 企业 Agent runtime | 微软将 AutoGen 与 Semantic Kernel 的经验收敛到统一的 Agent/Workflow SDK | 2025 年公开后持续推进 Python/.NET、工作流、检查点和企业集成 | [GitHub](https://github.com/microsoft/agent-framework) | 用于观察研究型多 Agent 框架如何走向企业运行时 |
| Microsoft AutoGen | 多 Agent 研究框架 | 通过对话、工具和团队抽象构建多 Agent 应用 | 原项目已归档，官方建议新项目迁移到 Microsoft Agent Framework；仍值得作为 2024–2025 多 Agent 热点基线保留 | [GitHub](https://github.com/microsoft/autogen) | 追踪历史方案与迁移方向，避免把旧框架当作新项目首选 |
| OpenHands | 软件工程 Agent | 让 Agent 在沙箱中读写代码、运行命令、调试并完成开发任务 | 2024–2026 持续扩展为平台与 SDK，并有公开论文和 SWE-bench 生态 | [GitHub](https://github.com/All-Hands-AI/OpenHands) / [论文](https://arxiv.org/abs/2407.16741) | 软件工程 Agent 是工具调用、记忆、评测和安全边界的综合试验场 |
| browser-use | 浏览器 Agent | 为 LLM 提供浏览器控制、页面观察、点击/输入/导航等能力 | 2025–2026 在浏览器自动化和本地模型适配方面快速迭代 | [GitHub](https://github.com/browser-use/browser-use) | 适合追踪视觉/网页状态、长轨迹和真实环境工具使用 |
| Hugging Face smolagents | 轻量 Agent SDK | 用少量抽象构建代码 Agent、工具调用和多 Agent 流程，可接本地或云端模型 | 2025 起持续扩展工具、MCP、代码执行和模型适配 | [GitHub](https://github.com/huggingface/smolagents) | 代表“短代码、可组合、易实验”的 Agent 工程路线 |
| OpenAI Agents SDK | Agent runtime | 提供 Python Agent、工具、handoff、guardrail、会话状态和 tracing 基础组件 | 2025 公开后持续演进，适合与 LangGraph、Microsoft Agent Framework 对照 | [GitHub](https://github.com/openai/openai-agents-python) / [文档](https://openai.github.io/openai-agents-python/) | 观察模型厂商如何把工具调用、委派和可观测性封装成 SDK |
| Model Context Protocol (MCP) Servers | 工具/上下文协议 | 提供 MCP 服务端参考实现，让 Agent 以统一协议接入文件、数据库、浏览器和 SaaS 工具 | 2025–2026 生态快速扩张，需持续关注协议版本、权限与安全实践 | [GitHub](https://github.com/modelcontextprotocol/servers) / [规范](https://modelcontextprotocol.io/) | 是 Agent 工具互操作和生态集成的重要基础设施 |

## 4. Agent 记忆、知识图谱与长期状态

| 项目 | 方向 | 主要用途 | 近两年值得跟踪的信号 | 官方链接 | 为什么值得跟踪 |
|---|---|---|---|---|---|
| Mem0 | 通用 Agent memory | 从对话中提取、更新、检索并按 user/session/agent 维度管理长期记忆，支持向量和图存储 | 2025 论文公开后持续扩展 SDK、图记忆、MCP/插件和生产部署 | [GitHub](https://github.com/mem0ai/mem0) / [论文](https://arxiv.org/abs/2504.19413) | 目前最适合作为“通用记忆层”基线观察抽取、更新与评测 |
| Letta（原 MemGPT） | 有状态 Agent | 让 Agent 自主管理 core/recall/archival 等分层记忆和工具状态 | 持续推进可编辑 memory blocks、长时间身份和 Letta Code 生态 | [GitHub](https://github.com/letta-ai/letta) | 代表“Agent 自己管理上下文和记忆”的操作系统式路线 |
| Graphiti | 时间知识图谱 | 从对话和业务数据构建可随时间变化、带来源的知识图谱 | 2025 Zep 论文和开源实现推动 temporal graph memory 进入主流讨论 | [GitHub](https://github.com/getzep/graphiti) / [论文](https://arxiv.org/abs/2501.13956) | 适合跟踪事实更新、时间有效性和关系检索 |
| Cognee | 图+向量记忆平台 | 将文档、代码、对话转为图和向量表示，供 Agent 持久检索和复用 | 2025–2026 快速扩展本地模型、MCP/Claude/Codex 插件和多模态管线 | [GitHub](https://github.com/topoteretes/cognee) | 观察知识工程、代码记忆与 Agent memory 的融合 |
| LangMem | LangGraph 记忆 SDK | 在 LangGraph 等应用中抽取并管理 semantic、episodic、procedural memory | 持续完善长期记忆抽取、存储与运行时集成 | [GitHub](https://github.com/langchain-ai/langmem) | 适合对照独立 memory 平台与编排框架内置记忆的差异 |
| A-MEM | 研究型 Agent memory | 用动态链接、笔记组织和 Zettelkasten 风格结构实现可演化记忆 | 以 NeurIPS 2025 论文和开源实现为代表，推动 agentic memory 研究 | [GitHub](https://github.com/agiresearch/A-mem) | 适合作为“记忆组织策略”而非生产平台的研究基线 |

## 建议的每日跟踪字段

每天新增条目建议记录：

1. `日期`：公告、release、论文或重大 PR 的日期。
2. `类别`：训练 / 推理 / Agent / 记忆。
3. `事件`：一句话描述新增内容。
4. `影响`：对训练效率、推理成本、Agent 可靠性或记忆质量的实际影响。
5. `链接`：优先官方 release、论文、README、技术博客或基准结果。
6. `状态`：新增、更新、迁移、归档、争议或待验证。

每日更新时，项目是否“热门”应结合近期 release/commit、论文引用或复现实验、社区采用和兼容性变化判断，避免只复制排行榜或 star 数。

## 5. 2026-11-12 新增跟踪项目

| 项目 | 方向 | 主要用途 | 近期信号 | 官方链接 | 许可证 |
|---|---|---|---|---|---|
| BotPsy-0.8B | 端侧 Agent / 工具调用 | 基于 Qwen3.5-0.8B 的个人助理模型，面向低至中等难度的多轮工具工作流 | 2026-11-11 发布；SFT、on-policy distillation、规则奖励 RL；提供 safetensors 与 GGUF | [模型页](https://huggingface.co/qvac/botpsy-0.8b) / [官方文章](https://huggingface.co/blog/qvac/botpsy) | Apache-2.0 |

## 6. 2026-11-15 更新信号

| 项目 | 方向 | 近期信号 | 官方链接 | 许可证 |
|---|---|---|---|---|
| llama.cpp 1.0 | 本地/边缘推理 | Hugging Face 于 2026-11-14 发布 1.0 说明；`libllama` 与 `libggml` 采用明确的 API/ABI 语义化版本规则，便于下游绑定、桌面应用和推理服务评估升级风险 | [官方说明](https://huggingface.blog/blog/ggml-org-llama-cpp-v1/) / [GitHub](https://github.com/ggml-org/llama.cpp) | MIT |

## 7. 2026-11-16 更新信号

| 项目 | 方向 | 近期信号 | 官方链接 | 许可证 |
|---|---|---|---|---|
| vllm-xpu-kernels | Intel GPU/XPU 推理内核 | 2026-11-15 发布 nightly `v0.1.18-20261115`，自动构建自 `93f275f`；覆盖注意力、KV cache、MoE、LoRA、FP8/MxFP4 与 GEMM 等 vLLM 后端路径 | [GitHub Releases](https://github.com/vllm-project/vllm-xpu-kernels/releases) / [仓库](https://github.com/vllm-project/vllm-xpu-kernels) | Apache-2.0 |

## 8. 2026-11-17 更新信号

| 项目 | 方向 | 近期信号 | 官方链接 | 许可证 |
|---|---|---|---|---|
| llama.cpp | 推理项目构建基础设施 | 11 月 16 日工程公告：PR 差异选择检查、Buckets 编译缓存、Jobs 承接多数 Linux x64 CI；未指定新稳定版本，未报告模型推理加速 | [项目官方文章](https://huggingface.co/blog/ggml-org/llama-cpp-ci-buckets) / [许可证](https://github.com/ggml-org/llama.cpp/blob/master/LICENSE) | MIT；云服务另受服务条款约束 |

## 2026-11-18 增量记录

- vLLM `v0.34.0` / `62d4bc3`：11-16 release，近期补充；代码 Apache-2.0，权重另核。
- External Sandbox 家族：v86 package `0.4.0`，源码提交 `4134917381e7a239ffedf89553724e6dde389141`（2026-11-16 UTC）；代码 Apache-2.0，guest 组件另有许可。

版本、原始链接、升级要求和复现边界见[2026-11-18 日报](../daily/2026-11-18.md)。

## 2026-11-19 新收录

- **Recapture**：main `4533c4606ffc957029e36dba68e441cf6f4a0c4d`，2026-11-17 UTC，11-18 作者公告；文档扫描/拍照数据合成，Apache-2.0、纹理另为 CC0，无权重；[仓库](https://github.com/PSPDFKit-labs/recapture)，复现条件见 [日报](../daily/2026-11-19.md)。
- **LLM 0.37.3**：`2216eb1`，11-16 发布；工具参数/异步/流式调用、日志及 embedding 修复，Apache-2.0；[release](https://github.com/simonw/llm/releases/tag/0.37.3)，外部模型许可另计。
- ForceHarness 按论文主事件归档，代码快照与 MIT 核查见 [日报](../daily/2026-11-19.md)，不重复计项目新增。

## 2026-11-20 近期更新

- [OpenCode v2.3.2](https://github.com/anomalyco/opencode/releases/tag/v2.3.2)，11-18，c0ad18b，MIT：修复 Responses 路由提示前缀缓存；不附带模型权重。复现条件及自报计费数据边界见[日报](../daily/2026-11-20.md)。

## 2026-11-23 近期更新

- **vLLM Inkling 2 Mini**：官方博客 2026-11-20，循环MoE、多遍KV cache、DSpark speculative decoding；vLLM Apache-2.0，模型许可另核。
- **VisionClaw Agent R137.3+sec2**：仓库约2026-11-21更新，多Agent/MCP/沙箱快照；统一许可证未确认。

## 2026-12-02 增量记录

- **DR-Tulu2-4B / DR-Anything**：2026-12-01 发布；4B 深度研究 Agent、模拟搜索环境、训练数据与代码；模型/数据/代码许可证需分别核验，复现需本地文档集合和 RL 训练资源。 [官方文章](https://huggingface.co/blog/allenai/dr-tulu2)
- **Olmicro**：2026-11-30 发布；275M–2.7B 五个混合架构 base model、1707 checkpoints、训练数据与代码，64K 上下文；代码与权重许可证需分别核验。 [官方文章](https://huggingface.co/blog/allenai/olmicro)

## 2026-12-03 增量记录

- **MolmoWeb 2**：Hugging Face 2026-12-02 公告，视觉网页 Agent 与强化学习；权重/数据/代码许可证需逐项核验。[官方文章](https://huggingface.co/blog/molmoweb-2)
- **EngineTailor**：arXiv:2611.37129 配套代码仓库，目标化最小完整推理引擎；commit、许可证和复现工件待核。[GitHub](https://github.com/qhy991/EngineTailor)


- 2026-12-04：观察 allenai/miles-olmo-core，GitHub 组织页显示 2026-12-03 更新，Apache-2.0；本轮未核到具体 release 变更，待后续核对。

## 2026-12-06 近期补充

- **Qwen4-35B-A3B**：2026-12-04，Apache-2.0，多模态 MoE、1M 上下文；[官方文章](https://huggingface.co/blog/qwen4)。
- **Ash-Droid / Ash-Libero**：2026-12-04，端侧 VLA 压缩模型；模型/代码/数据许可待逐项核对；[官方文章](https://huggingface.co/blog/MultiverseComputingCAI/ash-a-compact-robot-model)。

## 2026-12-07 增量记录

- **llama.cpp b13032**：提交 845648f，2026-12-06；Hexagon 混合量化 fused MUL_MAT_NX 支持；MIT，模型权重许可另计。[release](https://github.com/ggml-org/llama.cpp/releases/tag/b13032)
- **Microsoft/FreeHand**：论文配套 harness 代码，2026-12-01；许可证需以仓库 LICENSE 核对。[仓库](https://github.com/microsoft/FreeHand)
## 2026-12-13 近期补充

- [llama.cpp b13171](https://github.com/ggml-org/llama.cpp/releases/tag/b13171)，88405c1，12月11日：Vulkan LIGHTNING_INDEXER无fp16设备支持与内存/布局修正；代码MIT，模型另核。复现条件见[日报](../daily/2026-12-13.md)。

## 2026-12-15 首次收录

- [llama.cpp b13269](https://github.com/ggml-org/llama.cpp/releases/tag/b13269)，467be7e，12月14日：无MMA的NVIDIA设备SIMT implicit GEMM卷积路径。当前LICENSE为MIT，固定提交许可读取失败；权重另核。复现条件见[日报](../daily/2026-12-15.md)。

## 2026-12-16 新增/近期更新

- [llama.cpp b13358](https://github.com/ggml-org/llama.cpp/releases/tag/b13358)，`08c00f2becc85024ef5cb4d705e402bf9a65b0a0`，12月16日07:19（北京）：mtmd 先把 F32 K/V 转 F16 再 permute；AMD Strix Halo 上7个VLM的TTFT中位数降0.17%–4.14%；MIT。同日 b13357（`4530d1c…`）为 CUDA MoE tile 排序。
- [Unsloth v0.1.935-beta](https://github.com/unslothai/unsloth/releases/tag/v0.1.935-beta)，`d199f17f0726e43e6d13a9ca5d0a3f5a09fa619c`，12月15日20:08（北京）：DeepSeek-V4.1-Flash-1214 GGUF 本地推理与自动 MoE+Engram offload；Apache-2.0；底层模型许可另核。
- [Grad v0.5.0](https://github.com/Gradiated/grad/releases/tag/v0.5.0)，`ba6c0e504679507a9e592dc9d3e0c2694b9a3aab`，12月16日06:12（北京）：开源后训练栈，本地训练、Rust CLI/server、Metal/CUDA/ROCm；MIT；Beta。
- [langgraph-checkpoint 4.4.0](https://github.com/langchain-ai/langgraph/releases/tag/checkpoint%3D%3D4.4.0)，`c129de8fb64a6020ee5b52fd30d308a433089e1e`，12月15日06:29（北京；72小时补充）：transcript 追加式存储接口与 TranscriptChannel（Beta，未接入 Pregel）；MIT。
- [OpenAI Agents SDK v1.0.0-alpha.7](https://github.com/openai/openai-agents-python/releases/tag/v1.0.0-alpha.7)，`cd4bbb420976627d2b9a59a1a35636b148581493`，12月15日02:53（北京；72小时补充）：Code Mode stored Responses、Temporal 适配器、审批与 MCP 校验收紧；MIT。

版本、复现条件与许可边界见[12月16日日报](../daily/2026-12-16.md)。

## 2026-12-17 新增/近期更新

- [llama.cpp v1.2.0](https://github.com/ggml-org/llama.cpp/releases/tag/v1.2.0)，`7b923e60af99239b876f33c192b736623ab573cf`，12月16日18:52（北京），24h 新增：MoE 缓存/直接 I/O 优化、llama-server service mode、Llama Chat 内置 MCP 等；MIT。
- [tokenizers v1.0.0](https://github.com/huggingface/tokenizers/releases/tag/v1.0.0)，`e052d36970e84c51e8e7763688c0ef089f849b52`，12月16日00:32（北京），72h 近期补充：重写热点路径，官方称最高比 0.23 快 50×、99.99% 编码 token id 相同；Apache-2.0。
- [Graphiti v1.0.0](https://github.com/getzep/graphiti/releases/tag/v1.0.0)，`7a8efd5b27a24be9f9e9201568b7d3a09a67a6bf`，12月17日05:49（北京），24h 新增：稳定 API/semver、group_id 与检索接口等破坏性迁移、类型层级与记录更新；Apache-2.0。
- [FlashInfer v0.7.8](https://github.com/flashinfer-ai/flashinfer/releases/tag/v0.7.8)，`00fe7abc3b326a3b68a71806ab5769f424490f61`，12月17日03:04（北京），24h 新增：Rubin 稀疏注意力与 NVFP4 MoE、DeCo-Attention、Blackwell/Hopper 内核；Apache-2.0。
- [Axolotl v0.22.0](https://github.com/axolotl-ai-cloud/axolotl/releases/tag/v0.22.0)，`e7207a8ebb77e0652eee29ed2cc65bc7be14f22d`，12月14日18:43（北京），72h 近期补充：async GRPO 改用 TRL AsyncGRPOTrainer、Mistral Large 4/Qwen4 微调、OPTMoe 与 Intel XPU；Apache-2.0。

版本、复现条件与许可边界见[12月17日日报](../daily/2026-12-17.md)。

## 2026-12-18 新增

- [Unsloth v0.1.936-beta](https://github.com/unslothai/unsloth/releases/tag/v0.1.936-beta)，`cc16f356560fcfd1806fe5da3118bec0f965f370`，12月17日20:46（北京），24h：Train页直接GRPO、LoRA+/PiSSA、Qwen4本地速度/上下文优化；Apache-2.0，权重另核。
- [HF Oppi v0.1.0](https://github.com/huggingface/oppi/tree/a0b6218741197373a83c87981de69a843e88bc2b)，tag代码实际提交11月30日、12月18日00:27（北京）随HF博客公布，24h按公告计：约400行Pi插件改四个工具和系统提示，在用于设计它的leaderboard上+3.2点；未见LICENSE，非权重训练。
- [Cognee v1.6.16](https://github.com/topoteretes/cognee/releases/tag/v1.6.16)，`29f88df74bc13b1bae891480db965d6ee9cbdb5e`，12月18日07:23（北京），24h：MCP登录/账户设置与数据集UUID归属校验、日志脱敏、迁移修复等；Apache-2.0。

版本、复现条件与许可边界见[12月18日日报](../daily/2026-12-18.md)。

## 2026-12-19 新增

- [Microsoft Agent Framework Python 1.29.0](https://github.com/microsoft/agent-framework/releases/tag/python-1.29.0)，`cfb601ed0db8b41c6834a85b1d7062af8f28d528`，12月18日23:29（北京），24h：AgentLoopMiddleware 的 token／成本／时间预算与停止信号、MCP 遥测身份、流式／压缩与计数修复；MIT，模型另核。
- [OpenAI Agents SDK v0.28.0](https://github.com/openai/openai-agents-python/releases/tag/v0.28.0)，`bc66eb31a815c818e1b5c22a712114dfd0e725a2`，12月19日01:09（北京），24h：typed A2A client、本地 MCP 逐调用审批与过期会话续期、VoicePipeline 默认迁移到 gpt-realtime-2.1-mini；MIT，模型另核。
- [OpenClaw 2026.12.18-beta.1](https://github.com/openclaw/openclaw/releases/tag/v2026.12.18-beta.1)，`43a8fc9cfa13087bd444325db8513971c0a969b4`，Release 12月18日15:57（北京；tag 提交为08:55，早于窗口），24h按公告计：Knowledge 批量导入历史记忆、访客工具按会话授权、自动化改进建议；beta 预发布，MIT，模型另核。
- [Cognee v1.6.17](https://github.com/topoteretes/cognee/releases/tag/v1.6.17)，`4a799a79a14c1d8ccc609993cd5174ca71bbf3e5`，12月19日01:16（北京），24h：COGX 1.0、默认2048分块、召回图证据与数据库锁／重试修复；Apache-2.0，外部模型另核。

4 项均按 Release 时间落在 24 小时内；同事件的 muse-inference 已并入新闻，不重复计项目。复现条件与许可见[12月19日日报](../daily/2026-12-19.md)。

## 2026-12-20 新增/近期更新

- [`muse-inference` v0.1.0rc7](https://github.com/meta-models/muse-inference/releases/tag/v0.1.0rc7)，解引用附注 tag 得 `0cad95b10701044ebd21a02d49736fc519d7fbbc`，Release 2026-12-19 16:30:05 UTC（北京 12-20 00:30:05），24h 新增、仍为预发布：Apple silicon／NVIDIA CUDA 的 Glimmer 1.5 图像输入改为可选下载（默认仍纯文本），ROCm 默认含图像、DFlash2、INT4 KV，新增 ROCm 10.0 wheel 并修 rc5 revision；仅计昨日模型主发布后的新版本。代码 Apache-2.0，权重／Usage Policy 另核；需 Python 3.11+，未安装或复测。
- [QVAC Grid](https://github.com/tetherto/qvac-grid)，新开源项目；[官方博客](https://qvac.tether.io/blog/introducing-qvac-grid) 2026-12-18 13:36:44 UTC（北京 21:36:44），72h 近期补充；核对 main 提交 `07fa5de1d8eb290e5662388744e77b556fde371a`（12-19 07:01:15 UTC，初始提交 da31d70 为 12-17 22:52:34 UTC）。C++ 重写 API／调度器／runner、OpenAI 兼容、推测解码；自报 8×H100 64 并发 7,568 token/s（比 vLLM 0.35.0 +24%、SGLang +39%），8×B300 14,672 token/s；项目方基准、SGLang 版本未明，无独立复测。代码 Apache-2.0，权重上游另计；参考复现需 x86-64 Linux、CUDA 13.0 兼容驱动、Docker／NVIDIA Container Toolkit、自备模型和 8×H100 80GB，首版无机密计算。
- [NVIDIA Megatron Core 0.21.0](https://github.com/NVIDIA/Megatron-LM/releases/tag/core_v0.21.0)，tag 即提交 `a2e62566f76887db1677f51ebb4653e9ac3add8d`，页面首发 2026-12-17 18:59:11 UTC（北京 12-18 02:59:11），72h 近期补充（Atom updated 12-19 是页面修改时间，不改变首发归类）：MoonEP、global-batch quantile balancing、NVFP4 NCCL EP、GQA 上 DeepSeek Sparse Attention、KDA 两阶段门、HybridModel 配置、FSDP v2 的 Muon／MXFP8、确定性训练、PD 分离协调器与 ReplaySSM 等；FSDP v2 速度为大集群自报。固定 tag LICENSE 默认 BSD-3-Clause 风格并含第三方 Apache-2.0／MIT／BSD 声明（混合，不是统一 Apache-2.0）；未构建或测速。

版本、复现条件与许可边界见[12月20日日报](../daily/2026-12-20.md)。rc7 的模型权重仍受前一日所述模型卡／Usage Policy 约束，不计作第二次模型主发布。

## 2026-12-21 新增/近期更新

- [Bun v1.5.0](https://github.com/oven-sh/bun/releases/tag/bun-v1.5.0)，tag 提交 `9749a871ac9f4fec0bc51eea60116890314e5e37`，GitHub Release 2026-12-18 22:02:22 UTC（北京 12-19 06:02:22；[官方博客](https://bun.com/blog/bun-v1.5) 12-18 21:50 UTC），72h 近期补充：全语言 AOT `bun compile` 稳定版，npm 包可一并编译为本地可执行文件。Bun／Anthropic 自报 Claude Code 切到 AOT 后内存、CPU 各降约40%、启动快20%、二进制小22%，但无独立复测，官方表也显示预热后部分编译服务 CPU 时间更高。固定提交 `LICENSE.md` 为 Bun MIT 加静态链接 JavaScriptCore LGPL-2 等第三方条款的混合声明；无自有模型权重，模型／服务另行许可。本轮未安装、编译或复测。
- [antirez/ds4／DwarfStar](https://github.com/antirez/ds4)，固定 main HEAD `dd23541a2df726dae82fbba1cbb4fb233a6e5f02`，commit feed 2026-12-19 11:08:44 UTC（北京19:08:44）；主要新增 Mistral 5 支持的 `0e90d0e0f6791f176188288471748fecf7ec2eba`／优化 `e87db232…` 为 12-18 13:03:33 UTC，均72h近期补充、无 release tag：C 本地推理引擎为 Mistral 5 Nano／Flash 加 Metal／CUDA／ROCm 文本与视觉、校准专家量化、Tekken与tool calls，HEAD 修无效图像 embedding／logits 防止 `<unk>` 死循环及 GPU block／decode graph 问题。固定 HEAD LICENSE 为 MIT（保留 ggml、DeepSeek 版权声明）；模型权重／GGUF 按上游许可另计，MIT不覆盖。README 标 beta，需 64–96GB Apple Silicon／DGX Spark／CUDA／Strix Halo 等并仅用项目提供的匹配 GGUF，具体 `make` 与 `./download_model.sh mistral5`；作者自报性能，未下载模型、安装或运行。

两项均按原始提交／公告在 72 小时窗口，24 小时新增0。项目版本、复现条件与许可边界见[12月21日日报](../daily/2026-12-21.md)。例行 nightly／CI 与 OpenClaw 稳定版累积、OpenCode 外围改动均不另计；google-research/harness2 不重复计昨日 Recurva。

## 2026-12-22 新增／近期更新

- [llama.cpp b13589](https://github.com/ggml-org/llama.cpp/releases/tag/b13589)，`8fc9d4a`，12-22 01:07 UTC；WebGPU将兼容适配器暴露成独立设备，24h新增；固定提交MIT，模型权重另计，未编译复测。
- [Hermes Agent v1.0.8](https://github.com/NousResearch/hermes-agent/releases/tag/v1.0.8)，`a6a705983d77`；正文日期12-19、GitHub发布12-20 08:07 UTC，72h补充；共享项目、错峰调度、webhook排队、hooks唤醒；MIT附第三方OAuth凭证不授权说明，模型另计；发布豁免多个Linux E2E失败，未安装复测。canary不另计。

复现条件、许可证原文与证据边界见[12月22日日报](../daily/2026-12-22.md)。

## 2026-12-23 更新

- llama.cpp b13638 / `cbe12fc`，12-22 21:04 UTC，24h新增；OUT_PROD深度混合及CUDA/SYCL单列转置维度修复，固定LICENSE为MIT，模型另计；未编译复测。详见[日报](../daily/2026-12-23.md)。

## 2026-12-24 更新

- [llama.cpp b13678](https://github.com/ggml-org/llama.cpp/commit/8fc6620)，12-23 23:47 UTC，8fc6620；OpenCL PAD_REFLECT_1D实际支持及测试；固定LICENSE MIT，模型权重另行许可。未编译复现，详见[日报](../daily/2026-12-24.md)。

## 2026-12-25

- llama.cpp b13708 / 237d04487aef89b40e1b564bda5843308ac71b48，12-25 00:45 UTC；Xe2 F16 KV及Q8_0重分块，默认关闭开关；固定代码MIT，权重另许可。见[日报](../daily/2026-12-25.md)。未硬件复现。
