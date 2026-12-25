// ============================================================
// 练习题图(p120 第 3 题)-- 三幅情境线稿:(d) Gift Giving(赠礼)、
// (e) Joint Action(共同操作设备/咖啡机)、(f) Memories(回忆:想着埃菲尔铁塔)
// 均为浅灰细线稿,上方为衬线小标题。
// 原图:figures/fig_ex_p120_3.png(733×299 px);坐标系沿用原图像素(y 向下)
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 733
#let H = 299
#let wcm = 14
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#4a4a4a")
#let serif = ("Times New Roman", "Liberation Serif", "Noto Serif SC")
#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: serif, lang: "en", size: 7pt)

#let L(pts, th: 1.2pt, paint: ink, fill: none, close: false) = {
  draw.line(..pts.map(((x, y)) => P(x, y)), stroke: (paint: paint, thickness: th),
    fill: fill, close: close)
}
#let E(cx, cy, rx, ry, rot: 0deg, fill: white, th: 1.2pt, paint: ink) = {
  let pts = range(0, 41).map(i => {
    let a = i / 40 * 2 * calc.pi
    let x = rx * calc.cos(a)
    let y = ry * calc.sin(a)
    let c = calc.cos(rot)
    let s = calc.sin(rot)
    (cx + x * c - y * s, cy + x * s + y * c)
  })
  draw.line(..pts.map(((x, y)) => P(x, y)), fill: fill,
    stroke: (paint: paint, thickness: th), close: true)
}
// 头
#let head(cx, cy, rx: 17, ry: 22, rot: 0deg) = E(cx, cy, rx, ry, rot: rot, fill: white, th: 1.25pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let title(x, s) = draw.content(P(x, 22), anchor: "west",
    text(font: serif, size: 15pt, fill: rgb("#222222"), s))
  title(8, "(d) Gift Giving")
  title(232, "(e) Joint Action")
  title(475, "(f) Memories")

  // ================= (d) Gift Giving =================
  // 左侧递礼者
  head(49, 100)
  L(((28, 128), (46, 118), (66, 122), (74, 140), (72, 180), (68, 212), (58, 212),
     (56, 172), (40, 172), (38, 212), (28, 212), (26, 170), (22, 140)), fill: white, th: 1.2pt, close: true)
  // 伸向礼盒的手臂
  L(((68, 138), (82, 150), (96, 158), (100, 170), (90, 174), (74, 164), (62, 152)),
    fill: white, th: 1.15pt, close: true)
  // 双腿与脚
  L(((32, 212), (30, 240), (26, 250), (40, 252), (44, 240), (46, 212)), th: 1.2pt)
  L(((62, 212), (64, 238), (60, 250), (74, 252), (78, 240), (78, 212)), th: 1.2pt)
  // 右侧受礼者
  head(150, 134, rx: 18, ry: 22)
  L(((130, 160), (146, 150), (166, 156), (174, 176), (172, 214), (168, 240), (158, 240),
     (156, 200), (140, 200), (138, 240), (128, 240), (126, 198), (124, 172)), fill: white, th: 1.2pt, close: true)
  // 伸出的手
  L(((130, 168), (118, 178), (110, 188), (118, 196), (134, 188), (140, 180)),
    fill: white, th: 1.15pt, close: true)
  // 礼物盒堆(三层,带丝带)
  draw.rect(P(76, 130), P(122, 172), fill: white, stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(99, 130), P(99, 172), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(76, 150), P(122, 150), stroke: (paint: ink, thickness: 1.0pt))
  draw.rect(P(84, 112), P(116, 130), fill: white, stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(100, 112), P(100, 130), stroke: (paint: ink, thickness: 1.0pt))
  // 盒顶蝴蝶结
  L(((94, 112), (88, 104), (96, 106), (100, 112)), th: 1.0pt)
  L(((100, 112), (106, 104), (112, 108), (106, 112)), th: 1.0pt)

  // ================= (e) Joint Action =================
  // 柜台(立体箱体)
  L(((250, 146), (362, 138), (480, 158), (390, 172)), fill: white, th: 1.2pt, close: true)
  L(((250, 146), (390, 172), (392, 292), (250, 262)), fill: white, th: 1.2pt, close: true)
  L(((390, 172), (480, 158), (482, 270), (392, 292)), fill: white, th: 1.2pt, close: true)
  // 左侧操作者
  head(310, 55, rx: 16, ry: 21, rot: 18deg)
  // 上身俯身
  L(((286, 86), (302, 76), (324, 78), (340, 96), (348, 122), (340, 140), (300, 144),
     (282, 122)), fill: white, th: 1.2pt, close: true)
  // 手臂伸向机器
  L(((336, 106), (356, 118), (374, 132), (370, 144), (354, 140), (334, 124)),
    fill: white, th: 1.15pt, close: true)
  L(((290, 110), (308, 128), (326, 140), (330, 152), (316, 152), (296, 138), (284, 124)),
    fill: white, th: 1.15pt, close: true)
  // 手握手柄/工具
  L(((336, 142), (356, 126), (372, 116), (382, 122), (368, 136), (350, 150)),
    fill: white, th: 1.15pt, close: true)
  // 右侧操作者
  head(394, 60, rx: 16, ry: 21, rot: -6deg)
  L(((374, 86), (390, 78), (410, 82), (424, 100), (428, 128), (416, 154), (386, 154),
     (378, 132), (374, 106)), fill: white, th: 1.2pt, close: true)
  // 双臂
  L(((396, 104), (408, 122), (414, 138), (406, 146), (394, 132), (386, 116)), th: 1.15pt)
  L(((424, 110), (430, 130), (426, 148), (416, 150)), th: 1.15pt)
  // 咖啡机/器具(圆筒 + 把手 + 面板)
  L(((388, 122), (416, 120), (420, 158), (392, 160)), fill: white, th: 1.15pt, close: true)
  E(404, 121, 15, 5, fill: white, th: 1.1pt)
  L(((412, 130), (426, 132), (428, 146), (418, 148)), th: 1.1pt)
  // 台面上的两个深色圆钮
  E(406, 166, 9, 4, fill: rgb("#333333"), th: 0.8pt, paint: rgb("#333333"))
  E(458, 166, 9, 4, fill: rgb("#333333"), th: 0.8pt, paint: rgb("#333333"))

  // ================= (f) Memories =================
  // 思考者(托腮)
  head(524, 202, rx: 16, ry: 20, rot: 12deg)
  L(((506, 226), (520, 220), (540, 224), (552, 244), (556, 270), (548, 292), (512, 292),
     (498, 268), (498, 244)), fill: white, th: 1.2pt, close: true)
  // 托腮手臂
  L(((498, 250), (504, 230), (514, 222), (520, 230), (514, 244), (512, 262)), th: 1.15pt)
  // 大小渐变的小气泡
  for (bx, by, br) in ((560, 176, 5), (576, 160, 8), (596, 145, 12)) {
    E(bx, by, br, br, fill: white, th: 1.0pt)
  }
  // 回忆大泡泡(椭圆)
  E(668, 102, 66, 44, fill: white, th: 1.2pt)
  // 泡泡内:埃菲尔铁塔
  L(((664, 52), (672, 52), (674, 70), (678, 110), (660, 110), (662, 70)), th: 1.1pt)
  L(((666, 60), (656, 86), (660, 110)), th: 0.9pt)
  L(((670, 60), (680, 86), (676, 110)), th: 0.9pt)
  L(((660, 96), (678, 96)), th: 1.0pt)
  L(((662, 104), (676, 104)), th: 1.0pt)
  L(((668, 52), (668, 40)), th: 0.9pt)
  // 泡泡内:小桌与两个人
  L(((626, 128), (650, 126), (650, 132), (626, 134)), fill: white, th: 1.0pt, close: true)
  L(((632, 134), (632, 150)), th: 1.0pt)
  L(((644, 134), (644, 150)), th: 1.0pt)
  E(622, 118, 4.5, 5.5, fill: white, th: 1.0pt)
  E(652, 118, 4.5, 5.5, fill: white, th: 1.0pt)
  L(((618, 124), (626, 124), (628, 140), (618, 140)), th: 0.9pt)
  L(((648, 124), (658, 124), (660, 140), (648, 140)), th: 0.9pt)
  // 泡泡内远景轮廓(城市/云)
  L(((608, 122), (616, 108), (626, 114), (638, 98), (650, 112), (664, 116), (680, 104),
     (694, 114), (706, 108), (720, 122)), th: 0.9pt)
}, length: 1cm)
