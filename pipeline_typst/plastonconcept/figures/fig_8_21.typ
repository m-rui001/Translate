// =====================================================================
// 图 8.21 —— 三种晶粒尺寸下的 P/h–h 曲线与弹塑性斜率转折（a–c）
// 原图：figures/fig_8_21.png（670×1514）
// 灰空点：实测曲线；蓝段：阶段 I 斜率；绿段：塑性阶段斜率；箭头标 P_t。
// 晶粒尺寸分别为 1.55 µm、2.76 µm、5.38 µm。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_p2r2.typ": p2-kit

#let W = 670
#let H = 1514
#let wcm = 10.5
#let (u, P, ln, rect, circ, ell, txt, arrow, marker, err) = p2-kit(W, H, wcm: wcm)

#let px(v) = 135 + v / 70 * 502
#let cblue = rgb("#2b3aa0")
#let cgreen = rgb("#1c7c22")

// 各面板：上/下边界 y 与数据
#let panels = (
  (
    top: 56, bot: 434, load: 19, n: 25, lab: "629", gs: "1.55", s1: "0.173", s2: "0.200",
    pt: (37.0, 14.8), a1: (5.5, 9.2), a2: (37.5, 14.8), green: (38.5, 14.9),
    pts: ((0.5, 2.2), (1.5, 3.6), (2.5, 4.6), (3.5, 5.6), (4.5, 6.4), (5.5, 7.1), (6.5, 7.9), (7.5, 8.5), (9, 9.0), (12, 9.7), (16, 10.3), (20, 11.0), (25, 11.7), (30, 12.5), (34, 13.2), (36.5, 13.8), (38.5, 14.9), (42, 15.3), (46, 16.0), (50, 16.6), (54, 17.1), (57, 17.5)),
  ),
  (
    top: 542, bot: 917, load: 19, n: 25, lab: "242", gs: "2.76", s1: "0.068", s2: "0.135",
    pt: (22.0, 11.3), a1: (12.5, 10.8), a2: (25.0, 11.6), green: (26.0, 11.5),
    pts: ((0.5, 4.5), (1.2, 6.8), (2, 8.0), (3, 9.0), (4.5, 9.8), (6, 10.3), (8, 10.6), (10, 10.8), (13, 11.0), (16, 11.2), (20, 11.2), (22.5, 11.3), (25, 11.7), (30, 12.5), (36, 13.5), (42, 14.3), (48, 15.0), (54, 15.6), (60, 16.2), (63, 16.4)),
  ),
  (
    top: 1018, bot: 1380, load: 19, n: 25, lab: "189", gs: "5.38", s1: "0.039", s2: "0.122",
    pt: (21.5, 13.5), a1: (12.3, 13.0), a2: (21.5, 13.5), green: (23.0, 13.5),
    pts: ((0.3, 2.5), (1, 5.0), (2, 6.5), (3.2, 7.8), (4.5, 8.8), (6, 9.9), (7.5, 10.7), (8.7, 10.9), (12.3, 13.0), (15, 13.2), (18, 13.3), (21.5, 13.5), (25, 13.9), (30, 14.8), (36, 15.6), (42, 16.4), (48, 17.2), (54, 18.0), (58, 18.4), (62, 18.8)),
  ),
)

// 沿实测曲线加密灰色空点（原图约每 0.5 nm 一个数据点）
#let dense(pts, step: 0.5) = {
  let out = ()
  for i in range(0, pts.len() - 1) {
    let (x0, y0) = pts.at(i)
    let (x1, y1) = pts.at(i + 1)
    let n = calc.max(1, int(calc.ceil((x1 - x0) / step)))
    for j in range(0, n) {
      out.push((x0 + (x1 - x0) * j / n, y0 + (y1 - y0) * j / n))
    }
  }
  out.push(pts.last())
  out
}

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 12pt, lang: "en")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let tags = ("(a)", "(b)", "(c)")
  for idx in range(0, 3) {
    let pn = panels.at(idx)
    let top = pn.top
    let bot = pn.bot
    let py(v) = bot - v / 20 * (bot - top)

    // 面板编号
    txt(28, top - 18, tags.at(idx), size: 14pt)

    // 坐标框与刻度
    rect(135, top, 637, bot, stroke: black + 1.3pt)
    for i in range(0, 8) {
      draw.line(P(px(i * 10), bot), P(px(i * 10), bot - 8), stroke: black + 1.1pt)
      txt(px(i * 10), bot + 18, str(i * 10), size: 12pt)
    }
    for i in range(0, 5) {
      draw.line(P(135, py(i * 5)), P(135 + 8, py(i * 5)), stroke: black + 1.1pt)
      txt(126, py(i * 5), str(i * 5), size: 12pt, anchor: "east")
    }
    txt(38, (top + bot) / 2, [P/h, µN/nm], size: 13.5pt, rot: -90deg)
    txt(385, bot + 55, [压入深度，$h$/nm], size: 13.5pt)

    // 实测曲线（灰色密集空点 + 黑线）
    for p in dense(pn.pts) {
      circ(px(p.at(0)), py(p.at(1)), 2.8, fill: white, stroke: rgb("#888888") + 0.8pt)
    }
    ln(pn.pts.map(p => (px(p.at(0)), py(p.at(1)))), stroke: black + 1.6pt)

    // 蓝色 / 绿色斜率线段
    draw.line(P(px(pn.a1.at(0)), py(pn.a1.at(1))), P(px(pn.a2.at(0)), py(pn.a2.at(1))), stroke: cblue + 3.6pt)
    draw.line(P(px(pn.green.at(0)), py(pn.green.at(1))), P(px(pn.pts.last().at(0)), py(pn.pts.last().at(1))), stroke: cgreen + 3.6pt)

    // Pt 箭头与标注
    let (ptx, pty) = pn.pt
    txt(px(ptx - 1.5), py(18.7), [$P_t =$ #pn.lab µN], size: 14pt)
    arrow((px(ptx), py(17.4)), (px(ptx), py(pty + 0.55)), stroke: black + 1.4pt, head: 10, wing: 4.5)
    // 斜率标注（下移避让曲线并加白色光晕）
    txt(px(28), py(8.6), [斜率：#pn.s1], size: 12.5pt, halo: 0.05)
    txt(px(55), py(11.8), [斜率：#pn.s2], size: 12.5pt, halo: 0.05)
    // 晶粒尺寸
    txt(px(51.5), py(2.2), [晶粒尺寸：#pn.gs µm], size: 11.5pt)
  }
})
