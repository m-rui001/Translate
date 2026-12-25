// =====================================================================
// 图 10 —— 琼脂平板上的细菌菌落（绿色琼脂板、划线分离的菌落与手写标签）
// 原图：10.png（222×226）；矢量示意重绘
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 222
#let H = 226
#let k = kit(W, H, wcm: 6.4)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 6.4cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh")

#let agar = rgb("#5ec4a0")
#let agard = rgb("#3a9a78")
#let colc = rgb("#2e8a68")
#let colc2 = rgb("#48ac86")
#let hand = rgb("#6a2a6a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 培养皿外壁（透明塑料圈，双层圆 + 高光）----
  circle(111, 113, 110, fill: rgb("#f4f6f6"), stroke: st(rgb("#8a9a98"), 2pt))
  circle(111, 113, 104, fill: rgb("#e8f0ee"), stroke: st(rgb("#a8b8b4"), 1.4pt))
  // ---- 琼脂（绿色）----
  circle(111, 113, 99, fill: agar, stroke: st(agard, 2.2pt))
  // 琼脂内部明暗：中央偏亮、边缘略深
  circle(98, 100, 78, fill: rgb("#6ecca8"), stroke: none)
  // 高光（左上反光弧）
  curve(((28, 72), (44, 42), (76, 26), (110, 22)), stroke: st(rgb("#d8f4ea"), 4pt))
  curve(((188, 178), (176, 198), (154, 210)), stroke: st(rgb("#d0f0e4"), 3pt))

  // ---- 划线区：密集菌苔（右半部斜向划线）----
  // 用成簇的小圆点模拟划线生长的菌落
  for i in range(16) {
    let yy = 62 + i * 8.2
    for j in range(28) {
      let t = j / 27
      let xx = 78 + t * 112 + 16 * calc.sin(t * 3 + i * 0.7)
      let dense = calc.sin(t * 3.2 + i * 0.5) * 0.5 + 0.5
      let rr = 1.2 + 1.4 * dense
      // 右侧边缘区域菌落较密较大
      if (i + j * 0.35) * 1.1 < 42 + 8 * dense {
        circle(xx, yy, rr, fill: colc, stroke: none)
      }
    }
  }
  // 左半部：稀疏的单菌落
  for i in range(14) {
    let yy = 92 + i * 7.6
    for j in range(7) {
      let xx = 54 + j * 9 + 4 * calc.sin(i * 1.3 + j)
      let yy2 = yy + 5 * calc.cos(j * 0.9 + i * 0.4)
      if calc.rem(i + j, 3) != 0 {
        circle(xx, yy2, 1.6 + 0.5 * calc.rem(i + j, 2), fill: colc, stroke: none)
      }
    }
  }
  // 顶部密集划线带（右上角涂布区）
  for i in range(10) {
    for j in range(9) {
      circle(120 + i * 6.4 + 2 * calc.sin(j * 1.7 + i), 58 + j * 4.6 + 2 * calc.cos(i * 0.9),
             1.6 + 0.8 * calc.rem(i + j, 2), fill: colc2, stroke: none)
    }
  }
  // 大号菌落（右上角散在小点）
  for (dx, dy, r) in ((172, 96, 2.4), (182, 102, 2.2), (166, 104, 2), (190, 90, 2), (158, 84, 1.8),
                      (196, 78, 1.8), (176, 66, 1.8), (64, 72, 1.6), (72, 78, 1.8)) {
    circle(dx, dy, r, fill: colc, stroke: none)
  }

  // ---- 手写标记（培养皿背面紫色记号笔，示意）----
  let scribble(y, x0, x1) = {
    for i in range(10) {
      let xx = x0 + (x1 - x0) * i / 9
      curve(((xx, y + 4 * calc.sin(i * 1.9)), (xx + 3, y - 5), (xx + 6, y + 3), (xx + 9, y - 3)),
            stroke: st(hand, 2pt))
    }
  }
  scribble(30, 86, 158)
  scribble(44, 78, 130)
  // 反向手写（透过琼脂的淡影）
  for i in range(8) {
    draw.line(P(118 + i * 7, 34 + 2 * calc.sin(i)), P(122 + i * 7, 40), stroke: st(rgb("#8a4a8a"), 1.4pt))
  }
})
