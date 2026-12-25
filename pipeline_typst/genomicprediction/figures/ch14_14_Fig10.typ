// 图 14.10：60 个个体叶片反射率曲线（250 个波长，颜色表示个体所在环境）
#import "../fig_common.typ": *
#let W = 1381
#let H = 1241
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 162.0
  let x1 = 1378.0
  let y0 = 20.0
  let y1 = 1060.0
  let wmin = 394.0
  let wmax = 851.0
  let vmin = -1450.0
  let vmax = 2400.0
  let xm(w) = x0 + (w - wmin) / (wmax - wmin) * (x1 - x0)
  let ym(v) = y1 - (v - vmin) / (vmax - vmin) * (y1 - y0)
  draw.line(P(x0, y0), P(x1, y0), P(x1, y1), P(x0, y1), close: true, stroke: (paint: black, thickness: 1pt))
  for w in (400, 500, 600, 700, 800) {
    draw.line(P(xm(w), y1), P(xm(w), y1 + 12), stroke: (paint: black, thickness: 0.8pt))
    draw.content(P(xm(w), y1 + 40), text(font: sans-font, size: 13pt, str(w)), anchor: "center", padding: 0pt)
  }
  draw.content(P((x0 + x1) / 2, y1 + 88), text(font: sans-font, size: 15pt, "波长"), anchor: "center", padding: 0pt)
  for v in (-1000, -500, 0, 500, 1000, 1500, 2000) {
    draw.line(P(x0, ym(v)), P(x0 - 12, ym(v)), stroke: (paint: black, thickness: 0.8pt))
    draw.content(P(x0 - 46, ym(v)), text(font: sans-font, size: 13pt, str(v)), anchor: "center", padding: 0pt)
  }
  draw.content(P(42, 540), text(font: sans-font, size: 15pt, rotate(-90deg, reflow: true, "反射率")), anchor: "center", padding: 0pt)
  // 60 条反射率曲线：30 个绿色环境、20 个黑色环境、10 个红色环境
  let rnd = lcg(1410, 6000)
  for i in range(60) {
    let g = calc.rem(i, 6)
    let col = if g < 3 { rgb("#2ca02c") } else if g < 5 { rgb("#1a1a1a") } else { rgb("#d62728") }
    let R(k) = rnd.at(i * 40 + k)
    let s = if g < 3 { -350.0 + R(1) * 850.0 } else if g < 5 { -150.0 + R(1) * 1000.0 } else { -300.0 + R(1) * 600.0 }
    let p = if g < 3 { 800.0 + R(2) * 1400.0 } else if g < 5 { -800.0 + R(2) * 1300.0 } else { -1250.0 + R(2) * 450.0 }
    let ph = R(3) * 6.28
    let amp = 50.0 + R(4) * 75.0
    let f(w) = {
      if w <= 705 {
        let r = (w - wmin) / (705 - wmin)
        s * (1 - calc.pow(1 - r, 1.5)) + 22.0 * calc.sin(w / 28 + ph) * r
      } else {
        let r = calc.min(1.0, (w - 705) / 28)
        let sm = r * r * (3 - 2 * r)
        s * (1 - sm) + p * sm + sm * amp * (0.6 * calc.sin(w / 14 + ph) + 0.4 * calc.sin(w / 7 + ph * 2))
      }
    }
    let pts = range(126).map(j => {
      let w = wmin + j * (wmax - wmin) / 125
      (xm(w), ym(f(w)))
    })
    draw.line(..pts.map(q => P(q.at(0), q.at(1))), stroke: (paint: col, thickness: 0.6pt))
    // 每 2 个波长画一个空心圆
    for k in range(63) {
      let j = k * 2
      let w = wmin + j * (wmax - wmin) / 125
      draw.circle(P(xm(w), ym(f(w))), radius: 5.0 * u, fill: white, stroke: (paint: col, thickness: 0.8pt))
    }
  }
})
