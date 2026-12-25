// ============================================================
// 练习题图（p529 第 1 题）—— VR 中真实手（R_r）与虚拟手（R_v）位置关系示意
// 线描人物（头戴显示器、伸手指向前方）+ X/Y/Z 坐标轴 + 两只手的位置
// 原图：figures/fig_ex_p529_1.png（767×459 px）；坐标系沿用原图像素（y 向下）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 767
#let H = 459
#let wcm = 14
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")

#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en", size: 11pt)

// 线宽常量（原图主线条约 4.5 px）
#let lw = 1.9pt
#let st = (paint: ink, thickness: lw)
#let fill-st = (fill: ink, stroke: none)

// 二次贝塞尔采样为折线点
#let qpts(p0, p1, p2, n: 20) = range(n + 1).map(i => {
  let t = i / n
  let s = 1 - t
  P(s * s * p0.at(0) + 2 * s * t * p1.at(0) + t * t * p2.at(0),
    s * s * p0.at(1) + 2 * s * t * p1.at(1) + t * t * p2.at(1))
})
// 三次贝塞尔采样
#let cpts(p0, p1, p2, p3, n: 24) = range(n + 1).map(i => {
  let t = i / n
  let s = 1 - t
  P(s * s * s * p0.at(0) + 3 * s * s * t * p1.at(0) + 3 * s * t * t * p2.at(0) + t * t * t * p3.at(0),
    s * s * s * p0.at(1) + 3 * s * s * t * p1.at(1) + 3 * s * t * t * p2.at(1) + t * t * t * p3.at(1))
})
// 圆角填充折线
#let poly(pts, fill: white, stroke: st) = draw.line(..pts.map(((x, y)) => P(x, y)), fill: fill, stroke: stroke, close: true)
// 胶囊状粗线（圆头）
#let capsule(x0, y0, x1, y1, w) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: (paint: ink, thickness: w, cap: "round"))
}

