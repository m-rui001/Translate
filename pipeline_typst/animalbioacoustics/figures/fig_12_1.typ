// 图 12.1 蜂鸣（buzz）阶段波形比较：左 港湾鼠海豚（Harbor porpoise）短促咔哒声串；右 道氏鼠耳蝠（Daubenton's bat）调频脉冲串
#set page(width: 12.5cm, height: 8.71cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.6pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 890
#let H = 620
#let u = 12.5 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 两个上下排列面板
  let x0 = 80
  let x1 = 840
  let panels = ((40, 270, "港湾鼠海豚（蜂鸣）"), (330, 560, "道氏鼠耳蝠（蜂鸣）"))
  for (pi, (y0, y1, title)) in panels.enumerate() {
    let yc = (y0 + y1) / 2
    // 轴
    draw.line(P(x0, y0), P(x0, y1), stroke: 0.8pt + ink)
    draw.line(P(x0, y1), P(x1, y1), stroke: 0.8pt + ink)
    // 基线
    draw.line(P(x0, yc), P(x1, yc), stroke: 0.3pt + luma(215))
    draw.content(P(x0 + 4, y0 + 6), anchor: "west", text(size: 8.4pt, fill: ink)[#title])
    // 时间刻度
    for t in (0, 50, 100, 150, 200, 250) {
      let x = x0 + t / 250 * (x1 - x0)
      draw.line(P(x, y1), P(x, y1 + 4), stroke: 0.6pt + ink)
      draw.content(P(x, y1 + 13), anchor: "center", text(size: 6.6pt, fill: ink)[#t])
    }
    draw.content(P((x0 + x1) / 2, y1 + 28), anchor: "center", text(size: 8pt, fill: ink)[时间（ms）])
    draw.content(P(22, (y0 + y1) / 2), anchor: "center", text(size: 8pt, fill: ink, rotate(-90deg, reflow: true)[幅值（Pa）]))
    if pi == 0 {
      // 海豚：一串极短脉冲（宽度 ~3 ms，间隔 ~6 ms），振幅逐渐增大后减小
      for k in range(0, 18) {
        let t0 = 20 + k * 9
        let amp = 26 + 38 * calc.sin(k / 17 * 1.2)
        let pts = ()
        for i in range(0, 25) {
          let s = i / 24
          let x = x0 + (t0 + s * 4) / 250 * (x1 - x0)
          let y = yc - amp * calc.sin(s * 180deg) * calc.sin(s * 6 * 180deg) * 0.9
          pts.push(P(x, y))
        }
        draw.line(..pts, stroke: 1.1pt + ink)
      }
    } else {
      // 蝙蝠：调频下扫脉冲（FM），间距逐渐缩短，最后蜂鸣
      for k in range(0, 13) {
        let t0 = 12 + k * 17
        let amp = 28 + 34 * calc.sin(calc.min(1.0, k / 12) * 1.5)
        let dur = 4.5
        let pts = ()
        for i in range(0, 31) {
          let s = i / 30
          let x = x0 + (t0 + s * dur) / 250 * (x1 - x0)
          let y = yc - amp * calc.sin(s * 180deg) * calc.sin(s * 8 * 180deg) * 0.9
          pts.push(P(x, y))
        }
        draw.line(..pts, stroke: 1.0pt + ink)
      }
    }
  }
})
