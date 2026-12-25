// ============================================================
//  图：胶质细胞类型（FoN_OER_8-1_Glial-cells，1281x~650）
//  毛细血管旁的星形胶质细胞（橙）、少突胶质细胞（绿，形成髓鞘）、
//  神经元、小胶质细胞（灰）与室管膜细胞（紫灰，衬于脑室壁）。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 650 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 神经元（简版）
#let neuron(cx, cy, sc: 1) = {
  draw.circle(P(cx, cy), radius: (18 * u * sc, 14 * u * sc), fill: white, stroke: 2pt + black)
  draw.circle(P(cx, cy), radius: (7 * u * sc, 5 * u * sc), fill: white, stroke: 1.4pt + black)
  for k in range(10) {
    let a = k * 36deg
    let dx = calc.cos(a)
    let dy = calc.sin(a)
    let ex = cx + dx * 60 * sc
    let ey = cy + dy * 60 * sc
    draw.bezier(P(cx + dx * 20 * sc, cy + dy * 20 * sc), P(ex, ey), P(cx + dx * 40 * sc + dy * 10, cy + dy * 40 * sc - dx * 10), P(ex, ey), stroke: 1.8pt + black)
    draw.line(P(ex, ey), P(ex + dx * 15 * sc + dy * 10 * sc, ey + dy * 15 * sc - dx * 10 * sc), stroke: 1.6pt + black)
    draw.line(P(ex, ey), P(ex + dx * 15 * sc - dy * 10 * sc, ey + dy * 15 * sc + dx * 10 * sc), stroke: 1.6pt + black)
  }
}
// 星形胶质细胞：中心 cx,cy，颜色橙
#let astrocyte(cx, cy, r: 70, col: rgb("#e8a030")) = {
  draw.circle(P(cx, cy), radius: (14 * u, 11 * u), fill: col, stroke: 1.8pt + black)
  draw.circle(P(cx, cy), radius: (5 * u, 4 * u), fill: rgb("#b07020"), stroke: 1pt + black)
  for k in range(22) {
    let a = k * 16.4deg
    let dx = calc.cos(a)
    let dy = calc.sin(a)
    let len = r * (0.75 + 0.35 * calc.rem(k * 7, 5) / 5)
    let ex = cx + dx * len
    let ey = cy + dy * len
    draw.bezier(P(cx + dx * 12, cy + dy * 12), P(ex, ey), P(cx + dx * len * 0.4 + dy * len * 0.25, cy + dy * len * 0.4 - dx * len * 0.25), P(ex, ey), stroke: 2pt + rgb("#7a5a20"))
    draw.line(P(ex, ey), P(ex + dx * 14 + dy * 10, ey + dy * 14 - dx * 10), stroke: 1.6pt + rgb("#7a5a20"))
    draw.line(P(ex, ey), P(ex + dx * 14 - dy * 10, ey + dy * 14 + dx * 10), stroke: 1.6pt + rgb("#7a5a20"))
  }
}
// 小胶质细胞（多刺小细胞）
#let microglia(cx, cy, r: 35) = {
  draw.circle(P(cx, cy), radius: (9 * u, 8 * u), fill: rgb("#c8c8c8"), stroke: 1.4pt + black)
  for k in range(20) {
    let a = k * 18deg
    let dx = calc.cos(a)
    let dy = calc.sin(a)
    let ex = cx + dx * r
    let ey = cy + dy * r
    draw.line(P(cx + dx * 8, cy + dy * 8), P(ex, ey), stroke: 1.4pt + black)
    draw.line(P(ex, ey), P(ex + dx * 7 + dy * 8, ey + dy * 7 - dx * 8), stroke: 1.4pt + black)
    draw.line(P(ex, ey), P(ex + dx * 7 - dy * 8, ey + dy * 7 + dx * 8), stroke: 1.4pt + black)
  }
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 650), fill: white, stroke: none)

  // ---------- 毛细血管 ----------
  draw.rect(P(110, 90), P(400, 160), radius: 0.14, fill: rgb("#e8b0b8"), stroke: 2pt + black)
  draw.circle(P(110, 125), radius: (22 * u, 35 * u), fill: rgb("#b06070"), stroke: 2pt + black)
  T(P(270, 70), [毛细血管], size: 15pt)

  // ---------- 星形胶质细胞（左上，紧邻毛细血管） ----------
  astrocyte(250, 250, r: 95)
  // 血管周足（延伸到毛细血管）
  draw.bezier(P(230, 200), P(210, 130), P(220, 165), P(212, 145), stroke: 2.4pt + rgb("#7a5a20"))
  draw.bezier(P(270, 195), P(300, 150), P(285, 170), P(295, 155), stroke: 2.4pt + rgb("#7a5a20"))
  T(P(160, 290), [星形胶质细胞], size: 15pt, anchor: "end")

  // ---------- 神经元 1（右上） ----------
  neuron(770, 250, sc: 0.9)
  T(P(860, 285), [神经元], size: 15pt, anchor: "start")

  // ---------- 神经元 2（下方，被少突胶质细胞髓鞘包裹） ----------
  neuron(290, 520, sc: 0.85)
  // 轴突（向右上）
  draw.bezier(P(320, 540), P(470, 580), P(380, 550), P(440, 565), stroke: 2.2pt + black)
  // 髓鞘（绿节段）
  for (x, y) in ((400, 565), (470, 580), (560, 560), (640, 530)) {
    draw.rect(P(x - 24, y - 12), P(x + 24, y + 12), radius: 0.18, fill: rgb("#8ac8a0"), stroke: 1.6pt + black)
  }
  // 末梢
  for (dx, dy) in ((30, -40), (45, -10), (40, 30)) {
    draw.bezier(P(480, 585), P(530 + dx, 585 + dy), P(505, 585), P(530 + dx, 585 + dy), stroke: 1.8pt + black)
  }
  T(P(290, 620), [神经元], size: 15pt)

  // ---------- 少突胶质细胞（绿色，中央） ----------
  draw.circle(P(500, 420), radius: (26 * u, 22 * u), fill: rgb("#6ab08a"), stroke: 1.8pt + black)
  draw.circle(P(500, 420), radius: (10 * u, 8 * u), fill: rgb("#3a7a5a"), stroke: 1.2pt + black)
  // 突起（连接多条轴突的髓鞘）
  let procs = ((400, 560), (470, 580), (560, 560), (640, 530), (760, 400), (820, 330), (650, 300))
  for (ex, ey) in procs {
    draw.bezier(P(500 + (ex - 500) * 0.2, 420 + (ey - 420) * 0.2), P(ex, ey), P(500 + (ex - 500) * 0.5, 420 + (ey - 420) * 0.5 + 10), P(ex, ey), stroke: 2.6pt + rgb("#3a8a5a"))
  }
  // 另一条轴突（右上神经元 -> 少突胶质细胞髓鞘）
  draw.bezier(P(730, 280), P(700, 200), P(720, 240), P(705, 215), stroke: 2.2pt + black)
  for (x, y) in ((690, 195), (730, 150), (800, 160)) {
    draw.rect(P(x - 22, y - 12), P(x + 22, y + 12), radius: 0.18, fill: rgb("#8ac8a0"), stroke: 1.6pt + black)
  }
  T(P(500, 500), [少突胶质细胞], size: 15pt)
  draw.line(P(500, 490), P(500, 445), stroke: 1.6pt + black)

  // ---------- 小胶质细胞 x2 ----------
  microglia(120, 530, r: 38)
  T(P(120, 600), [小胶质细胞], size: 15pt)
  microglia(760, 560, r: 40)
  T(P(720, 630), [小胶质细胞], size: 15pt)
  // 巨噬细胞（小粉星）
  draw.circle(P(860, 620), radius: (16 * u, 14 * u), fill: rgb("#e0a0b0"), stroke: 1.4pt + black)
  for k in range(8) {
    let a = k * 45deg
    draw.line(P(860 + calc.cos(a) * 16, 620 + calc.sin(a) * 14), P(860 + calc.cos(a) * 26, 620 + calc.sin(a) * 24), stroke: 1.4pt + black)
  }

  // ---------- 室管膜细胞（右侧斜排） ----------
  for i in range(10) {
    let x = 900 + i * 16
    let y = 250 + i * 24
    draw.rect(P(x - 14, y - 26), P(x + 14, y + 26), radius: 0.08, fill: rgb("#9a8ab0"), stroke: 1.4pt + black)
    // 纤毛
    for k in range(3) {
      draw.line(P(x - 8 + k * 8, y - 26), P(x - 10 + k * 8, y - 40), stroke: 1.2pt + black)
    }
  }
  T(P(1060, 540), [室管膜], size: 15pt)
  T(P(1060, 568), [细胞], size: 15pt)
  draw.line(P(1020, 530), P(990, 420), stroke: 1.6pt + black)
})
