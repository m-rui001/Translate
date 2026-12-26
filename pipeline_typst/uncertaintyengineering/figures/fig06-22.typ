// =====================================================================
// 图 6.22 —— 预防措施作用时段 [t_pre, t_post] 内系统性能 f 随时间的变化
// 原图：figures/fig06-22.png（781×429）
// 说明：灰色斜线阴影区为性能提升/波动区间；两条边界曲线按原图形态近似重建。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 781
#let H = 429
#let wcm = 14.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal", rot: 0deg) = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn", rotate(rot, reflow: true)[#s]), anchor: anchor, padding: 0pt,
)
#let ln(a, b, t: 0.8pt) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, black))
#let interp(x, tab) = {
  if x <= tab.at(0).at(0) { return tab.at(0).at(1) }
  for i in range(tab.len() - 1) {
    let a = tab.at(i)
    let b = tab.at(i + 1)
    if x <= b.at(0) {
      let k = (x - a.at(0)) / (b.at(0) - a.at(0))
      return a.at(1) + k * (b.at(1) - a.at(1))
    }
  }
  return tab.at(tab.len() - 1).at(1)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标轴
  ln((78, 374), (744, 374), t: 1pt)
  ln((78, 374), (78, 16), t: 1pt)
  draw.line(P(78, 18), P(72, 34), P(84, 34), close: true, fill: black, stroke: none)
  draw.line(P(742, 374), P(726, 368), P(726, 380), close: true, fill: black, stroke: none)
  draw.content(P(56, 190), text(size: 14pt, rotate(-90deg, reflow: true)[性能]), anchor: "center", padding: 0pt)
  txt(62, 28, [$f$], size: 15pt, style: "italic")
  txt(700, 408, [时间 $t$], size: 14pt)

  // 顶部水平基准线（设计性能）
  let ytop = 150
  ln((80, ytop), (680, ytop), t: 0.8pt)

  // 阴影区：顶部为设计性能水平线 ytop，下边界为波动曲线；内部另有一条平滑上界曲线
  let x0 = 236
  let x1 = 586
  let lower = ((236, 300), (262, 292), (290, 268), (330, 250), (360, 240), (400, 238),
    (440, 232), (470, 236), (500, 220), (530, 200), (560, 175), (586, 150))
  let smooth = ((236, 300), (280, 274), (330, 250), (380, 226), (430, 204), (480, 186),
    (520, 170), (555, 158), (580, 150))
  // 阴影填充（水平顶边 + 波动下边界）
  let pts = ((x0, ytop), (x1, ytop))
  for i in range(lower.len() - 1, step: -1) {
    let (xx, yy) = lower.at(i)
    pts.push((xx, yy))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#cfcfcf"), stroke: st(0.3pt, rgb("#cfcfcf")))
  // 阴影斜线（陡斜线，裁剪在阴影区内）
  let slope = 0.24
  let xt = x0
  while xt <= x1 + slope * (300 - ytop) {
    let seg = ()
    for k in range(0, 160) {
      let yy = ytop + k * (300 - ytop) / 159
      let xx = xt - slope * (yy - ytop)
      if xx >= x0 and xx <= x1 and yy <= interp(xx, lower) {
        seg.push((xx, yy))
      } else if seg.len() > 0 {
        break
      }
    }
    if seg.len() > 1 {
      draw.line(..seg.map(p => P(p.at(0), p.at(1))), stroke: st(0.6pt, rgb("#555555")))
    }
    xt += 38
  }
  // 下边界曲线与内部平滑曲线
  let drawcurve(tab) = {
    let p = ()
    for i in range(0, 200) {
      let xx = tab.at(0).at(0) + (tab.at(tab.len() - 1).at(0) - tab.at(0).at(0)) * i / 199
      p.push(P(xx, interp(xx, tab)))
    }
    draw.line(..p, stroke: st(1pt, black))
  }
  drawcurve(lower)
  draw.line(..smooth.map(p => P(p.at(0), p.at(1))), stroke: st(0.9pt, rgb("#666666")))

  // t_pre / t_post 竖线
  ln((x0, 374), (x0, 140), t: 0.8pt)
  ln((x1, 374), (x1, 140), t: 0.8pt)
  txt(x0 - 8, 398, [$t_"pre"$], size: 15pt)
  txt(x1 + 12, 398, [$t_"post"$], size: 15pt)
})
