// =====================================================================
// 图 6-2 —— 地球内部圈层：化学分层（左）与流变学分层（右）
// 原图：figures/ch6_fig2.png（1066×1128）
// 以扇形截面表示地壳、上地幔、过渡带、下地幔、外核、内核；
// 右半按岩石圈/软流圈/中间圈/流体/固体内核划分，并标注关键深度。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1066
#let H = 1128
#let kit = kit(W, H, wcm: 12.0)
#let (P, rect, ln, txt, pl) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl)
#let u = kit.u

#set page(width: 12.52cm, height: 12.83cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let cx = 545
#let cy = 1120
#let R0 = 890
#let A0 = 59.0
#let A1 = 121.0
#let R(depth) = R0 * (1 - depth / 6371.0)
#let pt(r, ang) = (cx + r * calc.cos(ang * 1deg), cy - r * calc.sin(ang * 1deg))

// 环形扇段填充（角度 a0→a1，半径 r-in→r-out）
#let sector(rin, rout, a0, a1, fill, n: 28) = {
  let out = ()
  let inn = ()
  for i in range(n + 1) {
    let a = a0 + (a1 - a0) * i / n
    out.push(pt(rout, a))
    inn.push(pt(rin, a))
  }
  pl(out + inn.rev(), fill: fill, stroke: none, close: true)
}
// 圆弧线
#let arc(r, a0, a1, t: 1.0pt, col: ink, n: 40) = {
  let pts = ()
  for i in range(n + 1) {
    pts.push(pt(r, a0 + (a1 - a0) * i / n))
  }
  pl(pts, stroke: st(col, t))
}
// 径向分界线
#let radial(r, a, t: 1.0pt, col: ink) = { ln(pt(r, a), pt(R0, a), stroke: st(col, t)) }

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 顶部标题
  txt(255, 18, [成分分层], size: 15pt)
  txt(770, 18, [流变分层（强度）], size: 15pt)

  // ============ 左半：化学分层 ============
  let b40 = R(40)
  let b410 = R(410)
  let b660 = R(660)
  let b2891 = R(2891)
  let b5051 = R(5051)
  // 地壳（陆壳，粉红）
  sector(b40, R0, 90, A1, rgb("#e27a88"))
  // 洋壳（6 km，深粉红薄条）
  sector(R(6), R0, A0, 90, rgb("#c84a58"))
  // 上地幔（40–410）
  sector(b410, b40, 90, A1, rgb("#c94a55"))
  // 过渡带（410–660）
  sector(b660, b410, 90, A1, rgb("#a81e2b"))
  // 下地幔（660–2891）
  sector(b2891, b660, 90, A1, rgb("#6f1218"))
  // 外核（2891–5051）
  sector(b5051, b2891, 90, A1, rgb("#4a0a12"))
  // 内核（5051–6371）
  sector(0, b5051, 90, A1, rgb("#e02030"))

  // ============ 右半：流变学分层 ============
  // 岩石圈：大陆 150 km、大洋 80 km（在角度 90 附近形成台阶）
  // 大陆岩石圈部分（90–121°）到 150 km；大洋岩石圈（59–78°）到 80 km；
  // 78–90° 的过渡按原图台阶处理
  sector(R(150), R0, 90, A1, rgb("#f7cba8"))
  sector(R(80), R0, A0, 78, rgb("#f7cba8"))
  sector(R(80), R0, 78, 90, rgb("#f7cba8"))
  // 软流圈（岩石圈底至 410 km）
  sector(b410, R(150), 90, A1, rgb("#f4b183"))
  sector(b410, R(80), A0, 90, rgb("#f4b183"))
  // 中间圈（410–2891）
  sector(b2891, b410, A0, 90, rgb("#f0a05a"))
  // 流体外核（2891–5051）
  sector(b5051, b2891, A0, 90, rgb("#f08a3a"))
  // 固体内核（5051–6371）
  sector(0, b5051, A0, 90, rgb("#ef3a2a"))

  // ============ 边界弧线与径向线 ============
  for r in (R(6), b40, b410, b660, b2891, b5051) {
    arc(r, A0, A1, t: 1.4pt, col: rgb("#2a1a14"))
  }
  arc(R0, A0, A1, t: 1.8pt, col: rgb("#2a1a14"))
  radial(R(40), 90, t: 1.4pt, col: rgb("#2a1a14"))
  radial(R0, A0, t: 1.8pt, col: rgb("#2a1a14"))
  radial(R0, A1, t: 1.8pt, col: rgb("#2a1a14"))
  // 岩石圈台阶（150→80 km 处的短竖线/弧）
  ln(pt(R(150), 90), pt(R(80), 90), stroke: st(rgb("#2a1a14"), 1.2pt))
  ln(pt(R(150), 90), pt(R(150), 95), stroke: st(rgb("#2a1a14"), 1.2pt))
  ln(pt(R(80), 78), pt(R(80), 82), stroke: st(rgb("#2a1a14"), 1.2pt))

  // ============ 左半文字与标注 ============
  txt(180, 330, [大陆约 40 公里], size: 13pt, angle: 31deg)
  txt(285, 278, [大洋约 6 公里], size: 13pt, angle: 14deg)
  txt(300, 415, [上地幔], size: 12.5pt, fill: rgb("#f2e6e6"), angle: 25deg)
  txt(300, 500, [过渡带], size: 12.5pt, fill: rgb("#f2e6e6"), angle: 25deg)
  txt(345, 620, [下地幔], size: 12.5pt, fill: white)
  txt(415, 880, [外核], size: 12.5pt, fill: white)
  txt(545, 1020, [固体], size: 12.5pt, fill: white)
  txt(545, 1046, [内核], size: 12.5pt, fill: white)

  // 左侧深度与箭头
  txt(30, 295, [地壳], size: 10pt)
  ln((62, 300), (95, 315), stroke: st(ink, 1.2pt), mark: (end: "stealth", scale: 0.7, fill: ink))
  txt(35, 335, [莫霍面], size: 10pt)
  ln((75, 335), (108, 338), stroke: st(ink, 1.2pt), mark: (end: "stealth", scale: 0.7, fill: ink))
  txt(115, 400, [410 km], size: 10pt)
  ln((150, 395), (175, 385), stroke: st(ink, 1.0pt))
  txt(150, 446, [660 公里], size: 10pt)
  ln((185, 435), (210, 420), stroke: st(ink, 1.0pt))
  txt(285, 690, [2891 公里], size: 10pt)
  ln((275, 678), (330, 678), stroke: st(ink, 1.0pt))
  txt(445, 980, [5051 公里], size: 10pt)
  ln((420, 970), (460, 970), stroke: st(ink, 1.0pt))
  txt(545, 1118, [6371 公里], size: 10pt)

  // ============ 右半文字 ============
  txt(590, 130, [大陆], size: 13pt)
  txt(590, 158, [岩石圈], size: 13pt)
  txt(590, 186, [100 - 150 km], size: 13pt)
  txt(870, 150, [大洋], size: 13pt, angle: -18deg)
  txt(900, 178, [岩石圈], size: 13pt, angle: -18deg)
  txt(910, 208, [70–80 公里], size: 13pt, angle: -18deg)
  txt(610, 240, [岩石圈], size: 11pt)
  txt(660, 325, [软流圈], size: 12pt, angle: 8deg)
  txt(720, 480, [中间层], size: 12pt, angle: 15deg)
  txt(650, 735, [流体], size: 12.5pt, angle: 10deg)
  txt(545, 1020, [固体], size: 12.5pt, fill: white)
  txt(545, 1046, [内核], size: 12.5pt, fill: white)
})
