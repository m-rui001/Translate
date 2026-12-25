// 图 11.1 —— 七类数量的真实分布与三种资源限制下的预测（原图 1106×1044）
// 矩阵：7 列（数量类型）× 4 行（真实分布、5/10/50 个样例的预测）。
#import "_kit.typ": *
#let W = 1106
#let H = 1044
#let K = kit(W, H, wcm: 14.5)
#let (rect, txt, ln, circle, pl) = (K.rect, K.txt, K.ln, K.circle, K.pl)
#set page(width: 14.5cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    let names = ([蛋糕], [寿命], [电影总收入], [法老], [诗], [代表], [电影运行次数])
    let xs = (220, 355, 510, 640, 760, 880, 1000)
    for c in range(7) {
      let x0 = xs.at(c) - 44; let w = 88
      txt(xs.at(c), 54, names.at(c), size: 8pt)
      // 顶部真实分布
      let y0 = 68; let h = 170
      rect(x0, y0, x0 + w, y0 + h, fill: white, stroke: st(ink, 0.9pt))
      // 直方图
      for i in range(18) {
        let pos = (i + 0.5) / 18
        let hh = if c == 1 { calc.exp(-calc.pow((pos - 0.55) / 0.22, 2)) } else if c == 6 { calc.exp(-calc.pow((pos - 0.47) / 0.12, 2)) } else { calc.exp(-calc.pow((pos - 0.42) / 0.16, 2)) + 0.3 * calc.exp(-calc.pow((pos - 0.12) / 0.08, 2)) }
        hh = calc.min(0.95, hh * (0.85 + calc.rem(i * 7 + c, 3) * 0.06))
        rect(x0 + i * w / 18, y0 + h - hh * h, x0 + (i + 1) * w / 18 - 0.5, y0 + h, fill: rgb("#333333"), stroke: none)
      }
      // 三行预测
      for row in range(3) {
        let yy = 290 + row * 236
        let hh = 160
        rect(x0, yy, x0 + w, yy + hh, fill: white, stroke: st(ink, 0.9pt))
        // 预测曲线（阶梯/直线）
        let pts = range(0, 25).map(i => {
          let t = i / 24.0
          let v = if row == 0 { 0.1 + t * 0.85 } else if row == 1 { 0.15 + t * 0.75 } else { 0.2 + t * 0.7 }
          (x0 + 4 + t * (w - 8), yy + hh - 10 - v * (hh - 20))
        })
        draw.line(..pts.map(p => (K.P)(p.at(0), p.at(1))), stroke: st(ink, 1.1pt))
        // 数据点与误差棒
        for i in range(5) {
          let px = x0 + 10 + i * (w - 20) / 4
          let py = yy + hh - 12 - (0.12 + i * 0.17) * (hh - 24)
          circle(px, py, 3, fill: ink, stroke: none)
          ln((px, py - 12), (px, py + 12), stroke: st(ink, 0.8pt))
          ln((px - 4, py - 12), (px + 4, py - 12), stroke: st(ink, 0.8pt))
          ln((px - 4, py + 12), (px + 4, py + 12), stroke: st(ink, 0.8pt))
          // 空心符号
          if calc.rem(i, 2) == 0 { circle(px + 8, py + 4, 4, fill: white, stroke: st(ink, 0.8pt)) }
          else { (K.polygon)(((px + 8, py - 4), (px + 13, py + 5), (px + 3, py + 5)), fill: white, stroke: st(ink, 0.8pt)) }
        }
      }
    }
    txt(30, 150, [概率], size: 8pt, angle: -90deg)
    txt(30, 470, [预测的总程度或持续时间 ($t^*_"total"$)], size: 8pt, angle: -90deg)
    txt(560, 1012, [观察的程度或持续时间 ($t$)], size: 9pt)
    // 图例
    ln((100, 1028), (160, 1028), stroke: st(ink, 1.0pt)); txt(168, 1028, [预测来自真分布], size: 7.5pt, anchor: "west")
    circle(440, 1028, 4, fill: ink); txt(450, 1028, [人类], size: 7.5pt, anchor: "west")
    (K.polygon)(((600, 1022), (608, 1034), (592, 1034)), fill: white, stroke: st(ink, 0.8pt)); txt(616, 1028, [计算受限], size: 7.5pt, anchor: "west")
    circle(740, 1028, 4, fill: white, stroke: st(ink, 0.8pt)); txt(752, 1028, [记忆受限], size: 7.5pt, anchor: "west")
    rect(840, 1023, 850, 1033, fill: white, stroke: st(ink, 0.8pt)); txt(858, 1028, [采样], size: 7.5pt, anchor: "west")
  })
}
