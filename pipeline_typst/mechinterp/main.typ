// 从内部理解人工智能：面向 AI 安全的机制可解释性现状（中文译本）
// Typst 0.15+
#set page(
  paper: "a4",
  margin: (x: 2.0cm, top: 2.2cm, bottom: 2.0cm),
  numbering: "1",
  header: context {
    let p = counter(page).get().first()
    if p > 2 [
      #set text(size: 8.5pt, fill: luma(110))
      从内部理解人工智能：面向 AI 安全的机制可解释性现状
      #h(1fr)
      坟头草译
    ]
  },
  footer: context [
    #set text(size: 8.5pt, fill: luma(110))
    #align(center)[#counter(page).display("1")]
  ],
)
#set text(font: ("Times New Roman", "Noto Serif SC", "New Computer Modern"), size: 10.5pt, lang: "zh", region: "cn")
#set par(justify: true, leading: 0.85em, spacing: 0.95em, first-line-indent: (amount: 2em, all: true))
#show raw: set text(font: ("Consolas", "Noto Sans SC"), size: 9pt)
#show heading.where(level: 1): it => {
  pagebreak(weak: true)
  block(above: 0.5em, below: 1.1em)[
    #set text(size: 19pt, weight: "bold")
    #it
  ]
}
#show heading.where(level: 2): set text(size: 14.5pt, weight: "bold")
#show heading.where(level: 3): set text(size: 12.2pt, weight: "bold")
#show heading.where(level: 4): set text(size: 11pt, weight: "bold")
#set heading(bookmarked: true, outlined: true)
#set math.equation(numbering: none)
#set table(stroke: (x, y) => if y == 0 or x == 0 { 0.6pt + luma(90) } else { 0.35pt + luma(160) }, inset: 4pt)
#show table: set text(size: 8.6pt)
#show table: set par(justify: false, first-line-indent: 0em, leading: 0.5em)

#import "lib.typ": *

#set document(
  title: "从内部理解人工智能：面向 AI 安全的机制可解释性现状",
  author: "坟头草 译",
)

// 源文段落标记 [P] 仅用于分段，不显示
#show regex("\\[P\\] ?"): none

// ================= 封面 =================
#page(header: none, footer: none)[
  #v(3.2cm)
  #align(center)[
    #text(size: 27pt, weight: "bold")[从内部理解人工智能]
    #v(0.5cm)
    #text(size: 16pt)[面向 AI 安全的机制可解释性现状]
    #v(1.6cm)
    #text(size: 11pt, fill: luma(80))[Understanding AI from the Inside:]
    #v(0.15cm)
    #text(size: 11pt, fill: luma(80))[The State of Mechanistic Interpretability for AI Safety]
    #v(2.2cm)
    #text(size: 13pt)[坟头草 译]
    #v(2.6cm)
    #block(width: 78%)[
      #set text(size: 9.3pt, fill: luma(80))
      #set par(first-line-indent: 0em, leading: 0.7em)
      原著：Fazl Barez, Tung-Yu Wu, Hunar Batra, et al.（2026）\
      原文：arXiv:2611.08438v2 [cs.CL]\
      项目主页：https://tsglab.github.io/mi_survey/
    ]
  ]
]

