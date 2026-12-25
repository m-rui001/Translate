// =====================================================================
// 图 19.2  电池储能系统的能量核算：在用存储 vs 电池，记账/未记账/当前
//          能量成本三条数据流
// 原图：fig_19_2.png（626×277 px）。左：在用存储（圆柱）与活动用户需求；
// 右：电池圆柱；三条 Teal 箭头连接。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12.5
#let u = W / 626
#let H = 277
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Serif SC"), size: 8pt, lang: "zh")
#let teal = rgb("#189a8a")

#canvas({
  draw.rect(P(0, 0), P(626, 277), fill: white, stroke: none)
  // 左侧：活动用户需求
  draw.content(P(92, 132), text(size: 9pt)[Active], anchor: "center")
  draw.content(P(92, 150), text(size: 9pt)[user], anchor: "center")
  draw.content(P(92, 168), text(size: 9pt)[demand], anchor: "center")
  // 左侧小圆柱（在用存储）
  let cyl(cx, y0, y1, rx, label-lines) = {
    draw.circle(P(cx, y0), radius: rx * u, fill: rgb("#7fd0c4"), stroke: 1.2pt + black)
    draw.rect(P(cx - rx, y0), P(cx + rx, y1), fill: rgb("#7fd0c4"), stroke: none)
    draw.line(P(cx - rx, y0), P(cx - rx, y1), stroke: 1.2pt + black)
    draw.line(P(cx + rx, y0), P(cx + rx, y1), stroke: 1.2pt + black)
    draw.line(P(cx - rx, y1), P(cx + rx, y1), stroke: 1.2pt + black)
    draw.circle(P(cx, y1), radius: rx * u, fill: rgb("#7fd0c4"), stroke: 1.2pt + black)
    draw.rect(P(cx - rx, y0), P(cx + rx, y1), fill: rgb("#7fd0c4"), stroke: none)
    draw.line(P(cx - rx, y0), P(cx - rx, y1), stroke: 1.2pt + black)
    draw.line(P(cx + rx, y0), P(cx + rx, y1), stroke: 1.2pt + black)
    for (i, ln) in label-lines.enumerate() {
      draw.content(P(cx, 62 + i * 22), text(size: 10pt, ln), anchor: "center")
    }
  }
  cyl(232, 40, 150, 44, ([Storage in], [service use], [（当前活跃）]))
  // 右侧大电池
  cyl(462, 30, 196, 52, ([电池],))
  draw.content(P(462, 120), text(size: 11pt)[电池], anchor: "center")
  // 箭头 1：accounted energy（左 → 电池）
  draw.line(P(278, 84), P(408, 84), stroke: 2.4pt + teal, mark: (end: ">", fill: teal, scale: 0.9))
  draw.content(P(342, 72), text(size: 9pt, fill: teal)[accounted], anchor: "center")
  draw.content(P(342, 100), text(size: 9pt, fill: teal)[energy], anchor: "center")
  // 箭头 2：unaccounted energy（电池 → 左）
  draw.line(P(408, 132), P(278, 132), stroke: 2.4pt + teal, mark: (end: ">", fill: teal, scale: 0.9))
  draw.content(P(342, 120), text(size: 9pt, fill: teal)[unaccounted], anchor: "center")
  draw.content(P(342, 148), text(size: 9pt, fill: teal)[energy], anchor: "center")
  // 箭头 3：current energy cost（电池下方 → 左）
  draw.line(P(462, 198), P(462, 232), P(232, 232), P(232, 166), stroke: 2.4pt + teal, mark: (end: ">", fill: teal, scale: 0.9))
  draw.content(P(342, 222), text(size: 9pt, fill: teal)[当前能量成本], anchor: "center")
  // 底部说明
  draw.content(P(342, 262), text(size: 10pt)[（计入使用中存储的能量）], anchor: "center")
})
