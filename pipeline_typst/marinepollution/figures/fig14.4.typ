// =====================================================================
// 图 14.4 —— 污染物与气候变化的潜在交互影响
// 原图：figures/fig14.4.jpg（597×933 px，书内中文版）
// 气候变化（蓝）与污染物（橙）→ 经由温度、pH、盐度 → 生物影响 →
// 加和/协同或拮抗互动 → 气候主导效应（蓝）/ 以污染物为主的化学效应（橙）。
// 全部用 CeTZ 手绘，坐标取原图像素（左上原点、y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 11
#let px-w = 597
#let px-h = 933
#let u = W / px-w
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: px-h * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let c-blue = rgb("#9bbce0")
#let c-orange = rgb("#f2b48a")
#let c-green = rgb("#9cc48f")
#let c-ink = rgb("#1b1b1b")

// 圆角矩形
#let rbox(x1, y1, x2, y2, fill: white, r: 18, stroke: c-ink, sw: 1.6pt, dash: none) = {
  let pts = ()
  let corners = (
    (x2 - r, y1 + r, -90deg, 0deg), (x2 - r, y2 - r, 0deg, 90deg),
    (x1 + r, y2 - r, 90deg, 180deg), (x1 + r, y1 + r, 180deg, 270deg),
  )
  for c in corners {
    for k in range(5) {
      let a = c.at(2) + (c.at(3) - c.at(2)) * k / 4
      pts.push(P(c.at(0) + r * calc.cos(a), c.at(1) + r * calc.sin(a)))
    }
  }
  draw.line(..pts, close: true, fill: fill, stroke: (paint: stroke, thickness: sw, dash: dash))
}
#let tcblock(cx, y0, lines, dy: 28, sz: 11pt) = {
  for i in range(lines.len()) {
    draw.content(P(cx, y0 + i * dy), anchor: "center",
      text(size: sz, fill: c-ink, lines.at(i)))
  }
}
#let arrow(pts) = draw.line(..pts.map(p => P(p.at(0), p.at(1))),
  stroke: (paint: rgb("#111111"), thickness: 2.6pt), mark: (end: "stealth"))

#context canvas({
  draw.rect(P(0, 0), P(px-w, px-h), fill: white, stroke: none)

  // ---------- 顶部两个框 ----------
  rbox(14, 14, 180, 180, fill: c-blue, r: 20)
  tcblock(97, 78, ([气候], [改变]), dy: 34, sz: 13pt)
  rbox(392, 8, 580, 180, fill: c-orange, r: 20)
  tcblock(486, 96, ([污染物],), sz: 13pt)

  // ---------- 变化素虚线框 ----------
  rbox(196, 214, 400, 334, fill: white, r: 6, dash: (5pt, 4pt), sw: 1.4pt)
  tcblock(298, 248, ([经由变化素], [温度、pH、], [盐度]), dy: 27, sz: 13pt)

  // ---------- 生物影响（绿框） ----------
  rbox(190, 370, 400, 570, fill: c-green, r: 22)
  tcblock(295, 410, ([生物影响], [一个生态系统，], [人口或], [个体生物群]), dy: 33, sz: 12.5pt)

  // ---------- 互动虚线框 ----------
  rbox(190, 634, 400, 748, fill: white, r: 6, dash: (5pt, 4pt), sw: 1.4pt)
  tcblock(295, 666, ([加和], [协同或], [拮抗], [互动效果]), dy: 22, sz: 11.5pt)

  // ---------- 底部两个框 ----------
  rbox(6, 780, 286, 928, fill: c-blue, r: 20)
  tcblock(146, 808, ([气候主导效应], [例如气候变化], [变量导致增加], [污染物暴露者], [增强敏感性], [化学毒性]), dy: 21, sz: 9.5pt)
  rbox(310, 780, 590, 928, fill: c-orange, r: 20)
  tcblock(450, 818, ([以污染物为主], [化学效应], [暴露导致], [气候增加], [改变敏感性]), dy: 22, sz: 10.5pt)

  // ---------- 箭头 ----------
  arrow(((105, 162), (192, 238)))
  arrow(((488, 150), (400, 238)))
  arrow(((298, 334), (298, 370)))
  arrow(((298, 570), (298, 634)))
  arrow(((246, 748), (146, 780)))
  arrow(((344, 748), (446, 780)))
})
