// =====================================================================
// 图 5.41 —— 滑动轴承（轴承壳/滚动轴承/轴）剖视及力流与润滑流示意
// 原图：figures/fig05-41.png（595×300）
// 说明：机壳与轴瓦为斜线剖面；滚珠轴承以带十字滚动体表示；
//       虚线为力流（F_pb / F_rb）与轴轮廓。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 595
#let H = 300
#let wcm = 12.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal") = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)
#let ln(a, b, t: 0.8pt, paint: black) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, paint))
#let hatch(x0, y0, x1, y1, step: 9, t: 0.35pt) = {
  let h = y1 - y0
  let w = x1 - x0
  let d = -h
  while d < w {
    let xs = calc.max(0, d)
    let ys = xs - d
    let xe = calc.min(w, d + h)
    let ye = xe - d
    draw.line(P(x0 + xs, y0 + ys), P(x0 + xe, y0 + ye), stroke: st(t, rgb("#555555")))
    d += step
  }
}
#let arr(a, b, t: 1pt) = draw.line(
  P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, black),
  mark: (end: "stealth", fill: black, scale: 0.42),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 机壳（水平长条，斜线剖面）----------
  draw.rect(P(150, 68), P(446, 94), fill: rgb("#f2f2f2"), stroke: st(0.7pt, black))
  hatch(150, 68, 446, 94, step: 10)
  // 机壳中间油孔
  draw.rect(P(288, 68), P(300, 94), fill: white, stroke: st(0.6pt, black))
  // 两侧轴瓦（下方较薄，斜线剖面）
  draw.rect(P(150, 94), P(236, 106), fill: rgb("#f6f6f6"), stroke: st(0.6pt, black))
  hatch(150, 94, 236, 106, step: 7, t: 0.3pt)
  draw.rect(P(350, 94), P(446, 106), fill: rgb("#f6f6f6"), stroke: st(0.6pt, black))
  hatch(350, 94, 446, 106, step: 7, t: 0.3pt)
  // 轴瓦中央段（Roller bearing 之间/外侧的白色接触区）
  draw.rect(P(236, 94), P(298, 108), fill: white, stroke: st(0.6pt, black))
  draw.rect(P(326, 94), P(350, 108), fill: white, stroke: st(0.6pt, black))
  // ---------- 滚动轴承 ----------
  let bearing(cx, cy) = {
    draw.rect(P(cx - 16, cy - 16), P(cx + 16, cy + 16), fill: white, stroke: st(0.7pt, black))
    draw.circle(P(cx, cy), radius: 10 * u, fill: rgb("#eeeeee"), stroke: st(0.7pt, black))
    draw.line(P(cx - 6, cy), P(cx + 6, cy), stroke: st(0.5pt, black))
    draw.line(P(cx, cy - 6), P(cx, cy + 6), stroke: st(0.5pt, black))
    draw.line(P(cx - 9, cy - 9), P(cx + 9, cy + 9), stroke: st(0.35pt, rgb("#777777")))
    draw.line(P(cx - 9, cy + 9), P(cx + 9, cy - 9), stroke: st(0.35pt, rgb("#777777")))
  }
  draw.rect(P(226, 92), P(258, 108), fill: rgb("#f4f4f4"), stroke: st(0.7pt, black))
  bearing(252, 108)
  draw.rect(P(398, 92), P(430, 108), fill: rgb("#f4f4f4"), stroke: st(0.7pt, black))
  bearing(424, 108)

  // ---------- 轴（虚线轮廓）----------
  // 轴顶部虚线
  draw.line(P(140, 122), P(150, 122), stroke: (paint: black, thickness: 0.6pt, dash: "dashed"))
  draw.line(P(150, 122), P(268, 154), P(350, 154), P(450, 122), stroke: (paint: black, thickness: 0.6pt, dash: "dashed"))
  // 轴两端椭圆虚线
  draw.circle(P(140, 166), radius: (13 * u, 44 * u), fill: none, stroke: (paint: black, thickness: 0.6pt, dash: "dashed"))
  draw.circle(P(466, 190), radius: (13 * u, 44 * u), fill: none, stroke: (paint: black, thickness: 0.6pt, dash: "dashed"))
  // 轴底部虚线 + 中心线
  draw.line(P(140, 210), P(468, 210), stroke: (paint: black, thickness: 0.6pt, dash: (4pt, 3pt)))
  draw.line(P(130, 210), P(520, 210), stroke: (paint: black, thickness: 0.4pt, dash: (8pt, 4pt, 1pt, 4pt)))

  // ---------- 载荷与位移矢量 ----------
  // F_op 向下
  draw.line(P(312, 32), P(312, 58), stroke: st(1pt, black))
  draw.line(P(312, 40), P(310, 32), stroke: st(3pt, black))
  arr((312, 100), (312, 166), t: 1pt)
  draw.line(P(312, 160), P(310, 152), stroke: st(3pt, black))
  // e 向上（轴中心相对轴承中心偏移）
  draw.content(P(312, 44), text(size: 9.5pt)[$F_"op"$], anchor: "south", padding: 0pt)
  draw.content(P(322, 186), text(size: 10pt)[$e$], anchor: "west", padding: 0pt)
  // 向下箭头
  arr((312, 150), (312, 190), t: 1pt)

  // ---------- 油压/流量 ----------
  // 入口 p_in, Q_in
  draw.line(P(318, 62), P(328, 74), stroke: st(0.8pt, black))
  draw.content(P(374, 52), text(size: 9.5pt)[$p_"in" , Q_"in"$], anchor: "west", padding: 0pt)
  // 出口左右
  arr((150, 150), (108, 150), t: 1.2pt)
  draw.content(P(88, 138), text(size: 9.5pt)[$Q_"out" / 2$], anchor: "center", padding: 0pt)
  arr((470, 150), (512, 150), t: 1.2pt)
  draw.content(P(522, 138), text(size: 9.5pt)[$Q_"out" / 2$], anchor: "center", padding: 0pt)
  // 轴旋转 ω（右下弯箭头）
  draw.line(P(540, 226), P(556, 226), P(562, 232), stroke: st(1.2pt, black))
  draw.line(P(562, 232), P(556, 240), stroke: st(1.2pt, black), mark: (end: "stealth", fill: black, scale: 0.5))
  draw.content(P(548, 246), text(size: 11pt)[$omega$], anchor: "center", padding: 0pt)

  // ---------- 力流虚线（F_pb 经轴瓦/中心 & F_rb 经滚动轴承）----------
  draw.line(
    P(246, 126), P(272, 120), P(288, 128), P(306, 152), P(326, 152), P(342, 172), P(362, 180),
    stroke: (paint: black, thickness: 0.6pt, dash: (5pt, 3pt)),
  )
  draw.line(
    P(430, 124), P(410, 118), P(392, 130), P(376, 152), P(360, 180),
    stroke: (paint: black, thickness: 0.6pt, dash: (5pt, 3pt)),
  )
  // 底部力流箭头（指向轴心）
  arr((352, 182), (322, 156), t: 0.8pt)
  arr((372, 182), (316, 162), t: 0.8pt)

  // ---------- 引线与标签 ----------
  // 轴瓦
  txt(168, 16, [滑动轴承轴瓦], size: 10.5pt, anchor: "west", style: "italic")
  ln((252, 26), (298, 66), t: 0.7pt)
  // 机壳
  txt(72, 46, [壳体], size: 10.5pt, anchor: "west", style: "italic")
  ln((166, 52), (196, 70), t: 0.7pt)
  // 滚动轴承
  txt(38, 82, [滚动轴承], size: 10.5pt, anchor: "west", style: "italic")
  ln((152, 88), (238, 100), t: 0.7pt)
  // 轴
  txt(24, 198, [轴], size: 10.5pt, anchor: "west", style: "italic")
  ln((72, 200), (140, 196), t: 0.7pt)
  // 力流标注
  txt(182, 280, [力流 $F_"pb"$], size: 10.5pt, style: "italic")
  ln((250, 262), (282, 158), t: 0.7pt)
  txt(354, 280, [力流 $F_"rb"$], size: 10.5pt, style: "italic")
  ln((430, 262), (392, 132), t: 0.7pt)
})
