// 图 11-1（C、D）　三种歌曲类型的结构相似性与四种鸣唱（CeTZ 重绘）
// C：三种不同歌曲类型（i、ii、iii）；D：另外两种歌曲类型（i、ii）。
// 每行：频率 1–7 kHz 轴、灰色分段（成分边界）、时间刻度 1–8 s。
// 注：频谱音节为按原图分布与形态绘制的矢量示意。
#import "@preview/cetz:0.5.3": canvas, draw
#import draw: *

#set page(width: 14cm, height: 578 / 423 * 14cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")

#let W = 423
#let H = 578
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let g(v) = luma(calc.clamp(v, 0, 255) / 255 * 100%)

// 频率 → 像素 y（给定框底、框顶坐标）
#let fy(bot, top, f) = bot - 7 - (bot - top - 14) * (f - 1) / 6

// 单个频谱音节：两端尖、中间宽的纺锤形色块（可轻微倾斜）
#let spindle(x, y0, y1, w: 1.6, col: 35, tilt: 0) = {
  let pts = ()
  for i in range(9) {
    let t = i / 8
    let ww = w * calc.sin(calc.pi * t) + 0.15
    let yy = y0 + (y1 - y0) * t
    let xx = x + tilt * (t - 0.5)
    pts.push(P(xx - ww, yy))
  }
  for i in range(9) {
    let t = 1 - i / 8
    let ww = w * calc.sin(calc.pi * t) + 0.15
    let yy = y0 + (y1 - y0) * t
    let xx = x + tilt * (t - 0.5)
    pts.push(P(xx + ww, yy))
  }
  line(..pts, close: true, fill: g(col), stroke: none)
}

// 竖直快速颤音列（trill，由纺锤形音节组成）
#let trill(xa, xb, ylo, yhi, n, w: 0.85, col: 55) = {
  for k in range(n) {
    let x = xa + (xb - xa) * k / (n - 1)
    let tilt = 1.0 * calc.sin(k * 1.7 + xa * 0.1)
    spindle(x, yhi, ylo, w: w * 1.5, col: col, tilt: tilt)
  }
}
// 弯曲啁啾（chirp）：二次插值 + 正弦弯曲
#let chirp(x0, y0, x1, y1, bend, w: 1.5, col: 35) = {
  let pts = range(15).map(i => {
    let t = i / 14
    (x0 + (x1 - x0) * t, y0 + (y1 - y0) * t + bend * calc.sin(calc.pi * t))
  })
  line(..pts.map(p => P(p.at(0), p.at(1))), stroke: w * 1pt + g(col), line-cap: "round", line-join: "round")
}
// 小斑块（椭圆）
#let blob(x, y, rx, ry, col: 35) = circle(P(x, y), radius: (rx * u, ry * u), fill: g(col), stroke: none)

