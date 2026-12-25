// 图 12.19 鸟类与哺乳类中耳/内耳解剖比较（左：鸟；右：哺乳动物），标注主要传声结构
#set page(width: 13.5cm, height: 6.6cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.4pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1080
#let H = 528
#let u = 13.5 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let bone = rgb("#d8c8a8")
#let coch = rgb("#e8c8d0")

// 耳蜗（螺旋示意的圆筒）
#let cochlea(cx, cy, s: 1.0) = {
  draw.circle(P(cx, cy), radius: 46 * s * u, fill: coch, stroke: 1.1pt + ink)
  // 螺旋线
  let pts = ()
  for i in range(0, 71) {
    let a = i * 24deg
    let r = 42 * s * (1 - i / 100)
    pts.push(P(cx + calc.cos(a) * r, cy + calc.sin(a) * r))
  }
  draw.line(..pts, stroke: 1.0pt + ink)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== 左：鸟耳 =====
  draw.content(P(20, 24), anchor: "west", text(size: 10pt, weight: "bold", fill: ink)[鸟类])
  // 鼓膜（斜线）
  draw.line(P(170, 120), P(120, 260), stroke: 5pt + luma(120))
  draw.content(P(52, 70), anchor: "west", text(size: 7pt, fill: ink)[鼓膜])
  draw.line(P(120, 74), P(162, 130), stroke: 0.6pt + ink)
  // 耳柱骨（columella）
  draw.line(P(150, 190), P(380, 200), stroke: 8pt + bone)
  draw.content(P(220, 120), anchor: "west", text(size: 7pt, fill: ink)[耳柱骨（镫骨）])
  draw.line(P(300, 126), P(300, 190), stroke: 0.6pt + ink)
  // 卵圆窗
  draw.circle(P(390, 200), radius: 14 * u, fill: white, stroke: 1.1pt + ink)
  // 耳蜗（弯曲管）
  let cp = ()
  for i in range(0, 41) {
    let a = (90 + i * 5) * 1deg
    let r = 80 + i * 1.2
    cp.push(P(470 + calc.cos(a) * r, 300 + calc.sin(a) * r * 0.7))
  }
  draw.line(..cp, stroke: 10pt + coch)
  draw.line(..cp, stroke: 1.0pt + ink)
  draw.content(P(420, 420), anchor: "west", text(size: 7pt, fill: ink)[耳蜗（瓶状囊）])
  // 圆窗
  draw.circle(P(560, 250), radius: 12 * u, fill: luma(180), stroke: 1.0pt + ink)
  draw.content(P(600, 250), anchor: "west", text(size: 7pt, fill: ink)[圆窗])
  // 神经
  draw.line(P(540, 330), P(650, 400), stroke: 2pt + luma(70))
  draw.content(P(660, 400), anchor: "west", text(size: 7pt, fill: ink)[听神经])

  // ===== 右：哺乳动物耳 =====
  draw.line(P(560, 10), P(560, 500), stroke: 0.8pt + luma(190))
  draw.content(P(600, 24), anchor: "west", text(size: 10pt, weight: "bold", fill: ink)[哺乳动物])
  // 鼓膜
  draw.line(P(760, 120), P(710, 260), stroke: 5pt + luma(120))
  draw.content(P(640, 70), anchor: "west", text(size: 7pt, fill: ink)[鼓膜])
  draw.line(P(714, 74), P(752, 130), stroke: 0.6pt + ink)
  // 锤骨-砧骨-镫骨 听小骨链
  draw.line(P(750, 190), P(800, 160), stroke: 7pt + bone)
  draw.circle(P(752, 190), radius: 12 * u, fill: bone, stroke: 1.0pt + ink)
  draw.content(P(690, 160), anchor: "east", text(size: 7pt, fill: ink)[锤骨])
  draw.line(P(797, 163), P(870, 175), stroke: 6pt + bone)
  draw.circle(P(820, 166), radius: 12 * u, fill: bone, stroke: 1.0pt + ink)
  draw.content(P(822, 110), anchor: "center", text(size: 7pt, fill: ink)[砧骨])
  draw.line(P(866, 178), P(930, 196), stroke: 7pt + bone)
  draw.circle(P(934, 198), radius: 12 * u, fill: white, stroke: 1.1pt + ink)
  draw.content(P(900, 240), anchor: "center", text(size: 7pt, fill: ink)[镫骨])
  // 卵圆窗 + 耳蜗（蜗牛壳螺旋）
  cochlea(990, 300, s: 0.9)
  draw.content(P(1030, 430), anchor: "west", text(size: 7pt, fill: ink)[耳蜗])
  // 圆窗
  draw.circle(P(940, 330), radius: 12 * u, fill: luma(180), stroke: 1.0pt + ink)
  draw.content(P(900, 350), anchor: "east", text(size: 7pt, fill: ink)[圆窗])
  // 神经
  draw.line(P(1000, 370), P(1060, 450), stroke: 2pt + luma(70))
  draw.content(P(1020, 472), anchor: "west", text(size: 7pt, fill: ink)[听神经])
})
