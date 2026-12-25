// =====================================================================
// 图 3.32 —— 端粒缩短、衰老与端粒酶维持端粒长度的机制
// 原图：pipeline_typst/radiobiology/figures/fig_3.32.png（1248×636 px）
// 左下：染色体末端端粒 DNA 序列 TTAGGG… 与端粒酶（绿色）；
// 右侧：正常体细胞染色体 → 多次复制后端粒缩短 → 衰老 → 端粒酶使其永生化。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 1248
#set page(width: W * 1cm, height: 636 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

#let c-blue = rgb(35, 105, 160)
#let c-orange = rgb(240, 160, 40)
#let c-green = rgb(140, 195, 95)
#let c-red = rgb(190, 40, 40)

// 染色体（X 形，蓝色染色单体 + 橙色/绿色端粒帽）
#let chrom(cx, cy, scale: 1, cap: c-orange, cap-len: 34, short: false) = {
  // 两条染色单体
  draw.line(P(cx - 20, cy - 68 * scale), P(cx - 5, cy - 10 * scale), P(cx + 24, cy + 68 * scale),
    stroke: 11pt + c-blue, line-cap: "round")
  draw.line(P(cx + 20, cy - 68 * scale), P(cx + 5, cy - 10 * scale), P(cx - 24, cy + 68 * scale),
    stroke: 11pt + c-blue, line-cap: "round")
  // 着丝粒
  draw.circle(P(cx, cy), radius: 12 * u, fill: rgb(120, 175, 210), stroke: none)
  draw.circle(P(cx - 13, cy), radius: 10 * u, fill: rgb(70, 140, 185), stroke: none)
  draw.circle(P(cx + 13, cy), radius: 10 * u, fill: rgb(70, 140, 185), stroke: none)
  // 端粒帽（四条染色单体末端）
  let cl = if short { cap-len * 0.55 } else { cap-len }
  for (ex, ey) in ((cx - 20, cy - 68 * scale), (cx + 20, cy - 68 * scale)) {
    draw.rect(P(ex - 8, ey - cl * 0.45), P(ex + 8, ey + 4), fill: cap, stroke: none, radius: 3pt)
  }
  for (ex, ey) in ((cx + 24, cy + 68 * scale), (cx - 24, cy + 68 * scale)) {
    draw.rect(P(ex - 8, ey - 4), P(ex + 8, ey + cl * 0.45), fill: cap, stroke: none, radius: 3pt)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(1248, 636), fill: white, stroke: none)

  // ================= 左侧：细胞 → 染色体 → 端粒 DNA =================
  // 细胞（浅蓝圆）与细胞核
  draw.circle(P(105, 95), radius: 88 * u, fill: rgb(225, 240, 248), stroke: rgb(90, 140, 180) + 1.2pt)
  draw.circle(P(105, 90), radius: 52 * u, fill: rgb(190, 220, 238), stroke: rgb(90, 140, 180) + 0.8pt)
  draw.content(P(105, 45), text(size: 10pt)[细胞核], anchor: "center")
  // 核内小染色体
  for (dx, dy, ang) in ((-18, 95, 20deg), (5, 100, -15deg), (24, 92, 35deg)) {
    draw.line(P(105 + dx - 8, 90 + dy - 20), P(105 + dx + 8, 90 + dy + 20), stroke: 3.5pt + c-blue, line-cap: "round")
  }
  draw.content(P(75, 180), text(size: 11pt, weight: "bold")[细胞], anchor: "center")
  // 放大的染色体
  draw.content(P(270, 78), text(size: 11pt, weight: "bold")[染色体], anchor: "center")
  chrom(275, 150, scale: 1.0)
  // 黑色弧形箭头：细胞核 → 放大染色体
  draw.line(P(150, 115), P(190, 155), P(225, 185), stroke: 1.8pt + black)
  draw.line(P(225, 185), P(212, 180), stroke: 1.8pt + black)
  draw.line(P(225, 185), P(216, 173), stroke: 1.8pt + black)

  // 从染色体末端展开的橙色 DNA 长链（波浪卷曲）
  let pts = ()
  for i in range(121) {
    let t = i / 120
    // 从 (260,225) 蜿蜒向下到 (150,510)
    let x = 260 - 120 * t + 38 * calc.sin(t * 20 * calc.pi) * (0.4 + 0.6 * t)
    let y = 235 + 275 * t - 22 * calc.cos(t * 20 * calc.pi) * 0.5
    pts.push(P(x, y))
  }
  draw.line(..pts, stroke: 2.2pt + rgb(240, 180, 70))

  // 底部 DNA 双螺旋与端粒重复序列
  for ph in (0deg, 180deg) {
    let dp = ()
    for i in range(61) {
      let t = i / 60
      let x = 175 + t * 385
      let y = 480 + 13 * calc.sin(t * 9 * calc.pi * 1deg + ph)
      dp.push(P(x, y))
    }
    draw.line(..dp, stroke: 2pt + rgb(240, 180, 70))
  }
  // 端粒重复序列（红字）
  draw.content(P(185, 520), text(size: 10pt, fill: c-red)[TTAGGGTTAGGGTTAGGGTTAGGGTTAGGG], anchor: "mid-west")
  draw.content(P(180, 548), text(size: 10pt, fill: c-red)[AATCCCAATCCCAATCCC], anchor: "mid-west")
  draw.content(P(570, 492), text(size: 10pt)[3'], anchor: "center")
  draw.content(P(628, 535), text(size: 10pt)[5'], anchor: "center")
  // 端粒酶（绿色团块）
  draw.circle(P(445, 448), radius: (62 * u, 44 * u), fill: c-green, stroke: rgb(100, 150, 60) + 0.8pt)
  draw.circle(P(500, 425), radius: 32 * u, fill: c-green, stroke: rgb(100, 150, 60) + 0.8pt)
  draw.content(P(430, 610), text(size: 12pt, weight: "bold")[端粒酶], anchor: "center")
  draw.line(P(445, 585), P(445, 500), stroke: 1.5pt + black)
  draw.line(P(445, 500), P(440, 510), stroke: 1.5pt + black)
  draw.line(P(445, 500), P(450, 510), stroke: 1.5pt + black)

  // ================= 右侧大框：端粒与衰老 =================
  draw.rect(P(530, 8), P(1235, 408), fill: rgb(238, 243, 250), stroke: rgb(140, 160, 190) + 1.4pt, radius: 14pt)
  // 标签 Telomere → 指向第一个染色体端粒
  draw.content(P(450, 100), text(size: 10pt, weight: "bold")[端粒], anchor: "center")
  draw.line(P(495, 115), P(535, 145), stroke: 1.5pt + black)
  draw.line(P(535, 145), P(522, 142), stroke: 1.5pt + black)
  draw.line(P(535, 145), P(524, 134), stroke: 1.5pt + black)

  // 1) 成年体细胞染色体（正常端粒）
  chrom(545, 180, scale: 1.0)
  draw.content(P(530, 302), text(size: 10pt)[染色体], anchor: "center")
  draw.content(P(530, 325), text(size: 10pt)[成年体细胞], anchor: "center")

  // 2) 多次复制后端粒缩短（碎片脱落）
  chrom(715, 180, scale: 1.0, cap-len: 12)
  // 脱落的端粒片段
  for (fx, fy) in ((680, 78), (700, 78), (742, 78), (762, 78), (678, 290), (700, 290), (744, 290), (766, 290)) {
    draw.rect(P(fx - 8, fy - 6), P(fx + 8, fy + 6), fill: c-orange, stroke: none, radius: 3pt)
  }
  for (fx, fy) in ((705, 52), (750, 52), (700, 330), (750, 330)) {
    draw.line(P(fx, fy), P(fx, fy + (if fy < 100 { 16 } else { -16 })), stroke: 1.5pt + black)
  }
  draw.line(P(710, 350), P(700, 320), stroke: 1.5pt + black)
  draw.line(P(700, 320), P(700, 332), stroke: 1.5pt + black)
  draw.line(P(700, 320), P(710, 328), stroke: 1.5pt + black)
  draw.content(P(740, 366), text(size: 10pt)[多次复制后], anchor: "center")
  draw.content(P(740, 388), text(size: 10pt)[端粒缩短], anchor: "center")

  // 3) 衰老时端粒（更短/缺失）
  chrom(900, 190, scale: 0.95, cap-len: 6)
  draw.content(P(900, 300), text(size: 10pt)[端粒], anchor: "center")
  draw.content(P(900, 324), text(size: 10pt)[衰老时], anchor: "center")

  // 4) 永生化细胞染色体（端粒酶加长端粒，绿色帽）
  chrom(1135, 180, scale: 1.0, cap: c-green, cap-len: 20)
  for (fx, fy) in ((1098, 80), (1172, 80), (1095, 292), (1175, 292)) {
    draw.line(P(fx, fy), P(fx, fy + (if fy < 100 { 14 } else { -14 })), stroke: 1.5pt + black)
  }
  draw.rect(P(1090, 290), P(1106, 302), fill: c-orange, stroke: none, radius: 3pt)
  draw.rect(P(1166, 290), P(1182, 302), fill: c-orange, stroke: none, radius: 3pt)
  draw.rect(P(1086, 76), P(1102, 90), fill: c-orange, stroke: none, radius: 3pt)
  draw.rect(P(1163, 76), P(1179, 90), fill: c-orange, stroke: none, radius: 3pt)
  // 端粒酶（绿色小球）与箭头
  draw.circle(P(1195, 330), radius: 14 * u, fill: c-green, stroke: none)
  draw.content(P(1216, 330), text(size: 10pt)[端粒酶], anchor: "mid-west")
  draw.line(P(1185, 322), P(1160, 305), stroke: 1.5pt + black)
  draw.line(P(1160, 305), P(1170, 308), stroke: 1.5pt + black)
  draw.line(P(1160, 305), P(1168, 296), stroke: 1.5pt + black)
  draw.content(P(1130, 366), text(size: 10pt)[永生化细胞], anchor: "center")
  draw.content(P(1130, 388), text(size: 10pt)[染色体], anchor: "center")
})
