// =====================================================================
// 图 8.1 —— MD 算法三步示意（CeTZ 手工重绘）
// 原图：pipeline_typst/sparselinearsystems/figures/fig8.1.png（1050×236 px）
//
// 内容：从左到右依次为原图 $cal(G)$、消去顶点 2 后的 $cal(G)_2$、
// 消去顶点 3 后的 $cal(G)_3$、消去顶点 1 后的 $cal(G)_4$。
// 红色虚线表示消去过程中产生的填充边（$cal(G)_2$ 中消去 2 产生的
// 3–1、$cal(G)_3$ 中消去 3 产生的 4–1，以及 $cal(G)_4$ 中消去 1
// 产生的 4–5）。顶部预留 30 px，避免顶点 6 的圆与编号被画布裁剪。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1050
#let H = 266
#let dy = 30
#let u = 18 / W
#set page(width: 18cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -(y + dy) * u)
#let ink = rgb("#151515")
#let red = rgb("#D6271E")
#let r = 27
#let es = 1.2pt + ink
#let fill-st = (paint: red, thickness: 1.2pt, dash: (5pt, 3pt))

// 四个面板的节点坐标
#let panels = (
  (
    // G（原图）
    pos: ("1": (180, 118), "2": (110, 194), "3": (44, 118), "4": (110, 48), "5": (260, 48), "6": (184, 2)),
    edges: (("3", "4"), ("4", "6"), ("6", "5"), ("5", "1"), ("1", "4"), ("1", "2"), ("2", "3")),
    fill: (),
  ),
  (
    // G_2：消去顶点 2 后，产生填充边 3–1
    pos: ("1": (462, 194), "3": (322, 194), "4": (386, 124), "5": (538, 124), "6": (462, 76)),
    edges: (("4", "6"), ("6", "5"), ("5", "1"), ("1", "4"), ("4", "3")),
    fill: (("3", "1"),),
  ),
  (
    // G_3：消去顶点 3 后，产生填充边 4–1
    pos: ("1": (716, 194), "4": (640, 124), "5": (792, 124), "6": (716, 76)),
    edges: (("4", "6"), ("6", "5"), ("5", "1")),
    fill: (("4", "1"),),
  ),
  (
    // G_4：消去顶点 1 后，产生填充边 4–5
    pos: ("4": (852, 194), "5": (1004, 194), "6": (928, 146)),
    edges: (("4", "6"), ("6", "5")),
    fill: (("4", "5"),),
  ),
)

#let inset(a, b, rr) = {
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let d = calc.sqrt(dx * dx + dy * dy)
  (a.at(0) + dx / d * rr, a.at(1) + dy / d * rr)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  for pan in panels {
    // 普通边（从圆周到圆周）
    for (a, b) in pan.edges {
      let pa = pan.pos.at(a)
      let pb = pan.pos.at(b)
      draw.line(P(..inset(pa, pb, r)), P(..inset(pb, pa, r)), stroke: es)
    }
    // 红色虚线填充边
    for (a, b) in pan.fill {
      let pa = pan.pos.at(a)
      let pb = pan.pos.at(b)
      draw.line(P(..inset(pa, pb, r)), P(..inset(pb, pa, r)), stroke: fill-st)
    }
    // 顶点与编号
    for (k, p) in pan.pos {
      draw.circle(P(..p), radius: r * u, fill: white, stroke: es)
      draw.content(P(..p), anchor: "center", text(size: 16pt, fill: ink, font: "Times New Roman")[#k])
    }
  }
})
