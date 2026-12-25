// 原图：figures/ch17_09.png（675×421px）。时间网络动画电影截图：
// 白色画布上方为一圈红色“未来/候选”节点弧（半径约 205px），中部偏下为当前活跃星形团簇
// （黑色中心节点 + ~25 个红色卫星节点与放射箭头），下方为时间滑块（0–70）与播放控制条。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_la_vec.typ": *

#let W = 675
#let H = 421
#let u = 13.0 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: 13cm, height: 13 * 421 / 675 * 1cm, margin: 0pt, fill: white)

#let REDN = rgb("#e8503a")
#let DARKRED = rgb("#b83626")
#let GRAY = rgb("#c8c8c8")

#context canvas({
  BG(P, W, H)
  // 上方大圆弧上的红色节点（22 个，沿 160°→20° 等角排列）
  let cx = 337
  let cy = 220
  let r = 205
  for k in range(22) {
    let ang = 160 - k * (140 / 21)
    let x = cx + r * calc.cos(ang * 1deg)
    let y = cy - r * calc.sin(ang * 1deg)
    draw.circle(P(x, y), radius: 5.2 * u * 1cm, fill: REDN, stroke: 0.7pt + rgb("#4a1a12"))
  }
  // 中心星形团簇
  let hx = 332
  let hy = 202
  // 卫星节点围绕中心，半径 34–56px，角度按 25 个不等间隔分布（两层）
  let sat = ()
  for k in range(25) {
    let ang = k * 14.4 + 4
    let rr = if calc.rem(k, 3) == 0 { 40 } else if calc.rem(k, 3) == 1 { 50 } else { 56 }
    sat.push((hx + rr * calc.cos(ang * 1deg), hy - rr * calc.sin(ang * 1deg)))
  }
  // 额外两个明显的外侧偏移节点（原图左侧长枝）
  sat.push((254, 178))
  sat.push((272, 258))
  sat.push((310, 219))
  for (i, pt) in sat.enumerate() {
    let (x, y) = pt
    draw.line(P(hx, hy), P(x, y), stroke: 0.6pt + rgb("#3a3a3a"),
      mark: (end: "stealth", fill: rgb("#3a3a3a"), scale: 0.35))
    if i < 25 {
      draw.circle(P(x, y), radius: 4.6 * u * 1cm, fill: REDN, stroke: 0.6pt + rgb("#4a1a12"))
    }
  }
  // 两个外部节点也要画圆
  for pt in ((254, 178), (272, 258), (310, 219)) {
    draw.circle(P(pt.at(0), pt.at(1)), radius: 4.6 * u * 1cm, fill: REDN, stroke: 0.6pt + rgb("#4a1a12"))
  }
  // 中心黑色节点
  draw.circle(P(hx, hy), radius: 7.5 * u * 1cm, fill: rgb("#1a1a1a"), stroke: 1pt + rgb("#4a4a4a"))
  // 时间文字
  draw.content(P(334, 311), text(font: "Arial", size: 10.5pt, fill: rgb("#111111"))[t=0-1], padding: 0pt)
  // 底部时间滑块
  draw.rect(P(10, 339), P(520, 329), fill: rgb("#f4f4f4"), stroke: 0.6pt + rgb("#9a9a9a"), radius: 2 * u * 1cm)
  draw.rect(P(11, 338), P(17, 330), fill: rgb("#e0e0e0"), stroke: 0.5pt + rgb("#8a8a8a"), radius: 1 * u * 1cm)
  for k in range(0, 8) {
    let xx = 12 + k * 70
    draw.line(P(xx, 340), P(xx, 344), stroke: 0.7pt + rgb("#555555"))
    draw.content(P(xx, 353), text(font: "Arial", size: 8.8pt, fill: rgb("#111111"))[#(k * 10)], padding: 0pt)
  }
  // 右下角播放控制条（灰底按钮）
  draw.rect(P(535, 405), P(668, 371), fill: rgb("#c8c8c8"), stroke: 0.6pt + rgb("#999999"), radius: 4 * u * 1cm)
  let btn = (
    (548, "|<"), (565, "<"), (583, "||"), (602, ">"), (620, ">|"),
  )
  for (bx, sym) in btn {
    draw.content(P(bx, 388), text(font: "Arial", size: 10pt, fill: rgb("#111111"))[#sym], padding: 0pt)
  }
})
