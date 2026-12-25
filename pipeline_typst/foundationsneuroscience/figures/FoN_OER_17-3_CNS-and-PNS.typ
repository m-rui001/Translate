// ============================================================
//  图：中枢与周围神经系统（FoN_OER_17-3_CNS-and-PNS，1281x851）
//  左：中枢神经系统（脑与脊髓，蓝色）；右：周围神经系统
//  （脑中灰色，颅神经与脊神经为橙色），标注 Afferent/Efferent。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 851 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 人体正面轮廓（简化），cx 为身体中线
#let body(cx) = {
  let oc = 1.5pt + rgb("#444444")
  // 头
  draw.circle(P(cx, 190), radius: 46 * u, fill: white, stroke: oc)
  // 颈
  draw.line(P(cx - 20, 232), P(cx - 26, 268), stroke: oc)
  draw.line(P(cx + 20, 232), P(cx + 26, 268), stroke: oc)
  // 肩与躯干
  draw.bezier(P(cx - 26, 268), P(cx - 100, 300), P(cx - 55, 280), P(cx - 80, 290), stroke: oc)
  draw.bezier(P(cx + 26, 268), P(cx + 100, 300), P(cx + 55, 280), P(cx + 80, 290), stroke: oc)
  draw.bezier(P(cx - 100, 300), P(cx - 86, 520), P(cx - 94, 420), P(cx - 88, 480), stroke: oc)
  draw.bezier(P(cx + 100, 300), P(cx + 86, 520), P(cx + 94, 420), P(cx + 88, 480), stroke: oc)
  draw.bezier(P(cx - 86, 520), P(cx - 70, 690), P(cx - 80, 600), P(cx - 74, 650), stroke: oc)
  draw.bezier(P(cx + 86, 520), P(cx + 70, 690), P(cx + 80, 600), P(cx + 74, 650), stroke: oc)
  // 手臂
  draw.bezier(P(cx - 100, 300), P(cx - 140, 470), P(cx - 126, 380), P(cx - 138, 430), stroke: oc)
  draw.bezier(P(cx - 140, 470), P(cx - 120, 560), P(cx - 136, 520), P(cx - 128, 550), stroke: oc)
  draw.bezier(P(cx - 120, 560), P(cx - 145, 585), P(cx - 128, 578), P(cx - 140, 585), stroke: oc)
  draw.bezier(P(cx + 100, 300), P(cx + 140, 470), P(cx + 126, 380), P(cx + 138, 430), stroke: oc)
  draw.bezier(P(cx + 140, 470), P(cx + 120, 560), P(cx + 136, 520), P(cx + 128, 550), stroke: oc)
  draw.bezier(P(cx + 120, 560), P(cx + 145, 585), P(cx + 128, 578), P(cx + 140, 585), stroke: oc)
  // 双腿
  draw.bezier(P(cx - 70, 690), P(cx - 72, 820), P(cx - 72, 750), P(cx - 74, 790), stroke: oc)
  draw.bezier(P(cx - 72, 820), P(cx - 30, 845), P(cx - 55, 840), P(cx - 38, 845), stroke: oc)
  draw.bezier(P(cx + 70, 690), P(cx + 72, 820), P(cx + 72, 750), P(cx + 74, 790), stroke: oc)
  draw.bezier(P(cx + 72, 820), P(cx + 30, 845), P(cx + 55, 840), P(cx + 38, 845), stroke: oc)
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 851), fill: white, stroke: none)

  // ================= 左：中枢神经系统 =================
  T(P(310, 45), [中枢神经系统], size: 11pt)
  T(P(310, 80), [脑与脊髓], size: 10.5pt)
  body(310)
  // 脑（蓝色）
  draw.circle(P(310, 185), radius: (42 * u, 34 * u), fill: rgb("#4f9fd0"), stroke: 1.4pt + DBLUE)
  // 小脑/脑干
  draw.circle(P(338, 212), radius: 15 * u, fill: rgb("#3b86b8"), stroke: 1pt + DBLUE)
  // 脊髓（蓝色，自脑干沿中线向下）
  draw.line(P(310, 215), P(310, 790), stroke: 6pt + rgb("#4f9fd0"))
  // 隐约的周围神经（淡粉色细线）
  for i in range(10) {
    let y = 280 + i * 45
    for s in (-1, 1) {
      draw.bezier(P(310, y), P(310 + s * 85, y + 25), P(310 + s * 40, y + 8), P(310 + s * 70, y + 22), stroke: 0.8pt + rgb("#f0c8b8"))
      draw.bezier(P(310 + s * 85, y + 25), P(310 + s * 120, y + 100), P(310 + s * 95, y + 55), P(310 + s * 115, y + 90), stroke: 0.8pt + rgb("#f0c8b8"))
    }
  }

  // ================= 右：周围神经系统 =================
  T(P(930, 45), [周围神经系统], size: 11pt)
  T(P(930, 80), [脑神经与脊神经], size: 10.5pt)
  body(930)
  // 脑（灰色）
  draw.circle(P(930, 185), radius: (42 * u, 34 * u), fill: rgb("#d0d0d0"), stroke: 1.4pt + DGRAY)
  // 颅神经（橙色，从脑干/头部发出）
  for i in range(5) {
    let a = -50deg + i * 30deg
    draw.bezier(P(930, 195), P(930 + calc.cos(a) * 60, 195 + calc.sin(a) * 60), P(930 + calc.cos(a) * 30, 195 + calc.sin(a) * 30), P(930 + calc.cos(a) * 58, 195 + calc.sin(a) * 58), stroke: 1.8pt + rgb("#e0602a"))
  }
  // 脊神经（橙色，成对向两侧分支）
  for i in range(11) {
    let y = 260 + i * 47
    for s in (-1, 1) {
      draw.bezier(P(930, y), P(930 + s * 60, y + 10), P(930 + s * 30, y + 2), P(930 + s * 55, y + 8), stroke: 2pt + rgb("#e0602a"))
      draw.bezier(P(930 + s * 60, y + 10), P(930 + s * 115, y + 35), P(930 + s * 85, y + 18), P(930 + s * 105, y + 32), stroke: 1.8pt + rgb("#e0602a"))
      if i < 9 {
        draw.bezier(P(930 + s * 115, y + 35), P(930 + s * 125, y + 90), P(930 + s * 120, y + 55), P(930 + s * 125, y + 80), stroke: 1.5pt + rgb("#e0602a"))
      }
    }
  }
  // 坐骨神经向下
  for s in (-1, 1) {
    draw.bezier(P(930 + s * 60, 720), P(930 + s * 85, 830), P(930 + s * 70, 770), P(930 + s * 82, 815), stroke: 2.4pt + rgb("#e0602a"))
  }
  draw.line(P(930, 250), P(930, 790), stroke: 1.6pt + rgb("#e0602a"))

  // Afferent / Efferent 箭头
  T(P(730, 250), [传入], size: 10.5pt)
  ARR(P(810, 270), P(690, 470), stroke: 2.2pt + black, scale: 0.55)
  T(P(1090, 250), [传出], size: 10.5pt)
  ARR(P(1010, 270), P(1210, 470), stroke: 2.2pt + black, scale: 0.55)
})
