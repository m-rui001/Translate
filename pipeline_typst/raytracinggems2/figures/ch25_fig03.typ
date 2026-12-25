// ============================================================
// 图 25-3：两帧间可见点、遮挡与光源的再投影关系（849×420 像素）
// 左为 Frame (i-1) 平面，右为 Frame (i) 平面；蓝色星形为重投影
// 后的遮挡区域，橙色锥为光线空间，标注 S_{i-1}、S_i、L、H 等。
// ============================================================
#set page(width: 849pt, height: 420pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 14pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let plane = rgb(200, 175, 215)
#let orange = rgb(245, 180, 120)
#let star = rgb(110, 185, 220)
#let red = rgb(210, 80, 80)

// 星形（多角）近似
#let starblob(cx, cy, r, fillc) = {
  let pts = ()
  for k in range(16) {
    let a = k * 22.5deg - 90deg
    let rr = if calc.rem(k, 2) == 0 { r } else { r * 0.55 }
    pts.push((cx + calc.cos(a) * rr, -(cy + calc.sin(a) * rr)))
  }
  draw.line(..pts, close: true, fill: fillc, stroke: 1pt + rgb(60, 90, 110))
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 420), fill: white, stroke: none)

  // 左平面 Frame (i-1)
  draw.line(..(P(70, 150), P(360, 130), P(430, 190), P(140, 215)), close: true, fill: plane, stroke: 1pt + rgb(90, 80, 100))
  // 右平面 Frame (i)
  draw.line(..(P(400, 300), P(740, 285), P(800, 345), P(460, 365)), close: true, fill: plane, stroke: 1pt + rgb(90, 80, 100))
  draw.content(P(100, 175), anchor: "center", text(size: 14pt)[Frame (i − 1)])
  draw.content(P(440, 348), anchor: "center", text(size: 14pt)[Frame (i)])

  // 蓝星（左小）与下方模糊蓝影
  starblob(330, 100, 26, star)
  draw.content(P(300, 100), anchor: "east", text(size: 13pt, style: "italic")[$H_(i-1)$])
  // 橙色锥体
  draw.line(..(P(470, 240), P(565, 78), P(600, 86), P(560, 245)), close: true, fill: orange, stroke: 1pt + rgb(170, 120, 60))
  // 右蓝星
  starblob(660, 90, 24, rgb(235, 150, 120))
  draw.content(P(695, 88), anchor: "west", text(size: 13pt, style: "italic")[$H_i$])

  // 点与路径
  draw.circle(P(360, 250), radius: 4, fill: red, stroke: none)
  draw.circle(P(550, 250), radius: 4, fill: black, stroke: none)
  draw.content(P(340, 250), anchor: "east", text(size: 13pt, style: "italic")[$S_(i-1)$])
  draw.content(P(540, 268), anchor: "center", text(size: 13pt, style: "italic")[$S_i$])
  draw.content(P(392, 236), anchor: "center", text(size: 13pt, style: "italic")[$R_i^V$])
  // 左上方相机/投影中心
  draw.line(..(P(170, 16), P(196, 44), P(160, 52)), close: true, fill: white, stroke: 1.4pt + black)
  // 视线：相机 -> S_{i-1} -> S_i -> 右
  draw.line(P(178, 44), P(360, 244), stroke: 1.3pt + black)
  draw.line(P(360, 250), P(550, 250), stroke: 1.3pt + red)
  draw.line(P(550, 250), P(700, 330), stroke: 1.3pt + black)
  // 到蓝星的虚线
  draw.line(P(360, 250), P(330, 104), stroke: (paint: rgb(90, 90, 90), thickness: 1pt, dash: "dashed"))
  draw.line(P(550, 250), P(360, 105), stroke: (paint: rgb(90, 90, 90), thickness: 1pt, dash: "dashed"))
  draw.line(P(550, 250), P(660, 92), stroke: (paint: rgb(90, 90, 90), thickness: 1pt, dash: "dashed"))
  // 点 C 与光锥
  draw.circle(P(440, 225), radius: 3, fill: black, stroke: none)
  draw.content(P(430, 220), anchor: "east", text(size: 13pt, style: "italic")[$C$])
  draw.line(P(360, 250), P(660, 88), stroke: 1.2pt + orange)
  // 左下模糊星影（虚）
  starblob(430, 330, 26, rgb(205, 225, 235))
  draw.line(P(550, 250), P(430, 328), stroke: (paint: rgb(120, 120, 120), thickness: 1pt, dash: "dashed"))

  draw.line(P(14, 400), P(836, 400), stroke: 4pt + rgb(0, 71, 49))
})
