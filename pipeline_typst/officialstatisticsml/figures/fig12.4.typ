// 图 12.4　处理 AIS 数据的流水线
// 顶部为数据源（Ship register / AIS data source / Italian ports / World ports / History of voyages），
// 中部为三个处理步骤（Routines），底部为临时输出（平行四边形），右侧为最终输出（绿色标签）。
#set page(width: 15cm, height: 15cm * 625 / 1370, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.4pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1370
#let H = 625
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

// 数据源：浅灰平行四边形
#let src(cx, cy, w, h, name) = {
  draw.line(P(cx - w / 2 + 18, cy - h / 2), P(cx + w / 2, cy - h / 2), P(cx + w / 2 - 18, cy + h / 2), P(cx - w / 2, cy + h / 2), close: true, fill: rgb("#e8e8e8"), stroke: 0.8pt + luma(70))
  draw.content(P(cx, cy), text(size: 6.8pt, fill: luma(25), name))
}
// 圆柱：大数据源
#let cyl(cx, cy, w, h, name) = {
  draw.rect(P(cx - w / 2, cy - h / 2 + 12), P(cx + w / 2, cy + h / 2 - 12), fill: rgb("#e8e8e8"), stroke: 0.8pt + luma(70))
  draw.circle(P(cx, cy - h / 2 + 12), radius: (w / 2) * u, fill: rgb("#e8e8e8"), stroke: 0.8pt + luma(70))
  draw.circle(P(cx, cy + h / 2 - 12), radius: (w / 2) * u, fill: rgb("#e8e8e8"), stroke: 0.8pt + luma(70))
  draw.rect(P(cx - w / 2 + 1, cy - h / 2 + 12), P(cx + w / 2 - 1, cy + h / 2 - 12), fill: rgb("#e8e8e8"), stroke: none)
  draw.content(P(cx, cy), text(size: 6.8pt, fill: luma(25), name))
}
// 处理步骤：蓝色圆角矩形
#let step(cx, cy, w, h, name) = {
  draw.rect(P(cx - w / 2, cy - h / 2), P(cx + w / 2, cy + h / 2), fill: rgb("#5b8fc7"), stroke: 0.6pt + rgb("#2f5f94"), radius: 3pt)
  draw.content(P(cx, cy), text(size: 7.2pt, fill: white, name))
}
// 临时输出：蓝色平行四边形
#let tmp(cx, cy, w, h, name) = {
  draw.line(P(cx - w / 2 + 22, cy - h / 2), P(cx + w / 2, cy - h / 2), P(cx + w / 2 - 22, cy + h / 2), P(cx - w / 2, cy + h / 2), close: true, fill: rgb("#5b8fc7"), stroke: 0.6pt + rgb("#2f5f94"))
  draw.content(P(cx, cy), text(size: 6.8pt, fill: white, name))
}
// 最终输出：绿色标签
#let final(cx, cy, w, h, name) = {
  draw.rect(P(cx - w / 2, cy - h / 2), P(cx + w / 2, cy + h / 2), fill: rgb("#a5d16a"), stroke: 0.6pt + rgb("#6a9a35"), radius: 2pt)
  draw.content(P(cx, cy), text(size: 6.8pt, fill: luma(25), name))
}
#let aarrow(x1, y1, x2, y2) = draw.line(P(x1, y1), P(x2, y2), stroke: 0.7pt + luma(80), mark: (end: "stealth"))
#let polyline(pts) = {
  for i in range(1, pts.len()) {
    draw.line(P(..pts.at(i - 1)), P(..pts.at(i)), stroke: 0.7pt + luma(80), mark: if i == pts.len() - 1 { (end: "stealth") } else { none })
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 数据源
  src(120, 62, 130, 55, [Ship \ register])
  cyl(340, 62, 150, 62, [AIS data source])
  src(560, 62, 130, 55, [Italian \ ports])
  src(770, 62, 130, 55, [World \ ports])
  src(990, 62, 150, 55, [History of \ voyages])

  // 三个 Routine
  step(340, 235, 250, 85, [Step1: vessels \ selection])
  step(710, 235, 250, 85, [Step2: Voyages \ calculation])
  step(1080, 235, 250, 85, [Step3: Ports \ imputation])

  // 源 → 步骤连线
  aarrow(120, 90, 120, 160); aarrow(120, 160, 250, 160)
  aarrow(340, 93, 340, 192)
  aarrow(560, 90, 560, 140); aarrow(560, 140, 340, 140)
  aarrow(770, 90, 770, 130); aarrow(770, 130, 710, 130); aarrow(710, 130, 710, 192)
  aarrow(990, 90, 990, 150); aarrow(990, 150, 1080, 150)

  // 步骤 → 临时输出
  aarrow(340, 278, 340, 360)
  aarrow(710, 278, 710, 360)
  aarrow(1080, 278, 1080, 360)
  // 步骤间横向传递
  polyline(((465, 235), (490, 235), (490, 330), (560, 330)))
  polyline(((835, 235), (860, 235), (860, 330), (930, 330)))

  // 临时输出
  tmp(360, 430, 250, 95, [Vessel \ visiting Italian \ Ports List])
  tmp(720, 430, 220, 95, [Voyages \ and gaps])
  tmp(1080, 430, 220, 95, [Final \ voyages \ list])

  // 临时输出间连线
  polyline(((485, 430), (540, 430), (540, 390), (610, 390)))
  polyline(((830, 430), (880, 430), (880, 390), (970, 390)))

  // 最终输出（右侧绿色）
  final(1320, 315, 78, 95, [Stats for \ F2])
  final(1320, 490, 78, 95, [Voyages \ list])
  polyline(((1190, 430), (1240, 430), (1240, 360), (1280, 360)))
  polyline(((1240, 360), (1240, 490), (1280, 490)))

  // 图例
  let lx = 30
  let ly = 165
  src(lx + 30, ly, 50, 26, [])
  draw.content(P(lx + 70, ly), anchor: "west", text(size: 6.6pt, fill: luma(35))[Sources])
  cyl(lx + 30, ly + 45, 40, 26, [])
  draw.content(P(lx + 70, ly + 45), anchor: "west", text(size: 6.6pt, fill: luma(35))[Big Data Sources])
  draw.rect(P(lx + 5, ly + 72), P(lx + 55, ly + 94), fill: rgb("#5b8fc7"), stroke: none)
  draw.content(P(lx + 70, ly + 83), anchor: "west", text(size: 6.6pt, fill: luma(35))[Routines])
  tmp(lx + 30, ly + 122, 50, 26, [])
  draw.content(P(lx + 70, ly + 122), anchor: "west", text(size: 6.6pt, fill: luma(35))[Temporary outputs])
  draw.rect(P(lx + 15, ly + 150), P(lx + 50, ly + 172), fill: rgb("#a5d16a"), stroke: none)
  draw.content(P(lx + 70, ly + 161), anchor: "west", text(size: 6.6pt, fill: luma(35))[Final outputs])
})
