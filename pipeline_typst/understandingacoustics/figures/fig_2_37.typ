// =====================================================================
// 图 2.37 —— 古代壁画式石梁受载图（CeTZ 版画风格示意近似）
// 原图：pipeline_typst/understandingacoustics/figures/fig_2_37.png（544×622 px）
//
// 石砌墙体伸出石梁 D—C，梁端悬挂重物 E；墙体标注 A、B 与支座点，
// 顶部有灌木/枝叶。原图为木刻版画照片，此处用黑白线条版画风格示意近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 544
#let H = 622
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let st = stroke(paint: ink, thickness: 1.2pt)
#let thin = stroke(paint: ink, thickness: 0.8pt)

// 用抖动的折线模拟木刻阴影
#let sketch(x0, y0, x1, y1, sep: 8) = {
  let yy = y0
  while yy < y1 {
    let xs = ()
    for i in range(0, 24) {
      let x = x0 + (x1 - x0) * i / 23
      let y = yy + 2.2 * calc.sin(i * 1.7 + yy * 0.4) + 1.3 * calc.sin(i * 3.1)
      xs.push(P(x, y))
    }
    draw.line(..xs, stroke: thin)
    yy += sep
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 地面与岩石 ----------
  draw.line(P(0, 595), P(544, 600), stroke: st)
  sketch(10, 560, 300, 592, sep: 6)
  sketch(300, 560, 520, 592, sep: 6)
  // 底部灌木（弧线簇）
  for i in range(26) {
    let x = 8 + i * 11
    let h = 18 + 10 * calc.sin(i * 1.3)
    draw.line(P(x, 598), P(x + 3, 598 - h), stroke: thin)
    draw.line(P(x + 3, 598 - h), P(x + 8, 590), stroke: thin)
  }

  // ---------- 石砌墙体（不规则多边形） ----------
  let wall = ((88, 570), (68, 470), (58, 360), (66, 270), (84, 200), (120, 150), (160, 120), (210, 80), (250, 60), (278, 95), (286, 160), (280, 230), (276, 300), (270, 380), (272, 470), (290, 560))
  draw.line(..wall.map(p => P(p.at(0), p.at(1))), close: true, stroke: st, fill: white)
  // 石块层理：横向波折线与短竖缝
  let rows = (90, 118, 150, 185, 220, 250, 282, 312, 345, 378, 410, 445, 478, 512, 545)
  for (i, yy) in rows.enumerate() {
    let xl = 60 + 8 * calc.sin(i * 1.1)
    let xr = 282 + 6 * calc.cos(i * 0.9)
    let pts = ()
    let n = 18
    for k in range(0, n + 1) {
      let x = xl + (xr - xl) * k / n
      let y = yy + 4 * calc.sin(k * 1.9 + i) + 2 * calc.sin(k * 3.3 + i * 2)
      pts.push(P(x, y))
    }
    draw.line(..pts, stroke: stroke(paint: ink, thickness: (1.0 + 0.4 * calc.rem(i, 2)) * 1pt))
    // 竖缝
    for k in range(1, 5) {
      let x = xl + (xr - xl) * (k + 0.35 * calc.rem(i, 2)) / 5
      draw.line(P(x, yy - 10 + 3 * calc.sin(k + i)), P(x + 2, yy + 12), stroke: thin)
    }
  }
  // 墙面右侧浓重阴影
  sketch(232, 100, 278, 555, sep: 5)

  // ---------- 顶部灌木与枝条 ----------
  for i in range(9) {
    let cx = 150 + i * 18
    let cy = 80 - i * 7 + 8 * calc.sin(i * 2)
    draw.circle(P(cx, cy), radius: (13 + 4 * calc.cos(i)) * u, stroke: thin, fill: white)
  }
  // 向右上伸出的枝条
  for i in range(5) {
    let pts = ()
    for k in range(0, 12) {
      let t = k / 11
      let x = 255 + t * (150 + i * 12)
      let y = 95 - t * (60 + i * 16) + 6 * calc.sin(t * 9 + i)
      pts.push(P(x, y))
    }
    draw.line(..pts, stroke: st)
    for k in (3, 5, 7, 9, 11) {
      let p = pts.at(k)
      draw.line(p, (p.at(0) + 8 * u, p.at(1) - 5 * u), stroke: thin)
      draw.line(p, (p.at(0) + 5 * u, p.at(1) + 6 * u), stroke: thin)
    }
  }

  // ---------- 伸出的石梁 ----------
  let beam = ((232, 326), (505, 326), (512, 388), (232, 388))
  draw.line(..beam.map(p => P(p.at(0), p.at(1))), close: true, stroke: st, fill: white)
  // 木纹/石纹（沿梁长的波折线）
  for i in range(1, 9) {
    let yy = 326 + i * 7
    let pts = ()
    for k in range(0, 30) {
      let x = 236 + k * 9.1
      let y = yy + 2.4 * calc.sin(k * 1.1 + i * 1.7)
      pts.push(P(x, y))
    }
    draw.line(..pts, stroke: thin)
  }
  // 梁端截面阴影
  sketch(497, 330, 510, 386, sep: 5)

  // ---------- 悬挂重物 E ----------
  // 吊环/钩
  draw.line(P(492, 388), P(490, 412), stroke: stroke(paint: ink, thickness: 2pt))
  draw.line(P(490, 412), P(480, 428), stroke: stroke(paint: ink, thickness: 2pt))
  draw.line(P(480, 428), P(470, 440), stroke: stroke(paint: ink, thickness: 2pt))
  // 重石块（不规则椭圆）
  let stone = ()
  for i in range(0, 40) {
    let a = 2 * calc.pi * i / 40
    let rx = 58 + 5 * calc.sin(3 * a)
    let ry = 48 + 4 * calc.cos(2 * a)
    stone.push(P(462 + rx * calc.cos(a), 482 + ry * calc.sin(a)))
  }
  draw.line(..stone, close: true, stroke: st, fill: white)
  // 石块底部阴影
  sketch(412, 508, 515, 535, sep: 5)

  // 土丘（梁下斜坡）
  draw.line(P(292, 590), P(470, 488), P(544, 570), stroke: st)
  for i in range(9) {
    let t = i / 8
    let x = 310 + t * 150
    let y = 585 - t * 90
    draw.line(P(x, y + 26), P(x + 14, y + 6), stroke: thin)
  }

  // ---------- 字母标注 ----------
  draw.content(P(218, 360), text(size: 11pt, fill: ink, font: ("Times New Roman",))[A], anchor: "center")
  draw.content(P(218, 382), text(size: 11pt, fill: ink, font: ("Times New Roman",))[B], anchor: "center")
  draw.content(P(528, 396), text(size: 11pt, fill: ink, font: ("Times New Roman",))[C], anchor: "center")
  draw.content(P(516, 306), text(size: 11pt, fill: ink, font: ("Times New Roman",))[D], anchor: "center")
  draw.content(P(452, 474), text(size: 11pt, fill: ink, font: ("Times New Roman",))[E], anchor: "center")
})
