// ============================================================
// 练习题图（p540 第 1 题）—— 俯拍桌面上 7 件物品的照片与字母标注 a–g
// 物品：粉色书册（SUMMER collection）、粉色手袋、小玻璃瓶、化妆镜、
//       蓝色布袋、香薰蜡烛盒；照片以彩色矢量色块示意近似
// 原图：figures/fig_ex_p540_1.png（1130×256 px）；坐标系沿用原图像素（y 向下）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1130
#let H = 256
#let wcm = 15
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")

#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 9pt)

// 椭圆（采样折线）
#let ell(cx, cy, rx, ry, fill: none, stroke: none) = {
  let pts = range(0, 41).map(i => {
    let a = i / 40 * 2 * calc.pi
    P(cx + rx * calc.cos(a), cy + ry * calc.sin(a))
  })
  draw.line(..pts, fill: fill, stroke: stroke, close: true)
}
// 白底圆形字母标注
#let tag(cx, cy, ch) = {
  draw.circle(P(cx, cy), radius: 17 * u, fill: white, stroke: (paint: rgb("#d0d0d0"), thickness: 0.8pt))
  draw.content(P(cx, cy), anchor: "center", text(size: 9.5pt, fill: ink, ch))
}

#context canvas({
  // 白色满幅底板（固定 bbox）
  draw.rect(P(0, 0), P(W, H), fill: rgb("#f3f2f1"), stroke: none)
  draw.rect(P(4, 4), P(W - 4, H - 4), stroke: (paint: ink, thickness: 2.2pt))

  // ---------- 粉色书册（左） ----------
  draw.line(P(0, 12), P(46, 8), P(52, 246), P(0, 252), fill: rgb("#e58fa3"), stroke: none, close: true)
  draw.line(P(46, 8), P(178, 14), P(190, 228), P(52, 246), fill: rgb("#f2a9ba"), stroke: (paint: rgb("#e08a9c"), thickness: 0.8pt), close: true)
  draw.content(P(112, 135), anchor: "center", text(font: "Arial", size: 10.5pt, fill: rgb("#2a2a3a"))[SUMMER])
  draw.content(P(114, 150), anchor: "center", text(font: "Arial", size: 4pt, fill: rgb("#2a2a3a"))[collection])
  // 四个小对话框与文字
  for (cx, cy, w, h) in ((48, 42, 62, 26), (112, 86, 58, 24), (58, 140, 60, 26), (128, 178, 60, 26)) {
    draw.rect(P(cx - w / 2, cy - h / 2), P(cx + w / 2, cy + h / 2), radius: 6 * u,
      fill: rgb("#f6c3ce"), stroke: (paint: rgb("#d98fa1"), thickness: 0.7pt))
    draw.content(P(cx, cy), anchor: "center", text(size: 2.6pt, fill: rgb("#6a4a52"))[Spend more\ time with\ nature])
  }
  ell(15, 235, 30, 20, fill: rgb("#8a6a7a"))
  tag(185, 196, "a")

  // ---------- 粉色手袋 ----------
  draw.line(P(246, 44), P(300, 32), P(360, 40), P(376, 62), P(378, 110), P(370, 138),
    P(310, 146), P(252, 142), P(244, 100), fill: rgb("#e85c8b"), stroke: (paint: rgb("#c9406e"), thickness: 0.8pt), close: true)
  draw.line(P(252, 60), P(300, 52), P(352, 58), stroke: (paint: rgb("#f08cab"), thickness: 1.2pt))
  draw.line(P(258, 90), P(318, 82), stroke: (paint: rgb("#f08cab"), thickness: 1.0pt))
  draw.line(P(258, 124), P(340, 128), stroke: (paint: rgb("#d14775"), thickness: 1.0pt))

  // ---------- 小玻璃瓶与瓶盖 ----------
  draw.rect(P(403, 40), P(437, 50), fill: rgb("#2a3560"), stroke: none)   // 瓶盖
  draw.rect(P(404, 48), P(436, 100), fill: rgb("#e9eef0"), stroke: (paint: rgb("#b8c2c8"), thickness: 0.8pt))
  draw.rect(P(410, 60), P(430, 86), fill: rgb("#f7fafb"), stroke: none)
  draw.line(P(448, 92), P(474, 104), P(480, 114), P(462, 112), P(446, 100),
    fill: rgb("#1e2230"), stroke: none, close: true)  // 小深色盖
  tag(477, 48, "c")
  // 瓶身投影
  ell(430, 108, 28, 8, fill: rgb("#e2e0de"))
  tag(414, 185, "b")

  // ---------- 金色边框化妆镜 ----------
  draw.line(P(568, 58), P(608, 40), P(680, 48), P(700, 78), P(684, 148), P(656, 166),
    P(592, 164), P(570, 120), fill: rgb("#c9a35c"), stroke: (paint: rgb("#a9853f"), thickness: 1.0pt), close: true)
  draw.line(P(585, 66), P(610, 54), P(668, 60), P(682, 82), P(670, 136), P(650, 150),
    P(604, 148), P(588, 120), fill: rgb("#2f3f5c"), stroke: none, close: true)
  draw.line(P(590, 140), P(675, 68), stroke: (paint: rgb("#8fa3bd"), thickness: 2pt))
  draw.line(P(612, 144), P(668, 110), stroke: (paint: rgb("#5b6f8c"), thickness: 1.2pt))
  tag(728, 67, "e")

  // ---------- 蓝色布袋 ----------
  draw.line(P(802, 48), P(850, 34), P(904, 44), P(920, 74), P(918, 126), P(892, 144),
    P(826, 142), P(802, 110), fill: rgb("#3d57b5"), stroke: (paint: rgb("#2c3f8a"), thickness: 0.9pt), close: true)
  draw.line(P(818, 66), P(860, 58), P(898, 68), stroke: (paint: rgb("#6a82d4"), thickness: 1.4pt))
  draw.line(P(816, 100), P(880, 92), stroke: (paint: rgb("#2c3f8a"), thickness: 1.2pt))
  tag(868, 64, "f")

  // ---------- 香薰蜡烛盒（右） ----------
  draw.line(P(990, 78), P(1068, 88), P(1090, 220), P(1004, 237),
    fill: rgb("#f4f1ee"), stroke: (paint: rgb("#cfcac6"), thickness: 0.8pt), close: true)
  draw.line(P(1030, 96), P(1058, 90), P(1076, 112), P(1072, 140), P(1046, 158), P(1024, 150),
    P(1018, 124), P(1024, 104), fill: rgb("#e3375e"), stroke: none, close: true)
  draw.line(P(1034, 174), P(1074, 182), P(1080, 208), P(1050, 218), P(1034, 200),
    fill: rgb("#e3375e"), stroke: none, close: true)
  draw.content(P(1058, 132), anchor: "center", text(font: "Arial", size: 4.6pt, fill: rgb("#f6e9ec"))[earthly])
  draw.content(P(1058, 139), anchor: "center", text(font: "Arial", size: 3.4pt, fill: rgb("#f6e9ec"))[candle])
  tag(950, 222, "g")

  // ---------- 其余标注与细节 ----------
  tag(665, 198, "d")
  // 黄色小月牙
  draw.circle(P(785, 228), radius: 10 * u, fill: rgb("#f2c94c"), stroke: none)
  draw.circle(P(789, 223), radius: 9 * u, fill: rgb("#f3f2f1"), stroke: none)
}, length: 1cm)
