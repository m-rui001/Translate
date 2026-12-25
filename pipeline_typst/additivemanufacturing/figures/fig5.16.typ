// =====================================================================
// 图 5.16 —— 优化结果对比（三个设计 + 结果表格）
// 原图：figures/fig5.16.jpg（778×321）
// 结构：上方三幅暗红支架轴测图；下方为 Altair Inspire 对比表：
//       Run / Load Case / Max von Mises Stress / 总质量。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 778
#let H = 321
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let maroon = rgb("#7a3a3a")
#let maroon2 = rgb("#5a2828")
#let maroon3 = rgb("#9a5a5a")

#let ellipse_small(cx, cy, rx, ry) = {
  // 白色小椭圆用 12 点折线
  let pts = ()
  for i in range(12) {
    let a = i * 30deg
    pts.push((cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  pl(pts, close: true, fill: white, stroke: 0.4pt + maroon2)
}


// 小型轴测支架（带多个圆孔）
#let mini(cx, cy, sc: 1.0) = {
  // 主体
  let body = (
    (cx - 66, cy - 26), (cx - 50, cy - 52), (cx - 4, cy - 62), (cx + 56, cy - 44),
    (cx + 76, cy - 18), (cx + 62, cy + 18), (cx + 18, cy + 48), (cx - 22, cy + 54),
    (cx - 42, cy + 34), (cx - 64, cy + 8),
  )
  pl(body, close: true, fill: maroon, stroke: 0.8pt + maroon2)
  // 上表面亮面
  pl(((cx - 66, cy - 26), (cx - 50, cy - 52), (cx - 4, cy - 62), (cx + 56, cy - 44), (cx + 40, cy - 22), (cx - 6, cy - 36)), close: true, fill: maroon3, stroke: 0.6pt + maroon2)
  // 侧壁阴影
  pl(((cx + 40, cy - 22), (cx + 76, cy - 18), (cx + 62, cy + 18), (cx + 18, cy + 48), (cx - 22, cy + 54), (cx - 28, cy + 26), (cx + 32, cy + 4)), close: true, fill: maroon2, stroke: 0.6pt + maroon2)
  // 减重孔（沿支架分布）
  for (dx, dy, rx, ry) in ((-40, -22, 9, 5), (-14, -32, 9, 5), (16, -32, 9, 5), (44, -22, 7, 4), (-34, 2, 8, 5), (-8, 12, 8, 5), (20, 16, 8, 5), (46, 6, 6, 4), (-46, 28, 5, 3)) {
    ellipse_small(cx + dx, cy + dy, rx, ry)
  }
}
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 三幅支架
  mini(126, 76)
  mini(388, 76)
  mini(650, 76)

  // ---- 表格 ----
  // 表头下拉提示
  txt(12, 150, [比较 von Mises 应力 ▼], size: 12pt, fill: black, anchor: "west")
  // 表格外框与列线
  let ty = 162
  let tx0 = 12
  let tx1 = 762
  rect(tx0, ty, tx1, 306, fill: white, stroke: 0.7pt + rgb("#999999"))
  // 列边界：Run | Load Case | Max von Mises Stress | 总质量
  let c1 = 330
  let c2 = 500
  let c3 = 672
  ln((c1, ty), (c1, 306), stroke: st(rgb("#999999"), 0.6pt))
  ln((c2, ty), (c2, 306), stroke: st(rgb("#999999"), 0.6pt))
  ln((c3, ty), (c3, 306), stroke: st(rgb("#999999"), 0.6pt))
  // 表头
  ln((tx0, ty + 20), (tx1, ty + 20), stroke: st(rgb("#999999"), 0.7pt))
  txt(tx0 + 8, ty + 10, [▶], size: 8pt, anchor: "west")
  txt(40, ty + 10, [运行], size: 9pt, anchor: "west")
  txt(c1 + 8, ty + 10, [载荷工况 ▼], size: 9pt, anchor: "west")
  txt(c2 + 8, ty + 10, [最大 von Mises 应力 ▼], size: 9pt, anchor: "west")
  txt(c3 + 8, ty + 10, [总质量], size: 9pt, anchor: "west")

  // 行数据
  let rows = (
    ([Exercise_5_solved 最小质量 SF 1.2  (7)], [结果包络], [1.056e+02 MPa], 1.0, [5.039e-04 t], 0.96),
    ([Exercise_5_solved 最大刚度 质量 40%  (5)], [结果包络], [1.122e+02 MPa], 0.55, [4.195e-04 t], 0.80),
    ([Exercise_5_solved 最大刚度 质量 25%  (6)], [结果包络], [6.422e+02 MPa], 1.0, [2.575e-04 t], 0.50),
  )
  for (i, r) in rows.enumerate() {
    let y = ty + 38 + i * 36
    if i == 0 {
      // 选中行（浅红底）
      draw.rect(P(tx0 + 1, y - 13), P(c1 - 1, y + 15), fill: rgb("#fbe8e8"), stroke: none)
      txt(tx0 + 4, y, [▶], size: 8pt, anchor: "west")
    }
    txt(40, y, r.at(0), size: 8.6pt, anchor: "west")
    txt(c1 + 8, y, r.at(1), size: 8.6pt, anchor: "west")
    // 应力：文本 + 彩色条
    draw.rect(P(c2 + 8, y - 9), P(c2 + 110, y + 9), fill: white, stroke: 0.5pt + rgb("#999999"))
    txt(c2 + 14, y, r.at(2), size: 8.6pt, anchor: "west")
    // 色条（蓝→绿→黄→红）
    let sx = c2 + 116
    draw.rect(P(sx, y - 9), P(sx + 10, y + 9), fill: rgb("#3a6ac8"), stroke: none)
    draw.rect(P(sx + 10, y - 9), P(sx + 18, y + 9), fill: rgb("#3ac86a"), stroke: none)
    draw.rect(P(sx + 18, y - 9), P(sx + 26, y + 9), fill: rgb("#e8c83a"), stroke: none)
    let redw = if i == 2 { 76 } else { 8 }
    draw.rect(P(sx + 26, y - 9), P(sx + 26 + redw, y + 9), fill: rgb("#d83a2a"), stroke: none)
    // 质量：文本 + 灰条
    draw.rect(P(c3 + 8, y - 9), P(c3 + 80, y + 9), fill: white, stroke: 0.5pt + rgb("#999999"))
    txt(c3 + 14, y, r.at(4), size: 8.6pt, anchor: "west")
    draw.rect(P(c3 + 86, y - 9), P(c3 + 86 + 48 * r.at(5), y + 9), fill: rgb("#8a8a8a"), stroke: none)
    // 行分隔线
    if i < 2 {
      ln((tx0, y + 18), (tx1, y + 18), stroke: st(rgb("#d0d0d0"), 0.6pt))
    }
  }

  // 底部文字
  txt(4, 316, [Altair® Inspire™], size: 12pt, fill: black)
})
