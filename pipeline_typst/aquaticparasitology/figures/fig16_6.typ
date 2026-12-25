// =====================================================================
// 图 16.6 —— 感染对食物网中宿主资源摄入/利用及同位素生态位的影响示意
// 原图：figures/fig16_6.png（1250 × 826 px），三列面板 a–c：
//   a  No effect of infections（无影响）：未感染（青绿）与感染（红/黄）鱼
//      摄食同一资源，C→P 链条不变；下方同位素空间内两者生态位完全重叠，
//      标“Same isotopic niche”。
//   b  Altered resource intake (but same use)（改变资源摄入但利用相同）：
//      感染鱼摄食更低营养级资源，食物网连线改变；同位素空间内感染鱼
//      生态位下移，标“Isotopic niche shift of infected hosts”。
//   c  Altered resource use (but same intake)（资源摄入相同但利用改变）：
//      食物网连线不变；同位素空间内感染鱼与未感染鱼发生垂直/水平分离，
//      同样标“Isotopic niche shift of infected hosts”。
// 每列结构：上方 Trophic position/level 轴 + 鱼与 C、P 节点 + 红色向下粗箭头；
// 下方 L 形同位素空间（纵轴 δ¹⁵N，横轴 δ¹³C）+ 鱼图标 + C、P 标记；
// 左侧为两段说明文字，左下角为 infected（红）与 uninfected（青绿）鱼图例。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 826
#let u = 12.0 / W
#let S(x) = x * u * 1cm
#set page(width: 12.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: S(26), lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, body, size: S(26), fill: black, anchor: "center", ang: 0deg, weight: "regular") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, rotate(ang, reflow: true, body)), anchor: anchor)

// 平滑闭合轮廓（Catmull-Rom → 三次贝塞尔）
#let blob(pts) = {
  let n = pts.len()
  let cmds = (("M", P(pts.at(0).at(0), pts.at(0).at(1))),)
  for i in range(0, n) {
    let p0 = pts.at(calc.rem(i - 1 + n, n))
    let p1 = pts.at(i)
    let p2 = pts.at(calc.rem(i + 1, n))
    let p3 = pts.at(calc.rem(i + 2, n))
    let c1 = (p1.at(0) + (p2.at(0) - p0.at(0)) / 6, p1.at(1) + (p2.at(1) - p0.at(1)) / 6)
    let c2 = (p2.at(0) - (p3.at(0) - p1.at(0)) / 6, p2.at(1) - (p3.at(1) - p1.at(1)) / 6)
    cmds.push(("C", P(c1.at(0), c1.at(1)), P(c2.at(0), c2.at(1)), P(p2.at(0), p2.at(1))))
  }
  cmds.push(("Z",))
  cmds
}
#let shape(pts, fill: none, stroke: none) = draw.svg-path(..blob(pts), fill: fill, stroke: stroke)

