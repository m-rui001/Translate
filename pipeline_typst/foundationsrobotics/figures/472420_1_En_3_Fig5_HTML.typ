// ---------------------------------------------------------------------
// 图 3.5  接触点图（Contact point map）
// 原图：472420_1_En_3_Fig5_HTML.png（1358×315）
// 结构：上方 5 个彩色阶段箭头（Stages），下方对应触点圆点与旋转标签
// ---------------------------------------------------------------------
#import "_kit.typ": *

#let W = 1358
#let H = 315
#let c-green = rgb("#00a878")
#let c-cyan = rgb("#2bb5e0")
#let c-purple = rgb("#7e6bb0")
#let c-red = rgb("#ef5b3f")
#let c-orange = rgb("#f5a04a")

#fig(W, H, wcm: 15, h => {
  let (P, ln, pl, txt, circle) = (h.P, h.ln, h.pl, h.txt, h.circle)
  // ---- Stages 标题 ----
  txt(12, 18, [阶段], size: 9.5pt, anchor: "west", weight: "bold")

  // ---- 5 个燕尾箭头阶段 ----
  let stages = (
    (0, 322, c-green, "Awareness"),
    (322, 643, c-cyan, "Sign-up"),
    (643, 960, c-purple, "Transportation"),
    (960, 1277, c-red, "Event"),
    (1277, 1358, c-orange, "Exit"),
  )
  let y0 = 34
  let y1 = 108
  let notch = 30
  for (i, s) in stages.enumerate() {
    let (x0, x1, col, name) = s
    if i == 0 {
      pl(((x0, y0), (x1, y0), (x1 - notch, (y0 + y1) / 2), (x1, y1), (x0, y1)),
        fill: col, stroke: none, close: true)
    } else if i == 4 {
      pl(((x0, y0), (x1, y0), (x1, y1), (x0, y1), (x0 - notch, (y0 + y1) / 2)),
        fill: col, stroke: none, close: true)
    } else {
      pl(((x0, y0), (x1, y0), (x1 - notch, (y0 + y1) / 2), (x1, y1), (x0, y1), (x0 - notch, (y0 + y1) / 2)),
        fill: col, stroke: none, close: true)
    }
    txt((x0 + x1) / 2 - 5, (y0 + y1) / 2, name, size: 8pt, fill: white, weight: "bold")
  }

  // ---- Touchpoints 标题与基线 ----
  txt(12, 150, [接触点], size: 9.5pt, anchor: "west", weight: "bold")
  let base-y = 286
  ln((8, base-y), (1350, base-y), stroke: st(rgb("#c9c9c9"), 1pt))
  circle(1348, base-y, 3.5, fill: rgb("#c9c9c9"))

  // ---- 触点圆点：x 坐标、颜色、旋转标签 ----
  let dots = (
    (60, c-green, "GX app"),
    (134, c-green, "Notice board"),
    (210, c-green, "Community\ncentre program"),
    (292, c-green, "Facebook groups"),
    (374, c-cyan, "GX app"),
    (438, c-cyan, "Community\ncentre sign-up"),
    (516, c-cyan, "Eventbrite event\npage"),
    (684, c-purple, "Bus driver and\nbus"),
    (806, c-red, "Facilitator"),
    (860, c-red, "Equipment"),
    (930, c-red, "Intergenerational\nactivities"),
    (1000, c-red, "Food trucks"),
    (1060, c-red, "Amenities"),
    (1182, c-orange, "Bus driver and\nbus"),
  )
  for (x, col, label) in dots {
    circle(x, base-y + 8, 15, fill: col)
    // 旋转 -45° 的触点标签
    let rows = label.split("\n")
    let c = rotate(-45deg, reflow: true, text(size: 6.5pt, fill: ink, rows.join(linebreak())))
    draw.content(P(x + 4, base-y - 34), anchor: "south-west", c)
  }
})
