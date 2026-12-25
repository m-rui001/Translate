// =====================================================================
// 图 6.36 —— 用于高效模具冷却的表面中空结构（四类冷却布置）
// 原图：figures/fig6.36.jpg（677×755）
// 结构：上方：型腔壁冷却（点阵肋冷却型腔壁）；中部：绿色
//       型腔；左侧：滑块冷却（滑块冷却）；右下：肋片冷却
//       （加强筋冷却）。均以蓝紫色细管表示冷却水道。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 677
#let H = 755
#let kit = kit(W, H, wcm: 12.5)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 12.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let blue = rgb("#5a6aa8")
#let blue2 = rgb("#3f4a80")
#let green = rgb("#3ac0a8")
#let green2 = rgb("#2a9080")
#let red = rgb("#d83a2a")

// 标注框
#let callout(x0, y0, x1, y1, label) = {
  rect(x0, y0, x1, y1, fill: white, stroke: 0.9pt + rgb("#333333"))
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), anchor: "center", text(size: 10.5pt, fill: black, label))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 顶部：型腔壁冷却（细密点阵）============
  // 两根长水平进回水主管
  for k in range(2) {
    let y = 22 + k * 26
    draw.rect(P(290, y), P(540, y + 10), fill: blue, stroke: 0.5pt + blue2, radius: 2pt)
  }
  // 下方一排竖直 U 形小肋（密排）
  for i in range(16) {
    let x = 300 + i * 14
    draw.rect(P(x, 58), P(x + 5, 150 + calc.rem(i * 7, 20)), fill: blue, stroke: 0.4pt + blue2)
  }
  // 主管左端弯头
  pl(((288, 22), (282, 22), (282, 58), (290, 58)), close: true, fill: blue, stroke: 0.5pt + blue2)
  pl(((288, 48), (282, 48), (282, 84), (290, 84)), close: true, fill: blue, stroke: 0.5pt + blue2)

  // ============ 中上：型腔壁冷却点阵壳体 ============
  // 曲面壳体（蓝紫色点阵，用多个小圆表示节点）
  let shellPts = ()
  // 上表面：大椭圆区域
  ell(392, 256, 140, 46, fill: rgb("#c8cce8"), stroke: 0.6pt + blue2)
  // 用网格小圆表现点阵
  for r in range(0, 9) {
    for c in range(0, 22) {
      let x = 258 + c * 12.5
      let y = 226 + r * 7.5 + calc.sin(c * 0.3) * 3
      let inEll = ((x - 392) / 132) * ((x - 392) / 132) + ((y - 252) / 42) * ((y - 252) / 42) < 1
      if inEll {
        circle(x, y, 3.4, fill: blue, stroke: none)
      }
    }
  }
  // 壳体下缘的立体侧壁（深蓝紫）
  pl(((262, 262), (522, 262), (520, 318), (500, 344), (470, 358), (420, 366), (370, 360), (320, 344), (288, 320), (264, 292)), close: true, fill: rgb("#8a92c8"), stroke: 0.6pt + blue2)
  // 侧壁小孔（白色小圆）
  for i in range(24) {
    let x = 286 + calc.rem(i * 37, 220)
    let y = 286 + calc.rem(i * 23, 56)
    circle(x, y, 4.5, fill: rgb("#e8eaf6"), stroke: 0.4pt + blue2)
  }
  // 右侧孔口（圆环）
  ell(500, 236, 22, 13, fill: rgb("#8a92c8"), stroke: 0.8pt + blue2)
  ell(500, 236, 10, 6, fill: rgb("#3a3a5a"), stroke: none)
  // 顶部两根主管连接
  ln((370, 150), (382, 208), stroke: st(blue, 8pt))
  ln((430, 150), (440, 208), stroke: st(blue, 8pt))

  callout(480, 150, 664, 194, [型腔壁冷却])
  // 红色指示箭头
  pl(((568, 196), (552, 196), (552, 214), (536, 214), (540, 224), (520, 214), (534, 204), (552, 204), (552, 196)), close: true, fill: red, stroke: none)
  ln((570, 196), (578, 212), stroke: st(red, 1.6pt))

  // ============ 中部：绿色型腔 ============
  // 大块绿色零件（轴测）
  let body = ((238, 390), (300, 360), (420, 348), (540, 372), (600, 400), (600, 470), (540, 530), (430, 520), (320, 478), (240, 440))
  pl(body, close: true, fill: green, stroke: 0.8pt + green2)
  // 上表面（浅绿）
  pl(((238, 390), (300, 360), (420, 348), (540, 372), (600, 400), (520, 430), (400, 424), (290, 408)), close: true, fill: rgb("#6ad8c4"), stroke: 0.6pt + green2)
  // 侧面凹腔
  pl(((300, 438), (440, 452), (520, 430), (520, 482), (440, 502), (300, 486)), close: true, fill: rgb("#2aa08c"), stroke: 0.6pt + green2)
  // 右侧凸台
  draw.rect(P(540, 410), P(604, 470), fill: green, stroke: 0.8pt + green2)
  draw.rect(P(552, 420), P(592, 458), fill: rgb("#2aa08c"), stroke: 0.6pt + green2)
  // 顶部放射状肋
  for k in range(6) {
    let a = k * 60deg
    ln((430, 396), (430 + 62 * calc.cos(a), 396 + 18 * calc.sin(a)), stroke: st(green2, 3pt))
  }

  // ============ 左侧：滑块冷却 ============
  callout(12, 268, 180, 314, [滑块冷却])
  // 左：圆形滑块（带径向水道）
  circle(88, 366, 44, fill: rgb("#2ac0a8"), stroke: 0.8pt + green2)
  circle(88, 366, 34, fill: rgb("#5ad8c4"), stroke: 0.6pt + green2)
  for k in range(8) {
    let a = k * 45deg
    draw.rect(P(84 + 22 * calc.cos(a), 362 + 22 * calc.sin(a)), P(92 + 22 * calc.cos(a), 370 + 22 * calc.sin(a)), fill: blue, stroke: none)
  }
  // 滑块冷却管（盘绕）
  for k in range(4) {
    circle(88, 366, 10 + k * 7, stroke: st(blue, 2.5pt))
  }
  // 侧边小凸台
  draw.rect(P(132, 352), P(160, 366), fill: green, stroke: 0.6pt + green2)
  // 下方盘管锥体（蓝紫色盘绕水道）
  ell(104, 470, 44, 16, fill: rgb("#5a6aa8"), stroke: 0.7pt + blue2)
  ell(104, 470, 30, 10, fill: rgb("#c8cce8"), stroke: 0.5pt + blue2)
  for k in range(9) {
    let x = 74 + k * 8
    ln((x, 486), (x + (k - 4) * 2.4, 590 - calc.rem(k * 7, 14)), stroke: st(blue, 5pt))
  }
  // 红色指示箭头（指向滑块）
  ln((200, 420), (162, 396), stroke: st(red, 1.6pt))
  pl(((176, 388), (164, 396), (180, 398)), close: true, fill: red, stroke: none)

  // ============ 右下：肋片冷却 ============
  callout(404, 600, 554, 646, [肋片冷却])
  // 底部绿色基座与蓝色肋
  draw.rect(P(480, 654), P(640, 700), fill: rgb("#7ad8c8"), stroke: 0.6pt + green2)
  for k in range(6) {
    let x = 494 + k * 24
    draw.rect(P(x, 664), P(x + 8, 742), fill: blue, stroke: 0.4pt + blue2)
  }
  // 上方水平主管
  draw.rect(P(488, 650), P(650, 688), fill: blue, stroke: 0.6pt + blue2, radius: 2pt)
  ell(650, 668, 12, 19, fill: blue, stroke: 0.6pt + blue2)
  // 红色指示箭头
  ln((470, 650), (430, 620), stroke: st(red, 1.6pt))
  pl(((444, 610), (430, 620), (448, 624)), close: true, fill: red, stroke: none)
})