// 卡通鱼：cx, cy 为鱼体中心；s 为缩放；red=true 为感染型（红身黄尾），否则未感染型（青绿）
#let fish(cx, cy, s: 1.0, red: true) = {
  let body = rgb("#e2635c")
  let head = rgb("#cdb14a")
  let tail = rgb("#cdb14a")
  let finc = rgb("#cdb14a")
  if not red {
    body = rgb("#4bbfb5")
    head = rgb("#cfe9e3")
    tail = rgb("#4bbfb5")
    finc = rgb("#4bbfb5")
  }
  let a(pts) = pts.map(p => (cx + p.at(0) * s, cy + p.at(1) * s))
  // 背鳍、腹鳍（先画在体后）
  draw.line(..a(((-8, -16), (-2, -27), (-24, -17))).map(p => P(p.at(0), p.at(1))), close: true, fill: finc, stroke: (paint: black, thickness: S(2.6 * s)))
  draw.line(..a(((-4, 16), (-10, 27), (-22, 15))).map(p => P(p.at(0), p.at(1))), close: true, fill: finc, stroke: (paint: black, thickness: S(2.6 * s)))
  // 尾鳍（分叉）
  let tl = a(((-34, 0), (-50, -14), (-53, -2), (-51, 12), (-36, 4), (-30, 0)))
  draw.line(..tl.map(p => P(p.at(0), p.at(1))), fill: tail, stroke: (paint: black, thickness: S(2.8 * s)))
  // 体形（吻端在右）
  let bd = a(((44, 2), (34, -10), (16, -17), (-6, -18), (-24, -12), (-34, -6), (-36, 2), (-34, 8), (-24, 12), (-6, 18), (16, 17), (34, 10)))
  shape(bd, fill: body, stroke: (paint: black, thickness: S(3 * s)))
  // 头部（吻端色块）
  let hd = a(((46, 2), (34, -10), (26, -14), (24, -4), (24, 6), (26, 14), (34, 10)))
  shape(hd, fill: head, stroke: none)
  // 头部轮廓线重描
  draw.line(..a(((34, -10), (46, 2), (34, 10))).map(p => P(p.at(0), p.at(1))), stroke: (paint: black, thickness: S(3 * s)))
  // 鳃盖弧线
  draw.line(P(cx + 12 * s, cy - 14 * s), P(cx + 19 * s, cy), P(cx + 12 * s, cy + 14 * s), stroke: (paint: black, thickness: S(2.4 * s)))
  // 胸鳍
  draw.line(..a(((4, 4), (14, 12), (-2, 14))).map(p => P(p.at(0), p.at(1))), close: true, fill: finc, stroke: (paint: black, thickness: S(2.2 * s)))
  // 眼
  draw.circle(P(cx + 32 * s, cy - 4 * s), radius: S(4.2 * s), fill: white, stroke: (paint: black, thickness: S(2 * s)))
  draw.circle(P(cx + 33 * s, cy - 4 * s), radius: S(2.2 * s), fill: black, stroke: none)
}

