// =====================================================================
// 图 8.9  汽车零部件语义知识图谱（object / feature / method / parameter）
// 原图：fig_8_9.png（1087×700 px）。蓝色椭圆为 object 节点，绿色矩形为
// feature 值，黄色矩形为 method / parameter；实线为 partof / feature 关系，
// 虚线为 connects-to。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15.5
#let u = W / 1087
#let H = 700
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.5pt, lang: "zh")
#let obj-fill = rgb("#b9d3ea")
#let obj-stroke = rgb("#2f6699")
#let feat-fill = rgb("#cfe8c9")
#let feat-stroke = rgb("#4f8a4a")
#let meth-fill = rgb("#f6e2a9")
#let meth-stroke = rgb("#b38a2e")
#let blue = rgb("#2b6aa3")
#let green = rgb("#3f8a3a")
#let orange = rgb("#c06a1e")
#let brown = rgb("#b08030")

#canvas({
  draw.rect(P(0, 0), P(1087, 700), fill: white, stroke: none)
  // 椭圆节点（用椭圆近似：CeTZ 无 ellipse，用闭合贝塞尔折线）
  let oval(cx, cy, rx, ry, t) = {
    let pts = ()
    for i in range(33) {
      let a = 2 * calc.pi * i / 32
      pts.push(P(cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
    }
    draw.line(..pts, close: true, fill: obj-fill, stroke: 1pt + obj-stroke)
    draw.content(P(cx, cy), text(size: 7pt, t), anchor: "center")
  }
  let rectnode(x1, y1, x2, y2, t, fill-h, stroke-h, fs: 7pt, lines: none) = {
    draw.rect(P(x1, y1), P(x2, y2), fill: fill-h, stroke: 1pt + stroke-h, radius: 2pt)
    if lines == none {
      draw.content(P((x1 + x2) / 2, (y1 + y2) / 2), text(size: fs, t), anchor: "center")
    } else {
      for (i, ln) in lines.enumerate() {
        draw.content(P((x1 + x2) / 2, y1 + 16 + i * 16), text(size: fs, ln), anchor: "center")
      }
    }
  }
  // 对象节点（蓝色椭圆）
  oval(562, 24, 55, 24, [object::car])
  oval(562, 148, 58, 24, [object::wheel])
  oval(724, 150, 62, 24, [object::windshield])
  oval(954, 150, 55, 24, [object::motor])
  oval(481, 410, 46, 22, [object::tire])
  oval(740, 410, 46, 22, [object::rim])
  oval(481, 622, 46, 22, [object::hub])
  oval(724, 622, 62, 22, [object::spoke])
  oval(938, 622, 52, 22, [object::horn])
  // 特征节点（绿色矩形）
  rectnode(150, 10, 300, 36, [], feat-fill, feat-stroke, lines: ([,Car'],))
  rectnode(160, 142, 300, 166, [], feat-fill, feat-stroke, lines: ([,Wheel'],))
  rectnode(160, 190, 260, 214, [], feat-fill, feat-stroke, lines: ([,4'],))
  rectnode(90, 420, 190, 444, [], feat-fill, feat-stroke, lines: ([,Tire'],))
  rectnode(90, 470, 180, 494, [], feat-fill, feat-stroke, lines: ([,1'],))
  rectnode(360, 448, 480, 472, [], feat-fill, feat-stroke, lines: ([,Rim'],))
  rectnode(360, 500, 460, 524, [], feat-fill, feat-stroke, lines: ([,1'],))
  // 方法 / 参数（黄色矩形）
  rectnode(150, 236, 350, 262, [], meth-fill, meth-stroke, lines: ([method::], [2D-circular hough]))
  rectnode(150, 300, 310, 326, [], meth-fill, meth-stroke, lines: ([parameter::origin],))
  rectnode(150, 340, 310, 366, [], meth-fill, meth-stroke, lines: ([parameter::radius],))
  rectnode(80, 532, 300, 560, [], meth-fill, meth-stroke, lines: ([method::3D-U-Net],))
  rectnode(300, 578, 510, 606, [], meth-fill, meth-stroke, lines: ([method::], [template-matching]))
  // 关系连线
  let rel(x1, y1, x2, y2, col) = draw.line(P(x1, y1), P(x2, y2), stroke: 1.2pt + col)
  let relarr(x1, y1, x2, y2, col) = draw.line(P(x1, y1), P(x2, y2), stroke: 1.2pt + col, mark: (end: ">", fill: col, scale: 0.35))
  // car → wheel/windshield/motor（partof）
  rel(530, 48, 532, 124, blue)
  rel(600, 46, 690, 128, blue)
  rel(610, 44, 910, 130, blue)
  // wheel 子节点
  rel(520, 168, 300, 158, green)
  rel(510, 160, 300, 204, green)
  rel(530, 172, 430, 244, orange)
  // tire / rim / hub / spoke / horn
  rel(516, 180, 490, 388, blue)
  rel(592, 172, 710, 390, blue)
  rel(480, 432, 300, 556, orange)
  rel(500, 428, 460, 498, green)
  rel(500, 418, 460, 448, green)
  rel(500, 414, 382, 430, green)
  // rim ↔ tire（connects-to 虚线）
  draw.line(P(700, 408), P(530, 406), stroke: (paint: blue, thickness: 1.1pt, dash: "dashed"))
  // rim 子节点
  rel(720, 432, 620, 608, blue)
  rel(748, 432, 724, 600, blue)
  rel(770, 430, 880, 604, blue)
  rel(730, 424, 480, 458, green)
  rel(730, 430, 480, 512, green)
  rel(715, 432, 490, 588, green)
  // 底部 connects-to 虚线：hub—spoke—horn
  draw.line(P(526, 622), P(664, 622), stroke: (paint: blue, thickness: 1.1pt, dash: "dashed"), mark: (both: ">", fill: blue, scale: 0.35))
  draw.line(P(786, 622), P(888, 622), stroke: (paint: blue, thickness: 1.1pt, dash: "dashed"), mark: (both: ">", fill: blue, scale: 0.35))
  // 关系文字（旋转标签）
  draw.content(P(508, 70), text(size: 6.4pt, fill: brown, rotate(-90deg)[relation::partof]), anchor: "center")
  draw.content(P(662, 70), text(size: 6.4pt, fill: brown, rotate(-30deg)[relation::partof]), anchor: "center")
  draw.content(P(790, 60), text(size: 6.4pt, fill: brown, rotate(17deg)[relation::partof]), anchor: "center")
  draw.content(P(440, 300), text(size: 6.4pt, fill: brown, rotate(-72deg)[relation::partof]), anchor: "center")
  draw.content(P(652, 292), text(size: 6.4pt, fill: brown, rotate(55deg)[relation::partof]), anchor: "center")
  draw.content(P(606, 366), text(size: 6.4pt, fill: brown, rotate(-14deg)[relation::partof]), anchor: "center")
  draw.content(P(580, 520), text(size: 6.4pt, fill: brown, rotate(-50deg)[relation::partof]), anchor: "center")
  draw.content(P(768, 510), text(size: 6.4pt, fill: brown, rotate(-84deg)[relation::partof]), anchor: "center")
  draw.content(P(856, 512), text(size: 6.4pt, fill: brown, rotate(-56deg)[relation::partof]), anchor: "center")
  // feature 标签
  draw.content(P(372, 28), text(size: 6.4pt, fill: green)[feature::label], anchor: "center")
  draw.content(P(402, 143), text(size: 6.4pt, fill: green)[feature::label], anchor: "center")
  draw.content(P(384, 190), text(size: 6.4pt, fill: green)[feature::occurrences], anchor: "center")
  draw.content(P(336, 230), text(size: 6.4pt, fill: orange, rotate(18deg)[feature::methods]), anchor: "center")
  draw.content(P(250, 420), text(size: 6.4pt, fill: green)[feature::label], anchor: "center")
  draw.content(P(258, 476), text(size: 6.4pt, fill: green)[feature::occurrences], anchor: "center")
  draw.content(P(352, 506), text(size: 6.4pt, fill: green)[feature::label], anchor: "center")
  draw.content(P(370, 430), text(size: 6.4pt, fill: green)[feature::occurrences], anchor: "center")
  draw.content(P(510, 500), text(size: 6.4pt, fill: orange, rotate(-48deg)[feature::methods]), anchor: "center")
  // connects-to 文字
  draw.content(P(612, 392), text(size: 6.4pt, fill: blue)[relation::], anchor: "center")
  draw.content(P(612, 408), text(size: 6.4pt, fill: blue)[connects-to], anchor: "center")
  draw.content(P(594, 610), text(size: 6.4pt, fill: blue)[relation::], anchor: "center")
  draw.content(P(594, 626), text(size: 6.4pt, fill: blue)[connects-to], anchor: "center")
  draw.content(P(836, 610), text(size: 6.4pt, fill: blue)[relation::], anchor: "center")
  draw.content(P(836, 626), text(size: 6.4pt, fill: blue)[connects-to], anchor: "center")
  // 参数括号
  draw.content(P(104, 340), text(size: 7pt, fill: orange, rotate(-90deg)[parameters]), anchor: "center")
  draw.line(P(120, 300), P(140, 300), stroke: 1pt + orange)
  draw.line(P(140, 300), P(140, 366), stroke: 1pt + orange)
  draw.line(P(140, 300), P(138, 300), stroke: 1pt + orange)
  draw.line(P(140, 340), P(148, 340), stroke: 1pt + orange)
  // 省略号
  draw.content(P(812, 150), text(size: 12pt)[...], anchor: "center")
  draw.content(P(930, 172), text(size: 12pt)[...], anchor: "center")
  draw.content(P(500, 650), text(size: 12pt)[...], anchor: "center")
  draw.content(P(748, 650), text(size: 12pt)[...], anchor: "center")
  draw.content(P(958, 650), text(size: 12pt)[...], anchor: "center")
  // 向下分支箭头
  let down(x, y) = {
    draw.line(P(x, y), P(x - 16, y + 18), stroke: 1pt + blue, mark: (end: ">", fill: blue, scale: 0.35))
    draw.line(P(x, y), P(x + 16, y + 18), stroke: 1pt + blue, mark: (end: ">", fill: blue, scale: 0.35))
  }
  down(724, 174); down(954, 174); down(481, 646); down(724, 646); down(938, 646)
})
