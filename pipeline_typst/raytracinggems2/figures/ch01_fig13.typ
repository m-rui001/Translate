// ============================================================
// 图 1-13：横向色差
// (a) 横向透镜误差：不同波长光线汇聚到横向焦点位置不同
// (b) 无横向色差 (c) 有横向色差（L 形边缘出现紫/绿色边）
// 坐标沿用原图 1042×841 像素（1pt = 1px）。
// ============================================================
#set page(width: 1042pt, height: 841pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let dark = rgb(34, 34, 34)
#let green = rgb(148, 193, 30)
#let purple = rgb(90, 35, 130)
#let lens-gray = rgb(205, 205, 205)

// 左（或右）椭圆弧采样：中心 (cx, cy)，半轴 (rx, ry)，角度 t∈[t0,t1]（度，y 向下）
#let arc-pts(cx, cy, rx, ry, t0, t1, steps: 48) = {
  let pts = ()
  for i in range(steps + 1) {
    let t = (t0 + (t1 - t0) * i / steps) * calc.pi / 180
    pts += (P(cx + rx * calc.cos(t), cy + ry * calc.sin(t)),)
  }
  pts
}

// 绘制一条 L 形折线（水平段 + 垂直段，外圆角）
#let l-shape(x0, y0, x1, x2, y1, stroke-col, thick, dx: 0, dy: 0) = {
  draw.line(
    ..(P(x0 + dx, y0 + dy), P(x1 + dx, y0 + dy), P(x2 + dx, y1 + dy)),
    stroke: (paint: stroke-col, thickness: thick, join: "round", cap: "butt"),
  )
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(1042, 841), fill: white, stroke: none)

  // ---------- (a) 顶部暗色光路示意图 ----------
  draw.rect(P(160, 16), P(976, 424), fill: dark, stroke: none)
  // 主光轴（水平虚线）
  draw.line(P(160, 220), P(976, 220), stroke: (paint: lens-gray, thickness: 1.2pt, dash: "dashed"))
  // 焦平面（竖直虚线）与主平面（竖直虚线）
  draw.line(P(928, 16), P(928, 424), stroke: (paint: lens-gray, thickness: 1.2pt, dash: "dashed"))
  draw.line(P(351, 30), P(351, 410), stroke: (paint: lens-gray, thickness: 1.2pt, dash: "dashed"))
  // 焦距标注双箭头与字母 f
  draw.line(P(358, 28), P(926, 28), stroke: (paint: lens-gray, thickness: 1.2pt, dash: "dashed"),
    mark: (start: "stealth", end: "stealth", scale: 0.65, fill: lens-gray))
  draw.content(P(645, 46), anchor: "center", text(size: 24pt, fill: white)[f])
  // 焦点字母 F
  draw.content(P(910, 246), anchor: "center", text(size: 24pt)[F])
  // 透镜双凸轮廓
  draw.line(..arc-pts(320, 220, 45, 180, 90, 270), stroke: 1.8pt + lens-gray)
  draw.line(..arc-pts(405, 220, 27, 180, -90, 90), stroke: 1.8pt + lens-gray)
  draw.line(P(320, 40), P(405, 40), stroke: 1.8pt + lens-gray)
  draw.line(P(320, 400), P(405, 400), stroke: 1.8pt + lens-gray)
  // 入射与折射光线（不同波长：白、绿、紫）
  let rays = (
    (lens-gray, 0, 0),
    (green, 2, -3),
    (purple, 4, 5),
  )
  // 上方斜入射光线
  draw.line(P(160, 112), P(300, 148), stroke: 2pt + lens-gray)
  for (col, ox, oy) in rays {
    draw.line(P(300, 148 + ox), P(928, 316 + oy), stroke: 1.8pt + col)
  }
  // 下方近轴入射光线
  draw.line(P(160, 300), P(300, 306), stroke: 2pt + lens-gray)
  for (col, ox, oy) in rays {
    draw.line(P(300, 306 + ox), P(928, 330 + oy), stroke: 1.8pt + col)
  }
  // (a) 说明文字（两行）
  draw.content(P(160, 458), anchor: "west", text(size: 15pt, style: "italic")[（a）横向透镜误差：以斜角入射且波长不同的光子，会])
  draw.content(P(160, 480), anchor: "west", text(size: 15pt, style: "italic")[沿横向直线投影到不同半径处])

  // ---------- (b) 无横向色差：纯黑 L 形边缘 ----------
  let ls = (
    (160, 514, 528, 768),
    (160, 557, 440, 768),
    (160, 600, 374, 768),
    (160, 645, 300, 768),
  )
  for (x0, y0, x2, y1) in ls {
    l-shape(x0, y0, x2, x2, y1, dark, 18pt)
  }
  draw.content(P(160, 786), anchor: "west", text(size: 16pt, style: "italic")[（b）无横向色差])

  // ---------- (c) 有横向色差：L 形外缘绿、内缘紫 ----------
  let ls2 = (
    (585, 512, 956, 763),
    (585, 562, 868, 763),
    (585, 612, 792, 763),
    (585, 657, 718, 763),
  )
  for (x0, y0, x2, y1) in ls2 {
    // 绿色偏外（上/右），紫色偏内（下/左）
    l-shape(x0, y0, x2, x2, y1, green, 6pt, dx: 4, dy: -5)
    l-shape(x0, y0, x2, x2, y1, purple, 6pt, dx: -4, dy: 5)
    l-shape(x0, y0, x2, x2, y1, dark, 15pt)
  }
  draw.content(P(585, 786), anchor: "west", text(size: 16pt, style: "italic")[（c）有横向色差])

  // 底部深绿色分隔线
  draw.line(P(14, 825), P(1010, 825), stroke: 4pt + rgb(0, 71, 49))
})
