// =====================================================================
//  图 ch16_fig02 —— 复杂网络结构与社区/模块化变换示意
//  左侧：带颜色分区的稠密网络（蓝/绿/红/黄节点，彩色边）；
//  右侧：经变换后由橙/灰色节点构成的网络，部分边以灰色虚线表示
//  原图：figures/ch16_fig02.png（685×225）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let kit = kit(685, 225, wcm: 14.0)
#let (P, circle, txt, ln, arr, u) = (kit.P, kit.circle, kit.txt, kit.ln, kit.arr, kit.u)
#set page(width: 14.0cm, height: 225 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(685, 225), fill: white, stroke: none)

  // ================= 左侧网络 =================
  // 节点坐标与颜色
  let nodes-l = (
    (30, 74, rgb("#f0c020")), (72, 26, rgb("#2f5fb0")), (96, 98, rgb("#2f8a4a")),
    (132, 46, rgb("#2f8a4a")), (150, 140, rgb("#2f8a4a")), (176, 84, rgb("#2f8a4a")),
    (196, 32, rgb("#c04040")), (224, 148, rgb("#c04040")), (242, 70, rgb("#2f5fb0")),
    (262, 120, rgb("#2f8a4a")), (282, 28, rgb("#c04040")),
  )
  // 边（节点索引对）
  let edges-l = ((0, 1), (0, 2), (0, 3), (1, 3), (1, 2), (2, 3), (2, 4), (3, 5), (4, 5),
    (1, 5), (5, 6), (6, 8), (5, 8), (8, 9), (4, 9), (9, 10), (6, 10), (6, 7), (7, 9), (7, 8), (2, 5))
  for (a, b) in edges-l {
    let na = nodes-l.at(a)
    let nb = nodes-l.at(b)
    let col = if na.at(2) == nb.at(2) { na.at(2) } else { rgb("#777777") }
    draw.line(P(na.at(0), na.at(1)), P(nb.at(0), nb.at(1)), stroke: st(col.lighten(30%), 1.0pt))
  }
  for (x, y, col) in nodes-l { circle(x, y, 8, fill: col, stroke: st(rgb("#333333"), 0.5pt)) }

  // 变换箭头 ⇒
  txt(356, 120, [⇒], size: 26pt)

  // ================= 右侧网络 =================
  let nodes-r = (
    (430, 90, rgb("#e07a20")), (474, 34, rgb("#909090")), (492, 148, rgb("#909090")),
    (528, 70, rgb("#c04040")), (556, 144, rgb("#e07a20")), (590, 32, rgb("#e07a20")),
    (628, 96, rgb("#909090")),
  )
  let edges-r = ((0, 1), (0, 2), (0, 3), (1, 3), (1, 2), (2, 3), (2, 4), (3, 5), (3, 4),
    (4, 5), (4, 6), (5, 6), (1, 4), (0, 6))
  for (a, b) in edges-r {
    let na = nodes-r.at(a)
    let nb = nodes-r.at(b)
    let solid = (na.at(2) == nb.at(2))
    if solid {
      draw.line(P(na.at(0), na.at(1)), P(nb.at(0), nb.at(1)), stroke: st(rgb("#666666"), 1.2pt))
    } else {
      draw.line(P(na.at(0), na.at(1)), P(nb.at(0), nb.at(1)), stroke: st(rgb("#999999"), 1.0pt, dash: (3pt, 2pt)))
    }
  }
  for (x, y, col) in nodes-r { circle(x, y, 8, fill: col, stroke: st(rgb("#333333"), 0.5pt)) }
})