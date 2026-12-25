// =====================================================================
// 图 5.10 —— 阿西亚布（Asiab）：公共结构的平面图与摄影测量模型
// 原图：figures/fig_5.10.jpg（820×757）
// 说明：上半部为发掘遗迹的摄影测量三维模型（用灰阶矢量色块示意坑壁、
//       坑底与凹坑，蓝点 = control point 控制点），附指北针与 1 m 比例尺；
//       下半部为平面图：倾斜的探方边框、带短齿的“Edge of structure”
//       （结构边缘）、若干坑（含“Pit containing boar remains”）、
//       右侧内插图（Bench 长凳与齿状边缘）、指北针与 0–5 m 比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 820
#let H = 757
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.4pt, lang: "zh", region: "cn")

#let ink = rgb("#1b1b1b")
#let blue = rgb("#2e8fd0")

// 指北针（大）
#let north(x, y, s: 1.0) = {
  draw.content(P(x, y - 30 * s), text(size: 9 * s)[N], anchor: "center")
  draw.line(P(x, y + 14 * s), P(x, y - 18 * s), stroke: (paint: ink, thickness: 1.6pt * s))
  draw.line(P(x, y - 28 * s), P(x - 5 * s, y - 8 * s), P(x + 5 * s, y - 8 * s), close: true, fill: ink, stroke: none)
}

// 带短齿的边界线（齿指向左侧/内侧）：沿给定折线逐段画小齿
#let toothed-edge(pts, tooth: 7, spacing: 15) = {
  let total = 0.0
  let segs = ()
  for i in range(pts.len() - 1) {
    let a = pts.at(i)
    let b = pts.at(i + 1)
    let dx = b.at(0) - a.at(0)
    let dy = b.at(1) - a.at(1)
    let l = calc.sqrt(dx * dx + dy * dy)
    segs.push((a, b, l, dx, dy, total))
    total += l
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: ink, thickness: 1.1pt))
  // 沿折线等距布置短齿（朝向路径右侧法向）
  let t = spacing * 0.5
  while t < total {
    for (a, b, l, dx, dy, acc) in segs {
      if t >= acc and t <= acc + l {
        let f = (t - acc) / l
        let px = a.at(0) + dx * f
        let py = a.at(1) + dy * f
        // 法向量（指向左上方 = 结构内部）
        let nx = dy / l
        let ny = -dx / l
        draw.line(P(px, py), P(px + nx * tooth, py + ny * tooth), stroke: (paint: ink, thickness: 0.8pt))
      }
    }
    t += spacing
  }
}

