// 图 23.2：算术电路示例（+、× 与 ×3 门，输入 x1,...,x3，输出 x6,x7）
#set page(width: 10cm, height: 10 * 253 / 471 * 1cm, margin: 0pt)
#set text(font: "Times New Roman", size: 10pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 10.0
#let u = W / 471.0
#let P(x, y) = (x * u, -y * u)
// 与门形（AND gate）：左平右圆；输入符号 sym
#let and-gate(x1, y1, x2, y2, sym) = {
  let pts = ((x1, y1),)
  let xm = x1 + 0.45 * (x2 - x1)
  let ymid = (y1 + y2) / 2
  let ry = (y2 - y1) / 2
  for i in range(1, 25) {
    let th = -calc.pi / 2 + i * calc.pi / 24
    pts.push((xm + (x2 - xm) * calc.cos(th), ymid + ry * calc.sin(th)))
  }
  pts.push((x1, y2))
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: (paint: black, thickness: 1.2pt))
  draw.content(P((x1 + xm + 4) / 2, ymid), text(size: 12pt)[$#sym$], anchor: "center")
}

#canvas({
  draw.rect(P(0, 0), P(471, 253), fill: white, stroke: none)
  // 门：左上 +，左下 ×，右上 ×，右下 ×3
  and-gate(126, 18, 196, 92, $+$)
  and-gate(126, 162, 197, 238, $times$)
  and-gate(270, 31, 341, 104, $times$)
  and-gate(275, 161, 346, 235, $times 3$)
  // 连线（先画导线再画结点）
  let wire(x1, y1, x2, y2) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: black, thickness: 1pt))
  wire(53, 40, 126, 40)      // x1 → +
  wire(53, 72, 126, 72)      // x2 → +
  wire(76, 72, 76, 189)      // x2 分支下行
  wire(76, 189, 126, 189)    // 分支 → 左下 × 上输入
  wire(53, 218, 126, 218)    // x3 → 左下 × 下输入
  wire(196, 55, 270, 55)     // + 输出 x4 → 右上 ×
  wire(221, 86, 270, 86)     // x5 分支上行 → 右上 × 下输入
  wire(197, 201, 275, 201)   // 左下 × 输出 x5 → ×3
  wire(221, 86, 221, 201)    // x5 竖直线
  wire(341, 67, 414, 67)     // 右上 × 输出 x6
  wire(346, 201, 419, 201)   // ×3 输出 x7
  // 分支结点
  draw.circle(P(76, 72), radius: 3.2 * u, fill: black, stroke: none)
  draw.circle(P(221, 201), radius: 3.2 * u, fill: black, stroke: none)
  // 变量标签
  draw.content(P(30, 40), text(size: 10.5pt)[$x_1$], anchor: "center")
  draw.content(P(30, 72), text(size: 10.5pt)[$x_2$], anchor: "center")
  draw.content(P(30, 218), text(size: 10.5pt)[$x_3$], anchor: "center")
  draw.content(P(235, 43), text(size: 10.5pt)[$x_4$], anchor: "center")
  draw.content(P(238, 226), text(size: 10.5pt)[$x_5$], anchor: "center")
  draw.content(P(425, 67), text(size: 10.5pt)[$x_6$], anchor: "center")
  draw.content(P(425, 201), text(size: 10.5pt)[$x_7$], anchor: "center")
})
