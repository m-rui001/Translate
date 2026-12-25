// =====================================================================
// 图 5.16 —— 三种成形力测量方式（直接/间接测力与应变测量）结构示意
// 原图：figures/fig05-16.png（901×584）
// 说明：机械剖视图的简化矢量重绘；剖面线（斜线）为示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 901
#let H = 584
#let wcm = 13.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm + 0.54 * 1cm, height: H * u * 1cm + 0.54 * 1cm, margin: 0.27cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 6.5pt, anchor: "center", fill: black, style: "normal") = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)
#let rect(x0, y0, x1, y1, fill: white, t: 0.7pt) = draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: st(t, black))
// 矩形区域内的 45° 剖面线（示意）
#let hatch(x0, y0, x1, y1, step: 14, t: 0.35pt) = {
  let h = y1 - y0
  let off = -h
  while off < (x1 - x0) {
    let xs = calc.max(0, off)
    let ys = -(xs - off)
    let xe = calc.min(x1 - x0, off + h)
    let ye = -(xe - off)
    draw.line(P(x0 + xs, y0 - ys), P(x0 + xe, y0 - ye), stroke: st(t, black))
    off += step
  }
}
// 中心线（点划线）
#let centerline(x, y0, y1) = draw.line(P(x, y0), P(x, y1), stroke: (paint: black, thickness: 0.45pt, dash: (3pt, 2pt, 0.6pt, 2pt)))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 左上图例 ----------
  rect(18, 28, 90, 54, fill: rgb("#dcdcdc"))
  txt(104, 42, [力测量], size: 8pt, anchor: "west", style: "italic")
  rect(18, 72, 90, 98, fill: rgb("#8c8c8c"))
  txt(104, 86, [转接板], size: 8pt, anchor: "west", style: "italic")

  // ============ 左：直接测力 ============
  // 轴承架（剖面）
  rect(14, 414, 316, 510, fill: rgb("#f5f5f5"))
  hatch(14, 414, 316, 510, step: 16)
  centerline(165, 190, 528)
  // 驱动杆（上部波浪端）
  draw.line(
    P(108, 300), P(110, 240), P(128, 214), P(158, 206), P(190, 214), P(220, 206),
    P(246, 214), P(260, 240), P(262, 300), close: true,
    fill: rgb("#eeeeee"), stroke: st(0.7pt, black),
  )
  // 夹紧法兰（左右带剖面线）
  rect(76, 300, 262, 368, fill: rgb("#f2f2f2"))
  rect(76, 300, 112, 368, fill: rgb("#f2f2f2"))
  hatch(76, 300, 112, 368, step: 9)
  rect(226, 300, 262, 368, fill: rgb("#f2f2f2"))
  hatch(226, 300, 262, 368, step: 9)
  // 内部白色通道
  draw.rect(P(112, 300), P(226, 368), fill: white, stroke: st(0.7pt, black))
  // 下压板与测力块
  rect(102, 368, 238, 386, fill: white)
  rect(128, 386, 204, 420, fill: rgb("#dcdcdc"))
  // 文字
  txt(128, 228, [驱动], size: 8pt, anchor: "west", style: "italic")
  txt(128, 254, [拉杆], size: 8pt, anchor: "west", style: "italic")
  txt(288, 258, [夹紧], size: 7pt, anchor: "west", style: "italic")
  txt(288, 282, [法兰], size: 7pt, anchor: "west", style: "italic")
  draw.line(P(284, 292), P(256, 320), stroke: st(0.6pt, black))
  txt(150, 472, [轴承座], size: 8.5pt, style: "italic")
  txt(165, 550, [直接力], size: 8.5pt, style: "italic")
  txt(165, 574, [测量], size: 8.5pt, style: "italic")

  // ============ 中：间接测力 ============
  rect(404, 414, 706, 510, fill: rgb("#f5f5f5"))
  hatch(404, 414, 706, 510, step: 16)
  centerline(555, 190, 528)
  draw.line(
    P(498, 300), P(500, 240), P(518, 214), P(548, 206), P(580, 214), P(610, 206),
    P(636, 214), P(650, 240), P(652, 300), close: true,
    fill: rgb("#eeeeee"), stroke: st(0.7pt, black),
  )
  rect(466, 300, 652, 368, fill: rgb("#f2f2f2"))
  rect(466, 300, 502, 368, fill: rgb("#f2f2f2"))
  hatch(466, 300, 502, 368, step: 9)
  rect(616, 300, 652, 368, fill: rgb("#f2f2f2"))
  hatch(616, 300, 652, 368, step: 9)
  draw.rect(P(502, 300), P(616, 368), fill: white, stroke: st(0.7pt, black))
  rect(496, 368, 630, 386, fill: white)
  // 间接测力：凹槽内适配板
  draw.rect(P(518, 386), P(612, 420), fill: rgb("#8c8c8c"), stroke: st(0.7pt, black))
  hatch(518, 386, 612, 420, step: 10, t: 0.3pt)
  txt(518, 228, [驱动], size: 8pt, anchor: "west", style: "italic")
  txt(518, 254, [拉杆], size: 8pt, anchor: "west", style: "italic")
  // clamping flange 引线（跨中）
  txt(330, 270, [夹紧], size: 7pt, anchor: "east", style: "italic")
  txt(330, 294, [法兰], size: 7pt, anchor: "east", style: "italic")
  draw.line(P(336, 302), P(432, 322), stroke: st(0.6pt, black))
  txt(540, 472, [轴承座], size: 8.5pt, style: "italic")
  txt(555, 550, [间接力], size: 8.5pt, style: "italic")
  txt(555, 574, [测量], size: 8.5pt, style: "italic")

  // ============ 右：应变测量 ============
  // 上端轴承架
  rect(790, 14, 996 - 104, 122, fill: rgb("#f5f5f5"))
  hatch(790, 14, 892, 122, step: 14)
  // 上驱动杆横截面（梯形）
  draw.line(
    P(742, 122), P(956 - 60, 122), P(862, 180), P(828, 180), close: true,
    fill: rgb("#f2f2f2"), stroke: st(0.7pt, black),
  )
  rect(820, 122, 876, 185, fill: white)
  // 中部驱动杆（长波浪）
  draw.line(
    P(742, 180), P(900, 180), P(920, 210), P(950, 228), P(950, 290), P(928, 310),
    P(946, 336), P(946, 400), P(920, 420), P(898, 440), P(742, 450), P(742, 400),
    P(780, 380), P(760, 350), P(742, 330), P(742, 290), P(770, 270), P(742, 250),
    close: true, fill: rgb("#f7f7f7"), stroke: st(0.7pt, black),
  )
  // 应变片（小矩形）
  rect(824, 294, 848, 342, fill: rgb("#e2e2e2"))
  rect(830, 304, 842, 332, fill: rgb("#bdbdbd"), t: 0.5pt)
  // 下端轴承架
  rect(742, 442, 990 - 102, 538, fill: rgb("#f5f5f5"))
  hatch(742, 442, 888, 538, step: 14)
  rect(792, 442, 844, 538, fill: white, t: 0.7pt)
  rect(768, 458, 868, 474, fill: rgb("#f7f7f7"))
  draw.line(P(700, 538), P(980, 538), stroke: st(0.7pt, black))
  centerline(850, 10, 560)
  txt(808, 344, [驱动], size: 8pt, anchor: "east", style: "italic")
  txt(808, 370, [拉杆], size: 8pt, anchor: "east", style: "italic")
  txt(870, 568, [应变测量], size: 8.5pt, style: "italic")
})
