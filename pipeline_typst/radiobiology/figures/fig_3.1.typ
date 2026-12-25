// =====================================================================
// 图 3.1 —— 电离辐射对细胞膜组分的损伤示意
// 原图：pipeline_typst/radiobiology/figures/fig_3.1.png（1248×852 px）
// 由左至右：辐射标志、水辐解产生 •OH、膜蛋白（通道蛋白/糖蛋白）、
// 磷脂双分子层、糖链、脂质过氧化与蛋白自由基形成的文字说明框。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 1248
#set page(width: W * 1cm, height: 852 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

// 颜色
#let c-oh = rgb(225, 40, 40)
#let c-blue = rgb(60, 90, 170)
#let c-tail = rgb(215, 180, 90)
#let c-red = rgb(190, 35, 30)
#let c-box = rgb(220, 230, 245)

// 水分子：红氧 + 两个灰白氢
#let water(x, y) = {
  draw.circle(P(x, y), radius: 11 * u, fill: c-red, stroke: none)
  draw.circle(P(x - 8, y + 7), radius: 6 * u, fill: rgb(200, 200, 205), stroke: none)
  draw.circle(P(x + 8, y + 6), radius: 6 * u, fill: rgb(225, 225, 230), stroke: none)
}
// 羟自由基文字
#let oh(x, y) = draw.content(P(x, y), text(size: 8pt, fill: c-oh)[•OH], anchor: "center")

