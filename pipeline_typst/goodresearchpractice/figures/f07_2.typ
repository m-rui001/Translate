// 图 7.2  胫神经横断模型中 von Frey 纤毛测定的缩足阈值（非盲法与盲法）
// 四个柱：Unblinded Veh/G、Blinded Veh/G；G 柱为斜线填充
#set page(width: 9.5cm, height: 9.84cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 9.5
#let PXW = 946
#let PXH = 980
#let u = W / PXW
#let P(x, y) = (x * u, -y * u)
#let fs(px) = px * u * 28.3465 * 1pt

#let base-y = 858.5
#let scale = 77.4   // 每 1 g 对应的像素高度
#let c-hatch = rgb(150, 150, 150)
#let c-gray = rgb(128, 128, 128)

// 柱体顶部像素（按原图量取）
#let y-top(v) = base-y - v * scale

#context canvas({
  import draw: *
  rect(P(0, 0), P(PXW, PXH), fill: white, stroke: none)

  // 纵轴与刻度（每 1 g 一个刻度，偶数标注数字）
  line(P(338.5, 84.5), P(338.5, base-y), stroke: (paint: black, thickness: 0.8pt))
  for v in range(0, 11) {
    let y = y-top(v)
    line(P(315, y), P(338.5, y), stroke: (paint: black, thickness: 0.9pt))
    if calc.even(v) {
      content(P(285, y), text(size: fs(34))[#v])
    }
  }
  // 纵轴标题（水平两行，原图样式）
  content(P(150, 225), text(size: fs(34))[缩足阈值])
  content(P(150, 268), text(size: fs(34))[(g)])

  // 四个柱
  // 1) Unblinded Veh：白色，均值 3.0，误差线 2.0–4.0
  rect(P(376, y-top(3.0)), P(478, base-y), fill: white, stroke: (paint: black, thickness: 0.8pt))
  line(P(428.5, y-top(4.0)), P(428.5, y-top(2.0)), stroke: (paint: black, thickness: 1.0pt))
  // 2) Unblinded G：斜线填充，均值 10.0（顶边 84.5）
  rect(P(505, 84.5), P(604, base-y), fill: white, stroke: none)
  clip(rect(P(505, 84.5), P(604, base-y)), {
    for i in range(-60, 220) {
      line(P(505 + i * 5, base-y), P(505 + i * 5 + 70, 84.5),
        stroke: (paint: c-hatch, thickness: 0.3pt))
    }
  })
  rect(P(505, 84.5), P(604, base-y), fill: none, stroke: (paint: black, thickness: 0.8pt))
  content(P(554.5, 50), text(size: fs(54), weight: "bold", "*"))
  // 3) Blinded Veh：灰色，均值 2.0，误差线 1.0–8.0
  rect(P(709, y-top(2.0)), P(810, base-y), fill: c-gray, stroke: (paint: black, thickness: 0.8pt))
  line(P(759.5, y-top(8.0)), P(759.5, y-top(1.0)), stroke: (paint: black, thickness: 1.0pt))
  // 4) Blinded G：斜线填充，均值 8.0（顶边 238.5）
  rect(P(837, 238.5), P(938, base-y), fill: white, stroke: none)
  clip(rect(P(837, 238.5), P(938, base-y)), {
    for i in range(-60, 220) {
      line(P(837 + i * 5, base-y), P(837 + i * 5 + 70, 238.5),
        stroke: (paint: c-hatch, thickness: 0.3pt))
    }
  })
  rect(P(837, 238.5), P(938, base-y), fill: none, stroke: (paint: black, thickness: 0.8pt))

  // 横轴分组标签
  content(P(427, 892), text(size: fs(34))[溶媒])
  content(P(555, 892), text(size: fs(34))[G])
  content(P(759, 892), text(size: fs(34))[溶媒])
  content(P(888, 892), text(size: fs(34))[G])
  content(P(427, 952), text(size: fs(34))[非盲法])
  content(P(759, 952), text(size: fs(34))[盲法])
})
