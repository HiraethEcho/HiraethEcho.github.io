---
title: 自述
summary: 更详细的自述报告
draft: true
---

# 自述报告

一个更详细的整体的报告

toc

## Math

首先是我在数学方面的工作。

### 古法数学

大约2026年6月之前的成果，完全没有借助AI的内容。发表论文集中在 Birational Geometry for Foliation, 尤其在 Minimal model program 方面。  
下面是一些快速的介绍和方便理解（但不完全准确的）解释。

Algebraic Geometry 是通过代数方法研究集合对象的学科，并且其主要对象是由多项式定义的集合，例如 $\mathbb{C}^n$ 中由多项式组 $f_i(x_1,\ldots, x_n)=0$，当然我们更经常考虑射影空间$\mathbb{P}^n$中的对象。它们通常被称为代数簇。  
类似微分流形与光滑函数绑定，代数簇与多项式绑定，代数簇之间的态射也由多项式定义。而且代数簇也有通过局部开集粘贴的构造方式。  
Birational Geometry 是代数几何的一个分支，研究代数簇之间的有理映射 rational map，也即多项式分式 $\frac{f(x)}{g(x)}$ 描述。这种映射通常只能在开集上定义，例如

\[ \mathbb{P}^2 \dashrightarrow \mathbb{P}^2, [x,y,z] \to [1/x,1/y,1/z]=[yz,zx,xy] \]

它在三个点上 $[1,0,0],[0,1,0],[0,0,1]$ 上没有定义。  
和许多其他数学分支一样，Birational Geometry 也有一个重要的目标是分类问题，其中一个重要的工具是 Minimal Model Program (MMP)，它的目标是将代数簇通过一系列 birational map 转换为一个更简单的模型。

\[X=X_0 \dashrightarrow X_1 \dashrightarrow \cdots \dashrightarrow X_n=Y\]

衡量所谓 `Minimal` 的标准是通过 Canonical divisor $K_X$，它和微分形式 $\omega= \mathrm d x_1 \wedge \cdots \wedge \mathrm d x_n$ 相关。  
MMP 的终点有两种类型：Minimal model $Y$ 和 Mori fiber space $Y \to Z$。MMP 的结果可能不唯一，但总是同一类型。  
自然的问题是，不同结果之间的关系是什么？Sarkisov program 研究不同 Mori fiber space 之间的关系，而 Flop 研究不同 Minimal model 之间的关系。  
Foliation 是对 canonical divisor 的一个推广：可以将 $\omega$ 视为从切丛 $T_X$ 上诱导的一个线丛 $K_X=\wedge^n T_X^_$，而 Foliation 是从切丛 $T_X$ 的一个子丛 $F \subset T_X$诱导，它的秩 $r$ 小于 $\dim X=n$，于是可以定义 $K_F=\wedge^r F^_$。
可以用一个简单的例子 $\omega_F=\mathrm d x_1 \wedge \cdots \wedge \mathrm d x_r$ 来辅助理解。

#### Sarkisov

Sarkisov Program的结果是，两个 Mori fiber space 之间的关系可以通过一系列 Sarkisov link 来描述。

#### Flop

Flop decomposes 的结果是，两个 Minimal model 之间的关系可以通过一系列 Flop 来描述。

对于 non-$\mathbb Q$-factorial （一种非光滑性） 的代数簇，可以提升到 $\mathbb Q$-factorial varieties。

### AI-assisted

自 2026年6月之后，我开始尝试使用 AI 来辅助我的数学研究，有一些初步结果。

#### LER

在代数簇上可以定义相交数，可以通过积分的方式来理解。尤其重要的相交数是 $\omega$ 在曲线上的积分 $\int_C \omega$，由此可以定义曲线的一种长度。  
当曲线长度为 $n+1,n=\dim X$时，迫使 $X\cong \mathbb P^n$. 除此之外还有一些类似的关于射影空间的判别法，例如使用 fano index 等。  
随着 Foliation 的相关进展，可以讨论类似的问题。考虑 $\omega_F$ 定义的长度，它的界以及达到界时对代数簇的描述。  
期望的结论是： $-\omega_F\cdot C \leq r+1$, and $F=T_{X/Y}$ for $X\to Y$ if equality holds.

#### Affine Automorphisms

Sarkisov Program的一个应用是分析仿射空间自同构。$\mathbb A^n \to \mathbb A^n$ 可以拓展为 $\mathbb P^n \dashrightarrow \mathbb P^n$，并且可以通过 Sarkisov link 分解为一系列 elementary link。  
例如 nagata automorphsim 可以分解为 8 个 elementary link，这提供一种几何解释。  
nagata automorphism 可以通过 locally nilpotent derivation $D$ 和多项式 $q=zx+y^2\in \ker D$ 来构造： $\alpha = \exp (qD)$。  
可以研究类似结构的多项式自同构的几何解释。

#### Flop

对于 non-$\mathbb Q$-factorial varieties 尝试另一种提升。

## AI

对 AI 的研究分为两部分：模型和智能体。

### Model

现在主流的基于 transformer 的自回归式模型：  
通常由一个嵌入、多个 block、一个输出层组成。每个block由一个 self-attention 和一个 feed-forward 组成。

dLM 扩散式语言模型，仿照生图模型的思路。优势是并行生成，缺点是双向注意力导致的计算量增长。

NCM next concept model，非常新的实验性模型，动机是先生成概念的大纲，再逐步加细成详细的文本，每一层需要单独的嵌入空间。  
符合人类思维，但暂时没什么实际应用。

### Agents

Agent = Model + Harness  
模型本身只能生成文本，Harness 提供一个环境来执行文本所描述的操作，给模型反馈，并且处理人输入的信息。  
通常来说，一个 Harness 的核心是它的 agent loop：将用户的输入交给模型，按照模型的指示操作并提供反馈，循环这个过程直到模型决定停止，将结果返回用户。  
在这个基础上添加各种辅助功能：会话管理 Skills, MCP 等工具植入，权限控制，记忆功能等

micro-agent basic loop

pi and extensions

和模型本身的自回归性质强相关，所有 Harness 都本质上是维护一个对话。  
我希望设计一个非对话模式的 Harness，以项目中的文件为主体，维护的是文件及其变更历史，而非对话模式的历史。
