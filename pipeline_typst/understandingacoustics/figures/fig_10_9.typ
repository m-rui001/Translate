// 图 10.9 直管末端声学质量 m0、弹簧 K 与阻尼 Rm 的机电类比示意
#set page(width: 14cm, height: 4.91cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 796
#let H = 279
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// 斜线阴影竖直壁
#let hatch_wall(x, y0, y1, s: 1) = {
  draw.line(P(x, y0), P(x, y1), stroke: 1.6pt + ink)
  for k in range(int((y1 - y0) / 10)) {
    let y = y0 + k * 10 + 4
    draw.line(P(x, y), P(x - 9 * s, y + 8), stroke: 0.9pt + ink)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 直管上下壁
  draw.line(P(25, 35), P(740, 35), stroke: 1.5pt + ink)
  draw.line(P(25, 210), P(740, 210), stroke: 1.5pt + ink)
  // 左端（开口）阴影壁、右端封闭壁
  hatch_wall(25, 25, 220, s: -1)
  hatch_wall(775, 25, 220, s: 1)
  // 管内声质量 m0
  draw.rect(P(690, 95), P(742, 150), fill: white, stroke: 1.5pt + ink)
  draw.content(P(716, 125), anchor: "center", text(size: 10pt, style: "italic")[$m_0$])
  // 弹簧 K：从质量块上侧连到右壁的锯齿弹簧
  let yS = 70
  draw.line(P(742, yS), P(775, yS), stroke: 1.2pt + ink)
  let zz = ()
  for k in range(8) {
    let x = 748 + k * 3.4
    zz.push(P(x, yS + (if calc.rem(k, 2) == 0 { -5 } else { 5 })))
  }
  draw.line(..zz, stroke: 1.2pt + ink)
  draw.line(P(748, yS), P(748, yS), stroke: 1.2pt + ink)
  draw.content(P(748, yS - 22), anchor: "center", text(size: 10pt, style: "italic")[K])
  // 阻尼器 Rm：质量块下侧到右壁
  let yD = 185
  draw.line(P(742, yD), P(758, yD), stroke: 1.2pt + ink)
  draw.line(P(758, yD - 12), P(758, yD + 12), stroke: 1.4pt + ink)
  draw.line(P(766, yD - 16), P(766, yD - 16), stroke: 1.4pt + ink)
  draw.line(P(766, yD - 16), P(766, yD + 16), stroke: 1.4pt + ink)
  draw.line(P(766, yD - 16), P(775, yD - 16), stroke: 1.4pt + ink)
  draw.line(P(766, yD + 16), P(775, yD + 16), stroke: 1.4pt + ink)
  draw.content(P(748, yD + 30), anchor: "center", text(size: 10pt, style: "italic")[$R_m$])
  // 外力 f(t) 指向质量块（向右）
  draw.line(P(740, 125), P(770, 125), stroke: 1.2pt + ink, mark: (end: "stealth", fill: ink, scale: 0.75))
  draw.content(P(780, 125), anchor: "west", text(size: 9.5pt, style: "italic")[f(t)])
})
