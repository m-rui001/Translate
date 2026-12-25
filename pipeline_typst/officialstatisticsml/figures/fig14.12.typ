// 图 14.12　以数据影响测量为核心的价值生成闭环
// 中央圆：Value generation by measuring data impact（人物 + 灯泡图标）；
// 外围 5 个圆角框，以弧线相连：Provide jointly used datasets、
// Identify underused data and remove usage hurdles、Recommend tailored datasets based on researcher information、
// Promote popular datasets、Focus resources on value-creating data。
#set page(width: 15cm, height: 15cm * 544 / 914, margin: 0pt)
#set text(font: ("Calibri", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 914
#let H = 544
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

#let rbox(cx, cy, w, h, body) = {
  draw.rect(P(cx - w / 2, cy - h / 2), P(cx + w / 2, cy + h / 2), fill: rgb("#e8e8e8"), stroke: 1.8pt + luma(20), radius: 14pt)
  draw.content(P(cx, cy), text(size: 8.6pt, fill: luma(15), body))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 外围 5 个圆角框
  rbox(235, 88, 190, 80, [Provide jointly used \ datasets])
  rbox(735, 88, 210, 85, [Identify underused \ data and remove \ usage hurdles])
  rbox(795, 310, 185, 95, [Recommend tailored \ datasets based on \ researcher information])
  rbox(460, 514, 200, 54, [Promote popular \ datasets])
  rbox(150, 310, 180, 90, [Focus resources on \ value-creating data])

  // 连接弧线（框之间）
  let arc(cx, cy, r, a1, a2) = {
    let pts = ()
    for i in range(25) {
      let ang = a1 + (a2 - a1) * i / 24
      pts.push(P(cx + r * calc.cos(ang), cy + r * calc.sin(ang)))
    }
    for i in range(1, pts.len()) { draw.line(pts.at(i - 1), pts.at(i), stroke: 1.8pt + luma(15)) }
  }
  // 顶部弧、右侧弧、底部弧、左侧弧
  arc(460, 290, 185, -115deg, -65deg)
  arc(460, 290, 185, -48deg, 12deg)
  arc(460, 290, 185, 25deg, 82deg)
  arc(460, 290, 185, 92deg, 148deg)
  arc(460, 290, 185, 160deg, 230deg)

  // 中央大圆
  draw.circle(P(460, 290), radius: 140 * u, fill: rgb("#efefef"), stroke: 2.0pt + luma(15))
  // 圆内文字
  draw.content(P(460, 200), text(size: 10.4pt, weight: "bold", fill: luma(15))[Value \ generation])
  // 人物 + 灯泡图标
  for (dx, dy) in ((-28, 0), (28, 0), (0, 34)) {
    draw.circle(P(460 + dx, 265 + dy), radius: 11 * u, fill: none, stroke: 1.6pt + luma(25))
    draw.line(P(460 + dx - 13, 292 + dy), P(460 + dx + 13, 292 + dy), stroke: 1.6pt + luma(25))
  }
  draw.circle(P(460, 272), radius: 16 * u, fill: rgb("#efefef"), stroke: 1.6pt + luma(25))
  for a in range(8) {
    let ang = a * 45deg
    draw.line(P(460 + 21 * calc.cos(ang), 272 + 21 * calc.sin(ang)), P(460 + 29 * calc.cos(ang), 272 + 29 * calc.sin(ang)), stroke: 1.4pt + luma(25))
  }
  draw.content(P(460, 350), text(size: 10.0pt, weight: "bold", fill: luma(15))[by measuring \ data impact])
})
