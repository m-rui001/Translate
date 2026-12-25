// ============================================================
//  图 4.1（原 ch04_fig1.png） 儿童群体中生物医学与精神科病态的
//  非随机分布：60 个人形图标中 9 个深色（15%），配 15% 饼图。
//  原图 1053×596；坐标系沿用原图像素坐标（y 向下）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_figkit.typ": *

#let W = 1053
#let H = 596
#let wcm = 16
#let u = wcm / W
#let K = make-kit(u)
#let (rect, circle, ellipse, ln, arr, pl, curve, bez, txt, mtext, tick, tagbox) = K

#figpage(W, H, wcm, context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)

  let c-light = rgb("#a9cf97")
  let c-dark = rgb("#4b8a3c")

  // 人形图标：以 (x, y) 为中心；female 为裙装，male 为直筒躯干
  let person(x, y, c, female: false) = {
    // 头部
    circle(x, y - 24, 8, fill: c, stroke: none)
    // 躯干
    if female {
      pl(((x - 6.5, y - 14), (x + 6.5, y - 14), (x + 15, y + 10), (x - 15, y + 10)), fill: c, stroke: none, close: true)
    } else {
      rect(x - 8.5, y - 14, x + 8.5, y + 10, fill: c, stroke: none, radius: 3pt)
    }
    // 手臂
    ln((x - 12, y - 8), (x - 18, y + 5), stroke: st(c, 3.8pt))
    ln((x + 12, y - 8), (x + 18, y + 5), stroke: st(c, 3.8pt))
    // 双腿
    ln((x - 5, y + 10), (x - 5, y + 26), stroke: st(c, 4.5pt))
    ln((x + 5, y + 10), (x + 5, y + 26), stroke: st(c, 4.5pt))
  }

  // ---------- 左侧 9×6 人形图标阵列（共 54 个，9 个深色 = 16.7%）----------
  // 深色（有生物医学/精神科病态）位置：第 1 行第 5 个；第 2 行第 2、7 个；
  // 第 3 行第 7 个；第 4 行第 3 个；第 5 行第 4、6、8 个；第 6 行第 7 个（共 9/54）。
  let dark-pos = ((0, 4), (1, 1), (1, 6), (2, 6), (3, 2), (4, 3), (4, 5), (4, 7), (5, 6))
  for r in range(6) {
    for c in range(9) {
      let cx = 27 + c * 57
      let cy = 40 + r * 91
      // 原图男女交替排列
      let female = calc.rem(r + c, 2) == 0
      let dark = dark-pos.contains((r, c))
      person(cx, cy, if dark { c-dark } else { c-light }, female: female)
    }
  }

  // ---------- 右侧标题 ----------
  txt(785, 62, [生物医学/精神科病态], size: 10.2pt, weight: "bold")
  txt(785, 94, [与卫生服务利用], size: 10.2pt, weight: "bold")

  // ---------- 右侧饼图：浅色 85%，深色 15% ----------
  let cx = 790
  let cy = 316
  let rad = 160
  // 浅色整圆
  circle(cx, cy, rad, fill: rgb("#b7d6a8"), stroke: st(luma(150), 1.4pt))
  // 深色扇区（自 12 点顺时针 54° = 15%）
  let wedge = ((cx, cy),) + range(0, 31).map(i => {
    let a = (36 + 54 * i / 30) * 1deg
    (cx + rad * calc.cos(a), cy - rad * calc.sin(a))
  })
  pl(wedge, fill: c-dark, stroke: none, close: true)
  // 扇区之间的白色分隔缝
  ln((cx, cy), (cx, cy - rad), stroke: st(white, 3.2pt))
  ln((cx, cy), (cx + rad * calc.cos(36deg), cy - rad * calc.sin(36deg)), stroke: st(white, 3.2pt))
  // 外缘描边
  circle(cx, cy, rad, fill: none, stroke: st(luma(150), 1.6pt))

  // ---------- 底部图例 ----------
  person(626, 548, c-light, female: true)
  txt(668, 548, [\= 80-85%], size: 8.4pt, weight: "bold", anchor: "west")
  person(822, 548, c-dark, female: false)
  txt(864, 548, [\= 15-20%], size: 8.4pt, weight: "bold", anchor: "west")
}, length: 1cm))
