// =====================================================================
// 图 5.12 —— 位错偶极（Dipole）与四极（Quadrupole）构型示意
// 原图：figures/fig_5_12.png（799×227 px）
// 左：Dipole —— 矩形内分 2×2 四个区域，每区一对符号 ⊥ / ⊤；
// 右：Quadrupole —— 斜平行四边形内分成 2×2 四个平行四边区域，符号排布同上。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 799
#let H = 227
#let wcm = 14.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "en")

#let pink = rgb("#f2b3b3")
#let ink = rgb("#333333")

// 位错符号：kind = "bot"（⊥，横杠在下）或 "top"（⊤，横杠在上）
#let disl(x, y, kind) = {
  let hw = 8.0
  let vh = 5.0
  if kind == "bot" {
    // 横杠在 y+vh，竖杠从横杠中心向上延伸
    draw.line(P(x - hw, y + vh), P(x + hw, y + vh), stroke: ink + 1.6pt)
    draw.line(P(x, y + vh), P(x, y + vh - 9.5), stroke: ink + 1.6pt)
  } else {
    // 横杠在 y-vh，竖杠从横杠中心向下延伸
    draw.line(P(x - hw, y - vh), P(x + hw, y - vh), stroke: ink + 1.6pt)
    draw.line(P(x, y - vh), P(x, y - vh + 9.5), stroke: ink + 1.6pt)
  }
}

#context canvas({
  // 白色满幅底板固定 bbox
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：Dipole =================
  draw.content(P(4, 12), text(size: 12pt)[偶极], anchor: "north-west")
  // 外框与 2×2 分隔
  draw.rect(P(11, 57), P(306, 212), fill: pink, stroke: ink + 1.2pt)
  draw.line(P(159, 57), P(159, 212), stroke: ink + 1.2pt)
  draw.line(P(11, 135), P(306, 135), stroke: ink + 1.2pt)
  // 四个区域内的符号：左 ⊥、右 ⊤
  disl(55, 96, "bot")
  disl(123, 96, "top")
  disl(197, 96, "bot")
  disl(265, 96, "top")
  disl(55, 176, "bot")
  disl(123, 176, "top")
  disl(197, 176, "bot")
  disl(265, 176, "top")

  // ================= 右：Quadrupole =================
  draw.content(P(334, 12), text(size: 12pt)[四极], anchor: "north-west")
  // 平行四边形（上边 y=57，下边 y=212，倾斜量 74 px）
  let tl = (419, 57)
  let tr = (780, 57)
  let br = (706, 212)
  let bl = (345, 212)
  draw.line(P(tl.at(0), tl.at(1)), P(tr.at(0), tr.at(1)), P(br.at(0), br.at(1)), P(bl.at(0), bl.at(1)),
    close: true, fill: pink, stroke: ink + 1.2pt)
  // 中间横线（水平 y=135，左端 x=381，右端 x=741）
  draw.line(P(381, 135), P(741, 135), stroke: ink + 1.2pt)
  // 中间斜线（与左右斜边平行：上端 (631,57)，下端 (557,212)）
  draw.line(P(631, 57), P(557, 212), stroke: ink + 1.2pt)
  // 符号位置（按原图量取）
  disl(488, 93, "bot")
  disl(563, 92, "top")
  disl(637, 93, "bot")
  disl(711, 92, "top")
  disl(414, 173, "bot")
  disl(489, 172, "top")
  disl(563, 172, "bot")
  disl(637, 172, "top")
})
