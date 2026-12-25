// 图 3.7 —— 时间总长判断的三种先验及其预测函数（原图 693×710）
// 上：Gaussian / Power-law / Erlang 先验；下：三类模型的预测 t_total 随已见时长 t 的变化。
#import "_kit.typ": *
#let W = 693
#let H = 710
#let K = kit(W, H, wcm: 11.0)
#let (rect, txt, ln, circle, pl) = (K.rect, K.txt, K.ln, K.circle, K.pl)
#set page(width: 11.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    let red = rgb("#e02020"); let blue = rgb("#2040c0"); let black = rgb("#222222"); let orange = rgb("#e07a1a")
    // 上面三幅：概率曲线
    let top(x0, title) = {
      rect(x0, 70, x0 + 165, 210, fill: white, stroke: st(ink, 1.0pt))
      txt(x0 + 82, 54, title, size: 9pt)
      for t in (0, 50, 100) {
        let xx = x0 + t / 100 * 165
        ln((xx, 210), (xx, 215), stroke: st(ink, 0.7pt)); txt(xx, 224, str(t), size: 7.5pt)
      }
      txt(x0 + 82, 240, [$t_"total"$], size: 9pt)
    }
    top(92, [Gaussian 先验]); top(255, [效力–law 先验]); top(418, [Erlang 先验])
    txt(62, 140, [概率], size: 8.5pt, angle: -90deg)
    // 高斯先验：红/蓝/黑三条钟形曲线
    let gauss(x0, mu, col, h) = {
      let pts = range(0, 61).map(i => {
        let x = i / 60 * 100
        let y = h * calc.exp(-calc.pow((x - mu) / 8, 2))
        (x0 + x / 100 * 165, 206 - y)
      })
      draw.line(..pts.map(p => (K.P)(p.at(0), p.at(1))), stroke: st(col, 1.2pt))
    }
    gauss(92, 18, red, 105); gauss(92, 25, blue, 90); gauss(92, 29, black, 100)
    // 幂律先验：在 0 附近发散，快速衰减
    for (col, sc) in ((red, 1.0), (blue, 0.75), (black, 0.55)) {
      let pts = range(1, 61).map(i => {
        let x = i / 60 * 100
        let y = sc * calc.min(1.0, 2.2 / calc.pow(x + 3, 1.4)) * 0.95
        (255 + x / 100 * 165, 206 - y * 105)
      })
      draw.line(..pts.map(p => (K.P)(p.at(0), p.at(1))), stroke: st(col, 1.2pt))
    }
    // Erlang 先验：红/蓝/黑三条 Gamma 形状
    let erlang(x0, k, th, col, h) = {
      let pts = range(1, 61).map(i => {
        let x = i / 60 * 100
        let y = calc.pow(x, k) * calc.exp(-x / th) / (calc.pow(k * th, k) * calc.exp(-k))
        (x0 + x / 100 * 165, 206 - calc.min(y, 1.2) * h)
      })
      draw.line(..pts.map(p => (K.P)(p.at(0), p.at(1))), stroke: st(col, 1.2pt))
    }
    erlang(418, 1, 12, red, 110); erlang(418, 2, 18, blue, 78); erlang(418, 4, 20, black, 55)
    // 下面三幅：t 0..30，y 0..60
    let model(x0, gamma: false, beta: false) = {
      rect(x0, 430, x0 + 175, 650, fill: white, stroke: st(ink, 1.0pt))
      for t in (0, 15, 30) {
        let xx = x0 + t / 30 * 175
        ln((xx, 650), (xx, 645), stroke: st(ink, 0.7pt)); txt(xx, 664, str(t), size: 8pt)
      }
      for t in (0, 15, 30, 45, 60) {
        let yy = 650 - t / 60 * 220
        ln((x0, yy), (x0 + 5, yy), stroke: st(ink, 0.7pt)); txt(x0 - 8, yy, str(t), size: 8pt, anchor: "east")
      }
      txt(x0 + 87, 686, [$t$], size: 9pt)
    }
    model(88); model(252); model(416)
    txt(52, 540, [预测的 $t_"total"$], size: 8.5pt, angle: -90deg)
    // 高斯模型预测（τ=30 黑，25 蓝，15 红；先验近平坦、中段缓升）
    let gpred(x0, mu, col) = {
      let pts = range(0, 31).map(i => {
        let t = i
        let val = if mu == 30 { 30 + calc.max(0, t - 22) * 0.9 } else if mu == 25 { 24 + calc.max(0, t - 10) * 0.42 } else { 12 + t * 0.55 + calc.max(0, t - 16) * 0.35 }
        (x0 + t / 30 * 175, 650 - val / 60 * 220)
      })
      draw.line(..pts.map(p => (K.P)(p.at(0), p.at(1))), stroke: st(col, 1.4pt))
    }
    gpred(88, 30, black); gpred(88, 25, blue); gpred(88, 15, red)
    txt(112, 462, [$mu =$], size: 7.5pt)
    txt(112, 476, [30], size: 7.5pt, fill: black); txt(112, 490, [25], size: 7.5pt, fill: blue); txt(112, 504, [15], size: 7.5pt, fill: red)
    // 幂律模型：直线，斜率由 gamma 决定
    for (g, col) in ((1.0, black), (1.5, blue), (2.0, red)) {
      let pts = ((252, 650), (252 + 175, 650 - calc.min(60, g * 31) / 60 * 220))
      draw.line(..pts.map(p => (K.P)(p.at(0), p.at(1))), stroke: st(col, 1.4pt))
    }
    txt(276, 462, [$gamma =$], size: 7.5pt)
    txt(276, 476, [1.0], size: 7.5pt); txt(276, 490, [1.5], size: 7.5pt, fill: blue); txt(276, 504, [2.0], size: 7.5pt, fill: red)
    // Erlang 模型：线性偏置
    for (b, col, slope, flat) in ((30, black, 1.0, 19), (18, blue, 0.72, 11), (10, red, 0.55, 5.5)) {
      let pts = ((416, 650 - flat / 60 * 220), (416 + 175, 650 - (flat + slope * 16.5) / 60 * 220))
      draw.line(..pts.map(p => (K.P)(p.at(0), p.at(1))), stroke: st(col, 1.4pt))
    }
    txt(440, 462, [$beta =$], size: 7.5pt)
    txt(440, 476, [30], size: 7.5pt); txt(440, 490, [18], size: 7.5pt, fill: blue); txt(440, 504, [10], size: 7.5pt, fill: red)
    txt(548, 462, [模拟结果], size: 7pt)
  })
}
