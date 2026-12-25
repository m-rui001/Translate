// ============================================================
// 图 1-10：散景（bokeh）校正对比（示意近似）
// (a) Under-corrected (b) Corrected (c) Over-corrected
// 三个深色面板中为灰色人形剪影与橙色背景光斑；光斑以多层半透明圆近似。
// 坐标沿用原图 898×343 像素。
// ============================================================
#set page(width: 898pt, height: 343pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let bg = rgb("#1a1a1a")
#let orange = rgb(230, 135, 40)

// 画一个失焦光斑：外圈较暗、内圈较亮的同心圆
#let bokeh(cx, cy, r, kind) = {
  let base = if kind == 0 { rgb(210, 120, 35) } else if kind == 1 { rgb(235, 145, 45) } else { rgb(245, 175, 70) }
  // a) 欠校正：光斑边缘较硬、带暗环；b) 校正：均匀柔亮；c) 过校正：更大更亮的光晕
  if kind == 0 {
    draw.circle(P(cx, cy), radius: r * 1.15, fill: rgb(150, 85, 25).transparentize(45%), stroke: none)
    draw.circle(P(cx, cy), radius: r, fill: base, stroke: none)
    draw.circle(P(cx, cy), radius: r * 0.55, fill: rgb(245, 165, 60), stroke: none)
  } else if kind == 1 {
    draw.circle(P(cx, cy), radius: r * 1.2, fill: base.transparentize(70%), stroke: none)
    draw.circle(P(cx, cy), radius: r, fill: base, stroke: none)
    draw.circle(P(cx, cy), radius: r * 0.7, fill: rgb(248, 170, 60), stroke: none)
  } else {
    draw.circle(P(cx, cy), radius: r * 1.55, fill: base.transparentize(78%), stroke: none)
    draw.circle(P(cx, cy), radius: r * 1.2, fill: base.transparentize(45%), stroke: none)
    draw.circle(P(cx, cy), radius: r, fill: rgb(250, 190, 90), stroke: none)
  }
}

// 灰色人形剪影（头部圆形 + 肩部矩形），位于给定面板内
#let figure-sil(x0, top, w) = {
  let cx = x0 + w * 0.52
  draw.circle(P(cx, top + 48), radius: 29, fill: rgb(185, 185, 185), stroke: none)
  draw.rect(P(cx - 52, top + 82), P(cx + 52, top + 175), fill: rgb(185, 185, 185), stroke: none)
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(898, 343), fill: white, stroke: none)
  draw.content(P(16, 24), anchor: "west", text(size: 22pt)[bokeh are depicted in Figure 1-9.])

  let panels = ((51, 0, "（a）欠校正散景"), (337, 1, "（b）校正后散景"), (624, 2, "（c）过校正散景"))
  for (x0, kind, label) in panels {
    let top = 92
    let w = 244
    let h = 162
    draw.rect(P(x0, top), P(x0 + w, top + h), fill: bg, stroke: none)
    // 背景光斑（两圈共 14 个点，位置与原图大体对应）
    let dots = (
      (20, 48, 13), (45, 28, 11), (72, 62, 15), (112, 30, 10),
      (152, 52, 14), (186, 28, 11), (215, 60, 16), (228, 100, 12),
      (30, 105, 12), (58, 128, 16), (120, 120, 10), (178, 108, 13),
      (205, 132, 11), (80, 142, 9),
    )
    for d in dots {
      bokeh(x0 + d.at(0), top + d.at(1), d.at(2), kind)
    }
    // 人形剪影
    figure-sil(x0, top, w)
    // 面板标签
    draw.content(P(x0 + w / 2, 283), anchor: "center", text(size: 13.5pt, style: "italic")[#label])
  }
  draw.line(P(14, 328), P(880, 328), stroke: 4pt + rgb(0, 71, 49))
})
