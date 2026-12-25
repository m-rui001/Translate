// =====================================================================
// p109_0 —— 公羊 Index 与育种值（Breeding value）散点图及两个选择区间
// 原图：p109_0.jpg（980×648）
// 内容：横轴 Index −20…20，纵轴 Breeding value ($) −20…20；
//       81 个绿色散点（中心由原图绿色像素连通域定位），橄榄色点线为回归线；
//       灰色框与深红框标出两个选择区，框内分别有蓝色四角星和红色四角星。
// 说明：坐标按原图像素量取（原点 (490,320)，x 轴每 10 单位约 212px，
//       y 轴每 10 单位约 138px）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 980
#let H = 648
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")

#let dot-fill = rgb("#57b80a")
#let dot-edge = rgb("#3a8a00")
#let line-col = rgb("#8a9a00")
#let axis-col = rgb("#a0a0a0")
#let blue-star = rgb("#1f6fe0")
#let red-star = rgb("#e00000")

// 散点像素坐标（81 个，由原图连通域中心得到）
#let dots = (
  (622, 62), (732, 72), (610, 80), (618, 96), (807, 102), (626, 132),
  (788, 140), (720, 144), (524, 146), (435, 160), (632, 174), (652, 176),
  (384, 188), (581, 202), (364, 198), (538, 207), (646, 200), (390, 216),
  (460, 225), (495, 220), (761, 220), (578, 235), (548, 238), (522, 240),
  (672, 242), (476, 244), (500, 253), (432, 254), (560, 256), (626, 258),
  (456, 265), (586, 268), (668, 282), (464, 280), (488, 283), (402, 292),
  (605, 286), (700, 286), (584, 294), (428, 319), (529, 312), (500, 318),
  (637, 320), (603, 330), (538, 332), (458, 338), (346, 339), (434, 340),
  (698, 348), (409, 348), (479, 357), (428, 363), (305, 365), (360, 378),
  (443, 388), (388, 390), (532, 400), (644, 398), (310, 404), (383, 411),
  (406, 421), (432, 422), (636, 426), (462, 429), (552, 430), (368, 440),
  (298, 440), (516, 456), (400, 462), (326, 466), (256, 470), (630, 472),
  (436, 476), (346, 484), (453, 488), (368, 514), (154, 524), (416, 540),
  (502, 560), (118, 568), (290, 572),
)

// 四角星（8 顶点交替：长半径 R、短半径 r）
#let star(cx, cy, R, r, fill) = {
  let pts = ()
  for i in range(0, 8) {
    let ang = i * 45deg
    let rad = if calc.odd(i) { r } else { R }
    pts.push((cx + rad * calc.cos(ang), cy - rad * calc.sin(ang)))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: none)
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 坐标轴 ----------------
  draw.line(P(20, 320), P(955, 320), stroke: st(axis-col, 1pt))
  draw.line(P(490, 22), P(490, 600), stroke: st(axis-col, 1pt))

  // ---------------- 选择区方框 ----------------
  rect(590, 15, 796, 118, fill: none, stroke: st(rgb("#666666"), 1pt))
  rect(705, 120, 826, 240, fill: none, stroke: st(rgb("#8a1a1a"), 1.2pt))

  // ---------------- 回归点线 ----------------
  draw.line(P(103, 557), P(802, 103), stroke: st(line-col, 1.6pt, dash: (array: (1.4pt, 2.6pt))))

  // ---------------- 散点 ----------------
  for d in dots {
    circle(d.at(0), d.at(1), 6.6, fill: dot-fill, stroke: st(dot-edge, 0.8pt))
  }

  // ---------------- 四角星 ----------------
  star(708, 72, 30, 8, blue-star)
  star(766, 114, 21, 6, red-star)

  // ---------------- 坐标刻度与轴文字 ----------------
  txt(32, 349, [-20], size: 7pt)
  txt(270, 349, [-10], size: 7pt)
  txt(462, 349, [0], size: 7pt)
  txt(708, 349, [10], size: 7pt)
  txt(922, 349, [20], size: 7pt)
  txt(470, 45, [20], size: 7pt, anchor: "east")
  txt(470, 180, [10], size: 7pt, anchor: "east")
  txt(470, 320, [0], size: 7pt, anchor: "east")
  txt(470, 455, [-10], size: 7pt, anchor: "east")
  txt(470, 595, [-20], size: 7pt, anchor: "east")
  txt(352, 33, [育种值（\$）], size: 9pt)
  txt(860, 348, [指数], size: 9pt)
})
