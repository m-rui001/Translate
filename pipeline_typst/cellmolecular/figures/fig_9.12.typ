// =====================================================================
// 图 9.12 -- 双向复制需要两个复制叉处各有一个引物酶
// 原图:figures/fig_9.12.png(1118×318)
// 环形染色体在左右两个复制叉处各结合一个引物酶(橙黄色),
// 蓝色箭头示双向延伸;红色块为复制叉蛋白复合体。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1118
#let H = 318
#let U = 0.03 * 1cm
#let P(x, y) = (x * U, -y * U)
#let org = rgb("#d8902a")
#let redc = rgb("#ee2211")
#let bluec = rgb("#5b7fd0")

#canvas({
  draw.rect((0, 0), (W * U, -H * U), fill: white, stroke: none)

  // 顶部标题 2 行(第二行末词 primase 橙色)
  draw.content(P(559, 30), text(size: 18.56pt, weight: "bold")[Bi-Directional Replication Requires #text(fill: org)[引物酶]])
  draw.content(P(559, 72), text(size: 18.56pt, weight: "bold")[在两个复制叉处])

  // 复制泡:上弧与下弧
  let arc(cx, cy, rx, ry, a0, a1, col: black, w: 2.5pt) = {
    let n = 60
    for i in range(n) {
      let aa = a0 + (a1 - a0) * i / n
      let ab = a0 + (a1 - a0) * (i + 1) / n
      draw.line(P(cx + rx * calc.cos(aa), cy + ry * calc.sin(aa)), P(cx + rx * calc.cos(ab), cy + ry * calc.sin(ab)),
        stroke: (paint: col, thickness: w))
    }
  }
  // 上弧(黑色,向上鼓)
  arc(559, 155, 330, 62, 180deg, 360deg, col: black, w: 2.5pt)
  // 下弧(黑色,向下鼓)
  arc(559, 160, 330, 62, 0deg, 180deg, col: black, w: 2.5pt)
  // 外侧两条水平复制臂
  draw.line(P(60, 185), P(215, 185), stroke: (paint: black, thickness: 2.5pt))
  draw.line(P(60, 218), P(215, 218), stroke: (paint: black, thickness: 2.5pt))
  draw.line(P(900, 185), P(1060, 185), stroke: (paint: black, thickness: 2.5pt))
  draw.line(P(900, 218), P(1060, 218), stroke: (paint: black, thickness: 2.5pt))

  // 左右复制叉复合体:黄/橙团块 + 红色圆 + 蓝色三角箭头
  let fork(cx, cy, dir) = {
    // 黄色引物酶团块
    draw.circle(P(cx - dir * 22, cy - 28), radius: 18pt, fill: rgb("#e8b040"), stroke: none)
    draw.circle(P(cx - dir * 30, cy - 40), radius: 12pt, fill: rgb("#e8b040"), stroke: none)
    // 红色块
    draw.circle(P(cx + dir * 8, cy - 12), radius: 14pt, fill: redc, stroke: none)
    draw.circle(P(cx + dir * 8, cy + 16), radius: 14pt, fill: redc, stroke: none)
    // 蓝色三角箭头(指向内侧/外侧)
    let bx = cx + dir * 5
    draw.line(P(bx - dir * 18, cy), P(bx + dir * 30, cy), stroke: (paint: bluec, thickness: 6pt))
    draw.line(P(bx + dir * 12, cy - 12), P(bx + dir * 30, cy), stroke: (paint: bluec, thickness: 4pt))
    draw.line(P(bx + dir * 12, cy + 12), P(bx + dir * 30, cy), stroke: (paint: bluec, thickness: 4pt))
  }
  fork(220, 208, 1)
  fork(900, 208, -1)

  // 中心变粒大字 primase(橙色)
  draw.content(P(559, 185), text(size: 29.25pt, weight: "bold", fill: org)[引物酶])
})
