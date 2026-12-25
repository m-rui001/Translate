// ============================================================
// 图 30-6：光子缓冲区、屏幕空间焦散缓冲区与光空间反馈缓冲区
//（850×515 像素）。左右两块：光空间反馈缓冲（黄底）与屏幕空间。
// ============================================================
#set page(width: 850pt, height: 515pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 14pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let yellowbg = rgb(252, 242, 180)
#let bluegrid = rgb(100, 140, 200)
#let orange = rgb(245, 180, 90)
#let lblue = rgb(200, 225, 240)

#let grid(x, y, w, h, n, fillc: rgb(245, 248, 255)) = {
  draw.rect(P(x, y), P(x + w, y + h), fill: fillc, stroke: 1.6pt + bluegrid)
  for k in range(1, n) {
    draw.line(P(x + k * w / n, y), P(x + k * w / n, y + h), stroke: 1pt + bluegrid)
    draw.line(P(x, y + k * h / n), P(x + w, y + k * h / n), stroke: 1pt + bluegrid)
  }
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(850, 515), fill: white, stroke: none)

  // ---------- 左侧：Photon Buffer + Caustics Buffer ----------
  // Photon Buffer 框
  draw.rect(P(24, 34), P(170, 180), fill: white, stroke: 1.6pt + black)
  draw.content(P(100, 22), anchor: "center", text(size: 15pt)[光子缓冲区])
  // 内部光斑
  for (x, y, r, c) in ((52, 66, 13, orange), (90, 52, 10, lblue), (130, 76, 14, rgb(250, 210, 120)), (70, 120, 12, lblue), (120, 130, 15, orange), (146, 112, 8, rgb(200, 160, 230))) {
    draw.circle(P(x, y), radius: r, fill: c, stroke: 1pt + rgb(120, 120, 120))
  }
  // Caustics Buffer 框
  draw.rect(P(48, 250), P(170, 420), fill: white, stroke: 1.6pt + black)
  draw.content(P(110, 236), anchor: "center", text(size: 15pt)[焦散缓冲区])
  grid(56, 262, 100, 62, 6, fillc: lblue)
  // 黄色/蓝斑
  for (x, y, c) in ((76, 280, orange), (110, 296, rgb(250, 210, 120)), (132, 312, orange), (92, 310, rgb(250, 230, 150))) {
    draw.circle(P(x, y), radius: 9, fill: c, stroke: 1pt + rgb(120, 120, 120))
  }
  draw.content(P(108, 396), anchor: "center", text(size: 13pt)[屏幕空间])
  // 箭头连接
  draw.line(P(96, 180), P(96, 246), stroke: 1.8pt + black, mark: (end: "stealth", scale: 0.6, fill: black))
  draw.line(P(170, 86), P(240, 86), stroke: 1.8pt + black, mark: (end: "stealth", scale: 0.6, fill: black))
  draw.line(P(170, 300), P(240, 330), stroke: 1.8pt + black, mark: (end: "stealth", scale: 0.6, fill: black))

  // ---------- 右侧：黄色反馈缓冲区域 ----------
  draw.rect(P(224, 36), P(700, 492), fill: yellowbg, stroke: none)
  // 三个小网格框
  let boxes = ((250, 62), (250, 230), (480, 182))
  for (bx, by) in boxes {
    grid(bx, by, 86, 62, 6, fillc: rgb(240, 246, 255))
  }
  // 各框内光斑
  for (x, y, c) in ((272, 82, orange), (296, 92, orange), (318, 80, orange), (338, 102, rgb(250, 210, 120)),
    (284, 252, lblue), (312, 270, orange), (334, 246, lblue)) {
    draw.circle(P(x, y), radius: 8, fill: c, stroke: 1pt + rgb(120, 120, 120))
  }
  // 网格下方标签
  draw.content(P(293, 140), anchor: "center", text(size: 12pt)[投影面积])
  draw.content(P(293, 308), anchor: "center", text(size: 12pt)[焦散方差])
  draw.content(P(523, 262), anchor: "center", text(size: 12pt)[光线密度])
  // 箭头：左上盒 -> 右侧盒，左下盒 -> 右侧盒
  draw.line(P(336, 94), P(450, 150), stroke: 2pt + black, mark: (end: "stealth", scale: 0.6, fill: black))
  draw.line(P(336, 284), P(450, 236), stroke: 2pt + black, mark: (end: "stealth", scale: 0.6, fill: black))
  draw.line(P(360, 190), P(360, 200), stroke: 2pt + black)
  draw.content(P(460, 430), anchor: "center", text(size: 15pt)[反馈缓冲区（光源空间）])

  // 顶部黑线箭头（从右向左再向下）
  draw.line(P(440, 40), P(440, 14), P(100, 14), P(100, 30), stroke: 2pt + black, mark: (end: "stealth", scale: 0.6, fill: black))

  draw.line(P(14, 502), P(836, 502), stroke: 4pt + rgb(0, 71, 49))
})