#context canvas({
  // 白色满幅底板（固定 bbox）
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 人物 =================
  // 头部椭圆（圆心 644,88；半轴 43×34.5）
  let head = range(0, 65).map(i => {
    let a = i / 64 * 2 * calc.pi
    P(644 + 43 * calc.cos(a), 88 + 34.5 * calc.sin(a))
  })
  draw.line(..head, fill: white, stroke: st, close: true)

  // 头戴显示器（VR 头显）：外壳 + 顶面分界线
  poly(((590, 104), (646, 91), (656, 119), (650, 125), (597, 139), (588, 123)))
  draw.line(P(591, 116), P(649, 101), stroke: st)
  // 右侧耳机/卡扣
  poly(((667, 132), (677, 119), (687, 129), (678, 146)))

  // 面部与下颌
  draw.line(P(605, 148), P(605, 170), stroke: st)
  draw.line(P(612, 148), P(629, 143), stroke: st)
  draw.line(P(611, 170), P(668, 141), stroke: st)

  // 领口双弧线
  draw.line(..qpts((608, 173), (640, 190), (672, 173)), stroke: st)
  draw.line(..qpts((614, 179), (641, 198), (667, 181)), stroke: st)

  // 左肩与手臂上缘
  draw.line(..cpts((604, 182), (585, 183), (570, 190), (553, 197)), stroke: st)
  draw.line(..cpts((553, 197), (535, 204), (515, 214), (492, 222)), stroke: st)
  draw.line(..cpts((492, 222), (470, 224), (450, 226), (430, 227)), stroke: st)

  // 前臂下缘与袖口
  draw.line(..cpts((430, 261), (470, 261), (505, 261), (520, 258)), stroke: st)
  draw.line(..qpts((520, 258), (530, 255), (529, 243)), stroke: st)
  draw.line(P(527, 210), P(527, 243), stroke: st)
  draw.line(..qpts((529, 243), (538, 253), (562, 253)), stroke: st)

  // 躯干左缘
  draw.line(..cpts((558, 213), (566, 255), (585, 310), (603, 362)), stroke: st)

  // 右肩、后背与右臂外侧
  draw.line(..cpts((672, 180), (686, 172), (710, 170), (726, 182)), stroke: st)
  draw.line(..cpts((726, 182), (740, 198), (744, 235), (742, 268)), stroke: st)
  draw.line(..cpts((742, 268), (748, 292), (740, 318), (724, 345)), stroke: st)
  draw.line(..cpts((724, 345), (716, 358), (710, 366), (708, 369)), stroke: st)

  // 右袖口与腋下曲线
  draw.line(P(700, 186), P(693, 209), stroke: st)
  draw.line(..qpts((664, 236), (686, 236), (700, 250)), stroke: st)
  draw.line(P(700, 250), P(742, 243), stroke: st)

  // 右臂阴影（实心黑楔形）
  poly(((701, 248), (708, 255), (712, 270), (710, 300), (707, 324), (702, 322), (698, 290), (698, 262)), fill: ink, stroke: none)
  // 右臂内侧线
  draw.line(..cpts((702, 324), (694, 340), (684, 355), (677, 368)), stroke: st)

  // ================= 真实手（右侧空心轮廓） =================
  draw.line(P(294, 237), P(372, 226), stroke: st)
  draw.line(P(294, 243), P(350, 238), P(388, 240), stroke: st)
  draw.line(P(302, 240), P(360, 235), stroke: st)
  draw.line(P(388, 228), P(388, 260), stroke: st)
  draw.line(..qpts((303, 256), (330, 252), (388, 252)), stroke: st)
  draw.line(..qpts((303, 262), (330, 264), (388, 263)), stroke: st)
  draw.line(..cpts((418, 228), (422, 255), (438, 278), (466, 286)), stroke: st)
  draw.line(P(388, 266), P(440, 261), P(490, 262), P(518, 259), stroke: st)
  draw.line(P(378, 256), P(388, 261), stroke: st)

  // ================= 虚拟手（左侧实心黑影） =================
  poly(((185, 225), (195, 217), (206, 216), (218, 223), (231, 238), (228, 252), (223, 262), (200, 261), (178, 258), (178, 246), (184, 244), (184, 236)), fill: ink, stroke: none)
  capsule(174, 224, 198, 221, 4.4pt)   // 拇指
  capsule(139, 232, 194, 232, 4.2pt)   // 食指
  capsule(137, 242, 194, 242, 4.2pt)   // 中指
  capsule(152, 250, 190, 250, 3.3pt)   // 无名指

  // ================= 坐标轴 =================
  // 水平线（R_v / R_r 所在直线，y = 224）
  draw.line(P(213, 224), P(660, 224), stroke: (paint: ink, thickness: 2.0pt))
  // R_r 向量箭头（指向真实手）
  poly(((375, 223), (413, 211), (413, 237)), fill: ink, stroke: none)

  // X 轴（左上，带箭头）
  draw.line(P(676, 233), P(340, 108), stroke: st)
  poly(((322, 98), (365, 99), (354, 125)), fill: ink, stroke: none)
  // Z 轴（左下，带箭头）
  draw.line(P(655, 224), P(355, 365), stroke: st)
  poly(((337, 379), (367, 349), (379, 375)), fill: ink, stroke: none)
  // Y 轴（竖直向下，带箭头）
  draw.line(P(654, 28), P(654, 380), stroke: st)
  poly(((636, 378), (673, 378), (654, 414)), fill: ink, stroke: none)

  // 手臂处细长黑色小箭头（原图原有）
  poly(((570, 195), (561, 250), (579, 250)), fill: ink, stroke: none)

  // ================= 文字标注 =================
  let it(x, y, s, size: 17pt) = draw.content(P(x, y), anchor: "center", text(size: size, style: "italic", fill: ink, s))
  it(333, 75, [X])
  it(352, 412, [Z])
  it(687, 408, [Y])
  // R_v
  it(147, 188, [R])
  it(180, 204, [v], size: 12pt)
  draw.line(P(150, 158), P(174, 158), stroke: (paint: ink, thickness: 1.4pt))
  poly(((179, 158), (170, 153), (170, 163)), fill: ink, stroke: none)
  // R_r
  it(388, 188, [R])
  it(421, 204, [r], size: 12pt)
  draw.line(P(392, 158), P(416, 158), stroke: (paint: ink, thickness: 1.4pt))
  poly(((421, 158), (412, 153), (412, 163)), fill: ink, stroke: none)
}, length: 1cm)
