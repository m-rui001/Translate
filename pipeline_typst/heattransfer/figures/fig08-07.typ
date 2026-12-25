// 图 8.7 把竖直平板结果用于竖直圆柱时的 h 与 h̄ 修正
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 8.29cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let pw = 1790
#let ph = 989
#let u = 15.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 9pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 1.5pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // ============ 左图：局部 h(x)_cyl / h(x)_plate ============
  let lx0 = 225.0
  let lx1 = 585.0
  let yt = 55.0
  let yb = 705.0
  let RX(r) = lx0 + (lx1 - lx0) * r / 5.0
  let RY(v) = yb - (yb - yt) * (v - 1.0) / 2.0
  draw.rect(P(lx0, yt), P(lx1, yb), stroke: 3.2pt)
  for k in range(0, 6) {
    let xx = RX(k)
    draw.line(P(xx, yb), P(xx, yb - 20), stroke: 2.0pt)
    draw.line(P(xx, yt), P(xx, yt + 20), stroke: 2.0pt)
    L(xx, yb + 30, str(k), size: 14pt)
  }
  for k in range(0, 9) {
    let v = 1.0 + k * 0.25
    let yy = RY(v)
    draw.line(P(lx0, yy), P(lx0 + 20, yy), stroke: 2.0pt)
    draw.line(P(lx1, yy), P(lx1 - 20, yy), stroke: 2.0pt)
    if calc.rem(k, 2) == 0 {
      L(lx0 - 32, yy + 4, str(v), size: 14pt)
    }
  }
  L(120, (yt + yb) / 2, [$ (h(x)_"cyl") \/ (h(x)_"plate") $], size: 15pt, rot: -90deg)
  L((lx0 + lx1) / 2, yb + 95, [$ 2 sqrt(2) \/ "Gr"_x^(1\/4) dot (x \/ R) $], size: 15pt)
  // 各 Pr 的曲线：随 x 增大近线性上升（0.01 最陡）
  let prs = ((0.01, 1.72), (0.1, 1.28), (0.72, 0.80), (1.0, 0.75), (10.0, 0.40), (100.0, 0.27))
  for i in range(0, prs.len()) {
    let p = prs.at(i)
    let pts = ()
    for j in range(0, 41) {
      let xr = 5.0 * j / 40.0
      // 近似：比值 = 1 + slope * x * (1 - 0.05 x)
      let yv = 1.0 + p.at(1) * xr * (1 - 0.04 * xr)
      if yv <= 3.0 { pts.push(P(RX(xr), RY(yv))) }
    }
    draw.line(..pts, stroke: 2.6pt)
    // 标签
    let labx = if i == 0 { 30.0 } else if i == 1 { 350.0 } else if i == 2 { 470.0 } else if i == 3 { 470.0 } else if i == 4 { 440.0 } else { 420.0 }
    let laby = if i == 0 { 100.0 } else if i == 1 { 175.0 } else if i == 2 { 250.0 } else if i == 3 { 305.0 } else if i == 4 { 415.0 } else { 540.0 }
    L(labx, laby, if i == 0 { $"Pr" = 0.01$ } else { str(p.at(0)) }, size: 14pt)
  }

  // ============ 中间：竖直圆柱示意 ============
  let cx = 835.0
  let cy = 390.0
  // 圆柱（椭圆柱面）
  // 用采样椭圆绘制顶/底
  let ell(cx, cy, rx, ry, n: 40) = {
    let pts = ()
    for i in range(0, n + 1) {
      let a = 2 * calc.pi * i / n
      pts.push(P(cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
    }
    pts
  }
  draw.line(..ell(cx, 200, 125, 38), stroke: 2.6pt)
  draw.line(..ell(cx, 500, 125, 38), stroke: 2.6pt)
  draw.line(P(cx - 125, 200), P(cx - 125, 500), stroke: 2.6pt)
  draw.line(P(cx + 125, 200), P(cx + 125, 500), stroke: 2.6pt)
  // 外热边界层（虚线轮廓）
  draw.line(..ell(cx, 200, 155, 48), stroke: 2.0pt, dash: (10pt, 7pt))
  draw.line(..ell(cx, 500, 155, 48), stroke: 2.0pt, dash: (10pt, 7pt))
  draw.line(P(cx - 155, 200), P(cx - 155, 500), stroke: 2.0pt, dash: (10pt, 7pt))
  draw.line(P(cx + 155, 200), P(cx + 155, 500), stroke: 2.0pt, dash: (10pt, 7pt))
  // 中心竖线 x 轴（向上）+ 顶部箭头
  draw.line(P(cx, 520), P(cx, 150), stroke: 2.2pt)
  arrow((cx, 200), (cx, 110), stroke: 2.4pt)
  L(cx + 35, 145, [x], size: 13pt)
  L(cx - 80, 580, [x = 0], size: 13pt)
  // R 标注（顶部横向双箭头）
  draw.line(P(cx - 125, 110), P(cx - 190, 110), stroke: 1.8pt)
  draw.line(P(cx + 125, 110), P(cx + 175, 110), stroke: 1.8pt)
  arrow((cx - 125, 125), (cx, 125), stroke: 2.2pt)
  arrow((cx + 125, 125), (cx, 125), stroke: 2.2pt)
  L(cx - 210, 110, [R], size: 14pt)
  // L 标注（左上部引线）
  L(cx - 270, 235, [L], size: 14pt)
  draw.line(P(cx - 250, 240), P(cx - 130, 205), P(cx - 40, 200), stroke: 1.8pt)
  // δ_t 标注（右上）
  arrow((cx + 125, 215), (cx + 155, 215), stroke: 2.0pt)
  L(cx + 240, 220, $delta_t$, size: 14pt)
  // Thermal b.l. 标注
  draw.line(P(cx + 120, 520), P(cx + 250, 590), P(cx + 285, 590), stroke: 1.8pt)
  L(cx + 40, 650, [热边界层], size: 14pt)

  // ============ 右图：平均 h̄_cyl / h̄_plate ============
  let rx0 = 1190.0
  let rx1 = 1545.0
  let RX2(r) = rx0 + (rx1 - rx0) * r / 5.0
  draw.rect(P(rx0, yt), P(rx1, yb), stroke: 3.2pt)
  for k in range(0, 6) {
    let xx = RX2(k)
    draw.line(P(xx, yb), P(xx, yb - 20), stroke: 2.0pt)
    draw.line(P(xx, yt), P(xx, yt + 20), stroke: 2.0pt)
    L(xx, yb + 30, str(k), size: 14pt)
  }
  for k in range(0, 9) {
    let v = 1.0 + k * 0.25
    let yy = RY(v)
    draw.line(P(rx0, yy), P(rx0 + 20, yy), stroke: 2.0pt)
    draw.line(P(rx1, yy), P(rx1 - 20, yy), stroke: 2.0pt)
    if calc.rem(k, 2) == 0 {
      L(rx0 - 32, yy + 4, str(v), size: 14pt)
    }
  }
  L(1070, (yt + yb) / 2, [$ overline(h)_"cyl" \/ overline(h)_"plate" " where" overline(h) equiv 1\/L integral_0^L h dif x $], size: 13pt, rot: -90deg)
  L((rx0 + rx1) / 2, yb + 95, [$ 2 sqrt(2) \/ "Gr"_L^(1\/4) dot (L \/ R) $], size: 15pt)
  // 各 Pr 平均比值曲线
  let aprs = ((0.01, 1.55), (0.1, 1.08), (0.72, 0.63), (1.0, 0.60), (10.0, 0.325), (100.0, 0.20))
  for i in range(0, aprs.len()) {
    let p = aprs.at(i)
    let pts = ()
    for j in range(0, 41) {
      let xr = 5.0 * j / 40.0
      let yv = 1.0 + p.at(1) * xr * (1 - 0.035 * xr)
      if yv <= 3.0 { pts.push(P(RX2(xr), RY(yv))) }
    }
    draw.line(..pts, stroke: 2.6pt)
    let labx = if i == 0 { rx0 + 30 } else if i == 1 { rx0 + 185 } else if i == 2 { rx0 + 245 } else if i == 3 { rx0 + 245 } else if i == 4 { rx0 + 240 } else { rx0 + 225 }
    let laby = if i == 0 { 110.0 } else if i == 1 { 175.0 } else if i == 2 { 240.0 } else if i == 3 { 295.0 } else if i == 4 { 385.0 } else { 500.0 }
    L(labx, laby, if i == 0 { $"Pr" = 0.01$ } else { str(p.at(0)) }, size: 14pt)
  }
})
