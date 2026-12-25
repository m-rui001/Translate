// 图 8.3  SAS 与脑室平均示踪剂浓度同 MRI 数据估计边界数据的比较
#set page(width: 14cm, height: 4.38cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let PXW = 1040
#let PXH = 325
#let u = W / PXW
#let P(x, y) = (x * u, -y * u)
#let fs(px) = px * u * 28.3465 * 1pt

// 线性释放 → 指数衰减的浓度曲线
#let conc(t, peak, tp: 18, lam: 0.045) = {
  if t <= tp { peak * t / tp } else { peak * calc.exp(-lam * (t - tp)) }
}

#context canvas({
  import draw: *
  rect(P(0, 0), P(PXW, PXH), fill: white, stroke: none)

  // 左面板：0–0.15
  let x0 = 62
  let x1 = 420
  let y0 = 272
  let y1 = 28
  let sx(t) = x0 + t / 72 * (x1 - x0)
  let sy(v) = y0 - v / 0.15 * (y0 - y1)
  line(P(x0, y0), P(x1, y0), stroke: (paint: black, thickness: 0.8pt))
  line(P(x0, y0), P(x0, y1), stroke: (paint: black, thickness: 0.8pt))
  for t in (0, 20, 40, 60) {
    let x = sx(t)
    line(P(x, y0), P(x, y0 + 6), stroke: (paint: black, thickness: 0.55pt))
    content(P(x, y0 + 18), text(size: fs(21))[#t])
  }
  for v in (0, 0.05, 0.10, 0.15) {
    let y = sy(v)
    line(P(x0 - 5, y), P(x0, y), stroke: (paint: black, thickness: 0.55pt))
    content(P(x0 - 9, y), anchor: "east", text(size: fs(20))[#v])
  }
  // 右面板：0–0.6
  let x0r = 470
  let x1r = 735
  let y0r = 272
  let y1r = 28
  let sxr(t) = x0r + t / 72 * (x1r - x0r)
  let syr(v) = y0r - v / 0.6 * (y0r - y1r)
  line(P(x0r, y0r), P(x1r, y0r), stroke: (paint: black, thickness: 0.8pt))
  line(P(x0r, y0r), P(x0r, y1r), stroke: (paint: black, thickness: 0.8pt))
  for t in (0, 20, 40, 60) {
    let x = sxr(t)
    line(P(x, y0r), P(x, y0r + 6), stroke: (paint: black, thickness: 0.55pt))
    content(P(x, y0r + 18), text(size: fs(21))[#t])
  }
  for v in (0, 0.2, 0.4, 0.6) {
    let y = syr(v)
    line(P(x0r - 5, y), P(x0r, y), stroke: (paint: black, thickness: 0.55pt))
    content(P(x0r - 9, y), anchor: "east", text(size: fs(20))[#v])
  }

  let c-blue = rgb(40, 95, 185)
  let c-orange = rgb(235, 125, 35)
  let c-green = rgb(50, 165, 75)
  let c-red = rgb(215, 45, 45)

  // 左面板曲线：c_sas（蓝）、c_vent（橙）
  let mk(sx, sy, peak, lam) = {
    let pts = ()
    for k in range(0, 61) { let t = k / 60 * 72; pts.push(P(sx(t), sy(conc(t, peak, lam: lam)))) }
    pts
  }
  draw.line(..mk(sx, sy, 0.14, 0.04), stroke: (paint: c-blue, thickness: 1.2pt))
  draw.line(..mk(sx, sy, 0.05, 0.05), stroke: (paint: c-orange, thickness: 1.2pt))
  // 右面板曲线：φ ĉ_vent（绿）、φ ĉ_sas（红）以及左面板两条
  draw.line(..mk(sxr, syr, 0.57, 0.04), stroke: (paint: c-green, thickness: 1.2pt))
  draw.line(..mk(sxr, syr, 0.285, 0.045), stroke: (paint: c-red, thickness: 1.2pt))
  draw.line(..mk(sxr, syr, 0.14, 0.04), stroke: (paint: c-blue, thickness: 1.0pt))
  draw.line(..mk(sxr, syr, 0.05, 0.05), stroke: (paint: c-orange, thickness: 1.0pt))

  // 虚线边界数据（带 x 标记），左右各一组
  let bpts = ((4, 0.018), (24, 0.115), (48, 0.058), (68, 0.028))
  let bx = ((4, 0.05), (24, 0.25), (48, 0.13), (68, 0.06))
  for (i, (t, v)) in bpts.enumerate() {
    draw.line(P(sx(t), sy(v)), P(sx(t) + 9, sy(v) + 4), stroke: (paint: c-blue, thickness: 0.8pt))
    draw.line(P(sx(t), sy(v)), P(sx(t) + 9, sy(v) - 4), stroke: (paint: c-blue, thickness: 0.8pt))
    draw.line(P(sxr(t), syr(bx.at(i).at(1))), P(sxr(t) + 9, syr(bx.at(i).at(1)) + 4), stroke: (paint: c-orange, thickness: 0.8pt))
    draw.line(P(sxr(t), syr(bx.at(i).at(1))), P(sxr(t) + 9, syr(bx.at(i).at(1)) - 4), stroke: (paint: c-orange, thickness: 0.8pt))
  }
  // 连接虚线示意
  draw.line(P(sx(4), sy(0.018)), P(sx(24), sy(0.115)), P(sx(48), sy(0.058)), P(sx(68), sy(0.028)), stroke: (paint: c-blue, thickness: 0.8pt, dash: (5pt, 3pt)))
  draw.line(P(sxr(4), syr(0.05)), P(sxr(24), syr(0.25)), P(sxr(48), syr(0.13)), P(sxr(68), syr(0.06)), stroke: (paint: c-orange, thickness: 0.8pt, dash: (5pt, 3pt)))

  // 图例（右侧）
  let leg = (
    ($u_(d,"sas")$, c-blue, true, "x"), ($u_(d,"vent")$, c-orange, true, "x"),
    ($c_("sas")$, c-blue, false, ""), ($c_("vent")$, c-orange, false, ""),
    ($phi hat(c)_("vent")$, c-green, false, ""), ($phi hat(c)_("sas")$, c-red, false, ""),
  )
  for (i, (s, c, dashed, mk)) in leg.enumerate() {
    let y = 58 + i * 34
    if dashed {
      draw.line(P(790, y), P(830, y), stroke: (paint: c, thickness: 1.1pt, dash: (5pt, 3pt)))
      draw.line(P(806, y - 4), P(814, y + 4), stroke: (paint: c, thickness: 0.9pt))
      draw.line(P(806, y + 4), P(814, y - 4), stroke: (paint: c, thickness: 0.9pt))
    } else {
      draw.line(P(790, y), P(830, y), stroke: (paint: c, thickness: 1.2pt))
    }
    content(P(840, y), anchor: "west", text(size: fs(21))[#s])
  }
  content(P(241, 300), text(size: fs(22))[Time (h)])
  content(P(603, 300), text(size: fs(22))[Time (h)])
})
