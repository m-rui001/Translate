// =====================================================================
// 图 1 —— 面向 AI 安全的可解释性研究全景（海报式总览）
// 原图：images/1_General_summary.png（2031×1138）
// 结构：四栏——动机与概念 / 技术方法 / 研究方向 / 安全与开放问题，
//       每栏若干白底圆角卡片，底部渐变箭头串联。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_mk.typ": *

#let W = 2031
#let H = 1138
#let wcm = 20.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial",), size: 5pt, lang: "zh", region: "cn")

#let card(x, y, w, h, title, body, title-col: ink, ts: 5.8pt, bs: 4.6pt) = {
  rrect(P, u: u, x, y, w, h, fill: white, stroke: (paint: rgb("#d8d8d8"), thickness: 0.8pt), r: 10)
  // 标题与正文均限制在卡片内宽并自动换行（左对齐、上对齐）
  let iw = (w - 22) * u * 1cm
  draw.content(P(x + 10, y + 8), anchor: "north-west",
    block(width: iw, text(size: ts, fill: title-col, weight: "bold", title)))
  draw.content(P(x + 10, y + 36), anchor: "north-west",
    block(width: iw, text(size: bs, fill: ink, body)))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 标题
  txt(P, 14, 22, [面向 AI 安全的可解释性研究现状综述], size: 12.5pt, anchor: "west", weight: "bold")
  txt(P, 14, 56, [基础、方法和研究方向综述], size: 10pt, fill: rgb("#555555"), anchor: "west")

  // ---------------- 四栏背景 ----------------
  rrect(P, u: u, 6, 120, 455, 700, fill: rgb("#e8ecfb"), r: 12)
  rrect(P, u: u, 520, 120, 530, 890, fill: rgb("#e2f6e5"), r: 12)
  rrect(P, u: u, 1100, 120, 405, 990, fill: rgb("#fdf1cf"), r: 12)
  rrect(P, u: u, 1560, 120, 465, 670, fill: rgb("#f9dcdc"), r: 12)
  txt(P, 233, 168, [动机与], size: 11pt, fill: rgb("#3b5aa8"), weight: "bold")
  txt(P, 233, 208, [概念], size: 11pt, fill: rgb("#3b5aa8"), weight: "bold")
  txt(P, 785, 168, [技术方法], size: 11pt, fill: rgb("#2f7a4a"), weight: "bold")
  txt(P, 1302, 168, [研究], size: 11pt, fill: rgb("#8a6a20"), weight: "bold")
  txt(P, 1302, 208, [方向], size: 11pt, fill: rgb("#8a6a20"), weight: "bold")
  txt(P, 1792, 168, [安全与开放], size: 11pt, fill: rgb("#9a3030"), weight: "bold")
  txt(P, 1792, 208, [问题], size: 11pt, fill: rgb("#9a3030"), weight: "bold")

  // ---------------- 第一栏 ----------------
  card(34, 268, 392, 78, [行为评估的局限性], "")
  card(34, 358, 392, 92, [可解释性方法概述], [行为评估、归因、
基于概念、探测])
  card(34, 462, 392, 98, [核心概念], [多义性、特征、
Transformer 计算、
回路])
  card(34, 572, 392, 115, [核心假设], [线性表示、叠加、
特权访问、普适性与
柏拉图式表示])

  // ---------------- 第二栏 ----------------
  card(560, 228, 440, 86, [特征提取与分析], [SAE、转码器、CLT、交叉编码器、
DAS、NMF、PCA、ICA])
  card(560, 320, 440, 96, [回路], [激活修补、路径修补、
回路发现、统一评估
框架])
  card(560, 422, 440, 100, [理解中间
表示], [Logit Lens、Tuned Lens、Jacobian Lens、
Patchscopes、LatentQA、探针])
  card(560, 528, 440, 100, [表示分析], [模型差异分析、知识
定位、表示
工程])
  card(560, 634, 440, 100, [学习动态], [相变、SLT、涌现
能力、训练时干预、
机器遗忘])
  card(560, 740, 440, 76, [训练数据归因], [逐字 TDA、基于梯度的 TDA])

  // ---------------- 第三栏 ----------------
  card(1140, 290, 330, 92, [实用
可解释性：], [面向代理任务的
安全干预])
  card(1140, 392, 330, 98, [宏大可解释性：], [迈向完整的
机制性理解])
  card(1140, 500, 330, 98, [发展性
可解释性：], [刻画模型的
学习方式])
  card(1140, 608, 330, 86, [跨时
可解释性：], [理解模型行为的
成因。])
  card(1140, 704, 330, 90, [内省
可解释性：], [模型自我
解释])
  card(1140, 804, 330, 100, [自动化
可解释性：], [通过自动化
扩展发现])

  // ---------------- 第四栏 ----------------
  card(1600, 268, 385, 130, [安全应用], [概念擦除与模型编辑、
引导向量与机制监测、
可解释性智能体、
风险与失效模式])
  card(1600, 408, 385, 145, [未决问题], [何时需要机制性理解？
评估方法、可扩展性与
对抗鲁棒性、对齐、
解释 vs. 真实、
代理保真度、
可迁移性])

  // ---------------- 底部渐变箭头 ----------------
  let g1 = gradient.linear(rgb("#dce7fb"), rgb("#c9f0e0"), angle: 0deg)
  let g2 = gradient.linear(rgb("#c9f0e0"), rgb("#fde7c0"), angle: 0deg)
  let g3 = gradient.linear(rgb("#fde7c0"), rgb("#f8c9c9"), angle: 0deg)
  // 第一栏 → 第二栏（粗渐变 U 形箭头，向右进入第二栏）
  draw.catmull(P(175, 792), P(175, 920), P(230, 945), P(360, 945), P(455, 945),
    stroke: (paint: g1, thickness: 22pt, cap: "round"))
  draw.line(P(445, 890), P(525, 945), P(445, 1000), close: true, fill: rgb("#c9f0e0"), stroke: none)
  // 第二栏 → 第三栏（短水平渐变箭头）
  draw.line(P(1035, 590), P(1065, 590),
    stroke: (paint: g2, thickness: 20pt, cap: "round"))
  draw.line(P(1055, 548), P(1125, 590), P(1055, 632), close: true, fill: rgb("#fde7c0"), stroke: none)
  // 第三栏 → 第四栏（粗渐变弯箭头，向上进入第四栏底部）
  draw.catmull(P(1440, 945), P(1580, 945), P(1675, 930), P(1705, 880), P(1705, 855),
    stroke: (paint: g3, thickness: 22pt, cap: "round"))
  draw.line(P(1650, 865), P(1705, 795), P(1760, 865), close: true, fill: rgb("#f8c9c9"), stroke: none)
})