// ================= 扉页信息与摘要 =================
#page(header: none)[
  #align(center)[
    #text(size: 15pt, weight: "bold")[从内部理解人工智能：面向 AI 安全的机制可解释性现状]
  ]
  #v(0.8em)
  #text(size: 9.5pt, fill: luma(70))[
    *原作者：* Fazl Barez, Tung-Yu Wu, Hunar Batra, Gabriele Dominici, Florent Draye, Yanai Elazar, Damiano Fornasiere, Antía García, Abir Harrasse, Riley Harris, Sara Hooker, Michael Lan, Belinda Z. Li, Aaron Maiwald, Narmeen Fatimah Oozeer, Naomi Saphra, Or David Shafran, Adi Simhi, Robert Trager, Shriyash Kaustubh Upadhyay, Ziyu Yao, Yu Zhao, Shay B. Cohen, Mor Geva, Yoshua Bengio, Stella Biderman, Hassan Sajjad.\
    *主要单位：* 牛津大学、Martian、MIT、Anthropic、意大利瑞士大学、马克斯·普朗克智能系统研究所、Bar-Ilan 大学、LawZero、Adaption Labs、波士顿大学、特拉维夫大学、以色列理工学院、乔治梅森大学、爱丁堡大学、Mila／蒙特利尔大学、EleutherAI、纽约大学阿布扎比分校与达尔豪斯大学。\
    *通讯作者：* fazl\@robots.ox.ac.uk
  ]
  #v(0.6em)
  #align(center)[#text(size: 13pt, weight: "bold")[摘　要]]
  #v(0.2em)
  #par(first-line-indent: 2em)[
    神经网络很可能成为人类历史上最具影响力的造物之一。随着这些系统能力增强、自主性提高，它们危害社会的可能性也在增大，人工智能安全因而成为我们这个时代的核心挑战之一。然而，我们仍在不断构建愈发强大的系统，却并不完全理解它们如何工作、在陌生情境下会如何表现，或如何可靠地控制它们。机制可解释性提供了一条理解这些系统的路径：通过研究其内部表征与计算，来评估、预测和控制模型行为。本综述面向人工智能安全，考察机制可解释性的研究进展，旨在回答这样一个问题：*理解模型如何工作，真的能让它们更安全吗？*
  ]
  #par(first-line-indent: 2em)[
    我们把机制可解释性置于更广阔的可解释性研究背景中，将其机制性证据与行为评估相比较，并讨论两类方法如何协同增进对模型的理解与安全防护。我们介绍机制可解释性的基础——包括特征、多义性（polysemanticity）、Transformer 计算与电路——并综述特征提取与分析、电路发现与因果验证、用自然语言解释中间表征、学习动力学以及训练数据归因等方法。除梳理既有方法外，我们还提出一个用于评估机制可解释性主张的统一框架，并依据目标、假设与权衡刻画六种研究取向。最后，我们考察机制性理解如何支撑人工智能安全（包括知识编辑、引导与监控），并评估其局限、失效模式、开放问题，以及它与行为安全措施之间的关系。我们还发布了一个代码笔记本仓库，其中包含可复现本综述所涉方法关键发现的完整示例，便于读者通过动手实验建立直觉。
  ]
  #v(0.4em)
  #text(size: 9pt)[*项目资源：* 代码笔记本 https://github.com/TSGLAB/Interpretability_Survey_Safety ；项目主页 https://tsglab.github.io/mi_survey/]
  #v(0.8em)
  #line(length: 100%, stroke: 0.5pt + luma(180))
  #v(0.3em)
  #text(size: 11.5pt, weight: "bold")[翻译说明]
  #par(first-line-indent: 2em)[
    本书系根据 arXiv:2611.08438v2（2026 年 11 月）英文原文直接译出的中文全译本。译文力求术语统一、表达自然：*mechanistic interpretability* 译为“机制可解释性”（简称 MI），*feature* 译为“特征”，*sparse autoencoder (SAE)* 译为“稀疏自编码器（SAE）”，*circuit* 译为“电路”，*polysemanticity* 译为“多义性”，*superposition* 译为“叠加”，*steering vector* 译为“引导向量”，*probing* 译为“探针／探测”。公式采用 Typst 数学排版，保留原文数学结构；图与表按原书编号保留，图中的英文标注保持原样；参考文献保留英文著录信息，以便检索。原文中的彩色提示框（定义、关键结论、要点总结等）以对应颜色的边栏框呈现。原书内容、图表与引文的版权归原作者所有；中文译文仅供学习与研究使用。
  ]
]

// ================= 目录 =================
#page(header: none, footer: none)[
  #align(center)[#text(size: 18pt, weight: "bold")[目　录]]
  #v(0.4em)
  #outline(title: none, depth: 3, indent: 1.2em)
]

// ================= 正文 =================
#include "ch01.typ"
#include "ch02.typ"
#include "ch03.typ"
#include "ch04.typ"
#include "ch05.typ"
#include "ch06.typ"
#include "ch07.typ"
#include "ch08.typ"
#include "ch09.typ"
#include "ch10.typ"
#include "ch11.typ"
#include "ch12.typ"
#include "ch13.typ"
#include "ch14.typ"
#include "ch15.typ"
#include "ack.typ"
#include "refs.typ"
#include "appA.typ"
#include "appB.typ"
#include "appC.typ"
