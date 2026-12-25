// 图 14.2：空气弛豫频率随水汽摩尔分数 h 的变化（双对数坐标，O₂ 与 N₂ 两条曲线）
#set page(width: 14cm, height: 17.78cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 715
#let H = 908
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)

// 对数坐标：x 方向 1e-5 @ 75 → 1e-1 @ 670（每十倍频程 148.75 px）
#let fx(e) = 75 + (e + 5) * 148.75
// y 方向：1e6 @ 15 → 1e1 @ 780（每十倍频程 153 px）
#let fy(e) = 780 - (e - 1) * 153

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 外框
  draw.rect(P(75, 12), P(672, 782), stroke: 2pt + ink)
  // 对数网格（淡灰）
  for k in range(0, 5) {
    let x = fx(-5 + k)
    draw.line(P(x, 12), P(x, 782), stroke: 0.5pt + luma(150))
    let lab = ("10#super[-5]", "10#super[-4]", "10#super[-3]", "10#super[-2]", "10#super[-1]").at(k)
    draw.content(P(x, 808), anchor: "center", text(size: 13pt, fill: ink)[#lab])
  }
  for k in range(0, 6) {
    let y = fy(1 + k)
    draw.line(P(75, y), P(672, y), stroke: 0.5pt + luma(150))
    let lab = ("10", "10#super[2]", "10#super[3]", "10#super[4]", "10#super[5]", "10#super[6]").at(k)
    draw.content(P(58, y), anchor: "east", text(size: 13pt, fill: ink)[#lab])
  }
  // O2 曲线：log10(f) = -0.6 + 0.52*(log10 h + 5)
  let o2 = range(0, 60).map(i => {
    let e = -5 + i * 0.068
    let yv = calc.pow(10, 0.92 + (e + 5) * 0.50)
    P(fx(e), fy(calc.log(yv) / calc.ln(10)))
  })
  draw.line(..o2, stroke: 2.2pt + ink)
  // N2 曲线：log10(f) = 0.9 + 0.42*(log10 h + 5)
  let n2 = range(0, 60).map(i => {
    let e = -5 + i * 0.068
    let yv = calc.pow(10, 0.89 + (e + 5) * 0.43)
    P(fx(e), fy(calc.log(yv) / calc.ln(10)))
  })
  draw.line(..n2, stroke: 2.2pt + ink)

  // 曲线标注与引线
  draw.content(P(262, 462), anchor: "center", text(size: 14pt, fill: ink)[(O₂)])
  draw.content(P(278, 495), anchor: "center", text(size: 13pt, fill: ink)[$1 \/ 2 pi tau_1$])
  draw.line(P(305, 468), P(395, 468), stroke: 1.4pt + ink)
  draw.content(P(305, 592), anchor: "center", text(size: 14pt, fill: ink)[(N₂, 20°)])
  draw.content(P(322, 626), anchor: "center", text(size: 13pt, fill: ink)[$1 \/ 2 pi tau_2$])
  draw.line(P(345, 600), P(432, 600), stroke: 1.4pt + ink)

  // 顶部两条相对湿度刻度尺
  let rh-ticks = (("0.5", 0.0), ("1", 0.12), ("2.5", 0.30), ("5", 0.46), ("10", 0.62), ("25", 0.80), ("50", 0.90), ("100", 1.0))
  // 20°C 刻度尺
  draw.line(P(245, 100), P(615, 100), stroke: 1.6pt + ink)
  for (s, t) in rh-ticks {
    let x = 245 + t * 370
    draw.line(P(x, 100), P(x, 82), stroke: 1.6pt + ink)
    draw.content(P(x, 72), anchor: "center", text(size: 11pt, fill: ink)[#s])
  }
  draw.content(P(422, 126), anchor: "center", text(size: 12pt, fill: ink)[相对湿度（20°C）])
  // 5°C 刻度尺
  draw.line(P(120, 205), P(490, 205), stroke: 1.6pt + ink)
  for (s, t) in ((("0.5", 0.0), ("1", 0.14), ("2.5", 0.32), ("5", 0.48), ("10", 0.63), ("25", 0.80), ("50", 0.91), ("100", 1.0))) {
    let x = 120 + t * 370
    draw.line(P(x, 205), P(x, 187), stroke: 1.6pt + ink)
    draw.content(P(x, 176), anchor: "center", text(size: 11pt, fill: ink)[#s])
  }
  draw.content(P(320, 232), anchor: "center", text(size: 12pt, fill: ink)[相对湿度（5°C）])

  // 轴标题
  draw.content(P(30, 397), anchor: "center", text(size: 13pt, fill: ink, rotate(-90deg, reflow: true)[弛豫频率（Hz，1 atm）]))
  draw.content(P(370, 868), anchor: "center", text(size: 13pt, fill: ink)[h：空气中 H#sub[2]O 分子的分数])
})