// 不规则闭合坑（圆润多边形）
#let pit(cx, cy, rx, ry, seed: 1, fill: white, n: 14) = {
  let pts = ()
  for i in range(n) {
    let a = 2 * calc.pi * i / n
    let k = 0.88 + 0.12 * calc.sin(i * 1.7 + seed) + 0.06 * calc.cos(i * 2.9 + seed * 2)
    pts.push(P(cx + rx * k * calc.cos(a), cy + ry * k * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: (paint: ink, thickness: 1.0pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 上半部：摄影测量模型（灰阶示意） =================
  // 模型外轮廓（不规则四边形探方，中间有一道隔梁）
  let model-out = ((38, 112), (128, 26), (330, 56), (556, 14), (798, 74), (812, 160), (652, 218), (360, 240), (150, 216), (48, 170))
  draw.line(..model-out.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#e4e2dd"), stroke: (paint: ink, thickness: 0.8pt))
  // 右侧坑壁（深棕灰斜坡）
  draw.line(P(556, 14), P(798, 74), P(812, 160), P(652, 218), P(560, 190), P(548, 80), close: true, fill: rgb("#8b8378"), stroke: (paint: ink, thickness: 0.5pt))
  draw.line(P(560, 96), P(800, 132), P(652, 200), P(560, 176), close: true, fill: rgb("#a9a39a"), stroke: none)
  // 左侧坑底（浅灰）
  draw.line(P(52, 116), P(128, 34), P(328, 60), P(322, 226), P(150, 208), P(58, 166), close: true, fill: rgb("#b8b4ac"), stroke: (paint: ink, thickness: 0.5pt))
  // 中部坑底（中灰，起伏地面）
  draw.line(P(330, 62), P(552, 26), P(556, 188), P(358, 232), P(334, 226), close: true, fill: rgb("#c9c6bf"), stroke: (paint: ink, thickness: 0.5pt))
  // 坑底凹坑与起伏（深灰色块）
  let hollows = (
    (390, 96, 40, 18), (430, 118, 30, 14), (500, 138, 28, 12), (470, 96, 22, 9),
    (380, 160, 30, 14), (430, 190, 26, 12), (520, 176, 22, 10), (600, 110, 36, 12),
    (680, 150, 40, 16), (620, 176, 30, 12), (730, 130, 26, 10), (300, 120, 36, 16),
    (250, 150, 34, 16), (200, 90, 30, 12), (150, 140, 28, 12), (320, 180, 30, 12),
  )
  for (i, h) in hollows.enumerate() {
    draw.circle(P(h.at(0), h.at(1)), radius: 1 * u, fill: none, stroke: none)
    // 用椭圆多边形表示凹坑
    let pts = ()
    for j in range(12) {
      let a = 2 * calc.pi * j / 12
      pts.push(P(h.at(0) + h.at(2) * calc.cos(a), h.at(1) + h.at(3) * calc.sin(a)))
    }
    draw.line(..pts, close: true, fill: rgb("#8e8a82"), stroke: (paint: rgb("#6b675f"), thickness: 0.4pt))
    let pts2 = ()
    for j in range(12) {
      let a = 2 * calc.pi * j / 12
      pts2.push(P(h.at(0) - 2 + h.at(2) * 0.55 * calc.cos(a), h.at(1) - 2 + h.at(3) * 0.5 * calc.sin(a)))
    }
    draw.line(..pts2, close: true, fill: rgb("#6f6b63"), stroke: none)
  }
  // 剖面白色断面（前缘与左缘的白色剖切面）
  draw.line(P(48, 112), P(150, 150), P(370, 170), P(556, 150), P(560, 160), P(370, 186), P(150, 166), P(46, 126), close: true, fill: rgb("#f2f1ed"), stroke: (paint: ink, thickness: 0.5pt))
  draw.line(P(128, 28), P(330, 56), P(330, 66), P(128, 40), close: true, fill: rgb("#f2f1ed"), stroke: (paint: ink, thickness: 0.5pt))
  // 控制点（蓝色小点）
  let cps = (
    (70, 100), (120, 48), (200, 66), (280, 70), (340, 80), (420, 52), (500, 40),
    (580, 44), (660, 58), (740, 78), (790, 110), (80, 138), (160, 152), (240, 160),
    (330, 176), (420, 190), (510, 198), (600, 188), (690, 196), (780, 164),
    (50, 152), (130, 190), (220, 204), (300, 214), (560, 92), (640, 96),
  )
  for (cx, cy) in cps {
    draw.circle(P(cx, cy), radius: 2.0 * u, fill: blue, stroke: none)
  }
  // 模型旁指北针（斜向箭头）+ N
  draw.content(P(18, 150), text(size: 10pt)[N], anchor: "center")
  draw.line(P(32, 132), P(44, 112), stroke: (paint: ink, thickness: 1.4pt))
  draw.line(P(44, 112), P(38, 116), P(44, 121), close: true, fill: ink, stroke: none)

  // 1m 比例尺与图例（右上）
  draw.line(P(672, 214), P(702, 214), stroke: (paint: ink, thickness: 1.0pt))
  draw.content(P(687, 206), text(size: 8.6pt)[1m], anchor: "center")
  draw.circle(P(648, 232), radius: 2.2 * u, fill: blue, stroke: none)
  draw.content(P(656, 232), text(size: 7.4pt)[控制点], anchor: "west")

  // ================= 下半部：平面图（外框） =================
  draw.rect(P(8, 274), P(812, 750), fill: none, stroke: (paint: ink, thickness: 1.0pt))

  // 探方倾斜边框
  let trench = ((132, 356), (512, 286), (598, 552), (208, 648))
  draw.line(..trench.map(p => P(p.at(0), p.at(1))), close: true, fill: none, stroke: (paint: rgb("#555555"), thickness: 0.8pt))

  // 结构边缘（带齿曲线，从左上一路弯到右下）
  let edge = ((190, 358), (198, 408), (212, 450), (238, 492), (272, 524), (316, 552), (364, 572), (414, 584), (464, 588), (510, 586), (548, 576), (576, 556))
  toothed-edge(edge, tooth: 9, spacing: 16)
  // 结构内部第二条短边（左上角）
  draw.line(P(196, 360), P(194, 404), stroke: (paint: ink, thickness: 1.0pt))
  // 结构右上方边界（无齿，细线）
  draw.line(P(576, 556), P(548, 500), P(520, 450), P(500, 400), P(490, 360), stroke: (paint: rgb("#555555"), thickness: 0.6pt))

  // 坑（平面）
  pit(324, 300, 14, 10, seed: 2)                          // 顶部小坑
  pit(440, 360, 38, 48, seed: 4)                          // 含野猪遗存的大坑
  pit(290, 428, 6, 6, seed: 6)
  pit(302, 446, 5, 5, seed: 8)
  pit(330, 442, 5, 5, seed: 10)
  pit(308, 462, 5, 5, seed: 12)
  pit(372, 418, 16, 16, seed: 14)
  pit(380, 398, 7, 7, seed: 16)
  pit(482, 404, 13, 13, seed: 18)
  pit(470, 492, 40, 30, seed: 20)

  // 文字标注
  draw.content(P(300, 340), text(size: 9.6pt)[含野猪遗存坑], anchor: "center")
  draw.content(P(300, 354), text(size: 9.6pt)[野猪遗存], anchor: "center")
  draw.content(P(160, 584), text(size: 9.6pt)[结构边缘], anchor: "west")

  // 左侧指北针
  draw.content(P(46, 304), text(size: 9pt)[N], anchor: "center")
  draw.line(P(46, 350), P(46, 320), stroke: (paint: ink, thickness: 2.2pt))
  draw.line(P(46, 312), P(38, 334), P(54, 334), close: true, fill: ink, stroke: none)

  // ================= 右侧内插图：Bench =================
  draw.rect(P(600, 282), P(812, 526), fill: white, stroke: (paint: ink, thickness: 1.0pt))
  // 内插图左缘（带齿）
  let inset-edge = ((604, 330), (600, 420), (604, 470), (616, 502), (640, 514), (672, 522), (700, 520), (728, 500), (748, 462), (762, 420), (770, 372), (770, 300))
  toothed-edge(inset-edge, tooth: 8, spacing: 15)
  // 长凳（灰色色块）
  draw.line(P(688, 352), P(712, 350), P(720, 372), P(716, 396), P(700, 430), P(680, 452), P(660, 462), P(650, 452), P(664, 428), P(684, 398), P(692, 372), close: true, fill: rgb("#8f8f8f"), stroke: (paint: ink, thickness: 0.5pt))
  draw.line(P(612, 480), P(642, 462), P(660, 466), P(662, 480), P(640, 492), P(618, 500), close: true, fill: rgb("#8f8f8f"), stroke: (paint: ink, thickness: 0.5pt))
  draw.line(P(670, 318), P(690, 310), P(704, 320), P(702, 336), P(686, 342), P(672, 334), close: true, fill: rgb("#8f8f8f"), stroke: (paint: ink, thickness: 0.5pt))
  // 内插图顶部小灰块
  draw.line(P(694, 298), P(710, 294), P(716, 304), P(706, 312), P(694, 308), close: true, fill: rgb("#8f8f8f"), stroke: none)
  // Bench 标签（倾斜）
  draw.content(P(656, 414), rotate(-58deg, reflow: true, text(size: 9.5pt)[台]), anchor: "center")

  // ================= 底部比例尺 =================
  draw.line(P(452, 722), P(712, 722), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(452, 716), P(452, 726), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(712, 716), P(712, 726), stroke: (paint: ink, thickness: 1.0pt))
  draw.content(P(446, 708), text(size: 9pt)[0], anchor: "center")
  draw.content(P(716, 708), text(size: 9pt)[5m], anchor: "center")
})
