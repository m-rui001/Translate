// =====================================================================
// 图 9-15 —— 岩相旋回柱状对比与米兰科维奇周期解释
// 原图：figures/ch9_fig15.png（1200×888）
// 三根岩相柱（左：20 kyr 岁差；中：100 kyr 偏心率；右：~400 kyr
// 偏心率复合旋回），每根柱右侧为深度秩（Depth Rank）黑色直方图，
// 右柱另叠加短/中/长偏心率蓝色曲线。图例见底部。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1200
#let H = 888
#let kit = kit(W, H, wcm: 15.0)
#let (P, rect, ln, txt, pl, curve) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl, kit.curve)
#let u = kit.u

#set page(width: 15.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.8pt, lang: "zh", region: "cn")

#let c-red = rgb("#b76a6a")
#let c-gray = rgb("#9a9a9a")
#let c-lgray = rgb("#c4c4c4")
#let c-black = rgb("#111111")
#let c-blue = rgb("#2c5fa8")

// 岩相柱：按 (y0,y1,类型) 列表绘制
#let lith(x0, x1, bands) = {
  rect(x0, 42, x1, 800, fill: c-lgray, stroke: st(ink, 1.4pt))
  for b in bands {
    let (y0, y1, kind) = b
    let col = if kind == "red" { c-red } else if kind == "gray" { c-gray } else if kind == "lred" { c-lgray } else if kind == "black" { c-black } else { c-lgray }
    rect(x0 + 1, y0, x1 - 1, y1, fill: col, stroke: none)
    if kind == "lam" {
      // 纹层状灰岩（细线）
      for k in range(int((y1 - y0) / 7)) {
        let yy = y0 + 4 + k * 7
        draw.line(P(x0 + 2, yy), P(x1 - 2, yy), stroke: (paint: rgb("#6a6a6a"), thickness: 0.5pt))
      }
    }
    if kind == "lred" {
      rect(x0 + 1, y1 - 16, x1 - 1, y1, fill: c-red, stroke: none)
    }
    // 层界线
    draw.line(P(x0 + 1, y0), P(x1 - 1, y0), stroke: st(ink, 0.9pt))
  }
  draw.line(P(x0 + 1, 800), P(x1 - 1, 800), stroke: st(ink, 0.9pt))
  // 侧边加粗
  draw.line(P(x0, 42), P(x0, 800), stroke: st(ink, 1.4pt))
  draw.line(P(x1, 42), P(x1, 800), stroke: st(ink, 1.4pt))
}

// 深度秩直方图：黑色填充，宽度由函数 f(t) 给出（t: 0..1 自上而下）
#let hist(x0, maxw, f) = {
  let pts = ((x0, 42),)
  for i in range(0, 201) {
    let t = i / 200.0
    pts.push((x0 + maxw * calc.max(0, f(t)), 42 + t * (800 - 42)))
  }
  pts.push((x0, 800))
  pl(pts, fill: c-black, stroke: none, close: true)
  // 顶部轴
  draw.line(P(x0, 36), P(x0 + maxw, 36), stroke: st(ink, 1.0pt))
  draw.line(P(x0, 30), P(x0, 42), stroke: st(ink, 1.0pt))
  draw.line(P(x0 + maxw, 30), P(x0 + maxw, 42), stroke: st(ink, 1.0pt))
  txt(x0, 22, [0], size: 9pt)
  txt(x0 + maxw, 22, [5], size: 9pt)
  txt(x0 + maxw / 2, 10, [深度排名], size: 9pt)
}

