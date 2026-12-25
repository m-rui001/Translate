// =====================================================================
// 图 6.14 —— 两种刀齿几何（K_R、K_F、倒角宽度、锥度、齿数）的加工效果
// 原图：figures/fig06-14.png（1000×472）
// 说明：三维刀具渲染以灰度块面/线框示意近似；几何参数与实测偏差保留原文。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1000
#let H = 472
#let wcm = 15.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm + 0.50 * 1cm, height: H * u * 1cm + 0.50 * 1cm, margin: 0.25cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal") = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)
#let ln(a, b, t: 0.8pt) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, black))
#let poly(pts, fill: white, t: 0.5pt, paint: rgb("#888888")) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: st(t, paint))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ (a) 左侧刀具（45°/45°）============
  // 主体棱柱（等轴测）：顶面浅灰、左侧面中灰、右端面深灰
  poly(((60, 80), (330, 22), (470, 120), (200, 186)), fill: rgb("#dcdcdc"))
  poly(((60, 80), (200, 186), (200, 262), (60, 156)), fill: rgb("#b0b0b0"))
  poly(((200, 186), (470, 120), (470, 196), (200, 262)), fill: rgb("#8e8e8e"))
  // 端部台阶（右侧黑色块与小面）
  poly(((360, 112), (470, 120), (470, 196), (360, 204)), fill: rgb("#5a5a5a"))
  poly(((430, 150), (500, 148), (500, 240), (430, 242)), fill: rgb("#3f3f3f"))
  // 顶面长槽（圆弧凹槽）：浅灰椭圆 + 深色底
  draw.circle(P(300, 96), radius: (92 * u, 30 * u), fill: rgb("#eeeeee"), stroke: st(0.5pt, rgb("#a0a0a0")))
  draw.circle(P(300, 104), radius: (66 * u, 18 * u), fill: rgb("#c8c8c8"), stroke: none)
  // 中央竖槽（浅色台阶）
  poly(((300, 90), (338, 88), (338, 150), (300, 150)), fill: rgb("#e8e8e8"))
  poly(((338, 88), (370, 92), (370, 148), (338, 150)), fill: rgb("#bcbcbc"))
  // 棱边高光
  ln((60, 80), (330, 22), t: 0.9pt)
  ln((200, 186), (470, 120), t: 0.9pt)
  ln((200, 186), (200, 262), t: 0.7pt)
  // 标注 K_F, K_R
  txt(140, 162, [$K_F$], size: 14pt, style: "italic")
  draw.line(P(172, 168), P(286, 138), stroke: st(1.2pt, black), mark: (end: "stealth", fill: black, scale: 0.55))
  txt(184, 216, [$K_R$], size: 14pt, style: "italic")
  draw.line(P(220, 210), P(310, 170), stroke: st(1.2pt, black), mark: (end: "stealth", fill: black, scale: 0.55))
  // 左下参数文字
  txt(16, 284, [$K_R = 45°$], size: 11.5pt, style: "italic", anchor: "west")
  txt(16, 310, [$K_F = 45°$], size: 11.5pt, style: "italic", anchor: "west")
  txt(32, 344, [倒角宽度 = 0.1 mm], size: 11pt, anchor: "west")
  txt(32, 370, [锥度 20 μm/10 mm], size: 11pt, anchor: "west")
  txt(16, 396, [4 个粗加工齿，4 个精加工齿], size: 11pt, anchor: "west")
  txt(32, 422, [实测偏差：47 μm], size: 11pt, anchor: "west")
  txt(250, 452, [(a)], size: 12pt)

  // ============ (b) 右侧刀具（90°/15°，带沉孔）============
  // 主体（斜向右下的长棱柱）
  poly(((600, 30), (900, 14), (982, 96), (682, 132)), fill: rgb("#e0e0e0"))
  poly(((600, 30), (682, 132), (682, 262), (600, 170)), fill: rgb("#b8b8b8"))
  poly(((682, 132), (982, 96), (982, 226), (682, 262)), fill: rgb("#8f8f8f"))
  // 右端台阶面（浅灰）
  poly(((900, 14), (982, 96), (982, 226), (900, 170)), fill: rgb("#c4c4c4"))
  // 顶面圆形沉孔（椭圆）
  draw.circle(P(752, 78), radius: (58 * u, 24 * u), fill: rgb("#f6f6f6"), stroke: st(0.6pt, rgb("#999999")))
  draw.circle(P(738, 84), radius: (30 * u, 14 * u), fill: rgb("#d0d0d0"), stroke: st(0.5pt, rgb("#999999")))
  draw.circle(P(738, 82), radius: (16 * u, 8 * u), fill: rgb("#9a9a9a"), stroke: none)
  // 棱线
  ln((600, 30), (900, 14), t: 0.8pt)
  ln((682, 132), (982, 96), t: 0.9pt)
  ln((682, 132), (682, 262), t: 0.7pt)
  ln((682, 262), (982, 226), t: 0.8pt)
  // 标注 K_F, K_R
  txt(652, 100, [$K_F$], size: 14pt, style: "italic")
  draw.line(P(684, 106), P(790, 86), stroke: st(1.2pt, black), mark: (end: "stealth", fill: black, scale: 0.55))
  txt(660, 150, [$K_R$], size: 14pt, style: "italic")
  draw.line(P(692, 150), P(790, 140), stroke: st(1.2pt, black), mark: (end: "stealth", fill: black, scale: 0.55))
  // 右下参数文字
  txt(596, 284, [$K_R = 90°$], size: 11.5pt, style: "italic", anchor: "west")
  txt(596, 310, [$K_F = 15°$], size: 11.5pt, style: "italic", anchor: "west")
  txt(622, 344, [倒角宽度 = 0.4 mm], size: 11pt, anchor: "west")
  txt(622, 370, [锥度 10 μm/10 mm], size: 11pt, anchor: "west")
  txt(596, 396, [2 个粗加工齿，4 个精加工齿], size: 11pt, anchor: "west")
  txt(622, 422, [实测偏差：18 μm], size: 11pt, anchor: "west")
  txt(840, 452, [(b)], size: 12pt)
})
