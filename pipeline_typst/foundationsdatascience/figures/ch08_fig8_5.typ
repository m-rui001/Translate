// 图 8.5：三幅不同尺度下 Prob(x > 0) 曲线的收敛过程（(a)、(b)、(c)）
#set page(width: 16cm, height: 4.87cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1905.0
#let PH = 580.0
#let u = 16cm / PW
#let P(x, y) = (x * u, -y * u)

// 采样绘制竖直椭圆（rx、ry 为像素半轴）
#let vellipse(cx, cy, rx, ry, stroke: 1.2pt) = {
  let pts = range(0, 65).map(i => {
    let t = i / 64 * 2 * calc.pi
    P(cx + rx * calc.cos(t), cy + ry * calc.sin(t))
  })
  draw.line(..pts, close: true, stroke: (paint: black, thickness: 1.0pt, dash: "dashed"))
}

// 带刻度的坐标轴与曲线
#let panel(x0, w, labels, curve) = {
  draw.line(P(x0, 55), P(x0, 400), stroke: 1.0pt)
  draw.line(P(x0, 400), P(x0 + w, 400), stroke: 1.0pt)
  let step = w / labels.len()
  for (i, l) in labels.enumerate() {
    let x = x0 + (i + 0.5) * step
    draw.content(P(x, 445), anchor: "center", text(size: 6.5pt, l))
  }
  curve(x0, w)
}

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 公共 y 轴标签
  draw.content(P(115, 215), anchor: "center", text(size: 15pt)[$"概率"(x > 0)$])
  draw.content(P(285, 70), anchor: "center", text(size: 12pt)[$1$])
  draw.content(P(285, 390), anchor: "center", text(size: 12pt)[$0$])

  // ---------- (a) 阶跃曲线 ----------
  panel(300, 520, (
    [$frac(1, n^(1 + epsilon))$], [$frac(1, n log n)$], [$frac(1, n)$], [$frac(log n, n)$], [$1/2$],
  ), (x0, w) => {
    let xm = x0 + w * 0.50
    draw.line(P(x0, 395), P(xm, 395), stroke: 1.6pt)
    draw.line(P(xm, 395), P(xm, 65), stroke: 1.6pt)
    draw.line(P(xm, 65), P(x0 + w, 65), stroke: 1.6pt)
    vellipse(xm, 230, 30, 170)
  })
  draw.content(P(560, 535), anchor: "center", text(size: 14pt)[$(a)$])

  // 箭头 (a) → (b)
  draw.line(P(875, 230), P(1010, 230), stroke: 1.4pt, mark: (end: "stealth", fill: black, scale: 0.8))

  // ---------- (b) 平滑过渡 ----------
  panel(1040, 340, (
    [$0.6/n$], [$0.8/n$], [$1/n$], [$1.2/n$], [$1.4/n$],
  ), (x0, w) => {
    let pts = range(0, 51).map(i => {
      let t = i / 50
      let x = x0 + t * w
      let s = 1 / (1 + calc.exp(-(t - 0.42) * 14))
      P(x, 395 - s * 330)
    })
    draw.line(..pts, stroke: 1.4pt)
    vellipse(x0 + w * 0.42, 230, 40, 170)
  })
  draw.content(P(1210, 535), anchor: "center", text(size: 14pt)[$(b)$])

  // 箭头 (b) → (c)
  draw.line(P(1410, 230), P(1510, 230), stroke: 1.4pt, mark: (end: "stealth", fill: black, scale: 0.8))

  // ---------- (c) 收窄的 S 形 ----------
  panel(1540, 330, (
    [$frac(1 - o(1), n)$], [$frac(1, n)$], [$frac(1 + o(1), n)$],
  ), (x0, w) => {
    let pts = range(0, 51).map(i => {
      let t = i / 50
      let x = x0 + t * w
      let s = 1 / (1 + calc.exp(-(t - 0.38) * 18))
      P(x, 395 - s * 330)
    })
    draw.line(..pts, stroke: 1.4pt)
  })
  draw.content(P(1705, 535), anchor: "center", text(size: 14pt)[$(c)$])
})
