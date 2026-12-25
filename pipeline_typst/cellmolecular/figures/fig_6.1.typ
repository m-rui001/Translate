// =====================================================================
// 图 6.1 —— 贯穿生命的自由能流动（Free Energy Flow Through Life）
// 原图：figures/fig_6.1.png（1246×935）
// 三行流程：光能→化学能；化学能→高能中间物（ATP）；高能中间物→细胞做功。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 1246
#let H = 935
#let k = kit(W, H, wcm: 14.0)
#let (P, arr, txt, u) = (k.P, k.arr, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 2.8pt, lang: "zh", region: "cn")

#let purple = rgb("#7a3fa0")
#let red = rgb("#e01010")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 标题
  txt(645, 78, [自由能流经生命], size: 8.73pt, weight: "bold")

  // ================= 第 1 行 =================
  txt(135, 205, [1. 可见\光], size: 8.73pt, weight: "bold")
  txt(140, 315, [光-\自养生物], size: 8.39pt, weight: "bold", fill: purple)
  arr((280, 265), (785, 265), col: ink, t: 5pt, scale: 0.85)
  txt(550, 245, [光合作用], size: 8.39pt, weight: "bold")
  txt(555, 305, [（还原反应）], size: 8.39pt, weight: "bold")
  txt(1000, 245, [化学能\（营养物质，主要是\葡萄糖）], size: 8.73pt, weight: "bold")

  // ================= 第 2 行 =================
  txt(140, 550, [2. 化学能\（营养物质）], size: 8.73pt, weight: "bold")
  txt(140, 620, [所有生物体], size: 8.73pt, weight: "bold", fill: purple)
  arr((385, 535), (780, 535), col: ink, t: 5pt, scale: 0.85)
  txt(560, 505, [发酵，\呼吸], size: 8.39pt, weight: "bold")
  txt(560, 610, [（还原和\氧化反应）], size: 8.39pt, weight: "bold")
  draw.content(P(965, 520), anchor: "center", text(size: 8.73pt, weight: "bold")[
    High energy \ intermediates \ (#text(fill: red)[ATP])
  ])

  // ================= 第 3 行 =================
  txt(150, 810, [3. 高能\中间体], size: 8.73pt, weight: "bold")
  txt(150, 875, [所有生物体], size: 8.39pt, weight: "bold", fill: purple)
  arr((375, 828), (775, 828), col: ink, t: 5pt, scale: 0.85)
  txt(545, 800, [偶联的], size: 8.39pt, weight: "bold")
  txt(540, 868, [水解], size: 8.39pt, weight: "bold")
  draw.content(P(955, 800), anchor: "center", text(size: 8.73pt, weight: "bold")[
    metabolism, \ growth, etc. \ (#text(fill: red)[细胞工作])
  ])
})
