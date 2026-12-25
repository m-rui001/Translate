// 图 1.3：三个模型的残差箱线图（面板 a/b/c）
#import "../fig_common.typ": *
#let W = 1384
#let H = 742
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt)
// 面板 a 的箱体（y 像素：0→367，+1→92，−1→642）
#let pa = ((95, 106, 81, 117, 73), (213, 230, 199, 243, 185), (403, 417, 389, 436, 384), (612, 623, 601, 634, 593), (518, 529, 505, 543, 496))
#let pb = ((368, 378, 358, 390, 346), (367, 379, 356, 392, 345), (367, 378, 358, 390, 346), (368, 378, 358, 389, 347), (369, 378, 359, 388, 348))
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let panels = ((63, 449, "a", pa), (530, 915, "b", pb), (990, 1381, "c", pb))
  for (x0, x1, lab, boxes) in panels {
    // 面板框
    draw.line(P(x0, 52), P(x1, 52), P(x1, 650), P(x0, 650), close: true, stroke: (paint: black, thickness: 0.7pt))
    draw.content(P(x0 + 6, 22), text(font: sans-font, size: 12pt, weight: "bold", lab), anchor: "west", padding: 0pt)
    // y 轴刻度与标签
    for (v, y) in ((1.0, 92), (0.5, 229), (0.0, 367), (-0.5, 505), (-1.0, 642)) {
      draw.line(P(x0, y), P(x0 - 10, y), stroke: 0.6pt)
      draw.content(P(x0 - 18, y), text(font: sans-font, size: 7pt, str(v)), anchor: "east", padding: 0pt)
    }
    // 旋转 y 轴标题
    draw.content(P(x0 - 46, 385), text(font: sans-font, size: 8pt, rotate(-90deg, reflow: true, "Residuals")), anchor: "center", padding: 0pt)
    // x 轴刻度 1..5
    let bw = (x1 - x0) / 5
    for i in range(5) {
      let cx = x0 + (i + 0.5) * bw
      draw.line(P(cx, 650), P(cx, 660), stroke: 0.6pt)
      draw.content(P(cx, 685), text(font: sans-font, size: 7pt, str(i + 1)), anchor: "center", padding: 0pt)
      let b = boxes.at(i)
      boxp(P, cx, bw * 0.38, b.at(3), b.at(1), b.at(0), b.at(2), b.at(4))
    }
    draw.content(P((x0 + x1) / 2, 725), text(font: sans-font, size: 8pt, "环境"), anchor: "center", padding: 0pt)
  }
})
