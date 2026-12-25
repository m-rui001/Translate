// =====================================================================
// 图 3.16 —— 顺流与逆流换热器的 ε–NTU 曲线（不同 Cmin/Cmax）
// 原图：figures/fig03-16.png（1983×872 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let Hpx = 872
#let u = W / 1983
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

// 绘制一个 ε-NTU 坐标框：x0,y0 左上，宽 w，高 h；返回坐标函数
#let panel(x0, y0, w, h, title, counter: false) = {
  // 网格
  for i in range(1, 5) {
    let x = x0 + w * i / 5
    draw.line(P(x, y0), P(x, y0 + h), stroke: (paint: rgb("#bbb"), thickness: 0.7pt))
  }
  for i in range(1, 10) {
    let y = y0 + h * i / 10
    draw.line(P(x0, y), P(x0 + w, y), stroke: (paint: rgb("#bbb"), thickness: 0.7pt))
  }
  // 边框
  draw.rect(P(x0, y0), P(x0 + w, y0 + h), fill: none, stroke: 2pt)
  // 轴标题
  draw.content(P(x0 - 40, y0 + h / 2), rotate(-90deg, reflow: true, text(size: fs(22))[换热器效能 $epsilon$]), anchor: "center")
  // 纵刻度
  for i in range(11) {
    let yy = y0 + h - h * i / 10
    draw.line(P(x0 - 8, yy), P(x0, yy), stroke: 1.2pt)
    draw.content(P(x0 - 18, yy), text(size: fs(18))[#(i / 10)], anchor: "east")
  }
  // 横刻度 0..5
  for i in range(6) {
    let xx = x0 + w * i / 5
    draw.line(P(xx, y0 + h), P(xx, y0 + h + 10), stroke: 1.2pt)
    draw.content(P(xx, y0 + h + 35), text(size: fs(18))[#i], anchor: "center")
  }
  // 标题框
  draw.rect(P(x0 + w * 0.28, y0 + h * 0.72), P(x0 + w * 0.74, y0 + h * 0.86), fill: white, stroke: 1.4pt)
  draw.content(P(x0 + w * 0.51, y0 + h * 0.79), text(size: fs(21))[#title], anchor: "center")
  // 8 条曲线（Cmin/Cmax 从 0 到 1）
  let ratios = (0, 0.1, 0.2, 0.3, 0.5, 0.75, 1.0)
  for j in range(ratios.len()) {
    let cr = ratios.at(j)
    let pts = ()
    for i in range(31) {
      let ntu = i / 30 * 5
      let eps = 0
      if counter {
        if cr == 0 {
          eps = 1 - calc.exp(-ntu)
        } else if cr == 1 {
          eps = ntu / (1 + ntu)
        } else {
          eps = (1 - calc.exp(-ntu * (1 - cr))) / (1 - cr * calc.exp(-ntu * (1 - cr)))
        }
      } else {
        if cr == 0 {
          eps = 1 - calc.exp(-ntu)
        } else {
          eps = (1 - calc.exp(-ntu * (1 + cr))) / (1 + cr)
        }
      }
      pts.push(P(x0 + w * ntu / 5, y0 + h - h * eps))
    }
    draw.line(..pts, stroke: (paint: rgb("#1b3e8c"), thickness: 1.6pt), curve: "catmull-rom")
    // 曲线标签
    if j > 0 {
      let lbl = if cr == 0 { "0.0" } else if cr == 1 { "1" } else { str(cr) }
      let ntu-lbl = if counter { 2.1 - j * 0.12 } else { 4.0 - j * 0.32 }
      let eps-lbl = 0
      if counter {
        if cr == 0 { eps-lbl = 0.95 } else if cr == 1 { eps-lbl = 0.62 } else { eps-lbl = 0.95 - cr * 0.28 }
      } else {
        eps-lbl = 0.98 - j * 0.065
      }
      let lx = x0 + w * (if counter { 4.15 } else { 4.2 })
      draw.content(P(lx, y0 + h - h * eps-lbl), text(size: fs(17), fill: rgb("#1b3e8c"))[#lbl], anchor: "west")
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(1983, 872), fill: white, stroke: none)

  panel(120, 240, 380, 380, [顺流], counter: false)
  // Parallel flow 曲线族标签
  draw.content(P(470, 370), text(size: fs(17), fill: rgb("#1b3e8c"))[0.0], anchor: "west")
  draw.content(P(470, 400), text(size: fs(17), fill: rgb("#1b3e8c"))[0.1], anchor: "west")
  draw.content(P(470, 430), text(size: fs(17), fill: rgb("#1b3e8c"))[0.2], anchor: "west")
  draw.content(P(470, 460), text(size: fs(17), fill: rgb("#1b3e8c"))[0.3], anchor: "west")
  draw.content(P(470, 490), text(size: fs(17), fill: rgb("#1b3e8c"))[0.5], anchor: "west")
  draw.content(P(470, 520), text(size: fs(17), fill: rgb("#1b3e8c"))[0.75], anchor: "west")
  draw.content(P(430, 560), text(size: fs(17))[$C_("min")\/C_("max") = 1$], anchor: "center")

  panel(800, 240, 380, 380, [逆流], counter: true)
  // Counterflow 标签（简化关键值）
  draw.content(P(1150, 450), text(size: fs(17))[0], anchor: "west")
  draw.content(P(1150, 520), text(size: fs(17))[0.25], anchor: "west")
  draw.content(P(1150, 550), text(size: fs(17))[0.5], anchor: "west")
  draw.content(P(1150, 580), text(size: fs(17))[0.8], anchor: "west")
  draw.content(P(1150, 610), text(size: fs(17))[0.7], anchor: "west")
  draw.content(P(1150, 650), text(size: fs(17))[0.6], anchor: "west")
  draw.content(P(1150, 690), text(size: fs(17))[0.5], anchor: "west")
  draw.content(P(1150, 730), text(size: fs(17))[0.4], anchor: "west")
  draw.content(P(1150, 770), text(size: fs(17))[0.3], anchor: "west")
  draw.content(P(1150, 810), text(size: fs(17))[0.2], anchor: "west")
  draw.content(P(1150, 850), text(size: fs(17))[0.1], anchor: "west")
  draw.content(P(1180, 470), text(size: fs(17))[0.25], anchor: "east")
  draw.content(P(1180, 520), text(size: fs(17))[0.5], anchor: "east")
  draw.content(P(1180, 580), text(size: fs(17))[0.8], anchor: "east")
  draw.content(P(940, 440), text(size: fs(17))[0], anchor: "east")
  draw.content(P(1180, 560), text(size: fs(17))[0.7], anchor: "east")
  draw.content(P(1180, 610), text(size: fs(17))[0.6], anchor: "east")
  draw.content(P(1180, 670), text(size: fs(17))[0.5], anchor: "east")
  draw.content(P(1180, 730), text(size: fs(17))[0.4], anchor: "east")
  draw.content(P(1180, 790), text(size: fs(17))[0.3], anchor: "east")
  draw.content(P(1180, 850), text(size: fs(17))[0.2], anchor: "east")
  draw.content(P(1060, 660), text(size: fs(17))[$C_("min")$], anchor: "east")
  draw.content(P(1060, 690), text(size: fs(17))[$C_("max") = 1$], anchor: "east")
})
