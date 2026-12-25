// 图 15.21：四端耦合声学谐振器实验装置（1–4 号腔体、α/q/r/p/b 端口、O 中心与 K 箱体）
#set page(width: 14cm, height: 14.57cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 13pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 542
#let H = 564
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== 中央十字形细管 =====
  // 竖直管（上端 206,225 到 210,505）
  draw.line(P(204, 230), P(209, 500), stroke: 2pt + ink)
  draw.line(P(209, 230), P(212, 500), stroke: 2pt + ink)
  // 水平管（左 57,362 到右 365,360）
  draw.line(P(58, 358), P(365, 357), stroke: 2pt + ink)
  draw.line(P(58, 365), P(365, 364), stroke: 2pt + ink)
  draw.circle(P(210, 361), radius: 4 * u, fill: white, stroke: 1.4pt + ink)
  // ===== 四个方腔 =====
  // 1 号（上）
  draw.rect(P(162, 182), P(252, 250), stroke: 2pt + ink)
  draw.rect(P(252, 200), P(264, 220), stroke: 1.8pt + ink)
  draw.content(P(196, 165), anchor: "center", text(size: 16pt, weight: "bold", fill: ink)[1])
  draw.content(P(276, 228), anchor: "west", text(size: 14pt, style: "italic", fill: ink)[$alpha$])
  draw.content(P(232, 262), anchor: "center", text(size: 14pt, style: "italic", fill: ink)[$O$])
  // 2 号（右）
  draw.rect(P(322, 320), P(385, 405), stroke: 2pt + ink)
  draw.rect(P(340, 405), P(362, 420), stroke: 1.8pt + ink)
  draw.content(P(396, 368), anchor: "west", text(size: 16pt, weight: "bold", fill: ink)[2])
  draw.content(P(350, 305), anchor: "center", text(size: 14pt, style: "italic", fill: ink)[$b$])
  draw.content(P(310, 372), anchor: "center", text(size: 14pt, style: "italic", fill: ink)[$r$])
  // 2 号右上斜箭头
  draw.line(P(368, 316), P(394, 278), stroke: 2pt + ink)
  draw.line(P(394, 278), P(380, 286), stroke: 2pt + ink)
  draw.line(P(394, 278), P(394, 294), stroke: 2pt + ink)
  // 3 号（下）
  draw.rect(P(160, 480), P(252, 548), stroke: 2pt + ink)
  draw.rect(P(145, 500), P(160, 520), stroke: 1.8pt + ink)
  draw.content(P(198, 560), anchor: "center", text(size: 16pt, weight: "bold", fill: ink)[3])
  draw.content(P(218, 462), anchor: "center", text(size: 14pt, style: "italic", fill: ink)[$p$])
  // 4 号（左）
  draw.rect(P(24, 330), P(88, 410), stroke: 2pt + ink)
  draw.rect(P(42, 314), P(70, 330), stroke: 1.8pt + ink)
  draw.content(P(8, 380), anchor: "center", text(size: 16pt, weight: "bold", fill: ink)[4])
  draw.content(P(102, 382), anchor: "center", text(size: 14pt, style: "italic", fill: ink)[$q$])
  // ===== 右上方 K 箱体 =====
  draw.rect(P(398, 10), P(540, 300), stroke: 2.4pt + ink)
  draw.content(P(455, 156), anchor: "center", text(size: 22pt, weight: "bold", fill: ink)[K])
  // K 左侧带阴影尾巴的向左箭头
  draw.line(P(372, 228), P(305, 228), stroke: 2.2pt + ink)
  draw.line(P(305, 228), P(320, 220), stroke: 2.2pt + ink)
  draw.line(P(305, 228), P(320, 236), stroke: 2.2pt + ink)
  for k in range(0, 7) {
    draw.line(P(350 + k * 3.5, 220), P(356 + k * 3.5, 236), stroke: 1.2pt + ink)
  }
})
