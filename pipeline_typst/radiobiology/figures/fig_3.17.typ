// =====================================================================
// 图 3.17 —— 受 5 Gy γ 射线照射的人中期分裂相细胞染色体畸变
// 原图：pipeline_typst/radiobiology/figures/fig_3.17.png（1248×899 px）
// 图中央为播散的染色体，周围标注双着丝粒染色体（Dicentric）、
// 环状染色体（Ring）与无着丝粒断片（Fragment）的位置。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 1248
#set page(width: W * 1cm, height: 899 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

// 单条染色体：两条平行的染色单体短棒（中间可有轻微缢痕）
#let chrom(cx, cy, len, ang, gap: 4, thick: 3) = {
  let ca = calc.cos(ang)
  let sa = calc.sin(ang)
  for off in (-gap / 2, gap / 2) {
    // 沿法线平移 off 像素
    let ox = -off * sa
    let oy = off * ca
    draw.line(P(cx - len / 2 * ca + ox, cy - len / 2 * sa + oy),
      P(cx + len / 2 * ca + ox, cy + len / 2 * sa + oy), stroke: (thick * u * 3) * 1cm + rgb(30, 30, 30), line-cap: "round")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(1248, 899), fill: white, stroke: none)

  // ---------- 散布的染色体（位置/方向/长度按原图分布近似） ----------
  // 每条：(中心x, 中心y, 长度, 角度[屏幕顺时针])
  let items = (
    (700, 105, 46, 80deg), (790, 130, 48, 30deg), (845, 160, 40, 110deg), (900, 120, 44, 60deg),
    (960, 165, 42, 100deg), (1020, 125, 40, 20deg), (1060, 170, 34, 130deg),
    (620, 175, 42, 95deg), (670, 220, 46, 15deg), (735, 265, 40, 70deg),
    (800, 220, 44, 140deg), (865, 250, 46, 80deg), (925, 230, 42, 20deg), (990, 265, 40, 120deg),
    (1065, 235, 44, 60deg), (1120, 285, 36, 150deg),
    (575, 265, 40, 120deg), (630, 310, 44, 55deg), (705, 340, 42, 10deg),
    (775, 320, 46, 105deg), (845, 335, 40, 65deg), (910, 320, 44, 140deg), (975, 340, 42, 30deg),
    (1040, 350, 40, 90deg), (1105, 360, 36, 10deg),
    (620, 400, 42, 80deg), (690, 425, 44, 130deg), (760, 420, 40, 30deg), (830, 415, 44, 100deg),
    (900, 425, 40, 60deg), (965, 420, 42, 150deg), (1035, 440, 38, 80deg),
    (680, 515, 40, 45deg), (750, 530, 44, 110deg), (820, 520, 40, 20deg), (890, 540, 42, 75deg),
    (955, 530, 40, 135deg), (1020, 550, 36, 50deg),
    (715, 610, 40, 100deg), (785, 625, 42, 55deg), (850, 620, 40, 145deg), (915, 640, 38, 85deg),
    (600, 470, 36, 60deg), (650, 575, 34, 120deg), (560, 390, 34, 20deg),
  )
  for (cx, cy, l, a) in items {
    chrom(cx, cy, l, a)
  }

  // ---------- 特殊畸变 ----------
  // 双着丝粒染色体（较长，中段两个缢痕）位于左下与中上
  chrom(675, 595, 62, 20deg, gap: 5, thick: 3.2)
  draw.line(P(648, 578), P(660, 592), stroke: 2pt + black)
  draw.line(P(692, 625), P(704, 640), stroke: 2pt + black)
  chrom(745, 330, 60, 85deg, gap: 5, thick: 3.2)
  draw.line(P(722, 300), P(742, 310), stroke: 2pt + black)
  draw.line(P(750, 356), P(770, 366), stroke: 2pt + black)
  // 环状染色体（小环）
  draw.circle(P(600, 360), radius: 10 * u, fill: none, stroke: 3pt + rgb(30, 30, 30))
  // 无着丝粒断片（短小孤立片段）
  draw.line(P(702, 705), P(716, 715), stroke: 3pt + rgb(30, 30, 30))
  draw.line(P(718, 712), P(732, 722), stroke: 3pt + rgb(30, 30, 30))

  // ---------- 标签与指引箭头 ----------
  // 上方 Dicentric
  draw.content(P(345, 175), text(size: 10pt)[双着丝粒染色体], anchor: "center")
  draw.line(P(415, 190), P(520, 232), stroke: 1pt + black)
  draw.line(P(520, 232), P(506, 228), stroke: 1pt + black)
  draw.line(P(520, 232), P(510, 220), stroke: 1pt + black)
  // 左侧 Ring
  draw.content(P(105, 285), text(size: 10pt)[环状染色体], anchor: "center")
  draw.line(P(160, 295), P(255, 290), stroke: 1pt + black)
  draw.line(P(255, 290), P(242, 284), stroke: 1pt + black)
  draw.line(P(255, 290), P(242, 296), stroke: 1pt + black)
  // 左侧 Fragment（指向环下方断片）
  draw.content(P(190, 420), text(size: 10pt)[无着丝粒断片], anchor: "center")
  draw.line(P(245, 400), P(320, 355), stroke: 1pt + black)
  draw.line(P(320, 355), P(306, 358), stroke: 1pt + black)
  draw.line(P(320, 355), P(313, 368), stroke: 1pt + black)
  // 中下 Dicentric（指向中下双着丝粒）
  draw.content(P(690, 640), text(size: 10pt)[双着丝粒染色体], anchor: "center")
  draw.line(P(712, 592), P(680, 575), stroke: 1pt + black)
  draw.line(P(680, 575), P(692, 578), stroke: 1pt + black)
  draw.line(P(680, 575), P(688, 588), stroke: 1pt + black)
  // 右侧 Fragment
  draw.content(P(1085, 365), text(size: 10pt)[无着丝粒断片], anchor: "center")
  draw.line(P(1015, 375), P(1060, 430), stroke: 1pt + black)
  draw.line(P(1060, 430), P(1058, 416), stroke: 1pt + black)
  draw.line(P(1060, 430), P(1072, 422), stroke: 1pt + black)
  // 左下 Fragment（指向孤立断片）
  draw.content(P(190, 660), text(size: 10pt)[无着丝粒断片], anchor: "center")
  draw.line(P(280, 668), P(420, 700), stroke: 1pt + black)
  draw.line(P(420, 700), P(406, 693), stroke: 1pt + black)
  draw.line(P(420, 700), P(406, 705), stroke: 1pt + black)
})
