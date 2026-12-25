// =====================================================================
// 图 2.15 —— 通电电阻棒的辐射与对流并行散热及其热阻网络
// 原图：figures/fig02-15.png（922×934 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let Hpx = 934
#let u = W / 922
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

// 锯齿电阻（水平）：x0..x1，中心 y
#let hres(x0, x1, y, amp: 16) = {
  let pts = ()
  for i in range(17) {
    let x = x0 + (x1 - x0) * i / 16
    let dy = if calc.rem(i, 2) == 1 { -amp } else { 0 }
    pts.push(P(x, y + dy))
  }
  draw.line(..pts, stroke: 2pt)
}

#context canvas({
  draw.rect(P(0, 0), P(922, 934), fill: white, stroke: none)

  // ---------- 上部：电阻棒与两根引线 ----------
  let cy = 110
  let rx0 = 230
  let rx1 = 490
  let ry = 46
  draw.line(P(rx0, cy - ry), P(rx1, cy - ry), stroke: 1.8pt)
  draw.line(P(rx0, cy + ry), P(rx1, cy + ry), stroke: 1.8pt)
  draw.arc(P(rx0, cy), radius: ry * u * 1cm, start: 90deg, stop: 270deg, stroke: 1.8pt)
  draw.arc(P(rx1, cy), radius: ry * u * 1cm, start: -90deg, stop: 90deg, stroke: 1.8pt)
  // 左引线
  draw.line(P(40, cy - 12), P(rx0, cy - 12), stroke: 2pt)
  draw.line(P(40, cy + 12), P(rx0, cy + 12), stroke: 2pt)
  // 右引线
  draw.line(P(rx1, cy - 12), P(880, cy - 12), stroke: 2pt)
  draw.line(P(rx1, cy + 12), P(880, cy + 12), stroke: 2pt)
  // 棒内斜线阴影
  for i in range(8) {
    draw.line(P(rx0 + 30 + i * 28, cy - 38), P(rx0 + 52 + i * 28, cy + 38), stroke: 1pt)
  }

  // 散热箭头（波浪线）
  draw.line(..(P(340, 170), P(360, 205), P(340, 235), P(370, 255)), curve: "catmull-rom", stroke: 1.8pt)
  draw.line(P(370, 255), P(352, 247), stroke: 1.8pt)
  draw.line(P(370, 255), P(362, 235), stroke: 1.8pt)
  draw.line(..(P(560, 170), P(580, 205), P(560, 235), P(600, 255)), curve: "catmull-rom", stroke: 1.8pt)
  draw.line(P(600, 255), P(582, 247), stroke: 1.8pt)
  draw.line(P(600, 255), P(592, 235), stroke: 1.8pt)
  draw.content(P(330, 310), text(size: fs(26))[$Q_("conv")$], anchor: "center")
  draw.content(P(650, 310), text(size: fs(26))[$Q_("rad")$], anchor: "center")

  // ---------- 下部：并联热阻网络 ----------
  let xL = 130
  let xR = 590
  let yT = 490
  let yB = 690
  let yM = 590
  // 主横线
  draw.line(P(xL, yM), P(190, yM), stroke: 2pt)
  draw.line(P(530, yM), P(xR, yM), stroke: 2pt)
  // 上下并联支路
  draw.line(P(190, yM), P(190, yT), stroke: 2pt)
  draw.line(P(530, yT), P(530, yM), stroke: 2pt)
  draw.line(P(190, yM), P(190, yB), stroke: 2pt)
  draw.line(P(530, yB), P(530, yM), stroke: 2pt)
  // 支路电阻
  draw.line(P(190, yT), P(250, yT), stroke: 2pt)
  hres(250, 430, yT)
  draw.line(P(430, yT), P(530, yT), stroke: 2pt)
  draw.line(P(190, yB), P(250, yB), stroke: 2pt)
  hres(250, 430, yB)
  draw.line(P(430, yB), P(530, yB), stroke: 2pt)
  // 端节点（小圆）
  draw.circle(P(50, yM), radius: 8 * u * 1cm, fill: white, stroke: 1.8pt)
  draw.line(P(50, yM), P(190, yM), stroke: 2pt)
  draw.circle(P(690, yM), radius: 8 * u * 1cm, fill: white, stroke: 1.8pt)
  draw.line(P(530, yM), P(690, yM), stroke: 2pt)
  // 端子文字
  draw.content(P(50, 455), text(size: fs(25))[$T_("resistor")$], anchor: "center")
  draw.line(P(50, 475), P(50, yM), stroke: 1.2pt)
  draw.content(P(760, 545), text(size: fs(25))[$T_("air")$], anchor: "center")
  draw.line(P(690, 545), P(690, yM), stroke: 1.2pt)

  // 电阻文字
  draw.content(P(340, 435), text(size: fs(25))[$R_("tconv") = 1 \/ (overline(h) A)$], anchor: "center")
  draw.content(P(340, 635), text(size: fs(25))[$R_("trad") = 1 \/ (h_("rad") A)$], anchor: "center")
  // 箭头 Qconv / Qrad（支路下方）
  draw.line(P(410, 680), P(560, 680), stroke: 1.8pt)
  draw.line(P(560, 680), P(538, 672), stroke: 1.8pt)
  draw.line(P(560, 680), P(538, 688), stroke: 1.8pt)
  draw.content(P(615, 680), text(size: fs(24))[$Q_("conv")$], anchor: "west")
  draw.content(P(615, 745), text(size: fs(24))[$Q_("rad")$], anchor: "west")
  draw.line(P(410, 745), P(560, 745), stroke: 1.8pt)
  draw.line(P(560, 745), P(538, 737), stroke: 1.8pt)
  draw.line(P(560, 745), P(538, 753), stroke: 1.8pt)
})
