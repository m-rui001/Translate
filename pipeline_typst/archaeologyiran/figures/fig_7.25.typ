// =====================================================================
// 图 7.25 —— 刻符泥块与泥板照片（Mf 1819、Mf 1882、Mf 6195、Mf 4469、
//             Mf 5182、Mf 3598）
// 原图：figures/fig_7.25.jpg（881×381）
// 说明：8 幅灰阶照片的矢量示意：
//       上排：Mf 1819（不规则泥块，刻几何网纹/角形）、Mf 1882（泥块，
//         刻蝎/动物与弯线）、Mf 6195（小块，刻菱形纹）、Mf 4469（长方
//         泥板，两行楔形/象形刻符）；
//       下排：Mf 5182（三块小泥块，刻线/动物）与 Mf 3598（圆形卵石）；
//       右下 0–5 cm 比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 881
#let H = 381
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let dk = rgb("#2e2e2e")
#let md = rgb("#5a5a5a")
#let lg = rgb("#8e8e8e")
#let lt = rgb("#bcbcbc")
#let ln = (paint: rgb("#222222"), thickness: 0.5pt)

// 泥块：不规则多边形，灰阶填充 + 高光/阴影 + 表面颗粒
#let lump(pts, hole: ()) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: md, stroke: ln)
  // 左上亮面
  let xs = pts.map(p => p.at(0))
  let ys = pts.map(p => p.at(1))
  let cx = xs.sum() / pts.len()
  let cy = ys.sum() / pts.len()
  let hi = ()
  for k in range(4) { hi.push((cx + (pts.at(k).at(0) - cx) * 0.62, cy + (pts.at(k).at(1) - cy) * 0.62)) }
  draw.line(..hi.map(p => P(p.at(0), p.at(1))), close: true, fill: lt, stroke: none)
  // 右下暗面
  let sh = ()
  for k in range(3) { sh.push((cx + (pts.at(4 + k).at(0) - cx) * 0.8, cy + (pts.at(4 + k).at(1) - cy) * 0.8)) }
  draw.line(..sh.map(p => P(p.at(0), p.at(1))), close: true, fill: dk, stroke: none)
  // 颗粒
  for i in range(24) {
    let fx = calc.fract(i * 0.6180339 + 0.17)
    let fy = calc.fract(i * 0.7548776 + 0.43)
    let x = calc.min(..xs) + (calc.max(..xs) - calc.min(..xs)) * fx
    let y = calc.min(..ys) + (calc.max(..ys) - calc.min(..ys)) * fy
    draw.circle(P(x, y), radius: (0.8 + 0.8 * calc.fract(i * 0.31)) * u, fill: if calc.even(i) { lg } else { dk }, stroke: none)
  }
}
// 刻划（深色粗线）
#let inc(pts, w: 2) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: rgb("#1e1e1e"), thickness: w * 1pt))
// 名称
#let cap(x, y, s) = draw.content(P(x, y), text(size: 8.5pt)[#s], anchor: "center")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 上排 1：Mf 1819 =================
  lump(((20, 88), (54, 30), (104, 12), (150, 22), (178, 54), (182, 96), (160, 122),
    (132, 138), (96, 150), (56, 146), (26, 128), (14, 108)))
  // 刻纹：交叉网/放射角形
  inc(((36, 100), (58, 76), (74, 98), (92, 74), (110, 100), (128, 76), (146, 100)), w: 1.6)
  inc(((32, 112), (58, 92), (84, 114), (110, 92), (136, 114)), w: 1.6)
  inc(((40, 66), (66, 50), (90, 74)), w: 1.4)
  inc(((100, 56), (120, 42), (146, 62)), w: 1.4)
  inc(((54, 130), (80, 118), (104, 132), (130, 118)), w: 1.4)
  cap(100, 162, "Mf 1819")

  // ================= 上排 2：Mf 1882 =================
  lump(((216, 96), (224, 52), (250, 24), (292, 10), (330, 24), (344, 62), (346, 108),
    (332, 144), (300, 168), (260, 178), (232, 160), (218, 132)))
  // 上部：蝎/动物（弯尾 + 足）与螺旋
  inc(((252, 62), (270, 48), (292, 54), (306, 72), (296, 92), (274, 96), (258, 84), (252, 62)), w: 2)
  for k in range(3) { inc(((258 + k * 6, 92), (252 + k * 6, 112)), w: 1.4) }
  inc(((280, 40), (296, 28), (310, 40), (300, 54)), w: 1.6)
  // 中下部：弯曲平行线
  for k in range(3) { inc(((240 + k * 6, 126 + k * 4), (268 + k * 4, 136 + k * 4), (300 + k * 3, 130 + k * 2)), w: 1.2) }
  inc(((312, 108), (330, 118), (328, 142)), w: 1.6)
  // 顶部小刻点
  for k in range(4) { draw.circle(P(264 + k * 12, 28), radius: 2 * u, fill: rgb("#1e1e1e"), stroke: none) }
  cap(288, 194, "Mf 1882")

  // ================= 上排 3：Mf 6195 =================
  lump(((404, 96), (416, 62), (448, 46), (486, 48), (510, 66), (526, 100), (520, 128),
    (492, 144), (456, 148), (424, 136), (404, 116)))
  // 菱形/交叉刻纹
  inc(((432, 76), (466, 62), (492, 82), (478, 110), (444, 124), (420, 104)), w: 1.8)
  inc(((444, 74), (436, 84), (470, 118), (482, 104)), w: 1.6)
  inc(((466, 62), (458, 96), (444, 124)), w: 1.6)
  inc(((492, 82), (464, 86), (436, 84)), w: 1.6)
  cap(470, 162, "Mf 6195")

  // ================= 上排 4：Mf 4469（长方形泥板） =================
  // 泥板：长条梯形，略弧顶
  draw.line(P(568, 32), P(592, 24), P(700, 20), P(840, 28), P(858, 40), P(860, 118),
    P(836, 130), P(700, 134), P(586, 128), P(566, 112), close: true, fill: md, stroke: ln)
  // 高光上缘与左缘
  draw.line(P(580, 34), P(700, 26), P(840, 34), P(840, 52), P(696, 44), P(580, 50), close: true,
    fill: rgb("#9a9a9a"), stroke: none)
  // 表面颗粒
  for k in range(40) {
    let fx = calc.fract(k * 0.6180339 + 0.2)
    let fy = calc.fract(k * 0.7548776 + 0.4)
    draw.circle(P(580 + 270 * fx, 40 + 86 * fy), radius: 1.1 * u, fill: if calc.even(k) { lt } else { dk }, stroke: none)
  }
  // 上排刻符：楔形竖划 + 圆 + 角形 + 长划
  for k in range(7) {
    let x = 606 + k * 34
    inc(((x, 44), (x + 16, 44)), w: 2.4)
    inc(((x + 6, 44), (x + 6, 60)), w: 2)
    if calc.even(k) { inc(((x - 2, 56), (x + 8, 68), (x + 16, 56)), w: 1.6) }
  }
  // 中排：圆点与三角
  for k in range(4) {
    let x = 616 + k * 26
    draw.circle(P(x, 84), radius: 4 * u, fill: rgb("#2a2a2a"), stroke: none)
  }
  for k in range(3) {
    let x = 730 + k * 26
    inc(((x, 92), (x + 12, 74), (x + 24, 92)), w: 2)
  }
  // 下排：长竖划 + 角
  for k in range(5) {
    let x = 600 + k * 30
    inc(((x, 100), (x, 122)), w: 2.4)
    if calc.odd(k) { inc(((x + 8, 100), (x + 16, 118)), w: 1.8) }
  }
  inc(((786, 74), (798, 58), (812, 74), (826, 94)), w: 2.4)
  inc(((830, 88), (848, 82), (856, 104)), w: 2.2)
  cap(714, 146, "Mf 4469")

  // ================= 下排 1：Mf 5182 区（三块小泥块） =================
  // 小块 1（左）
  draw.line(P(22, 242), P(40, 226), P(70, 232), P(82, 250), P(76, 292), P(58, 302),
    P(34, 296), P(20, 274), close: true, fill: md, stroke: ln)
  for k in range(4) { inc(((30 + k * 10, 240), (36 + k * 10, 286)), w: 1.8) }
  inc(((26, 260), (76, 262)), w: 1.6)
  // 小块 2（中）
  draw.line(P(92, 250), P(110, 232), P(138, 238), P(146, 262), P(138, 300), P(120, 314),
    P(98, 304), P(88, 280), close: true, fill: md, stroke: ln)
  inc(((100, 250), (126, 244), (128, 270)), w: 2)
  inc(((104, 280), (130, 286)), w: 1.8)
  // 小块 3（右，带圆点）
  draw.line(P(160, 256), P(180, 240), P(210, 244), P(222, 266), P(212, 304), P(190, 314),
    P(166, 302), P(156, 280), close: true, fill: md, stroke: ln)
  inc(((170, 268), (196, 258), (204, 276), (180, 286), (170, 268)), w: 1.8)
  draw.circle(P(196, 292), radius: 5 * u, fill: rgb("#2a2a2a"), stroke: none)
  cap(214, 328, "Mf 5182")

  // ================= 下排 2：Mf 3598（圆形卵石） =================
  let peb = ()
  for k in range(14) {
    let a = k * 360deg / 14
    peb.push(P(250 + 38 * calc.cos(a) * (1 + 0.06 * calc.sin(k * 1.7)), 274 + 36 * calc.sin(a)))
  }
  draw.line(..peb, close: true, fill: md, stroke: ln)
  draw.line(P(226, 252), P(244, 240), P(270, 244), P(282, 262), P(262, 274), P(236, 272), close: true,
    fill: lt, stroke: none)
  for k in range(3) { inc(((230 + k * 10, 260 + k * 4), (252 + k * 8, 276 + k * 4)), w: 1.4) }
  cap(252, 328, "Mf 3598")

  // ================= 比例尺 0–5 cm =================
  let sx0 = 470
  let sy = 306
  let seg = 34
  for k in range(5) {
    draw.rect(P(sx0 + k * seg, sy), P(sx0 + (k + 1) * seg, sy + 6),
      fill: if calc.even(k) { rgb("#1a1a1a") } else { rgb("#f0f0f0") }, stroke: (paint: rgb("#1a1a1a"), thickness: 0.5pt))
  }
  draw.content(P(sx0 - 6, sy - 8), text(size: 8pt)[0], anchor: "center")
  draw.content(P(sx0 + 5 * seg + 10, sy - 8), text(size: 8pt)[5 cm], anchor: "center")
})
