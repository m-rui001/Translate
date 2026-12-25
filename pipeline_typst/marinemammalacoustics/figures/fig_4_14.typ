// 图 4.14：圈养与野外宽吻海豚 click 波形与谱比较
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 853
#let H = 869
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 2×2：圈养/野外 波形/谱
  let tags = (("(a) 圈养：波形", "(c) 野生：波形"), ("(b) 圈养：频谱", "(d) 野生：频谱"))
  for k in range(0, 4) {
    let col = calc.rem(k, 2)
    let row = calc.floor(k / 2)
    let x0 = 85 + col * 380
    let y0 = 45 + row * 400
    sp-panel(P, x0, y0, x0 + 310, y0 + 300, xmin: if row == 0 { -20 } else { 0 }, xmax: if row == 0 { 20 } else { 200 }, ymin: if row == 0 { -1 } else { 0 }, ymax: if row == 0 { 1 } else { 80 }, xt: (), yt: (), xlab: if row == 0 { "时间 (μs)" } else { "频率 (kHz)" }, ylab: if row == 0 { "振幅" } else { "级 (dB)" }, gray: false, title: tags.at(row).at(col), fs: 6pt)
    if row == 0 {
      let wf = ()
      for i in range(0, 160) {
        let t = i / 159 * 40 - 20
        let env = 1 - 0.25 * col
        let v = env * calc.exp(-calc.pow((t - 1) / 5, 2)) * calc.cos(t / 20 * 2 * calc.pi * (4.2 + col * 0.3))
        wf = wf + ((x0 + (t + 20) / 40 * 310, y0 + 150 - v * 110),)
      }
      ln(P, wf, paint: ink, thick: 1pt)
    } else {
      curve(P, ((x0 + 10, y0 + 240), (x0 + 70, y0 + 220), (x0 + 110, y0 + 150), (x0 + 150, y0 + 80 + col * 20), (x0 + 200, y0 + 150), (x0 + 280, y0 + 240)), n: 8, paint: ink, thick: 1.2pt)
    }
  }
})
