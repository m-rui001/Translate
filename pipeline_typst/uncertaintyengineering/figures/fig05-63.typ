// =====================================================================
// 图 5.63 —— 含半主动导向元件/附加载荷路径的柔顺承载机构剖视示意
// 原图：figures/fig05-63.png（987×529）
// 说明：机构总成以线框与浅灰块示意；虚线粗黑为附加载荷路径，实线为原载荷路径；
//       左右支承、质量块、导向元件、弹簧阻尼与坐标轴按原图标注。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 987
#let H = 529
#let wcm = 15.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal", rot: 0deg) = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn", rotate(rot, reflow: true)[#s]), anchor: anchor, padding: 0pt,
)
#let ln(a, b, t: 0.8pt, paint: black) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, paint))
#let leader(x0, y0, x1, y1) = ln((x0, y0), (x1, y1), t: 0.5pt)
// 带中心孔的圆盘（支座/支承）
#let support(cx, cy, rx, ry) = {
  draw.circle(P(cx, cy), radius: (rx * u, ry * u), fill: rgb("#f6f6f6"), stroke: st(0.7pt, rgb("#777777")))
  draw.circle(P(cx, cy), radius: (rx * 0.55 * u, ry * 0.55 * u), fill: white, stroke: st(0.6pt, rgb("#777777")))
  draw.circle(P(cx, cy), radius: (rx * 0.16 * u, ry * 0.16 * u), fill: rgb("#999999"), stroke: none)
}
// 斜置圆柱（导向元件）
#let cyl(a, b, w: 18) = {
  draw.line(P(..a), P(..b), stroke: st(w, rgb("#d8d8d8")))
  draw.line(P(..a), P(..b), stroke: st(0.7pt, rgb("#888888")))
  draw.circle(P(..a), radius: (w / 2) * u, fill: rgb("#e8e8e8"), stroke: st(0.6pt, rgb("#888888")))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 中央竖直载荷轴与质量块 ----------
  // 顶部丝杠/加载杆
  draw.rect(P(468, 14), P(498, 84), fill: rgb("#dedede"), stroke: st(0.6pt, rgb("#888888")))
  draw.rect(P(482, 14), P(486, 84), fill: rgb("#a8a8a8"), stroke: none)
  draw.rect(P(452, 84), P(514, 104), fill: rgb("#e8e8e8"), stroke: st(0.6pt, rgb("#888888")))
  // 载荷块 load
  draw.rect(P(444, 104), P(522, 170), fill: rgb("#f4f4f4"), stroke: st(0.8pt, rgb("#777777")))
  draw.rect(P(452, 112), P(514, 162), fill: rgb("#e2e2e2"), stroke: st(0.6pt, rgb("#888888")))
  // 质量块 mass（横向块）
  draw.rect(P(428, 196), P(548, 240), fill: rgb("#ececec"), stroke: st(0.8pt, rgb("#777777")))
  draw.rect(P(458, 190), P(518, 196), fill: rgb("#d4d4d4"), stroke: st(0.6pt, rgb("#888888")))
  // 中心竖杆（弹簧阻尼/导向）
  draw.rect(P(476, 240), P(500, 300), fill: rgb("#dcdcdc"), stroke: st(0.6pt, rgb("#888888")))
  draw.rect(P(480, 300), P(496, 360), fill: rgb("#c4c4c4"), stroke: st(0.6pt, rgb("#888888")))
  // 弹簧符号（两侧）
  for cx in (466, 510) {
    let pts = ()
    for i in range(7) {
      pts.push(P(cx + (if calc.rem(i, 2) == 0 { -8 } else { 8 }), 252 + i * 7))
    }
    draw.line(..pts, stroke: st(0.6pt, rgb("#555555")))
  }
  draw.rect(P(440, 300), P(536, 322), fill: rgb("#f0f0f0"), stroke: st(0.7pt, rgb("#888888")))

  // ---------- 梁/导向机构（斜撑 + 横梁）----------
  // 横梁（上部）
  draw.line(P(210, 248), P(440, 208), stroke: st(7pt, rgb("#dcdcdc")))
  draw.line(P(440, 208), P(560, 208), stroke: st(7pt, rgb("#dcdcdc")))
  draw.line(P(560, 208), P(786, 248), stroke: st(7pt, rgb("#dcdcdc")))
  // 斜撑（左右对称）
  draw.line(P(170, 282), P(330, 232), stroke: st(6pt, rgb("#e2e2e2")))
  draw.line(P(826, 282), P(660, 232), stroke: st(6pt, rgb("#e2e2e2")))
  draw.line(P(124, 380), P(236, 286), stroke: st(6pt, rgb("#e4e4e4")))
  draw.line(P(868, 380), P(756, 286), stroke: st(6pt, rgb("#e4e4e4")))

  // 半主动导向元件（斜置圆柱）
  cyl((262, 252), (420, 214), w: 22)
  cyl((742, 252), (584, 214), w: 22)
  // 连接铰座（小圆）
  for (cx, cy) in ((262, 252), (420, 214), (584, 214), (742, 252)) {
    draw.circle(P(cx, cy), radius: 9 * u, fill: rgb("#cfcfcf"), stroke: st(0.7pt, rgb("#777777")))
  }

  // ---------- 左右导向轮/支座 ----------
  draw.circle(P(228, 310), radius: 32 * u, fill: rgb("#e2e2e2"), stroke: st(0.8pt, rgb("#888888")))
  draw.circle(P(228, 310), radius: 12 * u, fill: rgb("#f6f6f6"), stroke: st(0.6pt, rgb("#888888")))
  draw.circle(P(774, 310), radius: 32 * u, fill: rgb("#e2e2e2"), stroke: st(0.8pt, rgb("#888888")))
  draw.circle(P(774, 310), radius: 12 * u, fill: rgb("#f6f6f6"), stroke: st(0.6pt, rgb("#888888")))
  // 杆件连到下方载荷路径
  draw.line(P(228, 342), P(260, 380), P(316, 420), stroke: st(5pt, rgb("#d8d8d8")))
  draw.line(P(774, 342), P(742, 380), P(686, 420), stroke: st(5pt, rgb("#d8d8d8")))

  // ---------- 底部梁（原载荷路径，浅灰弯梁）----------
  // 梁：从左支座上方向中间上拱再下到右支座
  let beam = ((286, 454), (300, 388), (322, 354), (346, 346), (420, 388), (476, 402),
    (520, 402), (576, 388), (650, 346), (674, 354), (696, 388), (710, 454))
  for i in range(beam.len() - 1) {
    draw.line(P(..beam.at(i)), P(..beam.at(i + 1)), stroke: st(11pt, rgb("#dcdcdc")))
  }
  for i in range(beam.len() - 1) {
    draw.line(P(..beam.at(i)), P(..beam.at(i + 1)), stroke: st(7pt, rgb("#f2f2f2")))
  }
  // 底部大支承圆盘
  support(310, 470, 96, 32)
  support(686, 470, 96, 32)
  // 底座小块
  draw.rect(P(180, 440), P(222, 470), fill: rgb("#e8e8e8"), stroke: st(0.6pt, rgb("#888888")))
  draw.rect(P(760, 440), P(802, 470), fill: rgb("#e8e8e8"), stroke: st(0.6pt, rgb("#888888")))
  draw.rect(P(442, 440), P(534, 486), fill: rgb("#e4e4e4"), stroke: st(0.6pt, rgb("#888888")))
  draw.rect(P(460, 470), P(516, 492), fill: rgb("#cccccc"), stroke: st(0.6pt, rgb("#999999")))

  // ---------- 附加载荷路径（粗虚线）----------
  draw.line(
    P(300, 396), P(340, 400), P(420, 452), P(470, 470), P(520, 470), P(580, 452),
    P(660, 400), P(700, 396),
    stroke: (paint: rgb("#111111"), thickness: 4pt, dash: (8pt, 5pt)),
  )
  // 路径端点箭头（向下）
  draw.line(P(300, 396), P(300, 448), stroke: st(3pt, black), mark: (end: "stealth", fill: black, scale: 0.6))
  draw.line(P(700, 396), P(700, 448), stroke: st(3pt, black), mark: (end: "stealth", fill: black, scale: 0.6))
  // 原载荷路径（细实线向下箭头）
  draw.line(P(300, 404), P(300, 452), stroke: st(1.6pt, black), mark: (end: "stealth", fill: black, scale: 0.5))
  draw.line(P(700, 404), P(700, 452), stroke: st(1.6pt, black), mark: (end: "stealth", fill: black, scale: 0.5))

  // ---------- 坐标轴 ----------
  let ax = 846
  let ay = 42
  draw.line(P(ax, ay), P(ax, ay + 42), stroke: st(1pt, black), mark: (end: "stealth", fill: black, scale: 0.45))
  draw.line(P(ax, ay), P(ax - 38, ay), stroke: st(1pt, black), mark: (end: "stealth", fill: black, scale: 0.45))
  draw.line(P(ax, ay), P(ax - 22, ay - 20), stroke: st(1pt, black), mark: (end: "stealth", fill: black, scale: 0.45))
  draw.circle(P(ax, ay), radius: 6 * u, fill: white, stroke: st(1pt, black))
  draw.circle(P(ax, ay), radius: 2 * u, fill: black, stroke: none)
  txt(ax - 12, ay - 28, [$z$], size: 12pt, style: "italic")
  txt(ax + 14, ay - 2, [$x$], size: 12pt, style: "italic")
  txt(ax - 2, ay + 58, [$y$], size: 12pt, style: "italic")

  // ---------- 标注与引线 ----------
  txt(310, 16, [载荷], size: 12.5pt, style: "italic")
  leader(340, 28, 474, 90)
  txt(306, 62, [半主动], size: 12.5pt, style: "italic")
  txt(306, 86, [导向], size: 12.5pt, style: "italic")
  txt(306, 110, [元件], size: 12.5pt, style: "italic")
  leader(340, 122, 340, 216)
  txt(310, 152, [弹簧-阻尼器], size: 12.5pt, style: "italic")
  leader(360, 166, 478, 268)
  txt(300, 204, [较弱原结构], size: 12.5pt, style: "italic")
  txt(300, 228, [载荷路径], size: 12.5pt, style: "italic")
  leader(340, 240, 336, 344)
  txt(300, 272, [原结构], size: 12.5pt, style: "italic")
  txt(300, 296, [载荷路径], size: 12.5pt, style: "italic")
  leader(330, 306, 302, 400)
  txt(260, 346, [左支座], size: 12.5pt, style: "italic")
  txt(280, 370, [（可调）], size: 12.5pt, style: "italic")
  leader(300, 380, 262, 440)
  // 右侧标注
  txt(850, 82, [质量], size: 12.5pt, style: "italic")
  leader(852, 94, 544, 218)
  txt(850, 136, [半主动], size: 12.5pt, style: "italic")
  txt(850, 160, [导向], size: 12.5pt, style: "italic")
  txt(850, 184, [元件], size: 12.5pt, style: "italic")
  leader(850, 196, 730, 246)
  txt(850, 234, [附加], size: 12.5pt, style: "italic")
  txt(850, 258, [载荷路径], size: 12.5pt, style: "italic")
  leader(850, 268, 690, 398)
  txt(850, 306, [梁], size: 12.5pt, style: "italic")
  leader(850, 318, 716, 358)
  txt(850, 368, [右支座], size: 12.5pt, style: "italic")
  txt(850, 392, [（可调）], size: 12.5pt, style: "italic")
  leader(850, 402, 760, 458)

  // 比例尺 100 mm
  draw.line(P(240, 500), P(310, 500), stroke: st(1pt, black))
  draw.line(P(240, 490), P(240, 510), stroke: st(1pt, black))
  draw.line(P(310, 490), P(310, 510), stroke: st(1pt, black))
  txt(274, 482, [100 mm], size: 13pt)
})
