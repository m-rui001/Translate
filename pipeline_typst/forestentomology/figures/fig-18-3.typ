// 图 18.3 空间同步性随方向与滞后距离的变化（A–C 热图 + D 曲线，橙色色阶示意）
// 原图 723×2087 px；热图为粗网格重绘的定性示意（数值按原图色调近似）
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 723
#let PH = 2087
#let W = 9cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 7.2pt, lang: "zh", region: "cn")

// 橙色渐变色：0=白 → 1=深橙
#let orange(v) = rgb(
  int(255 - 4 * v),
  int(250 - 100 * v),
  int(240 - 200 * v),
)

// 热图：在 (x0,y0)-(x1,y1) 绘制 16×16 网格，数值由 f(i,j) 给出
#let heatmap(x0, y0, x1, y1, f) = {
  let n = 16
  let cw = (x1 - x0) / n
  let ch = (y1 - y0) / n
  for j in range(n) {
    for i in range(n) {
      let v = calc.max(0, calc.min(1, f(i, j)))
      draw.rect(P(x0 + i * cw, y0 + j * ch), P(x0 + (i + 1) * cw + 0.3, y0 + (j + 1) * ch + 0.3),
        fill: orange(v), stroke: none)
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  let hx0 = 128
  let hx1 = 585
  let hw = hx1 - hx0

  // ===== 面板 A =====
  // 左上至中央偏下为高同步性（深橙），右上较浅
  let A(x0, y0, y1) = {
    let g(i, j) = {
      let x = (i + 0.5) / 16
      let y = (j + 0.5) / 16
      // 峰值在左中偏下，向四周衰减
      let d = ((x - 0.25) * 1.5) * ((x - 0.25) * 1.5) + ((y - 0.55) * 1.2) * ((y - 0.55) * 1.2)
      0.95 * calc.exp(-d * 5) + 0.1
    }
    heatmap(x0, y0, hx1, y1, g)
  }
  draw.content(P(12, 18), anchor: "north", text(size: 10.8pt)[A])
  A(hx0, 40, 640)
  // 色标（A 右侧）
  draw.rect(P(640, 40), P(668, 640), fill: rgb("#E06020"), stroke: none)

  // ===== 面板 B =====
  // 左侧窄带高同步性，右侧低平
  let B(x0, y0, y1) = {
    let g(i, j) = {
      let x = (i + 0.5) / 16
      let y = (j + 0.5) / 16
      let peak = 0.9 * calc.exp(-((x - 0.12) * 3.2) * ((x - 0.12) * 3.2))
      let tail = 0.28 * calc.exp(-((y - 0.55) * 2.2) * ((y - 0.55) * 2.2))
      calc.max(peak * (0.55 + 0.45 * calc.exp(-((y - 0.5) * 1.6) * ((y - 0.5) * 1.6))), tail * (1 - x))
    }
    heatmap(x0, y0, hx1, y1, g)
  }
  draw.content(P(12, 700), anchor: "north", text(size: 10.8pt)[B])
  B(hx0, 710, 1320)
  draw.rect(P(640, 710), P(668, 1320), fill: rgb("#E06020"), stroke: none)

  // ===== 面板 C =====
  // 整体偏浅，左上至右下有一条较深斜带
  let C(x0, y0, y1) = {
    let g(i, j) = {
      let x = (i + 0.5) / 16
      let y = (j + 0.5) / 16
      let band = calc.exp(-((x - y) * 4.5) * ((x - y) * 4.5))
      0.28 + 0.5 * band * (0.6 + 0.4 * x)
    }
    heatmap(x0, y0, hx1, y1, g)
  }
  draw.content(P(12, 1370), anchor: "north", text(size: 10.8pt)[C])
  C(hx0, 1380, 1990)
  draw.rect(P(640, 1380), P(668, 1990), fill: rgb("#E06020"), stroke: none)

  // 色标与刻度（沿右侧）
  draw.content(P(654, 24), anchor: "south", text(size: 6.6pt)[1])
  draw.content(P(654, 2005), anchor: "north", text(size: 6.6pt)[0])
  draw.content(P(700, 1010), anchor: "center",
    text(size: 7.8pt)[#rotate(-90deg, reflow: true)[同步性]])

  // 各热图轴标签：东向、北向
  for (yy0, yy1) in ((40, 640), (710, 1320), (1380, 1990)) {
    // 左侧：北向
    draw.content(P(70, (yy0 + yy1) / 2), anchor: "center",
      text(size: 7.8pt)[#rotate(-90deg, reflow: true)[北向]])
    draw.content(P(hx0 + hw / 2, yy1 + 14), anchor: "north", text(size: 7.8pt)[东向])
  }
  // 坐标轴小箭头
  // 顶部热图左侧竖箭头与底部横箭头（A 面板）
  draw.line(P(104, 600), P(104, 90), stroke: 1.4pt + rgb("#222222"),
    mark: (end: "stealth", fill: rgb("#222222"), scale: 0.7))
  draw.line(P(130, 660), P(560, 660), stroke: 1.4pt + rgb("#222222"),
    mark: (end: "stealth", fill: rgb("#222222"), scale: 0.7))
  // 中部竖线箭头（A 与 B 之间标注 东向/北向 的分界）
  draw.content(P(104, 672), anchor: "north", text(size: 7.2pt)[A])
  draw.content(P(104, 1340), anchor: "north", text(size: 7.2pt)[B])
  draw.content(P(104, 2010), anchor: "north", text(size: 7.2pt)[C])
})
