// =====================================================================
// 图 6.8 —— 轻度热疗（39–43°C）增强放疗效果的机制示意
// 原图：fig_6.8.png（1248×480 px）
// 纯 CeTZ 手绘：左侧放疗诱导 DNA 损伤→肿瘤细胞杀伤；中部"加入
// 轻度热疗"框（肿瘤微环境：灌注再氧合、免疫反应、微环境扰动；
// 肿瘤细胞：DNA 损伤↑、修复↓、细胞周期阻滞↑、凋亡↑）；
// 右侧细胞杀伤↑；底部 39–43°C 渐变楔形。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1248
#let H = 480
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 8pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

// 肿瘤细胞群
#let cluster(cx, cy, scale: 1, n: 10, spread: 42) = {
  let pos = ((-0.7, -0.5), (0.1, -0.75), (0.8, -0.45), (-0.75, 0.25), (-0.1, 0.0), (0.7, 0.25), (-0.4, 0.8), (0.35, 0.75), (0.1, -0.35), (-0.45, -0.1))
  for (dx, dy) in pos {
    let x = cx + dx * spread * scale
    let y = cy + dy * spread * scale
    draw.circle(P(x, y), radius: 16 * scale * u, fill: rgb("#e0a0a0"), stroke: rgb("#c07a7a"))
    draw.circle(P(x, y), radius: 7 * scale * u, fill: rgb("#b86a6a"), stroke: none)
  }
}

// 紫色粗右箭头
#let arrow(x1, y, x2) = {
  draw.line(P(x1, y), P(x2, y), stroke: (paint: rgb("#5a2a7a"), thickness: 6pt))
  draw.line(P(x2, y), P(x2 - 14, y - 8), stroke: (paint: rgb("#5a2a7a"), thickness: 6pt))
  draw.line(P(x2, y), P(x2 - 14, y + 8), stroke: (paint: rgb("#5a2a7a"), thickness: 6pt))
}

