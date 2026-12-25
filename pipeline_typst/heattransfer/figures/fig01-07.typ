// =====================================================================
// 图 1.7 —— 不锈钢—铜—不锈钢复合壁的稳态导热温度分布
// 原图：figures/fig01-07.png（1028×866 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let Hpx = 866
#let u = W / 1028
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

// 绘制带斜剖面线的层：x0..x1, y0..y1
#let hatched(x0, x1, y0, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 1.4pt)
  let step = 42
  let y = y0
  while y < y1 + (x1 - x0) {
    // 斜线方向：左下到右上
    let xa = x0 + calc.max(0, y - y0)
    let ya = y
    let xb = x1 - calc.max(0, (y - y0) - (x1 - x0))
    let yb = y - (x1 - x0)
    // 简化：直接画穿过矩形的斜线并让 canvas 裁切到层内（逐段计算）
    y += step
  }
  // 用参数方程在矩形内画斜线
  for i in range(-10, 14) {
    let xb = x0 + i * step
    // 与上边界 y0 相交
    let x_top = xb
    let y_top = y0
    let x_bot = xb + (y1 - y0) * -1
    let y_bot = y1
    // 裁剪到 [x0,x1]
    let xa = calc.max(x0, calc.min(x_top, x_bot))
    let ya = y_top + (xa - x_top) / (x_bot - x_top) * (y_bot - y_top)
    let xc = calc.min(x1, calc.max(x_top, x_bot))
    let yc = y_top + (xc - x_top) / (x_bot - x_top) * (y_bot - y_top)
    if xc > xa {
      draw.line(P(xa, ya), P(xc, yc), stroke: 1.0pt)
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(1028, 866), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(210, 780), P(210, 120), stroke: 2pt)
  draw.line(P(210, 780), P(880, 780), stroke: 2pt)
  draw.line(P(210, 120), P(201, 140), stroke: 2pt)
  draw.line(P(210, 120), P(219, 140), stroke: 2pt)
  draw.line(P(880, 780), P(858, 772), stroke: 2pt)
  draw.line(P(880, 780), P(858, 788), stroke: 2pt)
  draw.content(P(178, 110), text(size: fs(30))[$T$], anchor: "center")
  draw.content(P(910, 782), text(size: fs(30))[$x$], anchor: "center")

  // 三层壁：不锈钢 / 铜 / 不锈钢
  let x0 = 215
  let x1 = 330
  let x2 = 560
  let x3 = 690
  let y0 = 230
  let y1 = 680
  hatched(x0, x1, y0, y1)
  hatched(x2, x3, y0, y1)
  // 铜层：空白区域
  draw.rect(P(x1, y0), P(x2, y1), fill: white, stroke: 1.4pt)

  draw.content(P(285, 300), text(size: fs(25))[不锈钢], anchor: "center")
  draw.content(P(285, 335), text(size: fs(25))[钢], anchor: "center")
  draw.content(P(430, 555), text(size: fs(26))[铜], anchor: "center")
  draw.content(P(625, 300), text(size: fs(25))[不锈钢], anchor: "center")
  draw.content(P(625, 335), text(size: fs(25))[钢], anchor: "center")

  // 温度折线：400°C（左上）→ 界面1 → 界面2 → 100°C（右下）
  draw.line(P(215, 300), P(330, 535), stroke: 2.4pt)
  draw.line(P(330, 535), P(560, 580), stroke: 2.4pt)
  draw.line(P(560, 580), P(690, 700), stroke: 2.4pt)

  // 温度标注
  draw.content(P(130, 300), text(size: fs(25))[$400°"C"$], anchor: "center")
  draw.content(P(175, 435), text(size: fs(24))[$Delta T_(s.s.)$], anchor: "center")
  draw.content(P(120, 535), text(size: fs(24))[$T_("LHS" , C u)$], anchor: "center")
  draw.content(P(785, 690), text(size: fs(25))[$100°"C"$], anchor: "center")
  draw.content(P(765, 580), text(size: fs(24))[$Delta T_("s.s.")$], anchor: "center")
  draw.content(P(765, 500), text(size: fs(22))[$T_("RHS" , C u)$], anchor: "center")

  // ΔT_Cu 箭头（铜层两端温差，竖直双箭头）
  draw.line(P(615, 535), P(615, 580), stroke: 1.6pt)
  draw.line(P(615, 535), P(608, 548), stroke: 1.6pt)
  draw.line(P(615, 535), P(622, 548), stroke: 1.6pt)
  draw.line(P(615, 580), P(608, 567), stroke: 1.6pt)
  draw.line(P(615, 580), P(622, 567), stroke: 1.6pt)
  draw.content(P(770, 480), text(size: fs(24))[$Delta T_("Cu")$], anchor: "center")

  // 层厚标注（底部双箭头与 L 标签）
  let dim(xa, xb, label) = {
    draw.line(P(xa, 705), P(xb, 705), stroke: 1.4pt)
    draw.line(P(xa, 705), P(xa + 12, 698), stroke: 1.4pt)
    draw.line(P(xa, 705), P(xa + 12, 712), stroke: 1.4pt)
    draw.line(P(xb, 705), P(xb - 12, 698), stroke: 1.4pt)
    draw.line(P(xb, 705), P(xb - 12, 712), stroke: 1.4pt)
    // 竖直延伸线
    draw.line(P(xa, 680), P(xa, 730), stroke: 1.2pt)
    draw.line(P(xb, 680), P(xb, 730), stroke: 1.2pt)
    draw.content(P((xa + xb) / 2, 740), text(size: fs(24))[#label], anchor: "center")
  }
  dim(x0, x1, $L_("s.s.")$)
  dim(x1, x2, $L_("Cu")$)
  dim(x2, x3, $L_("s.s.")$)
})
