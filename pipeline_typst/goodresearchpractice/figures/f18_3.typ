// 图 18.3  以“情感联系至关重要”为核心、与质量标准相关的情绪联结要素示意
#set page(width: 14cm, height: 9.25cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let PXW = 1401
#let PXH = 926
#let u = W / PXW
#let P(x, y) = (x * u, -y * u)
#let fs(px) = px * u * 28.3465 * 1pt

#let c-navy = rgb(32, 58, 130)
#let c-green = rgb(98, 186, 96)
#let c-bg = rgb(236, 236, 236)

// 平顶（左右尖）六边形：中心 + 半径
#let hex(cx, cy, r, fill, lines, sz: 33) = {
  let pts = ()
  for k in range(6) {
    let a = k * 60deg
    pts.push(P(cx + r * calc.cos(a), cy + r * calc.sin(a) * 0.88))
  }
  draw.line(..pts, close: true, fill: fill, stroke: none)
  draw.content(P(cx, cy), text(size: fs(sz), fill: white, weight: "regular", lines))
}

#context canvas({
  import draw: *
  rect(P(0, 0), P(PXW, PXH), fill: white, stroke: none)

  // 背景面板与蓝色圆角边框
  rect(P(196, 4), P(1004, 898), fill: c-bg, stroke: none, radius: 0.12)
  rect(P(206, 18), P(994, 884), fill: rgb(242, 242, 242), stroke: none, radius: 0.1)
  rect(P(190, 0), P(1010, 900), fill: none, stroke: (paint: rgb(55, 92, 160), thickness: 1.8pt), radius: 0.12)

  // 灰色连接带（中心向六个外侧要素）
  let ring = (
    (528, 185, 125, "领导层\n重视"),
    (276, 388, 128, "互动式\n培训\n课程"),
    (760, 388, 130, "科学家\n为科学家\n创建的\n解决方案"),
    (268, 590, 122, "良好实践\n反馈"),
    (742, 588, 128, "表彰与\n奖励"),
    (528, 748, 125, "发人深省\n的宣传活动"),
  )
  for (x, y, r, s) in ring {
    // 灰色连接带：从中心六边形边缘到外侧六边形中心
    draw.line(P(528, 555), P(x, y), stroke: (paint: rgb(200, 200, 200), thickness: 26 * u * 28.3465 * 1pt), line-cap: "round")
  }

  // 中心绿色六边形
  hex(528, 555, 135, c-green, "情感联系\n至关重要", sz: 40)

  // 六个深蓝六边形
  for (x, y, r, s) in ring {
    hex(x, y, r, c-navy, s, sz: 33)
  }
})
