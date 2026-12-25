// =====================================================================
// 图 7.34 —— 用于合格评定的成形平台定义
// 原图：figures/fig7.34.jpg（677×590）
// 结构：轴测视角的灰色成形基板；上面 2 根竖直、2 根水平紫色试样棒
//       （端面 YZ），中央灰色零件；绿色小试样标为 微观组织
//       sample；引线标出氧含量测定与力学测试位置。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 677
#let H = 590
#let kit = kit(W, H, wcm: 12.0)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 12.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let purple = rgb("#6a5aa8")
#let green = rgb("#8fc24a")
#let grey = rgb("#9a9a9a")

// 轴测圆柱：顶面椭圆 + 侧面矩形（由下到上）
#let vcyl(x, y0, y1, rx) = {
  // 侧面
  draw.rect(P(x - rx, y0), P(x + rx, y1), fill: purple, stroke: 0.6pt + rgb("#3f3568"))
  // 底面
  ell(x, y0, rx, rx * 0.38, fill: purple, stroke: 0.6pt + rgb("#3f3568"))
  // 顶面绿色端盖
  ell(x, y1, rx, rx * 0.38, fill: green, stroke: 0.6pt + rgb("#4a6a20"))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 成形基板（平行四边形）----
  let 片 = ((28, 414), (546, 514), (634, 446), (118, 338))
  pl(片, close: true, fill: rgb("#bcbcbc"), stroke: 1.0pt + rgb("#555555"))
  // 基板厚度侧边
  pl(((28, 414), (546, 514), (546, 524), (28, 424)), close: true, fill: rgb("#7a7a7a"), stroke: 0.6pt + rgb("#444444"))
  pl(((546, 514), (634, 446), (634, 455), (546, 524)), close: true, fill: rgb("#6a6a6a"), stroke: 0.6pt + rgb("#444444"))

  // ---- 两根水平试样棒（前后各一，沿右后方向）----
  for (y0, dx) in ((348, 0), (368, 0)) {
    let a = (95 + dx, 358 + y0 - 348)
    let b = (470 + dx, 450 + y0 - 348)
  }
  // 后方水平棒
  draw.line(P(100, 372), P(474, 448), stroke: st(purple, 24pt))
  draw.line(P(100, 372), P(474, 448), stroke: st(rgb("#4f4280"), 26pt))
  draw.line(P(100, 370), P(474, 446), stroke: st(purple, 22pt))
  // 前方水平棒
  draw.line(P(118, 388), P(470, 460), stroke: st(rgb("#4f4280"), 26pt))
  draw.line(P(118, 386), P(470, 458), stroke: st(purple, 22pt))
  // 左端绿色端面
  ell(100, 371, 9, 12, ang: -10deg, fill: green, stroke: 0.5pt + rgb("#4a6a20"))
  ell(470, 448, 9, 12, ang: -10deg, fill: green, stroke: 0.5pt + rgb("#4a6a20"))
  txt(92, 376, [YZ], size: 5.2pt, fill: rgb("#333333"))
  txt(464, 454, [YZ], size: 5.2pt, fill: rgb("#333333"))

  // ---- 四根竖直圆柱 ----
  vcyl(63, 348, 96, 12)
  txt(56, 378, [YZ], size: 5.2pt, fill: rgb("#333333"))
  vcyl(478, 420, 150, 12)
  txt(472, 430, [YZ], size: 5.2pt, fill: rgb("#333333"))
  vcyl(224, 388, 214, 12)
  txt(216, 378, [YZ], size: 5.2pt, fill: rgb("#333333"))
  vcyl(382, 120, 30, 9)
  // 中部绿色小试样（竖直棒上的绿段）
  draw.rect(P(210, 352), P(238, 366), fill: green, stroke: 0.5pt + rgb("#4a6a20"))
  txt(224, 360, [YZ], size: 5pt, fill: rgb("#333333"))
  draw.rect(P(464, 384), P(492, 398), fill: green, stroke: 0.5pt + rgb("#4a6a20"))
  txt(478, 392, [YZ], size: 5pt, fill: rgb("#333333"))
  // 顶部绿色小试样
  draw.rect(P(374, 42), P(390, 82), fill: green, stroke: 0.5pt + rgb("#4a6a20"))
  txt(382, 62, [YZ], size: 5pt, fill: rgb("#333333"))

  // ---- 中央零件（灰色型面，带孔与立筋）----
  let body = (
    (170, 190), (220, 110), (260, 68), (300, 60), (330, 76), (350, 120),
    (420, 230), (440, 300), (420, 380), (360, 430), (260, 420), (210, 360),
  )
  pl(body, close: true, fill: rgb("#6e6e6e"), stroke: 1.2pt + rgb("#3a3a3a"))
  // 侧壁/筋板阴影
  pl(((300, 90), (348, 86), (420, 224), (440, 300), (424, 350), (392, 230), (330, 110)), close: true, fill: rgb("#8a8a8a"), stroke: 0.8pt + rgb("#3a3a3a"))
  pl(((220, 150), (260, 70), (298, 62), (290, 160), (250, 230)), close: true, fill: rgb("#808080"), stroke: 0.8pt + rgb("#3a3a3a"))
  // 圆孔
  ell(262, 274, 20, 16, fill: rgb("#4a4a4a"), stroke: 0.8pt + rgb("#2a2a2a"))
  ell(384, 300, 16, 14, fill: rgb("#4a4a4a"), stroke: 0.8pt + rgb("#2a2a2a"))
  // 零件上的黑色引线点
  circle(306, 124, 4, fill: white, stroke: 0.8pt + black)
  circle(212, 200, 3, fill: black, stroke: none)
  circle(318, 350, 3, fill: black, stroke: none)

  // ---- 引线与标注 ----
  let note(x, y, lines, anchor: "west", sz: 9pt) = {
    for (i, s) in lines.enumerate() {
      txt(x, y + i * 15, s, size: sz, fill: rgb("#222222"), anchor: anchor)
    }
  }
  // 右上：氧含量测定
  ln((306, 124), (420, 44), stroke: st(black, 0.7pt))
  ln((325, 136), (420, 44), stroke: st(black, 0.7pt))
  note(424, 40, ([测定], [Oxygen percentage in], [different positions of], [the part]), sz: 9pt)
  // 右：微观组织 sample（顶部）
  ln((390, 110), (500, 112), stroke: st(black, 0.7pt))
  note(506, 108, ([微观组织 sample],), sz: 9pt)
  // 右下：显微组织试样（底部）
  ln((492, 392), (520, 340), stroke: st(black, 0.7pt))
  note(524, 334, ([微观组织 sample], [(at the bottom)]), sz: 9pt)
  // 底部：力学测试 (X,Y,Z)
  ln((360, 392), (446, 500), stroke: st(black, 0.7pt))
  ln((410, 410), (446, 500), stroke: st(black, 0.7pt))
  ln((440, 400), (446, 500), stroke: st(black, 0.7pt))
  note(448, 486, ([力学测试], [(X,Y,Z)]), sz: 9pt)
  // 左下：最临界区氧含量
  ln((198, 356), (110, 500), stroke: st(black, 0.7pt))
  ln((220, 360), (110, 500), stroke: st(black, 0.7pt))
  note(0, 514, ([测定], [oxygen percentage in the], [most critical area], [(first layers)]), sz: 9pt)
})
