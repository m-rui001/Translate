// 图 14.11：BIC 选出的 Fourier（左）与 B 样条（右）表示对所有叶片反射率曲线的拟合
#import "../fig_common.typ": *
#let W = 1381
#let H = 1246
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let rnd = lcg(1410, 6000)
  let wmin = 394.0
  let wmax = 851.0
  let vmin = -1350.0
  let vmax = 2350.0
  let panel(bx0, bx1, title1, title2, waveperiod, dash) = {
    let by0 = 127.0
    let by1 = 1035.0
    let xm(w) = bx0 + (w - wmin) / (wmax - wmin) * (bx1 - bx0)
    let ym(v) = by1 - (v - vmin) / (vmax - vmin) * (by1 - by0)
    draw.line(P(bx0, by0), P(bx1, by0), P(bx1, by1), P(bx0, by1), close: true, stroke: (paint: black, thickness: 1pt))
    draw.content(P((bx0 + bx1) / 2, 42), text(font: sans-font, size: 12pt, weight: "bold", title1), anchor: "center", padding: 0pt)
    draw.content(P((bx0 + bx1) / 2, 72), text(font: sans-font, size: 12pt, weight: "bold", title2), anchor: "center", padding: 0pt)
    for w in (400, 500, 600, 700, 800) {
      draw.line(P(xm(w), by1), P(xm(w), by1 + 12), stroke: (paint: black, thickness: 0.8pt))
      draw.content(P(xm(w), by1 + 38), text(font: sans-font, size: 12pt, str(w)), anchor: "center", padding: 0pt)
    }
    for v in (-1000, -500, 0, 500, 1000, 1500, 2000) {
      draw.line(P(bx0, ym(v)), P(bx0 - 12, ym(v)), stroke: (paint: black, thickness: 0.8pt))
      draw.content(P(bx0 - 42, ym(v)), text(font: sans-font, size: 12pt, str(v)), anchor: "center", padding: 0pt)
    }
    // 60 条平滑曲线（虚线）
    for i in range(60) {
      let g = calc.rem(i, 6)
      let col = if g < 3 { rgb("#2ca02c") } else if g < 5 { rgb("#1a1a1a") } else { rgb("#d62728") }
      let R(k) = rnd.at(i * 40 + k)
      let s = if g < 3 { -350.0 + R(1) * 850.0 } else if g < 5 { -150.0 + R(1) * 1000.0 } else { -300.0 + R(1) * 600.0 }
      let p = if g < 3 { 800.0 + R(2) * 1400.0 } else if g < 5 { -800.0 + R(2) * 1300.0 } else { -1250.0 + R(2) * 450.0 }
      let ph = R(3) * 6.28
      let f(w) = {
        if w <= 705 {
          let r = (w - wmin) / (705 - wmin)
          s * (1 - calc.pow(1 - r, 1.5)) + 30.0 * calc.sin(w / 9 + ph) * r * calc.exp(-(w - wmin) / 150)
        } else {
          let r = calc.min(1.0, (w - 705) / 35)
          let sm = r * r * (3 - 2 * r)
          s * (1 - sm) + p * sm + 55.0 * calc.sin(w / waveperiod + ph) * sm
        }
      }
      let pts = range(126).map(j => {
        let w = wmin + j * (wmax - wmin) / 125
        (xm(w), ym(f(w)))
      })
      draw.line(..pts.map(q => P(q.at(0), q.at(1))), stroke: (paint: col, thickness: 1.0pt, dash: dash))
    }
    draw.content(P((bx0 + bx1) / 2, by1 + 92), text(font: sans-font, size: 13pt, "t（波长）"), anchor: "center", padding: 0pt)
  }
  panel(163, 608, "傅里叶表示（", "29 个基函数）", 38.0, (4pt, 2.5pt))
  panel(873, 1316, "B 样条表示（", "16 个基函数）", 24.0, (4pt, 2.5pt))
  draw.content(P(40, 580), text(font: sans-font, size: 13pt, rotate(-90deg, reflow: true, "x(t)（反射率）")), anchor: "center", padding: 0pt)
})
