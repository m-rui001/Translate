// ============================================================
// 图 11-6：半透明材质实时渲染 vs 路径追踪参考
// 原图 ch11_fig06.png（849×377）：左右两块灰底面板，各由 6 片
// 半透明灰/黑平行四边形交错叠放（左 (a) 实时半透明，右 (b) 路径追踪参考）。
// 下方为斜体说明文字，底部深绿色分隔线。渲染图为矢量示意近似。
// ============================================================
#set page(width: 849pt, height: 377pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)

// 一片半透明平行四边形：pts 为 4 个屏幕坐标点，col 为带透明度的填充色
#let sheet(pts, col, edge: none) = {
  let q = ()
  for p in pts { q += (P(p.at(0), p.at(1)),) }
  draw.line(..q, close: true, fill: col, stroke: if edge == none { none } else { 0.8pt + edge })
}

// 绘制一组叠放的半透明薄片（坐标以左侧面板为基准，dx 为面板水平平移量）
#let panel-shapes(dx, alpha-scale: 1.0) = {
  let A(a) = int(255 * a * alpha-scale)
  // 1) 最底层：左上斜放的矩形薄片（略浅）
  sheet(((120 + dx, 196), (196 + dx, 100), (234 + dx, 100), (166 + dx, 208)), rgb(120, 120, 120, A(0.78)))
  // 2) 左侧竖直深灰块
  sheet(((92 + dx, 140), (128 + dx, 136), (166 + dx, 244), (112 + dx, 252)), rgb(70, 70, 70, A(0.80)))
  // 3) 左下斜向横梁（深灰）
  sheet(((76 + dx, 196), (112 + dx, 178), (300 + dx, 244), (262 + dx, 264)), rgb(58, 58, 58, A(0.80)))
  // 4) 中央竖立的深灰刀片
  sheet(((240 + dx, 52), (270 + dx, 48), (286 + dx, 204), (262 + dx, 222)), rgb(64, 64, 64, A(0.82)))
  // 5) 左上方高亮灰白细长片
  sheet(((248 + dx, 46), (282 + dx, 44), (300 + dx, 122), (268 + dx, 132)), rgb(206, 206, 206, A(0.72)))
  // 6) 右侧浅灰斜板（向右下展开）
  sheet(((262 + dx, 96), (292 + dx, 86), (408 + dx, 226), (382 + dx, 256)), rgb(176, 176, 176, A(0.72)))
  // 7) 横贯底部的浅灰宽带
  sheet(((116 + dx, 190), (150 + dx, 178), (420 + dx, 248), (396 + dx, 272)), rgb(110, 110, 110, A(0.66)))
  // 8) 右下方小深灰片（局部遮挡）
  sheet(((362 + dx, 226), (392 + dx, 214), (420 + dx, 250), (394 + dx, 272)), rgb(74, 74, 74, A(0.74)))
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 377), fill: white, stroke: none)

  // ===== 左面板 (a) =====
  draw.rect(P(32, 16), P(423, 286), fill: rgb(127, 127, 127), stroke: none)
  panel-shapes(0, alpha-scale: 1.0)
  // ===== 右面板 (b) =====
  draw.rect(P(438, 16), P(843, 286), fill: rgb(127, 127, 127), stroke: none)
  panel-shapes(405, alpha-scale: 1.0)

  // ===== 下方说明文字（斜体，前缀 (a)/(b) 加粗） =====
  draw.content(P(48, 317), anchor: "west",
    text(size: 17pt, fill: rgb(20, 20, 20))[
      #text(weight: "bold")[(a)] #emph[半透明材质实时渲染]
    ])
  draw.content(P(542, 317), anchor: "west",
    text(size: 17pt, fill: rgb(20, 20, 20))[
      #text(weight: "bold")[(b)] #emph[路径追踪参考]
    ])

  // ===== 底部深绿色分隔线 =====
  draw.line(P(14, 369), P(836, 369), stroke: 5pt + rgb(0, 71, 49))
})