#context canvas({
  draw.rect(P(0, 0), P(1248, 852), fill: white, stroke: none)

  // ---------- 左上角辐射警告三角 ----------
  draw.line(P(205, 113), P(268, 222), P(142, 222), fill: rgb(250, 210, 40), stroke: 2.5pt + black, close: true)
  // 三叶形标志（中心圆 + 三个扇叶）
  draw.circle(P(205, 183), radius: 7 * u, fill: black, stroke: none)
  for a in (0deg, 120deg, 240deg) {
    draw.circle(P(205 + 14 * calc.sin(a), 183 - 14 * calc.cos(a)), radius: 9 * u, fill: black, stroke: none)
    draw.line(P(205, 183), P(205 + 27 * calc.sin(a - 25deg), 183 - 27 * calc.cos(a - 25deg)), stroke: 5pt + black)
    draw.line(P(205, 183), P(205 + 27 * calc.sin(a + 25deg), 183 - 27 * calc.cos(a + 25deg)), stroke: 5pt + black)
  }
  // 橙色闪电箭头
  draw.line(P(232, 205), P(258, 232), P(236, 250), P(268, 288), fill: rgb(225, 110, 30), stroke: 1pt + rgb(200, 90, 20), close: true)

  // ---------- 磷脂双分子层（头部圆球两排 + 黄色波浪尾） ----------
  // 尾部波浪线
  for i in range(22) {
    let x = 345 + i * 16.5
    for yy in (300, 452) {
      let dir = if yy < 400 { 1 } else { -1 }
      let pts = ()
      for k in range(9) {
        pts.push(P(x + 4 * calc.sin(k * 70deg), yy + dir * k * 8.8))
      }
      draw.line(..pts, stroke: 1.5pt + c-tail)
    }
  }
  // 两排头部（上层略高，下层略低；中间被蛋白占据的位置留空）
  for i in range(19) {
    let x = 312 + i * 21
    for (yy, has) in ((278, true), (478, true)) {
      draw.circle(P(x, yy), radius: 13.5 * u, fill: c-blue, stroke: rgb(40, 60, 130) + 0.5pt)
    }
  }
  // 两个膜蛋白（灰色椭圆）
  draw.circle(P(368, 392), radius: (16 * u, 105 * u), fill: rgb(215, 215, 215), stroke: 1pt + rgb(150, 150, 150))
  draw.circle(P(527, 392), radius: (17 * u, 108 * u), fill: rgb(215, 215, 215), stroke: 1pt + rgb(150, 150, 150))

  // ---------- 膜外糖链（橙色与黄色小六边形串） ----------
  for (sx, sy, n, col) in ((453, 155, 6, rgb(245, 190, 30)), (505, 175, 5, rgb(235, 130, 40))) {
    for k in range(n) {
      let px = sx + 4 * calc.sin(k * 60deg)
      let py = sy - k * 13
      draw.circle(P(px, py), radius: 5.5 * u, fill: col, stroke: none)
    }
  }

  // ---------- 水分子与 •OH ----------
  water(295, 185)
  water(90, 235)
  water(285, 278)
  water(370, 310)
  water(45, 338)
  water(640, 200)
  water(715, 355)
  water(180, 360)
  oh(180, 240)
  oh(335, 220)
  oh(640, 230)
  oh(110, 380)
  oh(665, 400)
  // 水 → •OH 箭头
  draw.line(P(115, 238), P(160, 238), stroke: 1pt + black)
  draw.line(P(160, 238), P(150, 234), stroke: 1pt + black)
  draw.line(P(160, 238), P(150, 242), stroke: 1pt + black)

  // ---------- 各组分标注与转化关系 ----------
  // 糖类
  draw.content(P(625, 160), text(size: 8pt, weight: "bold")[糖类（CH）], anchor: "center")
  draw.line(P(700, 158), P(742, 158), stroke: 1pt + black)
  draw.line(P(742, 158), P(732, 153), stroke: 1pt + black)
  draw.line(P(742, 158), P(732, 163), stroke: 1pt + black)
  draw.content(P(765, 155), text(size: 8pt, fill: c-oh)[C•], anchor: "center")
  draw.content(P(785, 130), text(size: 8pt)[+ O₂], anchor: "center")

  // 脂质
  draw.content(P(628, 350), text(size: 8pt, weight: "bold")[脂质（LH）], anchor: "center")
  draw.content(P(686, 395), text(size: 8pt, fill: c-oh)[L•], anchor: "center")
  // 蛋白
  draw.content(P(258, 348), text(size: 8pt, weight: "bold")[蛋白质（P）], anchor: "center")
  draw.content(P(266, 400), text(size: 8pt, fill: c-oh)[P•], anchor: "center")
  draw.content(P(288, 435), text(size: 8pt)[+O₂], anchor: "center")
  draw.content(P(228, 470), text(size: 8pt, fill: c-oh, weight: "bold")[POO•], anchor: "center")
  draw.line(P(268, 415), P(268, 450), stroke: 0.8pt + c-oh)
  draw.line(P(268, 450), P(263, 442), stroke: 0.8pt + c-oh)
  draw.line(P(268, 450), P(273, 442), stroke: 0.8pt + c-oh)

  // 红色虚线：自由基各向扩散路径
  let dash = (paint: c-red, thickness: 0.8pt, dash: "dashed")
  draw.line(P(265, 285), P(490, 285), stroke: dash)
  draw.line(P(265, 300), P(465, 330), stroke: dash)
  draw.line(P(590, 290), P(690, 255), stroke: dash)
  draw.line(P(590, 320), P(690, 350), stroke: dash)
  draw.line(P(690, 375), P(770, 420), stroke: dash)
  draw.line(P(600, 400), P(685, 440), stroke: dash)
  draw.line(P(300, 240), P(440, 215), stroke: dash)

  // 膜上的指引线
  draw.line(P(392, 505), P(345, 535), stroke: 1pt + black)
  draw.content(P(270, 540), text(size: 8pt)[门控通道], anchor: "center")
  draw.line(P(543, 500), P(560, 522), stroke: 1pt + black)
  draw.content(P(622, 528), text(size: 8pt)[糖蛋白], anchor: "center")
  // 竖排“Membrane bilayer”
  draw.content(P(750, 330), rotate(90deg, reflow: true, text(size: 8pt)[膜双分子层]), anchor: "center")

  // ---------- 文字说明框 ----------
  // 上框：糖类
  draw.rect(P(548, 8), P(933, 130), fill: c-box, stroke: none)
  draw.content(P(558, 24), text(size: 8pt)[*糖类：*夺氢、], anchor: "mid-west")
  draw.content(P(558, 46), text(size: 8pt)[歧化、重排、脱去], anchor: "mid-west")
  draw.content(P(558, 68), text(size: 8pt)[H₂O 或 ROH。依赖 pH。], anchor: "mid-west")
  draw.content(P(558, 90), text(size: 8pt)[在 DNA 中导致碱基脱落。], anchor: "mid-west")

  // 左下框：蛋白自由基形成
  draw.rect(P(4, 745), P(560, 848), fill: c-box, stroke: none)
  draw.content(P(12, 762), text(size: 8pt)[*蛋白自由基形成* P•：Trp、Tyr、His > Met、Cys >> Gly], anchor: "mid-west")
  draw.content(P(12, 787), text(size: 8pt)[α 位夺氢，依赖 pH], anchor: "mid-west")
  draw.content(P(12, 812), text(size: 8pt)[蛋白质羰基化、断裂], anchor: "mid-west")

  // 右下框：脂质过氧化
  draw.rect(P(704, 580), P(1244, 745), fill: c-box, stroke: none)
  draw.content(P(714, 600), text(size: 8pt)[*脂质过氧化：*始于多不饱和], anchor: "mid-west")
  draw.content(P(714, 628), text(size: 8pt)[链延长，细胞内产生多种自由基], anchor: "mid-west")
  draw.content(P(714, 656), text(size: 8pt)[影响膜完整性与通道], anchor: "mid-west")
  draw.content(P(714, 684), text(size: 8pt)[功能], anchor: "mid-west")
})
