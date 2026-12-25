// 图 6.3 —— 序贯蒙特卡洛（SMC）中粒子从 t=0 到 t=n 的演化示意（原图 990×612）
#import "_kit.typ": *
#let W = 990
#let H = 612
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, circle, pl, arr) = (K.rect, K.txt, K.ln, K.circle, K.pl, K.arr)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    // 四个阶段方框 t=0,1,...,t', T
    txt(46, 54, [$t = 0$], size: 9.5pt); txt(332, 54, [$t = 1$], size: 9.5pt)
    txt(650, 54, [$t = t'$], size: 9.5pt); txt(896, 54, [$T$], size: 9.5pt)
    // 四个粒子圆（黑色实心）与红色圈
    let dots = (0, 1, 2, 3, 4, 5, 6, 7)
    for i in range(8) {
      let x = 60 + (calc.rem(i, 2)) * 30 + calc.quo(i, 2) * 14
      let y = 100 + calc.quo(i, 2) * 22
      circle(x, y, 5, fill: ink)
    }
    // 阶段 2
    for i in range(8) {
      let x = 360 + (calc.rem(i, 2)) * 26 + calc.quo(i, 2) * 12
      let y = 120 + calc.quo(i, 2) * 24
      circle(x, y, 5, fill: ink)
      if i in (1, 4, 6) { circle(x, y, 8, stroke: st(rgb("#d02020"), 1.4pt)) }
    }
    // 阶段 3
    for i in range(8) {
      let x = 660 + (calc.rem(i, 2)) * 22 + calc.quo(i, 2) * 14
      let y = 138 + calc.quo(i, 2) * 22
      circle(x, y, 5, fill: ink)
      if i in (0, 3, 5, 7) { circle(x, y, 8, stroke: st(rgb("#d02020"), 1.4pt)) }
    }
    // 阶段 4：重采样后
    for i in range(8) {
      let x = 916 + (calc.rem(i, 2)) * 22 + calc.quo(i, 2) * 4
      let y = 148 + calc.quo(i, 2) * 22
      circle(x, y, 5, fill: ink)
    }
    // 红色连线与重采样箭头
    let red = rgb("#d02020")
    arr((90, 170), (360, 172), col: red, t: 1.2pt, scale: 0.5)
    arr((420, 210), (660, 196), col: red, t: 1.2pt, scale: 0.5)
    arr((720, 240), (916, 214), col: red, t: 1.2pt, scale: 0.5)
    txt(220, 152, [weight], size: 8pt, fill: red)
    txt(540, 180, [propagate], size: 8pt, fill: red)
    txt(820, 206, [resample], size: 8pt, fill: red)
    // 底部说明：粒子系统预测（红色连接）
    txt(450, 560, [Particle 系统预测], size: 9pt)
  })
}
