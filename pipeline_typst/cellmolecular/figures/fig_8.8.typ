// =====================================================================
// 图 8.8 —— Meselson-Stahl 实验与三种预测
// 原图：figures/fig_8.8.png（1091×625）
// 重 DNA（红）→ 在 14N 中繁殖一代后三条可能途径：1) 50/50 重+轻；
// 2) 全中间密度；3) 全中间密度（每代交替）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 1091
#let H = 625
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ln, arr, poly, curve, txt, u) = (k.P, k.rect, k.ln, k.arr, k.poly, k.curve, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 2.84pt, lang: "zh", region: "cn")

#let redc = rgb("#e01010")
#let bluec = rgb("#1a2ad0")

// DNA 条带示意：x 起点，y 顶部，颜色序列（每个元素为一列）
#let tube(x, y, cols) = {
  let w = cols.len() * 14 + 6
  rect(x - 4, y - 6, x + w + 4, y + 146, fill: rgb("#f8f8f8"), stroke: st(rgb("#c8c8c8"), 1pt))
  for (i, col) in cols.enumerate() {
    let cx = x + i * 14
    ln((cx, y), (cx, y + 130), stroke: st(col, 7pt))
    ln((cx, y + 4), (cx, y + 128), stroke: st(col, 3pt, dash: (1.5pt, 3pt)))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 标题 ----------------
  txt(545, 32, [梅塞尔森-斯塔尔实验和预测], size: 11.01pt, weight: "bold")

  // ---------------- 顶部：轻 DNA ----------------
  tube(530, 95, (bluec, bluec))
  draw.content(P(582, 100), anchor: "north-west", text(size: 7.46pt, weight: "bold")[
    DNA from cells cultured \ in light #text(fill: redc)[#super[14]N] isotope
  ])

  // ---------------- 左侧：重 DNA ----------------
  tube(95, 350, (redc, redc))
  draw.content(P(20, 505), anchor: "north-west", text(size: 7.81pt, weight: "bold")[
    All DNA \ tagged with \ heavy #text(fill: redc)[#super[15]N] \ isotope
  ])

  // 斜向文字与箭头
  txt(350, 200, [Grow cells in #text(fill: redc)[#super[14]N] for \ many generations], size: 9.24pt, weight: "bold", angle: -30deg)
  arr((505, 148), (140, 330), t: 2.6pt, scale: 0.65)

  // ---------------- 三条预测路径 ----------------
  // 路径 1：50/50
  arr((140, 415), (795, 262), t: 2.6pt, scale: 0.6)
  txt(470, 312, [1], size: 8.53pt, weight: "bold")
  tube(798, 200, (bluec, bluec))
  txt(850, 250, [+], size: 9.24pt, weight: "bold")
  tube(878, 200, (redc, redc))
  draw.content(P(920, 218), anchor: "north-west", text(size: 7.81pt, weight: "bold")[
    50%/50% \ heavy and \ light DNA
  ])

  // 路径 2：100% 中间密度（一条杂交带）
  arr((140, 420), (575, 375), t: 2.6pt, scale: 0.6)
  txt(290, 405, [2], size: 8.53pt, weight: "bold")
  tube(576, 355, (bluec, redc))
  draw.content(P(622, 368), anchor: "north-west", text(size: 7.81pt, weight: "bold")[
    100% middle- \ weight DNA
  ])

  // 路径 3：100% 中间密度（杂交重复）
  arr((140, 430), (825, 505), t: 2.6pt, scale: 0.6)
  txt(400, 468, [3], size: 8.53pt, weight: "bold")
  tube(825, 490, (bluec, redc, bluec, redc))
  draw.content(P(880, 505), anchor: "north-west", text(size: 7.81pt, weight: "bold")[
    100% middle- \ weight DNA
  ])

  // ---------------- 底部说明 ----------------
  draw.content(P(545, 545), anchor: "north", text(size: 8.17pt, weight: "bold")[
    Grow cells one generation in \ #super[14]N medium; 3 possible outcomes
  ])
})
