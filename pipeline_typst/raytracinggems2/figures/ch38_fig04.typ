// ============================================================
// 图 38-4：LOD 切换导致的伪阴影（849×393 像素）
// 左侧为彩色怪物渲染（矢量示意近似），右侧为 LOD0/LOD1 曲线、
// 光源与眼睛箭头、伪阴影交点标注；底部绿色分隔线。
// ============================================================
#set page(width: 849pt, height: 393pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 393), fill: white, stroke: none)

  // ---------------- 左侧：怪物渲染示意 ----------------
  // 天空背景渐变（上紫灰、中白）
  draw.rect(P(92, 8), P(394, 135), fill: rgb(175, 178, 205), stroke: none)
  draw.rect(P(92, 135), P(394, 250), fill: rgb(235, 236, 245), stroke: none)
  // 地面与水面反光
  draw.rect(P(92, 250), P(394, 330), fill: rgb(225, 228, 235), stroke: none)
  // 小椭圆（多边形近似）
  let oval(cx, cy, rx, ry, fill) = {
    let pts = ()
    for i in range(24) {
      let a = 2 * calc.pi * i / 24
      pts.push(P(cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
    }
    draw.line(..pts, close: true, fill: fill, stroke: none)
  }
  for (x, y, w, h, c) in (
    (100, 285, 80, 12, rgb(150, 190, 200)), (190, 300, 60, 9, rgb(170, 205, 215)),
    (270, 278, 100, 14, rgb(160, 195, 205)), (110, 250, 70, 10, rgb(185, 160, 120)),
    (250, 245, 90, 10, rgb(190, 170, 130)),
  ) {
    oval(x + w / 2, y + h / 2, w / 2, h / 2, c)
  }
  // 两侧蓝绿色灌木
  for (cx, cy, r, c) in (
    (140, 180, 22, rgb(30, 120, 110)), (130, 205, 24, rgb(40, 140, 120)),
    (160, 215, 20, rgb(30, 110, 150)), (205, 195, 22, rgb(25, 105, 110)),
    (225, 210, 18, rgb(35, 130, 140)), (295, 190, 20, rgb(35, 115, 150)),
    (320, 205, 20, rgb(30, 105, 130)), (340, 185, 16, rgb(45, 130, 120)),
    (370, 200, 16, rgb(40, 115, 140)),
  ) {
    draw.circle(P(cx, cy), radius: r, fill: c, stroke: none)
  }
  // 中央金黄色怪物：躯干、头、耳朵、手臂、腿（多边形示意）
  let gold = rgb(198, 160, 45)
  let gold-d = rgb(140, 105, 25)
  let body = ((165, 245), (150, 200), (155, 150), (175, 105), (195, 80), (215, 95),
    (235, 85), (255, 100), (275, 130), (290, 170), (285, 215), (270, 250),
    (245, 260), (225, 245), (200, 255), (180, 245))
  let pp = ()
  for q in body { pp.push(P(q.at(0), q.at(1))) }
  draw.line(..pp, close: true, fill: gold, stroke: 1.2pt + gold-d)
  // 头与耳
  draw.circle(P(215, 112), radius: 34, fill: gold, stroke: 1.2pt + gold-d)
  draw.line(..(P(190, 90), P(176, 48), P(203, 80)), close: true, fill: gold, stroke: 1.2pt + gold-d)
  draw.line(..(P(228, 85), P(262, 45), P(250, 90)), close: true, fill: gold, stroke: 1.2pt + gold-d)
  // 左臂上举、右臂外伸
  draw.line(..(P(160, 170), P(120, 140), P(108, 108), P(120, 92), P(138, 118), P(170, 150)),
    close: true, fill: gold, stroke: 1.2pt + gold-d)
  draw.line(..(P(285, 175), P(330, 150), P(350, 128), P(365, 138), P(338, 175), P(300, 205)),
    close: true, fill: gold, stroke: 1.2pt + gold-d)
  // 双腿
  draw.line(..(P(180, 245), P(165, 295), P(155, 322), P(172, 325), P(192, 285), P(205, 255)),
    close: true, fill: gold, stroke: 1.2pt + gold-d)
  draw.line(..(P(240, 250), P(245, 300), P(250, 330), P(268, 328), P(270, 285), P(262, 250)),
    close: true, fill: gold, stroke: 1.2pt + gold-d)
  // 体表斑点纹理（示意）
  for (cx, cy) in ((200, 130), (235, 140), (180, 165), (215, 180), (255, 170), (195, 210),
    (240, 210), (220, 60), (240, 65), (125, 120), (345, 145), (170, 290), (260, 303)) {
    draw.circle(P(cx, cy), radius: 2.6, fill: gold-d, stroke: none)
  }

  // ---------------- 右侧：LOD 曲线与伪阴影 ----------------
  // 深绿 LOD0 曲线
  draw.line(..(P(452, 160), P(500, 178), P(545, 195), P(585, 206), P(604, 232), P(616, 272), P(628, 326)),
    stroke: 2.2pt + rgb(25, 90, 45))
  // 浅绿 LOD1 折线
  draw.line(..(P(440, 188), P(520, 198), P(585, 206), P(612, 214), P(612, 320)),
    stroke: 2.2pt + rgb(175, 215, 45))
  // 交点高亮
  draw.circle(P(585, 206), radius: 5.5, fill: rgb(200, 225, 80), stroke: 1.2pt + black)
  // 光照方向（向上箭头）
  draw.line(P(585, 214), P(585, 58), stroke: 1.6pt + black, mark: (end: "stealth", scale: 0.8, fill: black))
  draw.content(P(585, 44), anchor: "center", text(size: 19pt)[光源])
  // 视线方向（向左箭头）
  draw.line(P(700, 218), P(614, 218), stroke: 1.6pt + black, mark: (end: "stealth", scale: 0.8, fill: black))
  draw.content(P(704, 218), anchor: "west", text(size: 19pt)[观察者])
  // 文字标注
  draw.content(P(444, 152), anchor: "west", text(size: 19pt)[LOD#sub[0]])
  draw.content(P(442, 188), anchor: "west", text(size: 19pt)[LOD#sub[1]])
  draw.content(P(605, 150), anchor: "west", text(size: 19pt)[伪阴影])
  // 底部绿色分隔线
  draw.line(P(14, 360), P(836, 360), stroke: 5pt + rgb(0, 71, 49))
})
