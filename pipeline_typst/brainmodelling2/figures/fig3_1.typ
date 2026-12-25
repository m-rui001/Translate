// 图 3.1  脑的不同区域：SAS、皮层灰质（CGM）、脑组织（BT）、脑室（V）与脉络丛（CP）
#set page(width: 10cm, height: 9.48cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 10
#let PXW = 459
#let PXH = 435
#let u = W / PXW
#let P(x, y) = (x * u, -y * u)
#let fs(px) = px * u * 28.3465 * 1pt

#let c-sas = rgb(150, 190, 230)
#let c-cgm = rgb(150, 100, 60)
#let c-bt = rgb(235, 215, 185)
#let c-v = rgb(30, 60, 140)
#let c-cp = rgb(240, 205, 50)

// 归一化脑轮廓点（朝左的矢状面）
#let brain = ((-0.95, 0.12), (-0.88, -0.25), (-0.65, -0.52), (-0.25, -0.66), (0.15, -0.68),
  (0.50, -0.56), (0.80, -0.35), (0.92, 0.0), (0.85, 0.35), (0.60, 0.52),
  (0.22, 0.44), (0.05, 0.62), (-0.18, 0.48), (-0.55, 0.52), (-0.82, 0.38))
#let xy(cx, cy, w, h, p) = (cx + p.at(0) * w, cy + p.at(1) * h)
#let poly(cx, cy, w, h, pts, fill, stroke: none, thick: 0pt) = {
  let pp = pts.map(p => xy(cx, cy, w, h, p))
  draw.line(..pp.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: stroke)
}

#context canvas({
  import draw: *
  rect(P(0, 0), P(PXW, PXH), fill: white, stroke: none)

  // 外层 SAS（浅蓝）
  poly(165, 190, 140, 150, brain, c-sas, stroke: (paint: rgb(80, 100, 130), thickness: 0.8pt))
  // 内层脑组织 BT（米色）
  let inner = brain.map(p => (p.at(0) * 0.88, p.at(1) * 0.88))
  poly(165, 190, 140, 150, inner, c-bt)
  // 皮层灰质 CGM（棕色带）
  let cgm = brain.map(p => (p.at(0) * 0.93, p.at(1) * 0.93))
  poly(165, 190, 140, 150, cgm, c-cgm)
  let inner2 = brain.map(p => (p.at(0) * 0.86, p.at(1) * 0.86))
  poly(165, 190, 140, 150, inner2, c-bt)
  // 脑室 V（深蓝，居中偏上）
  let vent = ((-0.45, -0.18), (-0.25, -0.30), (0.02, -0.26), (0.30, -0.12), (0.35, 0.06),
    (0.15, 0.22), (-0.08, 0.30), (-0.28, 0.20), (-0.42, 0.05))
  poly(165, 190, 140, 150, vent, c-v)
  // 脉络丛 CP（黄色小团）
  let cp = ((0.08, -0.10), (0.20, -0.16), (0.27, -0.02), (0.18, 0.08), (0.06, 0.04))
  poly(165, 190, 140, 150, cp, c-cp, stroke: (paint: rgb(140, 110, 20), thickness: 0.5pt))
  // 脑干延伸（浅蓝 SAS 包绕）
  draw.line(P(160, 335), P(150, 410), P(205, 415), P(205, 340), close: true, fill: c-sas, stroke: (paint: rgb(80, 100, 130), thickness: 0.7pt))

  // 图例
  content(P(330, 116), anchor: "north-west", text(size: fs(30))[脑区])
  let leg = (("SAS", c-sas), ("CGM", c-cgm), ("BT", c-bt), ("V", c-v), ("CP", c-cp))
  for (i, (s, c)) in leg.enumerate() {
    let y = 160 + i * 46
    rect(P(330, y), P(330 + 34, y + 26), fill: c, stroke: none)
    content(P(372, y + 13), anchor: "west", text(size: fs(26))[#s])
  }
})