// 开口向上箭头头部（ trophic 轴顶端）
#let up-tri(x, y) = {
  draw.line(P(x, y - 12), P(x - 10, y + 10), P(x + 10, y + 10), close: true, fill: white, stroke: (paint: black, thickness: S(3)))
}
// 红色向下粗箭头（由食物网指向同位素空间）
#let red-arrow(cx, y0) = {
  draw.rect(P(cx - 11, y0), P(cx + 11, y0 + 30), fill: rgb("#e0605a"), stroke: none)
  draw.line(P(cx - 21, y0 + 30), P(cx + 21, y0 + 30), P(cx, y0 + 56), close: true, fill: rgb("#e0605a"), stroke: none)
}
// 连线
#let link(x0, y0, x1, y1) = draw.line(P(x0, y0), P(x1, y1), stroke: (paint: black, thickness: S(3.6)))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== 左侧说明文字 =====================
  T(0, 112, [感染对食物网中], size: S(25), anchor: "west")
  T(0, 140, [资源摄入或利用], size: S(25), anchor: "west")
  T(0, 168, [的影响], size: S(25), anchor: "west")
  T(0, 462, [对感染宿主同位素], size: S(25), anchor: "west")
  T(0, 490, [生态位的可能影响], size: S(25), anchor: "west")

  // 左下角图例（感染 vs 未感染鱼）
  fish(55, 665, s: 1.0, red: true)
  T(122, 662, [感染], size: S(26), anchor: "west", weight: "bold")
  fish(55, 740, s: 1.0, red: false)
  T(122, 737, [未感染], size: S(26), anchor: "west", weight: "bold")

  // ===================== a：No effect of infections =====================
  let xa = 267
  T(272, 18, [a], size: S(38), anchor: "west", weight: "bold")
  T(308, 20, [感染无影响], size: S(29), anchor: "west", weight: "bold")
  // 营养级竖轴
  draw.line(P(xa, 158), P(xa, 415), stroke: (paint: black, thickness: S(4)))
  up-tri(xa, 146)
  T(xa - 36, 288, [营养位置/层级], size: S(24), ang: -90deg, weight: "bold")
  // 鱼与食物网连线
  fish(350, 148, s: 0.92, red: true)
  fish(480, 148, s: 0.92, red: false)
  link(370, 178, 412, 224)
  link(462, 178, 424, 224)
  T(415, 240, [C], size: S(38), weight: "bold")
  link(415, 266, 415, 316)
  T(415, 342, [P], size: S(38), weight: "bold")
  red-arrow(415, 366)
  T(420, 458, [同位素生态位相同], size: S(30), weight: "bold")
  // 同位素空间
  draw.line(P(xa, 470), P(xa, 738), stroke: (paint: black, thickness: S(4)))
  draw.line(P(xa, 738), P(552, 738), stroke: (paint: black, thickness: S(4)))
  T(xa - 30, 590, [δ¹⁵N], size: S(32), ang: -90deg, weight: "bold")
  T(410, 795, [δ¹³C], size: S(34), weight: "bold")
  // 两鱼重叠（红在下、青绿在上，同一生态位）
  fish(426, 578, s: 0.86, red: true)
  fish(440, 566, s: 0.86, red: false)
  T(395, 628, [C], size: S(38), weight: "bold")
  T(360, 682, [P], size: S(38), weight: "bold")

  // ===================== b：Altered resource intake =====================
  let xb = 602
  T(600, 18, [b], size: S(38), anchor: "west", weight: "bold")
  T(792, 22, [资源摄入改变], size: S(29), weight: "bold")
  T(792, 54, [（利用方式不变）], size: S(29), weight: "bold")
  draw.line(P(xb, 158), P(xb, 415), stroke: (paint: black, thickness: S(4)))
  up-tri(xb, 146)
  // 鱼
  fish(618, 152, s: 0.92, red: true)
  fish(768, 152, s: 0.92, red: false)
  link(640, 182, 752, 246)
  link(608, 200, 700, 322)
  link(766, 184, 766, 240)
  T(766, 254, [C], size: S(38), weight: "bold")
  link(760, 280, 744, 330)
  T(742, 356, [P], size: S(38), weight: "bold")
  red-arrow(742, 372)
  T(742, 460, [感染宿主同位素], size: S(30), weight: "bold")
  T(742, 490, [生态位偏移], size: S(30), weight: "bold")
  // 同位素空间
  draw.line(P(xb, 470), P(xb, 738), stroke: (paint: black, thickness: S(4)))
  draw.line(P(xb, 738), P(882, 738), stroke: (paint: black, thickness: S(4)))
  T(xb - 30, 590, [δ¹⁵N], size: S(32), ang: -90deg, weight: "bold")
  T(745, 795, [δ¹³C], size: S(34), weight: "bold")
  fish(735, 564, s: 0.86, red: false)
  fish(700, 632, s: 0.86, red: true)
  T(748, 642, [C], size: S(38), weight: "bold")
  T(712, 696, [P], size: S(38), weight: "bold")

  // ===================== c：Altered resource use =====================
  let xc = 940
  T(940, 18, [c], size: S(38), anchor: "west", weight: "bold")
  T(1122, 22, [资源利用改变], size: S(29), weight: "bold")
  T(1122, 54, [（摄入量不变）], size: S(29), weight: "bold")
  draw.line(P(xc, 158), P(xc, 415), stroke: (paint: black, thickness: S(4)))
  up-tri(xc, 146)
  fish(1012, 148, s: 0.92, red: true)
  fish(1142, 148, s: 0.92, red: false)
  link(1032, 178, 1080, 228)
  link(1124, 178, 1090, 228)
  T(1085, 248, [C], size: S(38), weight: "bold")
  link(1085, 274, 1085, 324)
  T(1085, 350, [P], size: S(38), weight: "bold")
  red-arrow(1085, 372)
  T(1085, 460, [感染宿主同位素], size: S(30), weight: "bold")
  T(1085, 490, [生态位偏移], size: S(30), weight: "bold")
  draw.line(P(xc, 470), P(xc, 738), stroke: (paint: black, thickness: S(4)))
  draw.line(P(xc, 738), P(1218, 738), stroke: (paint: black, thickness: S(4)))
  T(xc - 30, 590, [δ¹⁵N], size: S(32), ang: -90deg, weight: "bold")
  T(1080, 795, [δ¹³C], size: S(34), weight: "bold")
  fish(1080, 562, s: 0.86, red: false)
  fish(1068, 618, s: 0.86, red: true)
  T(1058, 652, [C], size: S(38), weight: "bold")
  T(1030, 700, [P], size: S(38), weight: "bold")
})
