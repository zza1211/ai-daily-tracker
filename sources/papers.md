# 近两年热点论文基线

## 2026-11-21 首次收录

- [权重自修改](https://arxiv.org/abs/2611.21885)：v1 11-16、v2 11-18；分清会话重置与连续递归。
- [自蒸馏记忆部署](https://arxiv.org/abs/2611.26361)：v1 11-19；记忆剂量及测试集选择偏差。
- [GLiDE](https://arxiv.org/abs/2611.26509)：v1 11-19；多教师蒸馏与单次前向决策。
- [TailWorld/RIFT](https://arxiv.org/abs/2611.26366)：v1 11-19；物理规则先验与演示证据。

作者、方法、结果和复现边界见[11-21日报](../daily/2026-11-21.md)，均按近7天精选计数。

> 首次整理：2026-11-11（Asia/Shanghai）
> 时间范围：以 2024-11-11 至 2026-11-11 为主；少量更早但仍是当前技术链条关键的论文会在条目中明确标注。

> 选取标准：优先选择有公开论文、代码/模型或可复现实验，且对训练、推理效率、Agent 或记忆系统有直接影响的工作。链接优先指向论文原文，代码链接单独列出。

## 一、训练与推理能力

### 1. [Tulu 3: Pushing Frontiers in Open Language Model Post-Training](https://arxiv.org/abs/2411.15124)（2024-11）

- **方向**：开放后训练、SFT/DPO/RLVR。
- **核心贡献**：公开完整的数据、训练代码、评测和基础设施，把 SFT、DPO 与可验证奖励强化学习（RLVR）组合成可复现的后训练配方。
- **为什么值得跟踪**：它是理解“开放模型如何通过后训练接近闭源模型”的重要基线，也直接连接到后续推理模型训练。
- **代码/模型**：[allenai/open-instruct](https://github.com/allenai/open-instruct)、[Tulu-3 模型](https://huggingface.co/collections/allenai/tulu-3-models)

### 2. [DeepSeek-V3 Technical Report](https://arxiv.org/abs/2412.19437)（2024-12）

- **方向**：大规模预训练、MoE、训练效率。
- **核心贡献**：671B 总参数、每 token 激活 37B 的 MoE；使用 MLA、无辅助损失负载均衡和多 token 预测，在 14.8T token 上完成训练。
- **为什么值得跟踪**：把稀疏架构、训练稳定性、数据规模和工程成本放在同一份公开技术报告中，是开放大模型训练的关键参照。
- **代码/模型**：[deepseek-ai/DeepSeek-V3](https://github.com/deepseek-ai/DeepSeek-V3)

### 3. [DeepSeek-R1: Incentivizing Reasoning Capability in LLMs via Reinforcement Learning](https://arxiv.org/abs/2501.12948)（2025-01）

- **方向**：推理模型、RL、RLVR、蒸馏。
- **核心贡献**：展示了仅依靠面向推理的强化学习可以诱导出更长的思考、反思和自校验行为，并公开 R1-Zero、R1 及多种蒸馏模型。
- **为什么值得跟踪**：它推动了“训练时 RL + 推理时额外计算”的主线，成为后续 GRPO、测试时扩展和开放推理模型的共同基线。
- **代码/模型**：[deepseek-ai/DeepSeek-R1](https://github.com/deepseek-ai/DeepSeek-R1)

### 4. [Kimi k1.5: Scaling Reinforcement Learning with LLMs](https://arxiv.org/abs/2501.12599)（2025-01）

- **方向**：长思维链、多模态推理、强化学习。
- **核心贡献**：系统讨论长上下文、长程奖励、策略优化和视觉/文本统一推理，并报告了在数学、代码和多模态任务上的强化学习结果。
- **为什么值得跟踪**：补充了 DeepSeek-R1 之外的另一条大规模推理训练路线，尤其适合跟踪长轨迹和多模态推理。

### 5. [Qwen2.5-1M Technical Report](https://arxiv.org/abs/2501.15383)（2025-01）

- **方向**：长上下文训练、推理服务。
- **核心贡献**：把上下文扩展到 100 万 token，结合长数据合成、渐进式预训练、多阶段 SFT，并公开稀疏注意力、分块预填充和推理引擎优化。
- **为什么值得跟踪**：长上下文是 Agent 记忆的基础设施问题；这篇报告同时覆盖训练方法和部署侧性能。
- **项目页/模型**：[Qwen2.5-1M 官方项目页](https://qwenlm.github.io/blog/qwen2.5-1m/)、[7B 模型](https://huggingface.co/Qwen/Qwen2.5-7B-Instruct-1M)

### 6. [s1: Simple test-time scaling](https://arxiv.org/abs/2501.19393)（2025-01）

- **方向**：测试时计算、推理预算控制。
- **核心贡献**：用约 1,000 个高质量样本微调 Qwen2.5-32B，再通过 budget forcing 控制思考长度，展示顺序式测试时扩展的效果。
- **为什么值得跟踪**：它把“推理时多算一点”从闭源模型能力变成了低成本、可复现的开放实验。
- **代码/模型**：[simplescaling/s1](https://github.com/simplescaling/s1)

### 7. [OLMo 2: The Best Fully Open Language Model to Date](https://arxiv.org/abs/2501.00656)（2025-01）

- **方向**：全开放预训练与后训练。
- **核心贡献**：公开数据、代码、训练日志、检查点和评测流程，分析持续预训练、SFT、DPO 等阶段如何协同提升能力。
- **为什么值得跟踪**：对于研究训练数据、损失曲线、训练稳定性和开放复现实验，它是比只发布权重更完整的参考。
- **代码/模型**：[allenai/OLMo](https://github.com/allenai/OLMo)

### 8. [SmolLM2: When Smol Goes Big](https://arxiv.org/abs/2502.02737)（2025-02）

- **方向**：小模型、数据配方、端侧推理。
- **核心贡献**：以 1.7B 模型为对象，使用约 11T token 的多阶段过训练，并公开 FineMath、Stack-Edu、SmolTalk 等数据。
- **为什么值得跟踪**：小模型是 Agent 本地规划、路由和低延迟工具调用的重要组成，且这篇论文把数据质量和配比讲得较清楚。
- **代码/模型**：[Hugging Face SmolLM2](https://huggingface.co/HuggingFaceTB/SmolLM2-1.7B-Instruct)

### 9. [Gemma 3 Technical Report](https://arxiv.org/abs/2503.19786)（2025-03）

- **方向**：多模态、小型开放模型、长上下文。
- **核心贡献**：1B–27B 多尺度模型，加入视觉理解、128K 以上上下文，并通过局部/全局注意力配比降低长上下文 KV cache 压力。
- **为什么值得跟踪**：它把“可部署模型规模、视觉输入和长上下文”放进一个统一模型家族，适合做本地 Agent 基线。
- **代码/模型**：[google-deepmind/gemma](https://github.com/google-deepmind/gemma)

### 10. [Qwen3 Technical Report](https://arxiv.org/abs/2505.09388)（2025-05）

- **方向**：统一思考/非思考模式、MoE、推理预算。
- **核心贡献**：在同一模型中支持 thinking 与 non-thinking 模式，并允许通过 thinking budget 动态分配推理计算；同时覆盖 dense 和 MoE 规模。
- **为什么值得跟踪**：它是“一个模型根据任务动态选择推理深度”的代表性开放方案，直接关联 Agent 的延迟/质量权衡。
- **代码/模型**：[QwenLM/Qwen3](https://github.com/QwenLM/Qwen3)

### 11. [TinyV: Reducing False Negatives in Verification Improves RL for LLM Reasoning](https://arxiv.org/abs/2505.14625)（2025-05）

- **方向**：RLVR、验证器、推理训练稳定性。
- **核心贡献**：研究轻量级模型验证器如何减少规则验证器的 false negative，并改善奖励信号与收敛。
- **为什么值得跟踪**：验证器质量决定 RLVR 能否扩展到数学之外，是训练 Agent 可靠行为的关键环节。

### 12. [RL^V: Putting the Value Back in RL](https://arxiv.org/abs/2505.04842)（2025-05；后续版本 2026）

- **方向**：推理模型、生成式验证器、测试时扩展。
- **核心贡献**：联合训练推理器与生成式验证器，让模型自己生成和评估候选解，补足只依赖 outcome reward 的 RL 方法。
- **为什么值得跟踪**：它连接了训练期价值估计、验证器和推理时搜索，是从单次生成走向可控搜索的一条路线。

### 13. [SWE-Gym: Training Software Engineering Agents and Verifiers](https://arxiv.org/abs/2412.21139)（2024-12）

- **方向**：代码 Agent、可执行环境、验证器训练。
- **核心贡献**：提供大规模真实软件工程环境、可执行任务和轨迹，支持训练代码 Agent 及其 verifier。
- **为什么值得跟踪**：它把 RL/验证器从数学题扩展到真实仓库和测试反馈，是“工程 Agent 训练数据化”的重要节点。
- **代码/数据**：[SWE-Gym/SWE-Gym](https://github.com/SWE-Gym/SWE-Gym)

### 14. [SWE-RL: Advancing LLM Reasoning via Reinforcement Learning on Open Software Evolution](https://arxiv.org/abs/2502.18449)（2025-02）

- **方向**：软件工程 RL、代码推理。
- **核心贡献**：用开源软件演化记录（代码快照、提交、Issue、PR）和轻量规则奖励训练 Llama3-SWE-RL。
- **为什么值得跟踪**：它证明 RL 的数据源不必是人工推理轨迹，也可以来自真实软件生命周期。
- **代码/模型**：[facebookresearch/swe-rl](https://github.com/facebookresearch/swe-rl)

## 二、推理系统与长上下文效率

### 15. [RetroInfer: A Vector-Storage Approach for Scalable Long-Context LLM Inference](https://arxiv.org/abs/2505.02922)（2025-05）

- **方向**：KV cache、稀疏注意力、CPU/GPU 协同。
- **核心贡献**：把 KV cache 重构为可检索向量存储，利用注意力稀疏性从长上下文中挑选关键 token；报告了最高约 4.5× 的加速。
- **为什么值得跟踪**：Agent 的长期记忆最终要落到可扩展的上下文访问；这篇论文提供了系统层的实现思路。

### 16. [Efficient Long-Context LLM Inference via KV Cache Clustering (Chelsea)](https://arxiv.org/abs/2506.11418)（2025-06）

- **方向**：KV cache 压缩、长上下文服务。
- **核心贡献**：在线对 KV 状态做分块聚类和合并，报告最高约 80% 的 KV 内存削减，同时保持接近原模型效果。
- **为什么值得跟踪**：适合持续观察“上下文越来越长但 GPU 内存不变”的工程路线。

### 17. [LaCache: Ladder-Shaped KV Caching for Efficient Long-Context Modeling](https://arxiv.org/abs/2507.14204)（2025-07）

- **方向**：训练无关的 KV cache 压缩与持续生成。
- **核心贡献**：通过跨层的 ladder-shaped cache 和迭代压缩，在固定存储预算下支持更长的连续生成。
- **为什么值得跟踪**：对长时 Agent 和多轮会话，持续生成期间的 cache 管理比单次长输入更接近实际需求。
- **代码**：[GATECH-EIC/LaCache](https://github.com/GATECH-EIC/LaCache)

### 18. [INFERCEPT: Efficient Intercept Support for Augmented LLM Inference](https://arxiv.org/abs/2402.01869)（2024-05，补充基线）

- **方向**：工具调用中断、Agent 推理服务。
- **核心贡献**：针对工具调用/人工反馈造成的生成中断，保留并调度已有上下文，避免重复计算 KV cache。
- **为什么值得跟踪**：虽然早于本次主时间窗，但它定义了 Agent 推理服务必须解决的核心问题：工具调用会把一次生成拆成多个阶段。

## 三、Agent、工具使用与记忆

### 19. [TheAgentCompany: Benchmarking LLM Agents on Consequential Real World Tasks](https://arxiv.org/abs/2412.14161)（2024-12）

- **方向**：真实工作流 Agent 评测。
- **核心贡献**：构建一个模拟软件公司的可执行环境，覆盖网页浏览、写代码、运行程序、跨角色沟通等任务。
- **为什么值得跟踪**：比单轮问答更接近“数字员工”，可观察长时任务、错误恢复和工具协作。
- **项目页**：[the-agent-company.com](https://the-agent-company.com/)

### 20. [A-MEM: Agentic Memory for LLM Agents](https://arxiv.org/abs/2502.12110)（2025-02）

- **方向**：Agent 长期记忆、动态组织。
- **核心贡献**：借鉴 Zettelkasten，将新记忆组织成带关键词、标签和连接的网络，并允许旧记忆随新信息演化。
- **为什么值得跟踪**：代表了从“向量库检索”走向“Agent 主动组织记忆”的设计方向。
- **代码**：[agiresearch/A-mem](https://github.com/agiresearch/A-mem)、[评测代码](https://github.com/WujiangXu/AgenticMemory)

### 21. [Position: Episodic Memory is the Missing Piece for Long-Term LLM Agents](https://arxiv.org/abs/2502.06975)（2025-02）

- **方向**：长期 Agent、情景记忆。
- **核心贡献**：提出面向长期 Agent 的情景记忆路线图，强调单次经历、时间关系、可检索性、更新和遗忘等属性。
- **为什么值得跟踪**：适合作为记忆系统的概念框架和评测检查清单，而不是单一实现方案。

### 22. [How Memory Management Impacts LLM Agents](https://arxiv.org/abs/2505.16067)（2025-05）

- **方向**：记忆写入/删除策略、经验回放。
- **核心贡献**：实证研究记忆添加和删除如何影响 Agent 行为，揭示错误传播与过期经验错配，并报告选择性增删的收益。
- **为什么值得跟踪**：说明记忆容量增长不是单调有益，写入、删除和分布漂移需要一起设计。

### 23. [Evaluating Memory in LLM Agents via Incremental Multi-Turn Interactions (MemoryAgentBench)](https://arxiv.org/abs/2507.05257)（2025-07）

- **方向**：记忆评测。
- **核心贡献**：提出覆盖准确检索、测试时学习、长程理解和选择性遗忘的多轮增量基准。
- **为什么值得跟踪**：为比较不同记忆系统提供统一测试面，避免只用静态长上下文 QA 代替真正的长期交互评测。

### 24. [Agent S2: A Compositional Generalist-Specialist Framework for Computer Use Agents](https://arxiv.org/abs/2504.00906)（2025-04）

- **方向**：电脑使用 Agent、GUI grounding、分层规划。
- **核心贡献**：将通用模型与定位、规划等专用模型组合，提出 Mixture-of-Grounding 和主动分层规划。
- **为什么值得跟踪**：代表“一个大模型包办所有能力”向多组件协作的演进。
- **代码**：[simular-ai/Agent-S](https://github.com/simular-ai/Agent-S)

### 25. [TRAJECT-Bench: A Trajectory-Aware Benchmark for Evaluating Agentic Tool Use](https://arxiv.org/abs/2510.04550)（2025-10）

- **方向**：工具使用、轨迹级评测。
- **核心贡献**：在多样任务上细粒度评估工具选择、调用顺序、参数、错误恢复和完整轨迹，而非只看最终答案。
- **为什么值得跟踪**：适合衡量 Agent 的过程可靠性，尤其是多工具、多步骤和部分失败场景。

### 26. [Agentic Memory: Learning Unified Long-Term and Short-Term Memory Management](https://arxiv.org/abs/2601.01885)（2026-01）

- **方向**：统一短期/长期记忆、记忆操作策略学习。
- **核心贡献**：把存储、检索、更新、摘要和丢弃作为 Agent 的工具动作，并用分阶段 RL 和 step-wise GRPO 学习何时执行这些动作。
- **为什么值得跟踪**：将记忆从外部启发式模块提升为策略的一部分，是当前“记忆即行动”的代表性工作。

## 四、建议的后续跟踪字段

每天新增内容建议至少记录：

1. **日期、来源类型、主题标签**：训练 / 推理 / Agent / 记忆 / 评测。
2. **标题、论文或项目链接、代码/模型链接**。
3. **一句话摘要**：解决什么问题，采用什么方法。
4. **可复现性**：是否开放代码、权重、数据、评测环境。
5. **与既有条目的关系**：延续、改进、反驳或新方向。
6. **值得继续观察的指标**：效果、训练成本、推理延迟、显存、长程成功率、错误恢复率等。



## 2026-11-18 首次技术收录

- [SciResearch-Eval](https://arxiv.org/abs/2611.21541)：v1 2026-11-16，科研判断与校准区间评测，近7天精选。
- [Draft KV quantization](https://arxiv.org/abs/2611.20565)：v1 2026-11-16，存储收益与未成熟批量验证器并存，近7天精选。
- [OpTTA](https://arxiv.org/abs/2610.35636)：v1 2026-10-26，世界模型测试时权重适应，专题补读。

作者、方法、证据、许可与复现边界见[2026-11-18 日报](../daily/2026-11-18.md)。

## 2026-11-19 新收录

- **SIM**，arXiv:2611.18856 v1（2026-11-13）：优化器的修改理由/结果记忆辅助 harness 跨任务/模型续跑，冻结任务模型；独立留出评估与计算预算边界见 [11-19 日报](../daily/2026-11-19.md)。
- **TeleChat to Xing4**，arXiv:2611.22115 v1（2026-11-17）：Ascend/MindSpore 大规模训练与 TeleGym Agent RL；代码/权重许可未完成逐一核验，见 [日报](../daily/2026-11-19.md)。
- **ForceHarness**，arXiv:2611.21099 v1（2026-11-16）：冻结多模态模型的力反馈工具接口；代码 MIT、外部模型许可另计，见 [日报](../daily/2026-11-19.md)。

## 2026-11-20 新收录

- [Inventa](https://arxiv.org/abs/2611.21847)，v1 11-16：科研搜索与 harness 元修改；昨日只列线索，今日正式技术收录。
- [AdMem](https://arxiv.org/abs/2611.20605)，v1 11-16：预期与实际结果对照的程序记忆、效用驱动遗忘。
- [Jeveration](https://arxiv.org/abs/2611.24738)，v1 11-18：冻结 VLM 的并行单步图像生成。

方法、作者、实验与许可边界见[11-20日报](../daily/2026-11-20.md)。均为近7天精选，不计严格24h首发。

## 2026-11-23 近7天精选

- [Evaluation-Free Recursive Self-Improvement for Coding Agents](https://arxiv.org/abs/2611.21056)：v1 2026-11-16；无需下游任务评测的编码Agent演化，作者报告SWE-bench Pro提升，预算与代理信号边界见[日报](../daily/2026-11-23.md)。
- [From Recursion to Convolution](https://arxiv.org/abs/2611.20891)：v1 2026-11-16；并行多Agent自我改进，跨任务收益与代码许可待核。

## 2026-11-26 近7天精选

- [Self-Upgrading Embodied Agents](https://arxiv.org/abs/2611.31117)：v1 2026-11-23；具身 Agent 在任务间直接编辑自身权重并以留出任务筛选，作者声称多轮稳定收益；代码、完整统计和独立复现待核，详见[2026-11-26 日报](../daily/2026-11-26.md)。
## 2026-12-13 近7天首次收录

- Mini-Frontier-Lab，arXiv:2612.17333 v1，2026-12-10 UTC：29个训练研发任务与串接环境评测。
- SearchEvo，arXiv:2612.15230 v1，2026-12-09：冻结模型的搜索harness与证据记忆演化。
- WM4VLA，arXiv:2612.17132 v1，2026-12-10：世界模型预测执行时刻观测。

作者、方法/结果阅读范围、代码与许可缺口见[12月13日日报](../daily/2026-12-13.md)。不是当日首发。

## 2026-12-14 首次收录

- [State-Grouped Task Memory](https://arxiv.org/abs/2612.16239)，v1 2026-12-10，近7天精选：状态分组减少压缩后重复读取。
- [MEMO](https://arxiv.org/abs/2612.15968)，v1 2026-12-10，近7天精选：错误频次记忆辅助提示优化。
- [TIMA](https://arxiv.org/abs/2611.35707)，v1 2026-11-26，30天专题补读：在线更新潜在记忆模块。

作者、方法/结果阅读范围及代码许可缺口见[12月14日日报](../daily/2026-12-14.md)。

## 2026-12-15 首次收录

- [RSI-Compass](https://arxiv.org/abs/2612.18769)，v1 2026-12-11；近7天精选，等预算科研/自改进/递归评测。
- [CoWISE](https://arxiv.org/abs/2612.18226)，v1 2026-12-11；近7天精选，Agent与世界模型联合RL。
- [StreamJIT](https://arxiv.org/abs/2612.15490)，v1 2026-12-09 UTC；近7天精选，双流视频推理与通知评测。

作者、方法结果及代码许可边界见[12月15日日报](../daily/2026-12-15.md)。

## 2026-12-16 首次收录

- [Zevo](https://arxiv.org/abs/2612.22933)，v1 2026-12-14 18:57 UTC；近7天精选：自动实验决策与32B训练，14次运行；未等预算对照、非改进机制自改，代码 Apache-2.0。
- [RSI-Index](https://arxiv.org/abs/2612.23623)，v1 2026-12-15 02:55 UTC；24小时新提交（公告日待核）：13个基准104个任务、7模型728次运行；单次运行、模型与 harness 混杂。
- [BubbleTune](https://arxiv.org/abs/2612.21547)，v1 2026-12-14；近7天精选：用服务空档训练 LoRA 的持续学习。
- [WorkMem](https://arxiv.org/abs/2612.20547)，v1 2026-12-13；近7天精选：演化工作区的有证据记忆。
- [MRAS-WM](https://arxiv.org/abs/2612.22378)，v1 2026-12-14；近7天精选：冻结世界模型的测试时校正。
- [JiT-World](https://arxiv.org/abs/2612.22951)，v1 2026-12-14；近7天精选：编码 Agent 与流式视频世界模型。

作者、方法/结果阅读范围、代码与许可缺口见[12月16日日报](../daily/2026-12-16.md)。

## 2026-12-17 首次收录

- [NavRSI](https://arxiv.org/abs/2612.25663)，v1 2026-12-16 00:13 UTC；24小时日期候选：固定权重、匹配 token 预算的多目标 harness 搜索（4 基准×5 骨干）；代码链接 404，项目页可读，许可证待核。
- [My Mom Is Not Your Mom](https://arxiv.org/abs/2612.25673)，v1 2026-12-16 00:20 UTC；24小时日期候选：Graphiti/Cognee/Mem0 的说话人相对指代误合并评测；代码 Apache-2.0、生成数据 CC BY 4.0。
- [Internalizing the Unspoken / SOFT](https://arxiv.org/abs/2612.25816)，v1 2026-12-16 03:18 UTC；24小时新提交：语音语言模型的测试时会话 fast weights 自蒸馏；代码库无顶层 LICENSE，权重未发布。
- [DiME](https://arxiv.org/abs/2612.24873)，v1 2026-12-15 16:54 UTC；近7天首次收录：固定模型+可审阅记忆的生物医学持续改进；代码待最终版发布。
- [HWM-0](https://arxiv.org/abs/2612.24933)，v1 2026-12-15 17:26 UTC；近7天首次收录：约10万小时数据的统一机器人世界模型；仓库与 HF 模型卡未见许可证。
- [Waiting for Gödel](https://arxiv.org/abs/2612.06167)，v1 2026-12-03 17:55 UTC；30天 RSI 专题补读：分离 editor 与 target，检验是否「更会改」；未找到独立代码仓库。

作者、方法/结果阅读范围、代码与许可缺口见[12月17日日报](../daily/2026-12-17.md)。

## 2026-12-18 首次收录

- [Reckless Self-Improvement](https://arxiv.org/abs/2612.27214)，v1 2026-12-16 18:58 UTC；近7天首次收录：24个模型、AI竞速风险偏好与组织隐瞒/共谋、继任安全侵蚀；代码数据入口本轮 TLS 失败。不是已观测到的递归升级。
- [Can Weight-Space Programming Replace GRPO](https://arxiv.org/abs/2612.25872)，v1 2026-12-16 04:28 UTC；近7天首次收录：5小模型×4基准的WSP/GRPO对齐比较，格式—内容拆分显示WSP主要修输出格式；代码 MIT。
- [TOSS](https://arxiv.org/abs/2612.25962)，v1 2026-12-16 06:03 UTC；近7天首次收录：无标签多模态持续任务流的测试时自蒸馏，更新模型权重；仓库仅占位，代码/许可证未发布。
- [Fast Weight External Memory](https://arxiv.org/abs/2612.27029)，v1 2026-12-16 17:37 UTC；近7天首次收录：冻结Qwen3.5-4B窗口，前向写外部fast-weight记忆、无测试时梯度；仓库仅README/LICENSE，代码/权重未交付。
- [EtherWM](https://arxiv.org/abs/2612.26939)，v1 2026-12-16 16:49 UTC；近7天首次收录：冻结33B视频骨干、运动塔与双时域记忆的分钟级机器人世界模型；项目页代码/权重/数据均TODO。
- [EgoDIA](https://arxiv.org/abs/2612.27759)，v1 2026-12-17 02:11 UTC；24小时新提交：503小时第一视角录像、2,340条人工核验查询的“诊断式拒答”评测；未见公开代码/数据。

作者、方法/结果、代码与许可边界见[12月18日日报](../daily/2026-12-18.md)。

## 2026-12-19 首次收录

- [What to Trust, What to Learn](https://arxiv.org/abs/2612.29446)，v1 2026-12-17 18:59:57 UTC，近7天首次收录：冻结检测器给证据目标、成对探针进度给 Proposer 信用；Qwen3.5-9B 11 基准均值 75.58→78.61，证明域窄且非机制自改；代码 Apache-2.0。
- [EvoServe](https://arxiv.org/abs/2612.27311)，v1 2026-12-16 15:40:32 UTC，近7天首次收录：人工审批的编码 Agent 改 SGLang／内核，RTX PRO 5000 1.14→2.14 QPS、H20 28.81→34.34 QPS；仅两自建部署，未见实现许可证。
- [Stability of deep test-time-training memories](https://arxiv.org/abs/2612.29065)，v1 2026-12-17 16:22:51 UTC，近7天首次收录：深 TTT 记忆会发散与静默秩塌缩，损失看不出，写入范数界＋遗忘下界与状态有效秩；完整测试床待发布，仓库未见许可证。
- [Recurva](https://arxiv.org/abs/2612.29132)，v1 2026-12-17 16:56:37 UTC，近7天首次收录：嵌套循环分离 X 校准与 Y 封存留出；Harness² CyberGym 28.47→42.87%，但首任务并行搜索贡献+12.60点，Harvey 不显著；Apache-2.0。
- [WorldAtlas](https://arxiv.org/abs/2612.29238)，v1 2026-12-17 17:43:42 UTC，近7天首次收录：5,000核心世界规格、960记忆输入、44模型/变体/113次运行；控制、物理、记忆与视觉质量脱钩；代码 MIT、数据集称 Apache-2.0。
- [Engram](https://arxiv.org/abs/2611.28356)，v1 2026-11-20、v2 2026-11-24，30天专题补读：试验结果＋理由的分阶段经验记忆，两个广告模型17试达到无记忆32试均值，但每臂仅5会话且反复整合未验；未见代码或许可证。

以上 5 篇近 7 天、1 篇 30 天专题补读；严格 24 小时新提交 0。作者、阅读范围、结果、限制及工件状态见[12月19日日报](../daily/2026-12-19.md)。

## 2026-12-20 首次收录

- [PinPatch](https://arxiv.org/abs/2612.25716)，v1 2026-12-16 01:21:59 UTC，近7天首次收录：冻结 Qwen2.5-7B，用回合成败训练隐藏态探针为失败归因并验证式修补过程库；TextCraft 99/100、ALFWorld 190/200、ScienceWorld 118/200，少调用 LLM，但 ScienceWorld 仍低于探索微调 RFT 的 129；仅四个文本环境，非权重自改。代码 MIT。
- [Training at the Capability Frontier／Cirrus-Search-35B](https://arxiv.org/abs/2612.28290)，v1 2026-12-17 09:52:55 UTC，近7天首次收录：当前策略指导下一轮多跳搜索题合成＋异步 RL，内部评估 17.5→46.8→69.6→73.1%，live BrowseComp 85.6%；内部集参与提示选择、无独立复测。仓库仅 README／docs／LICENSE（Apache-2.0），模型卡称权重、harness、训练题均为计划发布，HF API 无权重文件。
- [Closed-Book Thinking](https://arxiv.org/abs/2612.28085)，v1 2026-12-17 07:25:19 UTC，近7天首次收录：先写笔记再隐藏文档 KV，自蒸馏 SFT＋KV 读取惩罚 RL；Qwen3.6-27B thinking 87.7 对 87.3%，0.17× 建模解码时间；成本为 roofline 非墙钟、单训练 seed、隐藏块仍占显存。官方 HTML 404，读 PDF；代码 Apache-2.0，未见训练权重发布。
- [CertMem](https://arxiv.org/abs/2612.24625)，v1 2026-12-15 15:01:51 UTC，近7天首次收录：长期记忆只返回所有首选修复一致的 certain answers，否则说明不确定；18 设置全部 >80% 准确且 <15% 错答，MEME 错答 4.1–6.8%，依赖 LLM 抽取忠实与自建 FC-PO。代码／数据 MIT。
- [Test-Time Training for Pretrained LLMs](https://arxiv.org/abs/2612.20740)，v1 2026-12-13 13:12:28 UTC，近7天首次收录：Qwen3-4B／LLaMA-3.1-8B 六种 In-Place TTT 更新规则，RULER 的 128K 推理更新效应全为负（−0.1 至 −2.5 分）；训练收益多是外循环改变基础模型，放大更新可能保持检索却损害旧能力。仅实证分析，未见代码链接。
- [Correlation Is Not Agreement](https://arxiv.org/abs/2612.26425)，v1 2026-12-16 11:52:18 UTC，近7天首次收录：419 次真机试验配对开环／闭环世界模型评测；Ego-100k 可把三策略排序 τ=1，却有 46% 逐次判定错误并低估成功率 43 点；闭环一致率 47.5–52.3% 低于真机重试 71.4%。单站点／单 judge，未见代码或权重发布。

以上 6 篇均为近 7 天首次收录；严格 24 小时新提交或修订 0，30 天专题补读 0。作者、阅读范围、结果、限制及工件状态见[12月20日日报](../daily/2026-12-20.md)。

## 2026-12-21 首次收录

- [DuetHarness: Bidirectional Policy–Harness Co-Optimization for LLM Agents](https://arxiv.org/abs/2612.30014)，v1 2026-12-18 04:21:03 UTC，近7天首次收录：冻结策略训练 harness 编辑者 GRPO、再冻结编辑者用 GRPO 训练策略，交替 10 轮；可执行 hook 补丁、证据批与任务不相交迁移批、官方 held-out 测试。WebShop 成功 22.2→45.8%，ALFWorld 41.8／47.9→94.8／90.7%，DBBench 59.0→66.0%；单 9B 骨干、无多 seed，代码根 LICENSE 未见，HF 模型卡另标 Apache-2.0，属代码/工具演化＋权重更新而非机制无界自改。
- [EvoGraph: History-Aware and Scope-Constrained Skill Evolution for Coding Agents](https://arxiv.org/abs/2612.28888)，v1 2026-12-17 15:13:11 UTC，近7天首次收录（comments 称 ICLR 2027 录用）：用版本/修订/派生/合并边的 EHG 保存技能历史，按通用＋当前仓库作用域检索和修改，冻结模型、在线积累外部技能。四骨干八项解出率均最高，Qwen3.6-27B SWE-bench Verified／Pro 71.2／52.26%；污染调用变体 341/407→完整版 17/441，但官方题顺序用于后续技能更新，未报多 seed；Apache-2.0。
- [Thinking Fast When You Have No Time: Training Reasoning LLMs Under Time Constraints](https://arxiv.org/abs/2612.29871)，v1 2026-12-18 01:54:19 UTC，近7天首次收录（comments 称 ICLR 2027 录用）：五道数学题共享一个回答 token 预算，只以答题正确数训练 PPO／GRPO；GSM8K-Quiz PPO 72.07±1.34%、458.5±19.4 token/组，比单题 PPO 少约49% token且高1.53点；Math-Quiz 59.27±1.60%、916.4±41.7，token少约29%。仅数学1.5B–3B、只计生成 token 非墙钟；论文所写 quiz-rl 仓库本次 404，代码/许可证未核。
- [EnergyGradMem: Learning an Energy Function for Test-Time Memory Writing](https://arxiv.org/abs/2612.28909)，v1 2026-12-17 15:23:17 UTC，近7天首次收录：下游 READ loss 二阶训练上下文–记忆能量头，推理只更新 memory 状态、冻结模型权重。dense MQAR 的 N=64 默认变体 token acc 73.6±7.3%、EM 0%，低于 GradMem 99.3±0.1%／66.5±4.7%；训练采样写入步数/学习率后 97.2±0.4%／18.6±4.4%，仍落后重建 EM。只测小模型、合成 MQAR、≤128 token，作者承认不保证 Write 收敛或每步降低 READ；实验分支 MIT。
- [LotusTea-Bench: Benchmarking Interaction-Induced State Memory in Video World Models](https://arxiv.org/abs/2612.28941)，v1 2026-12-17 15:34:41 UTC，近7天首次收录：649 个真实互动＋两种机器人仿真，1,947 实例、53 类任务、3 种动作接口；门控检查可观测与交互物理，再评物品清点/外观/空间关系。15 个视频世界模型最高 Memory Score 54.79（Seedance 2.0 与 2.5 约54.8），人类 Elo 榜首为 Seedance 2.5；与人类 Elo 相关0.92，但 LPIPS/MS-SSIM 会错排；闭源模型、单主裁判、人评375判断。代码 Apache-2.0、数据集 CC BY 4.0，公开150个dev真值，余1797 withheld。
- [EarthDataBench: Benchmarking LLM Agents for Long-Horizon Scientific Data Production](https://arxiv.org/abs/2612.29183)，v1 2026-12-17 17:18:16 UTC，近7天首次收录（comments 称 ICLR 2027 录用）：40 个来自论文的可执行地球科学数据生产任务、7主题、11模型17配置；以专家参考与独立验证累计评分。Base 1,000 结果中交付86.0%、科学一致59.2%、专家参考级15.0%、独立验证超过专家仅0.7%；181零分中140为交付失败。仅既定任务的数据生产，不是自主假设发现；可能见过来源论文。全量数据/评测脚本称录用后发布，当前只见匿名七例样例，未见许可证。

以上 6 篇均为 v1 且 `updated=published`，按近 7 天首次收录计数；严格 24 小时新提交或修订 0，30 天专题补读 0。作者、阅读范围、方法、结果、限制及工件状态见[2026-12-21 日报](../daily/2026-12-21.md)。

## 2026-12-22 首次收录

- [Delta3R](https://arxiv.org/abs/2612.31363)，v1 2026-12-18 18:59:56 UTC，近7天精选；帧级 Delta Attention 固定状态流式三维重建，模块峰值显存下降约39%–41%；长程漂移仍在，代码权重许可未核。
- [Recursive Task Evolution](https://arxiv.org/abs/2612.10994)，v1 12-07、v2 12-16，30天专题；失败引导技能／状态嫁接，两轮任务演化后5.8k轨迹SFT，27B Terminal-Bench 2.1 pass@1 42.70%→62.64%；构建输入预算明显增加，不等于机制自身递归升级；代码权重未核。
- [EBM](https://arxiv.org/abs/2612.06712)，v1 12-04，30天专题；命题＋证据＋可修订状态的非参数记忆，保留未决假设有收益；仅Database/Poker，非权重持续训练；代码Apache-2.0，模型另行许可。

作者、证据、阅读范围与局限见[12月22日日报](../daily/2026-12-22.md)。

## 2026-12-23 首次收录

- [SMAT](https://arxiv.org/abs/2612.34628)，v1 12-21，近7天精选；动态团队结构及共享上下文，非在线权重训练。
- [SwiftWAM](https://arxiv.org/abs/2612.29342)，v1 12-17，近7天精选；滚动latent世界动作模型，冻结编码器与任务内历史。
- [OEABench](https://arxiv.org/abs/2612.19105)，版本页v1显示11-30，与ID月份不一致待核，30天专题；5154题、17模型，证据归因评测。

方法、作者、结果与工件边界见[12月23日日报](../daily/2026-12-23.md)。

## 2026-12-24 首次收录

- [Measure First](https://arxiv.org/abs/2612.36359)，v1 12-22，2612.15967扩展稿合并；重复运行噪声与科研循环接受规则。
- [Activation Modulation](https://arxiv.org/abs/2612.30544)，v1 12-18；敏感激活方向保护，训练期持续学习。
- [AlienLab](https://arxiv.org/abs/2612.37602)，v1 12-22；视觉实验、隐藏测试及证据支撑的反事实科学发现评测。

三篇均近7天首次正式精选；方法、作者、结果和工件缺口见[12月24日日报](../daily/2026-12-24.md)。

## 2026-12-25 首次收录

- 2612.39739 v1（12-23 UTC）：The Harness；固定权重，演化程序／技能，代码许可待核。见[日报](../daily/2026-12-25.md)。
- 2612.39702 v1（12-23 UTC）：ResearchTree；理论论文分解评测与Curriculum RL；工件许可待核。
- 2612.39582 v1（12-23 UTC）：Intuit-WAM；参数记忆门控冻结世界模型，代码权重待核。
