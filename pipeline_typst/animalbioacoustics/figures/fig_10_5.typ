// 图 10.5 小鼠听觉惊跳/反应测量装置示意图：控制器 C → 扬声器 → 固定小鼠（传感器），以及刺激/反应时序波形
#set page(width: 11cm, height: 9.12cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.6pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 563
#let H = 467
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// 小鼠侧视轮廓
#let mouse(cx, cy, s: 1.0) = {
  // 身体（隆起）
  let pts = ()
  for i in range(0, 33) {
    let a = (180 + i * 5.6) * 1deg
    pts.push(P(cx + calc.cos(a) * 95 * s, cy - calc.sin(a) * 62 * s))
  }
  draw.line(..pts, close: true, fill: luma(235), stroke: 1.2pt + ink)
  // 头（左）
  draw.line(..(P(cx - 92 * s, cy - 10 * s), P(cx - 118 * s, cy - 22 * s), P(cx - 128 * s, cy - 4 * s), P(cx - 96 * s, cy + 8 * s)), close: true, fill: luma(238), stroke: 1.1pt + ink)
  // 耳
  draw.circle(P(cx - 84 * s, cy - 50 * s), radius: 17 * s * u, fill: luma(230), stroke: 1.0pt + ink)
  draw.circle(P(cx - 66 * s, cy - 42 * s), radius: 14 * s * u, fill: luma(230), stroke: 1.0pt + ink)
  // 眼
  draw.circle(P(cx - 108 * s, cy - 14 * s), radius: 4 * s * u, fill: ink, stroke: none)
  // 尾（右）
  draw.line(..(P(cx + 88 * s, cy - 4 * s), P(cx + 140 * s, cy + 18 * s), P(cx + 152 * s, cy + 2 * s)), stroke: 2.6pt + ink)
  // 脚
  draw.line(..(P(cx - 30 * s, cy - 62 * s), P(cx - 44 * s, cy - 44 * s), P(cx - 20 * s, cy - 44 * s)), stroke: 2.2pt + ink)
  draw.line(..(P(cx + 30 * s, cy - 62 * s), P(cx + 16 * s, cy - 44 * s), P(cx + 40 * s, cy - 44 * s)), stroke: 2.2pt + ink)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== setup 区（上半） =====
  draw.content(P(14, 18), anchor: "west", text(size: 10pt, fill: ink)[装置])
  // 控制器 C 方框
  draw.rect(P(48, 32), P(112, 100), fill: white, stroke: 1.8pt + ink)
  draw.content(P(80, 66), anchor: "center", text(size: 26pt, fill: ink)[C])
  // 连接线到扬声器
  draw.line(P(112, 66), P(166, 66), stroke: 1.8pt + ink)
  draw.rect(P(166, 46), P(184, 86), fill: white, stroke: 1.4pt + ink)
  // 扬声器喇叭
  draw.line(..(P(184, 56), P(224, 30), P(224, 102), P(184, 76)), close: true, fill: white, stroke: 1.8pt + ink)
  draw.content(P(228, 68), anchor: "west", text(size: 10pt, fill: ink)[扬声器])
  // 固定管（大鼠笼/管）
  draw.line(..(P(292, 24), P(540, 24), P(540, 132), P(292, 132), P(292, 24)), close: true, fill: luma(240), stroke: 1.8pt + ink)
  // 管右端网格
  draw.rect(P(510, 24), P(540, 132), fill: luma(160), stroke: 1.4pt + ink)
  for i in range(0, 6) {
    draw.line(P(516 + i * 4, 26), P(516 + i * 4, 130), stroke: 0.8pt + luma(90))
  }
  // 管内小鼠
  mouse(410, 108, s: 0.72)
  // 下方传感器（压在管底）
  draw.rect(P(390, 132), P(468, 154), fill: white, stroke: 1.6pt + ink)
  draw.content(P(429, 143), anchor: "center", text(size: 9pt, fill: ink)[传感器])
  // 虚线连接：C 到传感器、C 到刺激/反应
  draw.line(P(80, 100), P(80, 190), P(430, 190), stroke: (paint: ink, thickness: 1.0pt, dash: (5pt, 4pt)))
  draw.line(P(430, 154), P(430, 190), stroke: (paint: ink, thickness: 1.0pt, dash: (5pt, 4pt)))
  draw.line(P(112, 90), P(150, 190), stroke: (paint: ink, thickness: 1.0pt, dash: (5pt, 4pt)))

  // ===== stimulation 波形 =====
  draw.content(P(14, 196), anchor: "west", text(size: 10pt, fill: ink)[刺激])
  draw.content(P(14, 230), anchor: "west", text(size: 10pt, fill: ink)[dB])
  let sx0 = 48
  let sy = 300
  // 基线
  draw.line(P(sx0, sy), P(300, sy), stroke: 1.2pt + ink)
  // 第一个小脉冲 10±2.5 sec
  draw.line(P(125, sy), P(128, 262), P(136, 262), P(139, sy), stroke: 1.4pt + ink)
  draw.content(P(96, 318), anchor: "center", text(size: 10pt, fill: ink)[10 ± 2.5 s])
  // 第二脉冲 0.1 sec
  draw.line(P(174, sy), P(177, 236), P(190, 236), P(193, sy), stroke: 1.4pt + ink)
  draw.content(P(210, 290), anchor: "west", text(size: 10pt, fill: ink)[0.1 s])
  // 第三大脉冲
  draw.line(P(286, sy), P(290, 214), P(308, 214), P(312, sy), stroke: 1.4pt + ink)
  draw.line(P(312, sy), P(520, sy), stroke: 1.2pt + ink)
  draw.content(P(380, 290), anchor: "center", text(size: 10pt, fill: ink)[0.4 s])

  // ===== response 波形 =====
  draw.content(P(14, 356), anchor: "west", text(size: 10pt, fill: ink)[反应])
  draw.content(P(14, 388), anchor: "west", text(size: 10pt, fill: ink)[mV])
  let rx0 = 48
  let ry = 410
  draw.line(P(rx0, ry), P(300, ry), stroke: 1.2pt + ink)
  // 衰减振荡波形（右侧）
  let pts = ()
  for i in range(0, 121) {
    let t = i / 120
    let x = 310 + t * 190
    let env = calc.exp(-t * 4.5) * (0.5 + 0.5 * calc.sin(t * 26 + 1.2))
    let y = ry - 72 * env * calc.sin(t * 70) - (if t < 0.1 { 40 * (1 - t / 0.1) } else { 0 })
    pts.push(P(x, y))
  }
  draw.line(..pts, stroke: 1.6pt + ink)
  draw.line(P(490, ry), P(550, ry), stroke: 1.2pt + ink)
  // 虚线到右侧反馈箭头
  draw.line(P(540, 250), P(550, 250), P(550, 410), P(500, 410), stroke: (paint: ink, thickness: 1.0pt, dash: (5pt, 4pt)))
  draw.line(..(P(500, 410), P(512, 404), P(512, 416)), close: true, fill: ink, stroke: none)
  // 时间标尺
  draw.line(P(48, 444), P(174, 444), stroke: 1.2pt + ink)
  draw.line(P(48, 438), P(48, 450), stroke: 1.0pt + ink)
  draw.line(P(174, 438), P(174, 450), stroke: 1.0pt + ink)
  draw.content(P(111, 460), anchor: "center", text(size: 10pt, fill: ink)[时间])
})
