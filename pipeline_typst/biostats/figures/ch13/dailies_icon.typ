#import "../_vec_common.typ": *
// 咖啡杯与咖啡豆的图标：绿色斜条纹底、黑色粗线图形
#fig(512, 512, 9 / 512, P => {
  draw.rect(P(0, 0), P(512, 512), fill: rgb("#4f7a4a"), stroke: none)
  // 斜条纹
  for k in range(-10, 28) {
    let x = k * 26
    draw.line(P(x, 0), P(x + 512, 512), stroke: (paint: rgb("#3e6239"), thickness: 10pt))
  }
  let st = (paint: black, thickness: 16pt, join: "round", cap: "round")
  // 杯身（梯形）
  draw.line(P(120, 230), P(150, 430), P(400, 440), P(430, 250), P(430, 230), stroke: st)
  // 杯柄
  draw.line(P(420, 270), P(490, 270), P(490, 350), P(400, 360), stroke: st)
  // 杯口上方的两个圆（咖啡豆/泡沫）
  draw.circle(P(235, 120), radius: 0.95cm, fill: rgb("#4f7a4a"), stroke: (paint: black, thickness: 16pt))
  draw.circle(P(365, 115), radius: 1.05cm, fill: rgb("#4f7a4a"), stroke: (paint: black, thickness: 16pt))
  // 圆内小圆点（泡泡）
  for (x, y, r) in ((185, 80, 14), (210, 140, 12), (250, 95, 10), (280, 165, 13), (235, 165, 9),
    (330, 70, 14), (360, 130, 14), (400, 80, 12), (420, 140, 10), (350, 180, 9)) {
    draw.circle(P(x, y), radius: r * 1pt, fill: none, stroke: (paint: black, thickness: 8pt))
  }
  // 左侧小咖啡袋/壶
  draw.line(P(50, 300), P(150, 380), P(160, 470), P(70, 420), P(50, 300), stroke: st)
  draw.line(P(80, 380), P(120, 410), stroke: (paint: black, thickness: 10pt))
  // 杯底竖条纹与阴影
  for k in range(6) {
    let x = 180 + k * 38
    draw.line(P(x, 330), P(x + 8, 420), stroke: (paint: black, thickness: 12pt))
  }
  draw.line(P(140, 460), P(410, 470), stroke: (paint: black, thickness: 14pt))
})
