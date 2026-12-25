// =====================================================================
// 图 8.18 —— Debian 软件包安装次数与软件包使用年限（三种视图）
// 原图：figures/8.18.png（773×1311 px）
// 上：普通散点；中：smoothScatter 平滑密度（蓝色）；下：等高线 + 散点。
// 横轴：软件包使用年限；纵轴：安装次数（对数）。高密度云由原图量取近似生成。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 10.0
#let u = W / 773
#set page(width: W*1cm, height: 1311 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let BR = rgb("#CD6F53")
#let rnd(i) = { let v = calc.sin(i * 12.9898 + 7.3) * 43758.5453; v - calc.floor(v) }
#let gnd(i) = { let a = rnd(i); let b = rnd(i + 31); calc.sqrt(-2 * calc.ln(0.0001 + a)) * calc.cos(6.283185 * b) }

#context canvas({
  draw.rect(P(0, 0), P(773, 1311), fill: white, stroke: none)
  for pan in range(3) {
    let yb = 420 + pan * 436
    let yt = yb - 390
    draw.line(P(150, yt), P(150, yb), stroke: 1.1pt + K)
    draw.line(P(150, yb), P(745, yb), stroke: 1.1pt + K)
    for (i, t) in ("100", "1000", "10000", "100000").enumerate() {
      let y = yb - (i + 1) * 82
      draw.line(P(143, y), P(150, y), stroke: 1pt + K)
      draw.content(P(137, y), [#t], anchor: "east")
    }
    for (i, t) in ("0", "2", "4", "6", "8").enumerate() {
      let x = 170 + i * 140
      draw.line(P(x, yb), P(x, yb + 7), stroke: 1pt + K)
      draw.content(P(x, yb + 34), [#t], anchor: "center")
    }
    if pan == 0 {
      for k in range(320) {
        let t = 0.15 + 0.75 * rnd(k + 5)
        let cx = 160 + t * 560
        let cy = yb - 40 - 300 * (0.2 + 0.6 * rnd(k + 5) * rnd(k + 5)) - 30 * gnd(k + 300)
        draw.circle(P(cx, cy), radius: 1.6 * u, fill: BR, stroke: none)
      }
    } else if pan == 1 {
      // 平滑密度：叠加深浅不同的蓝色小方块
      for k in range(260) {
        let t = 0.1 + 0.8 * rnd(k + 40)
        let cx = 160 + t * 560
        let cy = yb - 50 - 280 * (0.15 + 0.5 * rnd(k + 40)) - 35 * gnd(k + 400)
        let w = 10 + 12 * rnd(k + 9)
        let col = if rnd(k + 3) > 0.5 { rgb("#7FA8E0") } else { rgb("#3A5FD9") }
        draw.rect(P(cx - w, cy - w * 0.6), P(cx + w, cy + w * 0.6), fill: col, stroke: none)
      }
      for k in range(40) {
        let cx = 200 + 420 * rnd(k + 800); let cy = yb - 100 - 200 * rnd(k + 801)
        draw.circle(P(cx, cy), radius: 1.8 * u, fill: K, stroke: none)
      }
    } else {
      // 等高线：若干同心椭圆（近似）
      for (rx, ry, cx, cy) in ((120, 90, 390, yb - 200), (85, 62, 390, yb - 200), (52, 38, 390, yb - 205), (120, 60, 520, yb - 120)) {
        draw.circle(P(cx, cy), radius: rx * u, stroke: 1.2pt + BR)
      }
      for k in range(180) {
        let cx = 170 + 550 * rnd(k + 60); let cy = yb - 40 - 320 * rnd(k + 61) * rnd(k + 61)
        draw.circle(P(cx, cy), radius: 1.3 * u, fill: BR, stroke: none)
      }
    }
  }
  draw.content(P(450, 442), [使用年限（年）], anchor: "center")
  draw.content(P(450, 878), [使用年限（年）], anchor: "center")
  draw.content(P(450, 1300), [使用年限（年）], anchor: "center")
  draw.content(P(44, 250), text(rotate(-90deg, reflow: true)[安装次数]), anchor: "center")
  draw.content(P(44, 690), text(rotate(-90deg, reflow: true)[安装次数]), anchor: "center")
  draw.content(P(44, 1120), text(rotate(-90deg, reflow: true)[安装次数]), anchor: "center")
})
