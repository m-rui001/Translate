// 图 15.5：决策树中最小节点大小的示意（节点样本量随分裂减半，达到最小节点大小后停止分裂）
#import "../fig_common.typ": *
#let W = 920
#let H = 675
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let ell(cx, cy, rx, ry, body) = {
    draw.circle(P(cx, cy), radius: (rx * u, ry * u), fill: white, stroke: (paint: black, thickness: 1.4pt))
    draw.content(P(cx, cy), body, anchor: "center", padding: 0pt)
  }
  // 三层节点：根 50 -> 25,25 -> 13,12,13,12
  ell(460, 92, 158, 76, text(font: ("New Computer Modern Math", "Times New Roman"), size: 24pt, $n_t = 50$))
  ell(215, 330, 130, 78, text(font: ("Times New Roman",), size: 28pt, "25"))
  ell(705, 330, 130, 78, text(font: ("Times New Roman",), size: 28pt, "25"))
  ell(93, 520, 82, 60, text(font: ("Times New Roman",), size: 21pt, "13"))
  ell(328, 520, 82, 60, text(font: ("Times New Roman",), size: 21pt, "12"))
  ell(592, 520, 82, 60, text(font: ("Times New Roman",), size: 21pt, "13"))
  ell(827, 520, 82, 60, text(font: ("Times New Roman",), size: 21pt, "12"))
  // 粗箭头分支
  let arr(x1, y1, x2, y2) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: black, thickness: 2.6pt), mark: (end: ">", fill: black, scale: 0.65))
  arr(375, 158, 252, 266)
  arr(545, 158, 668, 266)
  arr(140, 394, 100, 466)
  arr(290, 394, 322, 466)
  arr(630, 394, 590, 466)
  arr(780, 394, 820, 466)
})