// 竖排标注 + 双箭头括号
#let bracket(x, y0, y1, rows, sz: 9pt) = {
  draw.line(P(x, y0), P(x, y1), stroke: st(ink, 1.2pt), mark: (start: "stealth", end: "stealth", scale: 0.7, fill: ink))
  let cy = (y0 + y1) / 2
  for i in range(rows.len()) {
    txt(x - 14 - i * 16, cy, rows.at(i), size: sz, angle: 90deg)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 岩相柱 1（左） ============
  lith(8, 110, ((42, 172, "red"), (172, 245, "gray"), (245, 290, "lam"), (290, 360, "gray"), (360, 380, "lam"), (380, 420, "gray"), (420, 438, "lam"), (438, 470, "gray"), (470, 486, "lam"), (486, 510, "black"), (510, 530, "lam"), (530, 548, "black"), (548, 566, "gray"), (566, 594, "lam"), (594, 602, "lred"), (602, 680, "gray"), (680, 695, "black"), (695, 712, "gray"), (712, 730, "black"), (730, 760, "gray"), (760, 772, "lam"), (772, 800, "gray")))
  hist(110, 52, t => 0.22 + 0.55 * calc.exp(-0.5 * calc.pow((t - 0.47) / 0.18, 2)) + 0.35 * calc.exp(-0.5 * calc.pow((t - 0.08) / 0.03, 2)) + 0.25 * calc.exp(-0.5 * calc.pow((t - 0.96) / 0.05, 2)) + 0.08 * calc.sin(t * 40))

  // 柱 1 的周期标注
  bracket(212, 310, 740, ("约 2 万年岁差周期", "(范霍滕周期)"))
  draw.line(P(165, 740), P(212, 740), stroke: st(ink, 0.8pt))
  draw.line(P(165, 310), P(212, 310), stroke: st(ink, 0.8pt))
  draw.line(P(162, 120), P(212, 60), stroke: st(ink, 0.8pt))
  draw.line(P(162, 780), P(212, 730), stroke: st(ink, 0.8pt))

  // ============ 岩相柱 2（中） ============
  lith(420, 525, ((42, 108, "gray"), (108, 124, "lam"), (124, 160, "red"), (160, 220, "red"), (220, 250, "lred"), (250, 302, "gray"), (302, 320, "lam"), (320, 338, "gray"), (338, 356, "lam"), (356, 420, "gray"), (420, 480, "lam"), (480, 500, "gray"), (500, 520, "black"), (520, 538, "lred"), (538, 572, "gray"), (572, 590, "lam"), (590, 618, "black"), (618, 640, "gray"), (640, 690, "red"), (690, 720, "gray"), (720, 760, "black"), (760, 780, "gray"), (780, 800, "lam")))
  hist(525, 62, t => 0.15 + 0.45 * calc.exp(-0.5 * calc.pow((t - 0.24) / 0.04, 2)) + 0.55 * calc.exp(-0.5 * calc.pow((t - 0.66) / 0.08, 2)) + 0.75 * calc.exp(-0.5 * calc.pow((t - 0.93) / 0.035, 2)) + 0.3 * calc.exp(-0.5 * calc.pow((t - 0.55) / 0.05, 2)) + 0.06 * calc.sin(t * 55))

  bracket(660, 520, 650, ("20 kyr",), sz: 8pt)
  bracket(690, 90, 700, ("约 10 万年偏心率周期", "(复合周期)"))
  draw.line(P(588, 700), P(690, 700), stroke: st(ink, 0.8pt))
  draw.line(P(588, 90), P(690, 90), stroke: st(ink, 0.8pt))
  draw.line(P(640, 760), P(690, 700), stroke: st(ink, 0.8pt))

  // ============ 岩相柱 3（右）+ 偏心率曲线 ============
  lith(760, 865, ((42, 62, "red"), (62, 92, "red"), (92, 108, "gray"), (108, 120, "lam"), (120, 150, "red"), (150, 170, "gray"), (170, 180, "lam"), (180, 205, "red"), (205, 222, "gray"), (222, 238, "red"), (238, 256, "lam"), (256, 270, "gray"), (270, 305, "red"), (305, 320, "lam"), (320, 336, "red"), (336, 356, "gray"), (356, 372, "red"), (372, 390, "lam"), (390, 414, "red"), (414, 440, "gray"), (440, 456, "lam"), (456, 480, "red"), (480, 492, "gray"), (492, 520, "lred"), (520, 548, "red"), (548, 566, "lam"), (566, 592, "gray"), (592, 610, "red"), (610, 640, "gray"), (640, 664, "lred"), (664, 690, "red"), (690, 708, "lam"), (708, 732, "gray"), (732, 756, "red"), (756, 772, "gray"), (772, 800, "red")))
  hist(865, 58, t => 0.12 + 0.55 * calc.abs(calc.sin(t * 15.0)) * calc.exp(-0.5 * calc.pow((t - 0.5) / 0.32, 2)) + 0.10 * calc.sin(t * 60) + 0.25 * calc.exp(-0.5 * calc.pow((t - 0.08) / 0.03, 2)) + 0.2 * calc.exp(-0.5 * calc.pow((t - 0.94) / 0.03, 2)))

  // 三重短偏心率蓝色弧线
  for (amp, t, col) in ((38, 2.4pt, c-blue), (58, 2.4pt, c-blue), (86, 3.0pt, c-blue)) {
    let pts = ()
    for i in range(0, 121) {
      let f = i / 120.0
      let y = 62 + f * (792 - 62)
      let x = 928 + amp * calc.sin(f * calc.pi)
      pts.push((x, y))
    }
    pl(pts, stroke: st(col, t))
  }
  // 右侧周期标注
  bracket(1090, 355, 505, ("20 kyr",), sz: 8pt)
  bracket(1090, 540, 810, ("100 kyr",), sz: 8pt)
  bracket(1160, 50, 800, ("约 40 万年偏心率周期", "(麦克劳克林复合周期)"))
  // 短斜引线连接曲线与括号
  ln((1015, 380), (1090, 355), stroke: st(ink, 0.7pt))
  ln((1015, 470), (1090, 505), stroke: st(ink, 0.7pt))
  ln((1015, 560), (1090, 540), stroke: st(ink, 0.7pt))
  ln((1015, 790), (1090, 810), stroke: st(ink, 0.7pt))

  // ============ 底部图例 ============
  // 左列
  rect(58, 832, 118, 858, fill: c-black, stroke: st(ink, 1.0pt))
  txt(130, 845, [黑色微纹层黏土岩], size: 9.4pt, anchor: "west")
  for k in range(5) {
    rect(58 + 0, 864 + k * 5, 118, 867 + k * 5, fill: c-lgray, stroke: st(ink, 0.5pt))
  }
  txt(130, 876, [灰色纹层泥岩], size: 9.4pt, anchor: "west")
  // 右列
  rect(628, 832, 688, 858, fill: c-gray, stroke: st(ink, 1.0pt))
  txt(700, 845, [灰色泥裂泥岩], size: 9.4pt, anchor: "west")
  rect(628, 866, 688, 886, fill: c-red, stroke: st(ink, 1.0pt))
  txt(700, 876, [红色块状泥岩], size: 9.4pt, anchor: "west")
})
