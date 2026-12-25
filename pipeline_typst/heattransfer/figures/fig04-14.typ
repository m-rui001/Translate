// =====================================================================
// 图 4.14 —— 习题 4.7 的几何构型：蒸汽管内保温层（1/4 圆环）
// 原图：figures/fig04-14.png（1507×1115 px）
// 含图上方残行文字：“sionless functional equation for the local velocity (cf. Section 8.5”
// 与“Configuration for Problem 4.7.”
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let Hpx = 1115
#let u = W / 1507
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

#context canvas({
  draw.rect(P(0, 0), P(1507, 1115), fill: white, stroke: none)

  // 顶部残行文字
  draw.content(P(60, 110), text(size: fs(25))[局部速度的无量纲泛函方程（参见 8.5 节], anchor: "west")

  // ---------- 右上：1/4 圆环截面 ----------
  let cx = 960
  let cy = 880
  let ri = 200
  let ro = 340
  let rout = 500

  // 保温层（最外圈，点状填充，90° 扇形）
  let pts-ins = ()
  pts-ins.push(P(cx, cy))
  for i in range(21) {
    let a = i / 20 * 90deg
    pts-ins.push(P(cx + rout * calc.cos(a), cy - rout * calc.sin(a)))
  }
  draw.line(..pts-ins, close: true, fill: rgb("#ededed"), stroke: 1.6pt)
  // 保温层点
  for i in range(90) {
    let a = (i / 90) * 80deg
    let r = ro + 20 + calc.rem(i * 37, 120)
    let px = cx + r * calc.cos(a)
    let py = cy - r * calc.sin(a)
    draw.circle(P(px, py), radius: 1.8 * u * 1cm, fill: black, stroke: none)
  }
  draw.arc(P(cx, cy), radius: ro * u * 1cm, start: 0deg, stop: 90deg, stroke: 2pt)
  draw.arc(P(cx, cy), radius: rout * u * 1cm, start: 0deg, stop: 90deg, stroke: 2pt)

  // 钢管层（ri..ro，斜线填充）
  let pts-steel = ()
  pts-steel.push(P(cx, cy))
  for i in range(21) {
    let a = i / 20 * 90deg
    pts-steel.push(P(cx + ro * calc.cos(a), cy - ro * calc.sin(a)))
  }
  draw.line(..pts-steel, close: true, fill: white, stroke: 1.6pt)
  // 斜线（在 0..90° 扇形内）
  for i in range(18) {
    let r = ri + 10 + i * 7.5
    // 在三个角度采样画斜线段
    for k in range(8) {
      let a1 = k * 11deg + 2deg
      let a2 = a1 + 9deg
      draw.line(P(cx + r * calc.cos(a1), cy - r * calc.sin(a1)), P(cx + (r + 20) * calc.cos(a2), cy - (r + 20) * calc.sin(a2)), stroke: 0.9pt)
    }
  }
  draw.arc(P(cx, cy), radius: ri * u * 1cm, start: 0deg, stop: 90deg, stroke: 2pt)

  // 坐标轴/中心十字
  draw.line(P(cx - 40, cy), P(cx + 40, cy), stroke: 1.8pt)
  draw.line(P(cx, cy - 40), P(cx, cy + 40), stroke: 1.8pt)
  draw.line(P(cx, cy), P(cx, cy - rout), stroke: 1.2pt)
  draw.line(P(cx, cy), P(cx + rout, cy), stroke: 1.2pt)

  // 半径 ri / ro 标注
  draw.line(P(cx, cy), P(cx + ri * 0.707, cy - ri * 0.707), stroke: 1.2pt)
  draw.content(P(cx + 150, cy - 190), text(size: fs(20))[$r_i$], anchor: "west")
  draw.content(P(cx + 230, cy + 25), text(size: fs(20))[$r_o$], anchor: "west")

  // 标注文字：insulation, steel, steam, h, q
  draw.content(P(cx + 130, cy - 440), text(size: fs(23))[保温层], anchor: "west")
  draw.content(P(cx + 200, cy - 300), text(size: fs(23))[钢], anchor: "west")
  draw.content(P(cx + 10, cy - 130), text(size: fs(23))[$q$], anchor: "center")
  draw.content(P(cx + 80, cy - 100), text(size: fs(23))[$overline(h)$], anchor: "west")
  draw.content(P(cx + 20, cy - 55), text(size: fs(23))[蒸汽], anchor: "west")

  // 底部文字
  draw.content(P(650, 950), text(size: fs(25))[习题 4.7 的构型。], anchor: "west")
})
