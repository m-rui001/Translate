// ============================================================
// 图 22-1：蓄水池采样（Reservoir Sampling）示意
// 顶部为元素流（部分被原图裁切），下方为 Reservoir(E_s,E_t,E_u)
// 与芯片图标，箭头指回当前元素 i。坐标沿用原图 849×205 像素。
// ============================================================
#set page(width: 849pt, height: 205pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 18pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let green = rgb(168, 200, 45)

// 顶部圆角元素框（被上边缘截断）
#let elem(x, label) = {
  draw.rect(P(x, -4), P(x + 62, 24), fill: green, stroke: 1.4pt + black, radius: 10pt)
  draw.content(P(x + 31, 12), anchor: "center", text(size: 18pt, style: "italic")[#label])
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 205), fill: white, stroke: none)

  // 元素流（被原图上缘裁切）
  elem(50, $N$)
  elem(164, $i+1$)
  elem(285, $i$)
  elem(406, $i-1$)
  elem(566, $2$)
  elem(646, $1$)
  draw.content(P(572, 42), anchor: "center", text(size: 18pt)[元素流])

  // Reservoir 标题与三格
  draw.content(P(212, 78), anchor: "center", text(size: 17pt)[蓄水池])
  let cells = (($E_s$, 126), ($E_t$, 176), ($E_u$, 226))
  for (lab, x) in cells {
    draw.rect(P(x, 90), P(x + 50, 128), fill: green, stroke: 1.4pt + black)
    draw.content(P(x + 25, 109), anchor: "center", text(size: 21pt, style: "italic")[#lab])
  }

  // 芯片图标（黑方块 + 白内框 + 四周引脚）
  let cx = 315; let cy = 116
  draw.rect(P(cx - 24, cy - 24), P(cx + 24, cy + 24), fill: rgb(30, 30, 30), stroke: none, radius: 3pt)
  draw.rect(P(cx - 13, cy - 13), P(cx + 13, cy + 13), fill: white, stroke: 2.5pt + black)
  // 引脚
  for k in range(5) {
    let t = -18 + k * 9
    draw.line(P(cx + t, cy - 30), P(cx + t, cy - 24), stroke: 2pt + black)
    draw.line(P(cx + t, cy + 24), P(cx + t, cy + 30), stroke: 2pt + black)
    draw.line(P(cx - 30, cy + t), P(cx - 24, cy + t), stroke: 2pt + black)
    draw.line(P(cx + 24, cy + t), P(cx + 30, cy + t), stroke: 2pt + black)
  }
  // 向上虚线箭头（指向元素 i）
  draw.line(P(cx, cy - 36), P(cx, cy - 68), stroke: (paint: black, thickness: 2pt, dash: "dashed"))
  draw.line(P(cx, cy - 68), P(cx - 10, cy - 54), stroke: 2pt + black)
  draw.line(P(cx, cy - 68), P(cx + 10, cy - 54), stroke: 2pt + black)

  draw.line(P(14, 190), P(836, 190), stroke: 4pt + rgb(0, 71, 49))
})