// 画一行框：外框、灰色分段、频率刻度、时间刻度
#let row-frame(x0, x1, y0, y1, segs, times: true) = {
  for (a, b, gray) in segs {
    rect(P(a, y0), P(b, y1), fill: g(gray), stroke: none)
  }
  line(P(x0, y0), P(x1, y0), P(x1, y1), P(x0, y1), close: true, stroke: 0.8pt + black)
  // 频率刻度 1–7
  for k in range(7) {
    let f = k + 1
    let yy = fy(y1, y0, f)
    content(P(x0 - 10, yy), anchor: "east", text(size: 6.4pt)[#f])
  }
  if times {
    for (px, lab) in ((100, "1"), (235, "3"), (345, "5")) {
      content(P(px, y1 + 4), anchor: "north", text(size: 6.8pt)[#lab])
    }
    content(P(412, y1 + 4), anchor: "north", text(size: 6.8pt)[8])
    content(P(419, y1 + 4), anchor: "north", text(size: 6.8pt)[s])
  }
}

#context canvas({
  rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ═══════════ 面板 C ═══════════
  content(P(2, 4), anchor: "north-west", text(size: 9pt)[C])
  content(P(4, 17), anchor: "north-west", text(size: 6.4pt)[kHz])

  // ── C(i) ──
  row-frame(34, 407, 18, 109, ((85, 164, 243), (164, 316, 214), (316, 337, 243)))
  content(P(62, 45), anchor: "center", text(size: 8.4pt)[(i)])
  let b0 = 109
  let t0 = 18
  // 稀疏元素与中段颤音
  chirp(105, fy(b0, t0, 2.3), 120, fy(b0, t0, 4.0), 1.5, w: 1.6)
  chirp(150, fy(b0, t0, 3.9), 165, fy(b0, t0, 2.4), -1.0, w: 1.4)
  chirp(172, fy(b0, t0, 3.6), 188, fy(b0, t0, 2.6), 1.0, w: 1.3)
  line(P(196, fy(b0, t0, 6.5)), P(196, fy(b0, t0, 1.6)), stroke: 0.7pt + g(110))
  trill(230, 302, fy(b0, t0, 6.8), fy(b0, t0, 4.3), 10, w: 0.8, col: 60)
  trill(248, 305, fy(b0, t0, 4.0), fy(b0, t0, 2.7), 8, w: 0.7, col: 90)
  for (xx, ff) in ((302, 2.8), (312, 2.2), (322, 2.5), (332, 1.7)) {
    blob(xx, fy(b0, t0, ff), 3, 2.6)
  }
  trill(362, 400, fy(b0, t0, 3.0), fy(b0, t0, 1.4), 7, w: 0.8, col: 55)
  chirp(420, fy(b0, t0, 5.4), 440, fy(b0, t0, 4.2), 1.5, w: 1.4)
  chirp(432, fy(b0, t0, 4.2), 442, fy(b0, t0, 3.4), 0.5, w: 1.2)

  // ── C(ii) ──
  let y0 = 124
  let y1 = 236
  row-frame(35, 409, y0, y1, ((86, 192, 243), (192, 322, 214), (323, 341, 243)))
  content(P(62, 152), anchor: "center", text(size: 8.4pt)[(ii)])
  line(P(95, fy(y1, y0, 6.5)), P(95, fy(y1, y0, 1.4)), stroke: 0.6pt + g(140))
  blob(106, fy(y1, y0, 3.2), 3.5, 3)
  // 垂直宽带细线
  line(P(190, fy(y1, y0, 5.0)), P(190, fy(y1, y0, 1.0)), stroke: 0.6pt + g(150))
  // 中部“翅膀”形啁啾
  chirp(140, fy(y1, y0, 3.6), 158, fy(y1, y0, 4.8), 1.5, w: 1.8)
  chirp(152, fy(y1, y0, 4.6), 166, fy(y1, y0, 3.0), -1.0, w: 1.4)
  blob(166, fy(y1, y0, 2.5), 3, 2.5)
  // 中段密集颤音（4–7 kHz）
  trill(228, 320, fy(y1, y0, 7.0), fy(y1, y0, 4.0), 15, w: 0.9, col: 45)
  trill(240, 318, fy(y1, y0, 5.4), fy(y1, y0, 3.9), 11, w: 0.7, col: 80)
  trill(250, 318, fy(y1, y0, 3.8), fy(y1, y0, 2.5), 9, w: 0.65, col: 110)
  // 右段小音节与收尾啁啾
  for (xx, ff) in ((272, 1.8), (283, 2.2), (294, 1.7), (304, 2.4), (314, 1.9)) {
    blob(xx, fy(y1, y0, ff), 3, 2.6)
  }
  chirp(330, fy(y1, y0, 3.6), 342, fy(y1, y0, 2.2), 1.0, w: 1.6)

  // ── C(iii) ──
  let y0 = 246
  let y1 = 359
  row-frame(38, 410, y0, y1, ((139, 229, 243), (229, 290, 214), (290, 308, 243)))
  content(P(65, 274), anchor: "center", text(size: 8.4pt)[(iii)])
  // 前段弱音
  for (xx, ff) in ((146, 1.8), (156, 2.4), (166, 1.6), (176, 2.2)) {
    blob(xx, fy(y1, y0, ff), 2.5, 2.2, col: 110)
  }
  chirp(200, fy(y1, y0, 5.4), 212, fy(y1, y0, 4.3), 1.0, w: 1.4)
  blob(218, fy(y1, y0, 2.7), 3, 2.4)
  // 下行 S 形啁啾
  chirp(246, fy(y1, y0, 5.2), 282, fy(y1, y0, 1.6), -4.5, w: 2.6)
  // 中段密集颤音
  trill(230, 290, fy(y1, y0, 3.4), fy(y1, y0, 1.0), 11, w: 0.9, col: 55)
  trill(244, 286, fy(y1, y0, 4.4), fy(y1, y0, 2.6), 8, w: 0.65, col: 95)
  chirp(300, fy(y1, y0, 5.4), 316, fy(y1, y0, 1.8), -3.0, w: 2.0)
  blob(323, fy(y1, y0, 2.2), 3, 2.4)

  // ═══════════ 面板 D ═══════════
  content(P(2, 340), anchor: "north-west", text(size: 9pt)[D])
  content(P(6, 361), anchor: "north-west", text(size: 6.4pt)[kHz])

  // ── D(i) ──
  let y0 = 361
  let y1 = 457
  row-frame(43, 396, y0, y1, ((144, 235, 243), (235, 295, 214), (296, 313, 243)))
  content(P(66, 391), anchor: "center", text(size: 8.4pt)[(i)])
  for (xx, ff) in ((155, 2.0), (164, 2.6), (172, 1.8)) {
    blob(xx, fy(y1, y0, ff), 2.2, 2.0, col: 110)
  }
  chirp(200, fy(y1, y0, 5.4), 214, fy(y1, y0, 1.8), -2.5, w: 2.2)
  blob(222, fy(y1, y0, 2.5), 3, 2.4)
  line(P(243, fy(y1, y0, 7.0)), P(243, fy(y1, y0, 1.0)), stroke: 0.7pt + g(100))
  for k in range(8) {
    let xx = 250 + k * 6.2
    spindle(xx, fy(y1, y0, 4.2), fy(y1, y0, 1.0), w: 2.0, col: 35, tilt: 1.4 * calc.sin(k * 1.5))
  }
  trill(258, 292, fy(y1, y0, 6.8), fy(y1, y0, 4.4), 7, w: 0.6, col: 120)

  // ── D(ii) ──
  let y0 = 468
  let y1 = 561
  row-frame(47, 401, y0, y1, ((142, 246, 243), (246, 334, 214), (342, 352, 243)))
  content(P(70, 496), anchor: "center", text(size: 8.4pt)[(ii)])
  for (xx, ff) in ((170, 2.0), (180, 2.5), (190, 1.7)) {
    blob(xx, fy(y1, y0, ff), 2.2, 2.0, col: 110)
  }
  chirp(210, fy(y1, y0, 5.4), 226, fy(y1, y0, 2.0), -2.5, w: 2.2)
  blob(234, fy(y1, y0, 2.4), 3, 2.4)
  line(P(252, fy(y1, y0, 7.0)), P(252, fy(y1, y0, 1.0)), stroke: 0.7pt + g(100))
  for k in range(12) {
    let xx = 258 + k * 6.2
    spindle(xx, fy(y1, y0, 4.5), fy(y1, y0, 1.0), w: 2.0, col: 32, tilt: 1.4 * calc.sin(k * 1.5))
  }
  trill(264, 330, fy(y1, y0, 7.0), fy(y1, y0, 4.6), 10, w: 0.6, col: 120)
  blob(347, fy(y1, y0, 3.4), 3, 2.6)
})
