// =====================================================================
//  图 ch12_fig15 —— 自适应反馈式声学传感器信号处理框图
//  MEMS 悬臂梁（偏转 x、热作动 θ）→ 压阻读出：前置放大 u_s → 高通滤波 u_AC
//  → 自适应反馈信号（切换开关、包络检测器、图 12.14 电路）→ 传感信号
//  原图：figures/ch12_fig15.png（685×141）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let kit = kit(685, 141, wcm: 14.0)
#let (P, rect, ln, arr, txt, u) = (kit.P, kit.rect, kit.ln, kit.arr, kit.txt, kit.u)
#set page(width: 14.0cm, height: 141 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let bluec = rgb("#5b9bd5")
#let redc = rgb("#d96b6b")

#let blk(x, y, w, h, body, col: ink, size: 6.5pt, dash: none) = {
  rect(x, y, x + w, y + h, fill: white, stroke: if dash == none { st(col, 0.7pt) } else { st(col, 0.7pt, dash: dash) })
  txt(x + w / 2, y + h / 2, body, size: size)
}

#context canvas({
  draw.rect(P(0, 0), P(685, 141), fill: white, stroke: none)

  txt(20, 62, [声音 F_ext], size: 7.5pt, style: "italic")
  arr((72, 70), (98, 70), col: ink, t: 0.7pt, scale: 0.4)

  // MEMS 悬臂梁
  rect(98, 36, 220, 108, fill: none, stroke: st(ink, 0.8pt, dash: (3pt, 2pt)))
  txt(159, 28, [MEMS 悬臂], size: 7pt)
  blk(104, 44, 108, 24, [挠度 x], col: bluec, size: 6.5pt)
  blk(104, 76, 108, 24, [热驱动 θ], col: redc, size: 6.5pt)

  // 压阻读出与信号处理
  rect(236, 14, 600, 130, fill: none, stroke: st(ink, 0.8pt, dash: (3pt, 2pt)))
  txt(418, 7, [压阻读出与信号], size: 7pt)
  blk(244, 24, 140, 24, [前置放大 u_s], col: bluec, size: 6.5pt)
  blk(408, 24, 150, 24, [高通滤波 u_AC], col: bluec, size: 6.5pt)

  // 自适应反馈框
  rect(244, 64, 500, 122, fill: rgb("#fafafa"), stroke: st(rgb("#999999"), 0.6pt))
  txt(372, 58, [自适应反馈信号], size: 6.5pt, weight: "bold")
  blk(250, 72, 74, 24, [切换], col: ink, size: 6.2pt)
  blk(332, 72, 74, 24, [切换], col: ink, size: 6.2pt)
  blk(414, 72, 80, 24, [包络检波器], col: ink, size: 6pt)
  txt(452, 112, [图 12.14], size: 6pt, style: "italic")

  // 连线与箭头
  arr((212, 56), (244, 36), col: bluec, t: 0.8pt, scale: 0.4)
  arr((384, 36), (408, 36), col: bluec, t: 0.8pt, scale: 0.4)
  arr((558, 36), (618, 36), col: bluec, t: 0.8pt, scale: 0.4)
  arr((494, 48), (494, 64), col: ink, t: 0.8pt, scale: 0.4)
  // 反馈到热作动
  arr((250, 84), (212, 88), col: redc, t: 0.8pt, scale: 0.4, dash: (3pt, 2pt))
  txt(620, 32, [传感器信号], size: 7.5pt)
})