// 王延泽 — CV (port of resume-zh-print.typ into minimalistic-latex-cv template)
#import "@preview/minimalistic-latex-cv:0.1.1": cv, entry

#show: cv.with(
  name: "王延泽",
  metadata: (
    email: " wyz2016zxc@outlook.com",
    telephone: "+86 155 3825 5707",
    homepage: "https://keinmal.top",
    github: "GitHub: hiraethecho",
    orcid: "ORCID: 0009-0003-3661-1890",
  ),
  lang: "zh",
)

// Keep the template's LaTeX look for Latin text; fall back to a serif CJK font
// #set text(font: ("New Computer Modern", "FandolSong"))
#set text(font: ("CodeNewRoman Nerd Font Mono", "LXGW WenKai Mono"), size: 14pt)


= 经历
== 教育背景

#entry(
  title: "理学博士（在读）· 基础数学",
  name: "中国科学院数学与系统科学研究院",
  date: "预计 2027 年 6 月毕业",
)
*研究方向：* 双有理几何——Sarkisov 纲领、代数可积叶层化

#entry(
  title: "理学硕士",
  name: "中国科学院数学与系统科学研究院",
)

#entry(
  title: "理学学士",
  name: "北京航空航天大学",
)
期间任线性代数、代数几何助教。

== 荣誉奖项

- 美国大学生数学建模竞赛（MCM/ICM）— 一等奖（Meritorious Winner，两次）
- 北京航空航天大学华罗庚奖学金（两次）

= 技能

- *AI 实践：* PyTorch 模型训练与微调；大语言模型训练流程；智能体框架与研究 harness 搭建。
- *AI4Math：* AI 生成数学结果的人工验证；Lean 4 形式化。
- *工程与工具：* 熟练使用 Linux、Git、Codex、pi 等开发工具；Python、C++、Rust、C、LaTeX；CLI / TUI 应用开发（ratatui）。

= 项目

== 模型

- *小型语言模型训练：* 复现 #link("https://github.com/hiraethecho/GPT_teacher-3.37M-cn")[*极小中文模型*] 与 #link("https://github.com/hiraethecho/MiniMind")[*MiniMind*] 训练流程；通过 #link("https://github.com/hiraethecho/tiny-reasoning-rl-lab")[*tiny-reasoning-rl-lab*] 实践小模型强化学习，并完成 Qwen3-0.6B 数学 LoRA 微调。
- #link("https://github.com/hiraethecho/ARnDlm")[*ARnDlm*]：聚焦自回归语言模型（AR）与扩散语言模型（DLM）的比较；在统一数据和评估流程下，研究模型实现、训练起点、训练阶段顺序、基础模型及 A2D 实现等因素。

#pagebreak()
== 智能体

- #link("https://github.com/hiraethecho/micro-agent")[*micro-agent*]：轻量软件工程智能体，支持 ask / auto / yolo 门禁模式、JSONL会话管理、动态 system prompt 方式加载 Skills 与 #raw("AGENTS.md").
- #link("https://github.com/hiraethecho/DiAgent")[*DiAgent*]：基于 jujutsu 探索非线性对话历史、文本差异与分布式智能体协作。
- #link("https://github.com/hiraethecho/AiKit")[*AiKit*]：面向 pi、opencode、Codex 等编码智能体的 Skills、插件、智能体与部署工具集合。
- *AI4Math：* 修改 #link("https://github.com/hiraethecho/Rethlas")[*Rethlas*] 以适配个人数学研究工作流；参与 #link("https://prove2.me")[*prove2.me*] 的 Lean 4 形式化实践。
- #link("https://github.com/hiraethecho/lean-toric")[*lean-toric*]：使用 Lean 4 与 mathlib 形式化环面几何中的格、锥、扇及相关构造。

== 软件

- *系统与终端工具：* #link("https://github.com/hiraethecho/suckless")[*suckless*]（C，dwm / dwmblocks）；#link("https://github.com/hiraethecho/calman")[*Calman*]（Rust，任务与事件管理）；#link("https://github.com/hiraethecho/markerss")[*Markerss*]（Rust，TUI RSS）；#link("https://github.com/hiraethecho/cutui")[*cutui*]（Rust，TUI 视频剪辑）。
- *网站：* #link("https://github.com/hiraethecho/lichtung")[*Lichtung*]（Hugo 主题）；#link("https://github.com/hiraethecho/mumble")[*mumble*]（Cloudflare 留言板）。

= 论文与报告

== 发表论文

#entry(
  title: "Sarkisov Program for Algebraically Integrable Adjoint Foliated Structures",
  name: "Yifei Chen, Jihao Liu, and Yanze Wang",
  date: "2026",
)
- *Journal:* _International Mathematics Research Notices_, 2026(6): rnag045.

#entry(
  title: "Flop between algebraically integrable foliations on potentially KLT varieties",
  name: "Yifei Chen, Jihao Liu, and Yanze Wang",
  date: "2025",
)
- *Journal:* _International Journal of Mathematics_, 36(11): 2550035.

#entry(
  title: "A Note on the Sarkisov Program",
  name: "Yifei Chen and Yanze Wang",
  date: "2025",
)
- *In:* _Higher Dimensional Algebraic Geometry: A Volume in Honor of V. V. Shokurov_, LMS Lecture Note Series, pp. 231–263, Cambridge University Press.

== 学术报告

#entry(
  title: "代数可积与三维叶状结构的 Sarkisov 纲领",
  name: "报告人",
  date: "2026",
  location: "西交利物浦大学",
)