// 小 DNA 双链图标
#let dna(cx, cy, w, h, broken: false) = {
  for k in range(2) {
    let ph = if k == 0 { 0deg } else { 180deg }
    let pts = ()
    for i in range(14) {
      let t = i / 13
      pts.push(P(cx + w * t, cy + h * 0.5 * calc.sin(t * 360deg + ph)))
    }
    draw.line(..pts, stroke: (paint: rgb("#5a2a7a"), thickness: 1.4pt))
  }
  for i in range(1, 6) {
    let t = i / 6
    draw.line(P(cx + w * t, cy - h * 0.25), P(cx + w * t, cy + h * 0.25), stroke: (paint: rgb("#5a2a7a"), thickness: 0.8pt))
  }
  if broken {
    // 双链断裂缺口
    draw.line(P(cx + w * 0.45, cy - h), P(cx + w * 0.45, cy + h), stroke: (paint: white, thickness: 4pt))
    for (dx, dy) in ((-4, -8), (6, -14), (-6, 10), (8, 12), (0, -4)) {
      draw.circle(P(cx + w * 0.45 + dx, cy + dy), radius: 2.4 * u, fill: rgb("#a05a9a"), stroke: none)
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左侧：放疗诱导 DNA 损伤 =================
  cluster(96, 190, scale: 1.0, spread: 44)
  // 放大 DNA 损伤圈
  draw.circle(P(132, 240), radius: 30 * u, fill: white, stroke: rgb("#8a5a9a"))
  dna(114, 240, 34, 10, broken: true)
  T(74, 304, [放疗诱导], size: 8.5pt)
  T(74, 320, [DNA 损伤], size: 8.5pt)
  arrow(180, 190, 274)
  // 杀伤后的细胞团（破碎）
  cluster(330, 188, scale: 1.0, spread: 42)
  for (dx, dy, r) in ((-30, 26, 6), (24, 30, 5), (-40, -18, 5), (40, -24, 6), (0, 38, 5), (-12, -38, 5), (44, 18, 4)) {
    draw.circle(P(330 + dx, 188 + dy), radius: r * u, fill: rgb("#c07a7a"), stroke: none)
  }
  T(330, 278, [肿瘤细胞杀伤], size: 9pt)
  arrow(380, 190, 424)

  // ================= 中部：热疗增强框 =================
  draw.rect(P(398, 10), P(1036, 46), fill: rgb("#5a2a7a"), stroke: none, radius: 4pt)
  T(717, 28, [加用温和热疗], size: 11pt, fill: white)
  draw.rect(P(396, 62), P(1036, 410), fill: rgb("#ece4f0"), stroke: none)
  T(588, 92, [肿瘤微环境], size: 9.5pt)
  T(870, 92, [肿瘤细胞], size: 9.5pt)

  // 肿瘤微环境 2×2 内容
  // 灌注与再氧合：血管
  draw.rect(P(434, 150), P(560, 182), fill: rgb("#f2d4d4"), stroke: (paint: rgb("#c04a4a"), thickness: 1.6pt), radius: 10pt)
  for (x, y) in ((454, 166), (492, 160), (528, 170), (546, 162)) {
    draw.circle(P(x, y), radius: 8 * u, fill: rgb("#c9282a"), stroke: none)
  }
  T(492, 204, [灌注与], size: 8.5pt)
  T(492, 220, [再氧合], size: 8.5pt)
  // 免疫反应
  draw.circle(P(700, 142), radius: 18 * u, fill: rgb("#7a7ab8"), stroke: rgb("#4a4a8a"))
  draw.circle(P(724, 146), radius: 17 * u, fill: rgb("#c07a9a"), stroke: rgb("#8a4a6a"))
  draw.circle(P(702, 176), radius: 16 * u, fill: rgb("#bfd4ec"), stroke: rgb("#6a8ab0"))
  draw.circle(P(702, 176), radius: 7 * u, fill: rgb("#6a8ab0"), stroke: none)
  T(708, 204, [免疫], size: 8.5pt)
  T(708, 220, [应答], size: 8.5pt)
  // 微环境扰动（三个梭形细胞）
  for (x, y) in ((560, 300), (610, 286), (660, 310)) {
    let pts = (P(x - 30, y), P(x, y - 10), P(x + 30, y), P(x, y + 10))
    draw.line(..pts, close: true, fill: rgb("#e8d2d0"), stroke: rgb("#b8a090"))
    draw.circle(P(x, y), radius: 4 * u, fill: rgb("#a08a78"), stroke: none)
  }
  T(598, 352, [肿瘤微环境], size: 8.5pt)
  T(598, 368, [扰动], size: 8.5pt)

  // 肿瘤细胞 2×2 内容
  // DNA damage ↑
  dna(838, 148, 66, 12, broken: true)
  T(866, 196, [DNA 损伤], size: 8.5pt)
  T(808, 196, [↑], size: 11pt)
  // DNA repair ↓
  dna(966, 148, 66, 12)
  T(994, 196, [DNA 修复], size: 8.5pt)
  T(938, 196, [↓], size: 11pt)
  // Cell cycle arrest ↑：细胞核/有丝分裂图
  draw.circle(P(838, 280), radius: 40 * u, fill: rgb("#f2dede"), stroke: rgb("#c04a4a"))
  draw.circle(P(838, 280), radius: 16 * u, fill: rgb("#e8b0b0"), stroke: rgb("#a04a4a"))
  for k in range(5) {
    let a = k * 72deg
    draw.line(P(838, 280), P(838 + 32 * calc.cos(a), 280 + 32 * calc.sin(a)), stroke: (paint: rgb("#c04a4a"), thickness: 1.6pt))
  }
  T(838, 348, [细胞周期], size: 8.5pt)
  T(838, 364, [阻滞], size: 8.5pt)
  T(790, 354, [↑], size: 11pt)
  // Apoptosis ↑：破碎细胞
  let apt = ()
  for i in range(20) {
    let a = i / 20 * 360deg
    let rr = 36 * (1 + 0.15 * calc.sin(5 * a))
    apt.push(P(966 + rr * calc.cos(a), 280 + rr * 0.85 * calc.sin(a)))
  }
  draw.line(..apt, close: true, fill: rgb("#e8b8a0"), stroke: rgb("#c07a5a"))
  for (dx, dy, r) in ((-8, -8, 10), (10, 0, 9), (0, 14, 8)) {
    draw.circle(P(966 + dx, 280 + dy), radius: r * u, fill: rgb("#c08a6a"), stroke: none)
  }
  T(966, 348, [凋亡], size: 8.5pt)
  T(920, 354, [↑], size: 11pt)

  // 右侧结果
  arrow(1050, 190, 1102)
  cluster(1184, 190, scale: 0.9, spread: 38)
  T(1170, 264, [肿瘤细胞杀伤 ↑], size: 9pt)

  // ================= 底部温度楔形 =================
  let wedge = (P(404, 452), P(1036, 416), P(1036, 446))
  draw.line(..wedge, close: true, fill: rgb("#5a2a7a"), stroke: none)
  T(400, 462, [39°C], size: 10pt)
  T(1036, 462, [43°C], size: 10pt)
})
