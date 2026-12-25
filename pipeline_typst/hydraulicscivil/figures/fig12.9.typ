// =====================================================================
// 图 12.9 —— 特征线网格（x–t 平面）与稳态区
// 原图：figures/fig12.9.png（1065×1011）
// 左右边界为 x=0 与 x=L，中间列为 t 方向网格点；红/灰特征线构成菱形网格；
// 底部蓝色三角形为稳态区。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1065
#let H = 1011
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ln, pl, txt, u) = (k.P, k.rect, k.ln, k.pl, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let lblue = rgb("#9ec9e8")
#let grayc = rgb("#555555")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 稳态区蓝色三角形
  pl(((107, 800), (107, 965), (952, 965)), fill: lblue, stroke: none, close: true)

  // 坐标轴
  draw.line(P(107, 965), P(107, 30), stroke: st(ink, 1.6pt),
    mark: (end: "stealth", scale: 0.8, fill: ink))
  draw.line(P(107, 965), P(1010, 965), stroke: st(ink, 1.6pt),
    mark: (end: "stealth", scale: 0.8, fill: ink))
  txt(92, 42, [$t$], size: 16pt)
  txt(1025, 958, [$x$], size: 16pt)

  // 左右竖直边界
  draw.line(P(952, 30), P(952, 965), stroke: st(ink, 1.2pt, dash: (5pt, 3pt)))

  // 网格点坐标
  let ly = (115, 287, 462, 637, 812, 965)
  let my = (200, 375, 550, 725, 900)
  let xl = 107
  let xm = 528
  let xr = 952

  // 特征线：中间每个点与左右上下相邻点相连
  // 顶部中间点 (12,2) 位于 y=30
  draw.line(P(xl, 115), P(xm, 30), stroke: st(ink, 1.5pt))
  draw.line(P(xm, 30), P(xr, 115), stroke: st(ink, 1.5pt))
  for j in range(5) {
    for sgn in (-1, 1) {
      draw.line(P(xm, my.at(j)), P(xl, ly.at(j + (if sgn == 1 { 0 } else { 1 }))),
        stroke: st(ink, 1.3pt))
      draw.line(P(xm, my.at(j)), P(xr, ly.at(j + (if sgn == 1 { 0 } else { 1 }))),
        stroke: st(ink, 1.3pt))
    }
  }
  // 底部水平线
  draw.line(P(xl, 965), P(xr, 965), stroke: st(ink, 1.6pt))

  // 稳态边界 C+（亮蓝）
  draw.line(P(xl, 800), P(xr, 965), stroke: st(rgb("#1a7fc1"), 2.0pt))

  // 节点圆点
  for yy in ly {
    draw.circle(P(xl, yy), radius: 3.5 * u, fill: ink, stroke: none)
    draw.circle(P(xr, yy), radius: 3.5 * u, fill: ink, stroke: none)
  }
  for yy in my {
    draw.circle(P(xm, yy), radius: 3.5 * u, fill: ink, stroke: none)
  }
  draw.circle(P(xm, 30), radius: 3.5 * u, fill: ink, stroke: none)

  // 左右节点标注 (i,j)
  let labels = ("11", "9", "7", "5", "3", "1")
  for j in range(6) {
    let yy = ly.at(j)
    txt(62, yy, "(" + labels.at(j) + ", 1)", size: 12.5pt)
    txt(1000, yy, "(" + labels.at(j) + ", 3)", size: 12.5pt)
  }
  let ml = ("10", "8", "6", "4", "2")
  for j in range(5) {
    txt(xm, my.at(j) - 22, "(" + ml.at(j) + ", 2)", size: 12.5pt)
  }

  // C+ / C− 标注
  txt(250, 130, [$C^-$], size: 12.5pt, style: "italic", fill: grayc)
  txt(790, 130, [$C^+$], size: 12.5pt, style: "italic", fill: grayc)
  txt(330, 300, [$C^-$], size: 12.5pt, style: "italic", fill: grayc)
  txt(300, 400, [$C^+$], size: 12.5pt, style: "italic", fill: grayc)
  txt(720, 400, [$C^-$], size: 12.5pt, style: "italic", fill: grayc)
  txt(740, 300, [$C^+$], size: 12.5pt, style: "italic", fill: grayc)
  txt(330, 730, [$C^+$], size: 12.5pt, style: "italic", fill: grayc)
  txt(720, 570, [$C^-$], size: 12.5pt, style: "italic", fill: grayc)
  txt(250, 920, [稳态], size: 14pt)
  txt(520, 930, [稳态], size: 14pt)

  // Δx 与 Δt 标注
  draw.line(P(300, 985), P(340, 985), stroke: st(ink, 1.2pt))
  draw.line(P(300, 985), P(308, 979), stroke: st(ink, 1.2pt))
  draw.line(P(340, 985), P(332, 991), stroke: st(ink, 1.2pt))
  txt(320, 1000, [$Δ x$], size: 13pt)
  draw.line(P(700, 985), P(740, 985), stroke: st(ink, 1.2pt))
  draw.line(P(700, 985), P(708, 979), stroke: st(ink, 1.2pt))
  draw.line(P(740, 985), P(732, 991), stroke: st(ink, 1.2pt))
  txt(720, 1000, [$Δ x$], size: 13pt)
  draw.line(P(528, 965), P(528, 1001), stroke: st(ink, 1.0pt, dash: (3pt, 2pt)))

  draw.line(P(985, 812), P(985, 850), stroke: st(ink, 1.2pt))
  draw.line(P(985, 812), P(979, 820), stroke: st(ink, 1.2pt))
  draw.line(P(985, 850), P(991, 842), stroke: st(ink, 1.2pt))
  txt(1010, 830, [$Δ t$], size: 13pt)
})
