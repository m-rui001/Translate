// 图 3.11 抹香鲸咔嗒声波形与归一化频谱对比（Kaneohe Bay 与 Tank 两组）
#set page(width: 12cm, height: 12.22cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 756
#let H = 770
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let grey = luma(150)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== 上：Kaneohe Bay 波形 =====
  draw.content(P(295, 22), anchor: "west", text(size: 9.6pt, weight: "bold", fill: ink)[卡内奥赫湾])
  draw.content(P(295, 44), anchor: "west", text(size: 9.6pt, weight: "bold", fill: ink)[SL = 210 - 227 dB re 1 µPa])
  // 零线（右侧长直线）
  draw.line(P(110, 138), P(730, 138), stroke: 0.9pt + ink)
  // 左侧波形：衰减振荡脉冲
  let wf1 = ()
  // 第一段：负向小波
  wf1 += ((110, 138), (120, 128), (128, 118), (133, 100), (136, 86), (140, 110), (143, 140), (147, 170), (152, 140), (156, 96), (160, 60), (164, 40), (168, 82), (172, 168), (177, 232), (182, 150), (187, 82), (192, 108), (197, 156), (202, 114), (208, 100), (214, 130), (222, 142), (232, 132), (242, 128), (255, 140), (270, 140), (300, 138))
  draw.line(..wf1.map(((x, y)) => P(x, y)), stroke: 1.5pt + ink)
  // 时间轴端点
  draw.line(P(110, 150), P(110, 172), stroke: 1.2pt + ink)
  draw.line(P(730, 150), P(730, 172), stroke: 1.2pt + ink)
  draw.content(P(112, 190), anchor: "center", text(size: 8.4pt, fill: ink)[0])
  draw.content(P(700, 190), anchor: "center", text(size: 8.4pt, fill: ink)[250 µS])

  // ===== 中：Tank 波形 =====
  draw.content(P(310, 222), anchor: "west", text(size: 9.6pt, weight: "bold", fill: ink)[水箱])
  draw.content(P(310, 244), anchor: "west", text(size: 9.6pt, weight: "bold", fill: ink)[SL = 170 - 185 dB re 1 µPa])
  draw.line(P(110, 338), P(730, 338), stroke: 0.9pt + ink)
  let wf2 = ((110, 338), (140, 336), (160, 332), (180, 320), (200, 290), (215, 250), (225, 246), (238, 280), (250, 340), (262, 380), (275, 310), (285, 250), (295, 240), (305, 260), (318, 292), (338, 296), (360, 292), (385, 280), (410, 284), (435, 282), (455, 286), (470, 320), (480, 340), (490, 326), (505, 338), (530, 338), (600, 338))
  draw.line(..wf2.map(((x, y)) => P(x, y)), stroke: 1.5pt + ink)
  draw.line(P(110, 350), P(110, 372), stroke: 1.2pt + ink)
  draw.line(P(730, 350), P(730, 372), stroke: 1.2pt + ink)
  draw.content(P(112, 390), anchor: "center", text(size: 8.4pt, fill: ink)[0])
  draw.content(P(700, 390), anchor: "center", text(size: 8.4pt, fill: ink)[250 µs])

  // ===== 下：归一化频谱 =====
  let x0 = 60
  let x1 = 700
  let yt = 500
  let yb = 860
  // 实际上 y 坐标基于原图：绘图区 x 60..700, y 458..710（映射到 W/H 像素）
  let gy0 = 460
  let gy1 = 710
  // 坐标轴
  draw.line(P(x0, gy0), P(x0, gy1), stroke: 1.2pt + ink)
  draw.line(P(x0, gy1), P(x1, gy1), stroke: 1.2pt + ink)
  // y 轴刻度（精细小刻度 + 主刻度 0, 0.5, 1.0）
  for i in range(21) {
    let y = gy1 - (gy1 - gy0) * i / 20
    let len = if calc.rem(i, 2) == 0 { 10 } else { 5 }
    draw.line(P(x0 - len, y), P(x0, y), stroke: 0.7pt + ink)
  }
  draw.content(P(x0 - 16, gy0), anchor: "east", text(size: 9pt, fill: ink)[1.0])
  draw.content(P(x0 - 16, (gy0 + gy1) / 2), anchor: "east", text(size: 9pt, fill: ink)[0.5])
  draw.content(P(x0 - 16, gy1), anchor: "east", text(size: 9pt, fill: ink)[0])
  draw.content(P(20, (gy0 + gy1) / 2), anchor: "center", text(size: 14pt, fill: ink, rotate(-90deg, reflow: true)[|V(f)|]))
  // x 轴刻度：0,100,200 kHz（对数刻度：原图 0..200 kHz 呈对数分布）
  let fx(f) = x0 + (calc.log(f + 1, base: 10)) / (calc.log(201, base: 10)) * (x1 - x0)
  for (f, s) in ((1, "0"), (100, "100"), (200, "200")) {
    draw.line(P(fx(f), gy1), P(fx(f), gy1 + 10), stroke: 0.7pt + ink)
  }
  for i in range(1, 20) {
    let f = 10 + i * 10
    if f < 100 { draw.line(P(fx(f), gy1), P(fx(f), gy1 + 5), stroke: 0.5pt + ink) }
  }
  draw.content(P(fx(1), gy1 + 24), anchor: "center", text(size: 9pt, fill: ink)[0])
  draw.content(P(fx(100), gy1 + 24), anchor: "center", text(size: 9pt, fill: ink)[100])
  draw.content(P(fx(200), gy1 + 24), anchor: "center", text(size: 9pt, fill: ink)[200])
  draw.content(P((x0 + x1) / 2, gy1 + 48), anchor: "center", text(size: 10pt, weight: "bold", fill: ink)[频率（kHz）])

  // 频谱曲线 1（Tank 曲线：峰值约 20 kHz，下降快）
  let c1 = ((1, 0.12), (5, 0.18), (8, 0.26), (12, 0.34), (16, 0.58), (20, 0.78), (24, 0.92), (28, 0.98), (32, 1.0), (36, 0.95), (40, 0.82), (50, 0.70), (60, 0.55), (70, 0.42), (80, 0.32), (100, 0.22), (120, 0.14), (140, 0.08), (160, 0.05), (180, 0.05), (200, 0.07))
  draw.line(..c1.map(((f, v)) => P(fx(f), gy1 - v * (gy1 - gy0))), stroke: 1.6pt + ink)
  // 频谱曲线 2（Kaneohe Bay：峰值约 115 kHz，主瓣宽）
  let c2 = ((1, 0.04), (8, 0.05), (16, 0.07), (24, 0.10), (32, 0.14), (40, 0.18), (50, 0.24), (60, 0.30), (70, 0.38), (80, 0.47), (90, 0.56), (100, 0.68), (110, 0.80), (120, 0.90), (128, 0.96), (136, 0.98), (145, 0.94), (155, 0.84), (165, 0.68), (175, 0.48), (185, 0.30), (195, 0.18), (200, 0.12))
  draw.line(..c2.map(((f, v)) => P(fx(f), gy1 - v * (gy1 - gy0))), stroke: 1.6pt + ink)
  // 曲线 1 的虚线延伸（原图虚线部分，约 35..65 kHz 下段）
  draw.line(P(fx(40), gy1 - 0.65 * (gy1 - gy0)), P(fx(110), gy1 - 0.22 * (gy1 - gy0)), stroke: (paint: ink, thickness: 1.0pt, dash: (4pt, 4pt)))
})
