// =====================================================================
// 图 1.15 —— 肿瘤控制概率（Tumor control）与正常组织毒性（Normal tissue
// toxicity）随剂量变化的 S 形曲线，以及二者之间的治疗窗（Therapeutic window）。
// 原图：fig_1.15.png（617×484 px）
// 纯 CeTZ：坐标轴 0–14 a.u. / 概率 0–1、蓝实线与红虚线 S 曲线、文字标注。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 617
#let H = 484
#let wcm = 11
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 11pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 11pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)
#let blue = rgb("#2b4f9c")
#let red = rgb("#e02020")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let x0 = 65
  let x1 = 595
  let y0 = 425
  let y1 = 25
  let px(d) = x0 + d / 14 * (x1 - x0)
  let py(s) = y0 - s * (y0 - y1)

  // 外框四边
  draw.rect(P(x0, y1), P(x1, y0), fill: none, stroke: (paint: rgb("#333333"), thickness: 1.4pt))
  // 横轴刻度
  for d in (0, 5, 10) {
    draw.line(P(px(d), y0), P(px(d), y0 + 7), stroke: 1pt)
    T(px(d), y0 + 26, str(d), size: 14pt)
  }
  // 纵轴刻度
  for v in (0, 0.2, 0.4, 0.6, 0.8, 1) {
    draw.line(P(x0, py(v)), P(x0 - 7, py(v)), stroke: 1pt)
    T(x0 - 26, py(v), if v == 0 { "0" } else if v == 1 { "1" } else { str(v).replace("0.", ".") }, size: 13pt)
  }
  T((x0 + x1) / 2, 475, [剂量（任意单位）], size: 16pt)
  draw.content(P(28, 225), text(size: 16pt, rotate(-90deg, reflow: true)[概率]), anchor: "center")

  // 蓝色肿瘤控制曲线：S 形，中点约 6.5，10 时接近 1
  for i in range(0, 141) {
    let d = i / 10
    let s = 1 / (1 + calc.exp(-2.2 * (d - 6.6)))
    let d2 = (i + 1) / 10
    let s2 = 1 / (1 + calc.exp(-2.2 * (d2 - 6.6)))
    if i < 140 {
      draw.line(P(px(d), py(s)), P(px(d2), py(s2)), stroke: (paint: blue, thickness: 3.2pt))
    }
  }
  // 红色正常组织毒性曲线：中点约 9.8
  for i in range(0, 141) {
    let d = i / 10
    let s = 1 / (1 + calc.exp(-1.8 * (d - 9.8)))
    let d2 = (i + 1) / 10
    let s2 = 1 / (1 + calc.exp(-1.8 * (d2 - 9.8)))
    if i < 140 {
      draw.line(P(px(d), py(s)), P(px(d2), py(s2)), stroke: (paint: red, thickness: 3.2pt, dash: "dashed"))
    }
  }

  // 图例框
  draw.rect(P(85, 32), P(375, 98), fill: white, stroke: (paint: rgb("#888888"), thickness: 0.8pt))
  draw.line(P(98, 52), P(140, 52), stroke: (paint: blue, thickness: 3.4pt))
  T(148, 52, [肿瘤控制], size: 13pt, anchor: "west")
  draw.line(P(98, 80), P(140, 80), stroke: (paint: red, thickness: 3.4pt, dash: "dashed"))
  T(148, 80, [正常组织毒性], size: 13pt, anchor: "west")

  // 倾斜文字 Therapeutic window
  draw.content(P(360, 290), text(size: 15pt, weight: "bold", rotate(-68deg, reflow: true)[治疗窗]), anchor: "center")
})
