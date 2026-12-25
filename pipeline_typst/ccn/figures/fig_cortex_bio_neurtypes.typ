// 皮层神经元形态示意：A 锥体细胞（顶树突+轴突）与 B 多种中间神经元
#set page(width: 15.5cm, height: 7.50cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1667
#let H = 807
#let K = kit(W, H, wcm: 15.5)
#let (P, txt, ln, curve, rect) = (K.P, K.txt, K.ln, K.curve, K.rect)
// 分形树突：递归分叉线段
#let branch(x, y, ang, len, depth, col) = {
  if depth > 0 and len > 3 {
    let x2 = x + len * calc.cos(ang)
    let y2 = y + len * calc.sin(ang)
    ln((x, y), (x2, y2), stroke: st(col, 0.45pt))
    branch(x2, y2, ang - 0.42 + (calc.rem(depth * 13, 3) - 1) * 0.08, len * 0.78, depth - 1, col)
    branch(x2, y2, ang + 0.38 + (calc.rem(depth * 7, 3) - 1) * 0.08, len * 0.72, depth - 1, col)
  }
}
#context canvas({
  draw.rect(P(0,0), P(W,H), fill: white, stroke: none)
  // ---- A：锥体细胞群（左半）----
  txt(20, 40, [A], size: 10pt)
  // 多个竖直锥体细胞，顶树突向上延伸
  for i in range(7) {
    let x = 60 + i * 58
    let col = rgb("#222222")
    // 胞体（三角）
    draw.line(P(x - 8, 380), P(x + 8, 380), P(x, 350), close: true, stroke: st(ink, 0.6pt), fill: rgb("#e8e8e8"))
    // 顶树突主干
    ln((x, 350), (x + 4 * calc.sin(i), 90), stroke: st(col, 0.7pt))
    // 分支
    for k in range(10) {
      let y = 110 + k * 24
      if y < 345 {
        branch(x, y, -0.9 + calc.rem(k, 3) * 0.5, 24, 2, col)
        branch(x, y, 3.3 + calc.rem(k, 3) * 0.4, 18, 2, col)
      }
    }
    // 基底树突与轴突
    branch(x, 382, 0.4, 26, 2, col); branch(x, 382, 2.7, 26, 2, col)
    if i < 2 { ln((x, 382), (x, 780), stroke: st(col, 0.55pt)) }
  }
  // ---- B：右侧多类中间神经元 ----
  txt(870, 30, [B], size: 10pt)
  let shapes = (
    (920, 180, 0.9, 64, 6), (1010, 240, 2.2, 50, 5), (1120, 160, 0.4, 70, 6),
    (1220, 230, 1.8, 46, 5), (1330, 170, 0.7, 58, 6), (1450, 250, 2.5, 52, 5),
    (930, 470, 1.1, 66, 6), (1040, 540, 2.0, 54, 5), (1160, 450, 0.5, 60, 6),
    (1270, 560, 1.6, 50, 5), (1390, 470, 2.4, 62, 6), (1520, 580, 0.8, 52, 5),
  )
  for (sx, sy, a, l, d) in shapes {
    curve(((sx - 14, sy), (sx, sy - 10), (sx + 14, sy), (sx, sy + 12)), stroke: st(ink, 0.7pt), fill: rgb("#efefef"), close: true)
    branch(sx, sy - 8, a, l, d, rgb("#222222"))
    branch(sx, sy + 8, a + 3.1, l * 0.9, d, rgb("#222222"))
    branch(sx + 12, sy, a + 1.5, l * 0.8, d - 1, rgb("#222222"))
    branch(sx - 12, sy, a - 1.5, l * 0.8, d - 1, rgb("#222222"))
  }
})
