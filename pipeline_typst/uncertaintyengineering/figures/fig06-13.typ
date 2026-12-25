// =====================================================================
// 图 6.13 —— 伺服偏心压力机闭环控制框图
// 原图：figures/fig06-13.png（1000×203）
// 说明：控制律 C(x, φ̂, e) → 驱动系统 g(φ̇, φ̇_ctrl) → 运动学 f(φ) → x；
//       φ̂ 分支反馈至控制律与驱动系统，x 负反馈至求和点。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1000
#let H = 203
#let wcm = 15.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black) = draw.content(
  P(x, y), text(size: size, fill: fill, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)
#let ln(a, b, t: 0.8pt) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, black))
#let arr(a, b, t: 0.8pt) = draw.line(
  P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, black),
  mark: (end: "stealth", fill: black, scale: 0.42),
)
#let blk(x0, y0, x1, y1, l1, l2) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: st(0.9pt, black))
  txt((x0 + x1) / 2, (y0 + y1) / 2 - 20, l1, size: 14pt)
  txt((x0 + x1) / 2, (y0 + y1) / 2 + 16, l2, size: 13pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 求和点
  draw.circle(P(88, 90), radius: 11 * u, fill: white, stroke: st(0.9pt, black))
  txt(82, 110, [-], size: 13pt)
  // 输入 x_des
  arr((8, 90), (76, 90))
  txt(36, 70, [$x_"des"$], size: 13pt)
  // e 标注
  txt(124, 56, [$e$], size: 13pt)
  arr((100, 90), (140, 90))
  // 控制律
  blk(140, 46, 330, 136, [控制律], [$C(x, phi hat, e)$])
  // φ̂_ctrl
  txt(374, 68, [$dot(phi)_"ctrl"$], size: 13pt)
  arr((330, 90), (414, 90))
  // 驱动系统
  blk(414, 46, 576, 136, [驱动系统], [$g(dot(phi), dot(phi)_"ctrl")$])
  // φ, φ̇
  txt(610, 70, [$phi, dot(phi)$], size: 13pt)
  arr((576, 90), (638, 90))
  // 运动学
  blk(638, 46, 794, 136, [运动学], [$f(phi)$])
  // 输出 x
  arr((794, 90), (910, 90))
  txt(868, 68, [$x$], size: 13pt)
  // φ̂ 分支点与反馈到控制律/驱动系统
  draw.circle(P(604, 90), radius: 3.5 * u, fill: black, stroke: none)
  ln((604, 90), (604, 170), t: 0.8pt)
  ln((604, 170), (272, 170), t: 0.8pt)
  arr((272, 170), (272, 138))
  txt(440, 158, [$phi hat$], size: 13pt)
  draw.circle(P(604, 170), radius: 3 * u, fill: black, stroke: none)
  ln((470, 170), (470, 194), t: 0.8pt)
  ln((470, 194), (478, 194), t: 0.8pt)
  arr((478, 194), (478, 138))
  // x 负反馈回到求和点
  draw.circle(P(874, 90), radius: 3.5 * u, fill: black, stroke: none)
  ln((874, 90), (874, 190), t: 0.8pt)
  ln((874, 190), (88, 190), t: 0.8pt)
  ln((88, 190), (88, 102), t: 0.8pt)
  arr((88, 102), (88, 104))
})
