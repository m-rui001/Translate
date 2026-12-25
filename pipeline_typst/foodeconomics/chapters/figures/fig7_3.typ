// 图 7.3 各类扶贫项目对美国贫困率的影响（2016–2022，百分点）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1022
#let H = 640
#let wcm = 15.5
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let cols = (rgb("#4a7030"), rgb("#5f8a38"), rgb("#7aa044"), rgb("#96b354"), rgb("#b4c66c"), rgb("#cbd68c"), rgb("#e0e5b5"))
#let names = ("Refundable tax credits", "COVID-relief payments (2020-21)", "SNAP with school meals (2020-22)", "SNAP", "Housing subsidies", "SSI (disability payments)", "Refundable Child Tax Credit (2020-22)", "School meals", "TANF (cash assistance)", "Child support received", "Unemployment insurance", "Utility assistance", "Energy assistance", "Workers’ compensation", "WIC (maternal & child nutrition)", "Broadband Assistance", "Child support paid", "Federal Income tax", "Work expenses", "FICA (payroll taxes)", "Medical expenses")
// 每类 2016–2022 七年的大致百分点影响（负值减少贫困，正值增加贫困）
#let vals = (
  (-8.0,-8.1,-8.8,-9.0,-8.5,-9.7,-12.1), (-0.1,-0.1,-0.1,-0.1,-2.8,-3.7,-9.0), (-0.1,-0.1,-0.1,-0.1,-1.0,-1.4,-3.7),
  (-2.4,-2.7,-2.8,-2.9,-3.0,-3.3,-3.2), (-2.6,-2.9,-3.0,-3.1,-3.0,-3.2,-3.1), (-2.5,-2.8,-2.9,-3.0,-3.1,-3.2,-3.0),
  (-0.1,-0.1,-0.1,-0.1,-0.6,-3.4,-3.0), (-0.5,-0.6,-0.7,-0.7,-0.6,-1.1,-1.5), (-0.5,-0.5,-0.5,-0.5,-0.5,-0.5,-0.5),
  (-0.9,-1.0,-1.1,-1.2,-1.2,-1.3,-1.5), (-0.1,-0.1,-0.1,-0.1,-0.1,-2.3,-1.2), (-0.1,-0.1,-0.1,-0.1,-0.2,-0.2,-0.2),
  (-0.2,-0.2,-0.2,-0.2,-0.2,-0.3,-0.4), (-0.2,-0.2,-0.2,-0.2,-0.2,-0.2,-0.2), (-0.1,-0.1,-0.1,-0.1,-0.1,-0.1,-0.1),
  (-0.1,-0.1,-0.1,-0.1,-0.1,-0.2,-0.3), (-0.3,-0.3,-0.3,-0.3,-0.3,-0.3,-0.3), (2.8,2.1,2.3,2.5,2.1,4.7,6.0),
  (3.0,2.5,2.6,2.7,2.5,4.6,5.8), (6.0,5.1,5.2,5.1,5.0,8.3,10.9), (2.7,1.9,2.1,2.2,2.2,5.4,7.0),
)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let yzero = 332
  let sc = 25.5
  // 纵轴刻度与网格：上方为负（-12..-2），下方为正（2..10）
  for (v, lab) in ((12,"-12"),(10,"-10"),(8,"-8"),(6,"-6"),(4,"-4"),(2,"-2"),(-2,"2"),(-4,"4"),(-6,"6"),(-8,"8"),(-10,"10")) {
    let y = yzero + v * sc
    ln((55, y), (1005, y), col: gridc, t: 1.0pt)
    txt(44, y, lab, size: fs(17), fill: rgb("#4a4a4a"))
  }
  ln((55, yzero), (1005, yzero), col: rgb("#888888"), t: 1.6pt)
  txt(18, 30, [贫困率变化 \ （百分点）], size: fs(18), anchor: "north-west")
  let gw = 40
  for (i, arr) in vals.enumerate() {
    for (j, v) in arr.enumerate() {
      let x0 = 78 + i * gw + j * 4.8
      let y0 = yzero
      let y1 = yzero + v * sc
      rect(x0, calc.min(y0, y1), x0 + 4.2, calc.max(y0, y1), fill: cols.at(j))
    }
    // 旋转的类别标签
    txt(86 + i * gw, yzero - 6, names.at(i), size: fs(15.5), angle: -55deg, anchor: "south-east")
  }
  // 图例
  for j in range(7) {
    let x = 145 + j * 90
    rect(x, 604, x + 13, 620, fill: cols.at(j))
    txt(x + 18, 612, str(2016 + j), size: fs(17), anchor: "west")
  }
})
