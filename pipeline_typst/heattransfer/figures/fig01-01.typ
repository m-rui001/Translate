// =====================================================================
// 图 1.1 —— 热力学第一定律对系统能量平衡的两种情形
// 原图：figures/fig01-01.png（1340×553 px）
// 左：一般情形（有热量 Q 输入、对外做功 Wk）；右：无做功传递
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let Hpx = 553
#let u = W / 1340
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

// 绘制一个不规则“系统”云团（圆心 cx,cy，半径 rx,ry）
#let blob(cx, cy, rx, ry, shaded: true) = {
  let pts = ()
  for i in range(48) {
    let a = i / 48 * 2 * calc.pi
    // 用正弦调制得到云团状轮廓
    let r = 1 + 0.10 * calc.sin(3 * a) + 0.05 * calc.cos(5 * a)
    pts.push(P(cx + rx * r * calc.cos(a), cy + ry * r * calc.sin(a)))
  }
  // 白色填充 + 黑色轮廓
  draw.line(..pts, close: true, fill: white, stroke: 1.6pt)
  if shaded {
    // 左下角点状阴影区域
    for i in range(18) {
      let x = cx - rx * 0.75 + calc.rem(i, 6) * rx * 0.18
      let y = cy + ry * 0.25 + calc.floor(i / 6) * ry * 0.12
      draw.circle(P(x, y), radius: 1.2 * u * 1cm, fill: black, stroke: none)
    }
  }
  draw.content(P(cx + rx * 0.05, cy - ry * 0.05), text(size: fs(22))[系统], anchor: "center")
}

#context canvas({
  // 白色满幅底板，固定 bbox
  draw.rect(P(0, 0), P(1340, 553), fill: white, stroke: none)

  // ---------- a) 一般情形 ----------
  // 公式：Q = Wk + dU/dt
  draw.content(P(250, 185), text(size: fs(28))[$Q = W_k + (dif U) / (dif t)$], anchor: "center")
  // 系统云团
  blob(250, 370, 135, 75, shaded: true)
  // 热量输入箭头 Q
  draw.content(P(70, 305), text(size: fs(28))[$Q$], anchor: "center")
  draw.line(P(95, 325), P(200, 370), stroke: 1.8pt)
  draw.line(P(200, 370), P(186, 356), stroke: 1.8pt)
  draw.line(P(200, 370), P(183, 372), stroke: 1.8pt)
  // 输出功 Wk 箭头
  draw.line(P(285, 385), P(355, 410), stroke: 1.8pt)
  draw.line(P(355, 410), P(340, 393), stroke: 1.8pt)
  draw.line(P(355, 410), P(339, 411), stroke: 1.8pt)
  draw.content(P(385, 402), text(size: fs(28))[$W_k$], anchor: "center")
  // 子图题
  draw.content(P(250, 505), text(size: fs(21))[a) 一般情形], anchor: "center")

  // ---------- b) 无做功传递 ----------
  // 公式：Q = dU/dt
  draw.content(P(900, 175), text(size: fs(28))[$Q = (dif U) / (dif t)$], anchor: "center")
  blob(900, 360, 130, 72, shaded: true)
  // 热量输入箭头 Q
  draw.content(P(720, 290), text(size: fs(28))[$Q$], anchor: "center")
  draw.line(P(745, 315), P(850, 370), stroke: 1.8pt)
  draw.line(P(850, 370), P(836, 356), stroke: 1.8pt)
  draw.line(P(850, 370), P(833, 372), stroke: 1.8pt)
  draw.content(P(900, 505), text(size: fs(21))[b) 无做功传递], anchor: "center")
})
