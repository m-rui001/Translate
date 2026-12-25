// =====================================================================
// 图 10.22 —— 植物 (P) 与哺乳动物 (M) 辐射生物学共性与差异（五大主题）
// 原图：fig_10.22.png（933×840 px）
// 纯 CeTZ：中心红色圆（植物/哺乳动物 + 辐射标志）、五个彩色圆与粗箭头。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 933
#let H = 840
#let wcm = 13
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 9pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)

// 粗箭头（实心三角形+尾）
#let fatarrow(x1, y1, x2, y2, color) = {
  let dx = x2 - x1
  let dy = y2 - y1
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  let nx = -uy
  let ny = ux
  let pts = (
    (x1 + nx * 10, y1 + ny * 10),
    (x1 - nx * 10, y1 - ny * 10),
    (x2 - ux * 18 - nx * 22, y2 - uy * 18 - ny * 22),
    (x2 - ux * 18 + nx * 22, y2 - uy * 18 + ny * 22),
    (x2 + nx * 14, y2 + ny * 14),
  )
  for i in range(5) {
    draw.line(P(pts.at(i).at(0), pts.at(i).at(1)), P(pts.at(calc.rem(i + 1, 5)).at(0), pts.at(calc.rem(i + 1, 5)).at(1)), stroke: (paint: color, thickness: 3pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 中心红色圆 =================
  let cx = 490
  let cy = 460
  draw.circle(P(cx, cy), radius: 130 * u, fill: rgb("#cf8a8a"), stroke: none)
  // 斜线（左下到右上）
  draw.line(P(380, 520), P(600, 400), stroke: (paint: white, thickness: 6pt))
  // 辐射标志
  let tx = 480
  let ty = 440
  draw.line(P(tx - 38, ty + 32), P(tx + 38, ty + 32), stroke: (paint: rgb("#222222"), thickness: 3pt))
  draw.line(P(tx - 38, ty + 32), P(tx, ty - 36), stroke: (paint: rgb("#222222"), thickness: 3pt))
  draw.line(P(tx + 38, ty + 32), P(tx, ty - 36), stroke: (paint: rgb("#222222"), thickness: 3pt))
  draw.rect(P(tx - 38, ty - 36), P(tx + 38, ty + 32), fill: rgb("#f5d020"), stroke: none)
  draw.line(P(tx - 38, ty - 36), P(tx + 38, ty - 36), stroke: (paint: rgb("#222222"), thickness: 3pt))
  draw.line(P(tx - 38, ty - 36), P(tx - 38, ty + 32), stroke: (paint: rgb("#222222"), thickness: 3pt))
  draw.line(P(tx + 38, ty - 36), P(tx + 38, ty + 32), stroke: (paint: rgb("#222222"), thickness: 3pt))
  draw.line(P(tx - 38, ty + 32), P(tx + 38, ty + 32), stroke: (paint: rgb("#222222"), thickness: 3pt))
  // 三叶
  for k in range(3) {
    let a = (k * 120 + 90) * 1deg
    draw.line(P(tx, ty - 2), P(tx + 24 * calc.cos(a), ty - 2 + 24 * calc.sin(a)), stroke: (paint: rgb("#222222"), thickness: 5pt))
  }
  draw.circle(P(tx, ty - 2), radius: 6 * u, fill: rgb("#222222"), stroke: none)
  // 标签 Plants (P) 与 Mammals (M)
  T(490, 358, [植物（P）], size: 12pt, weight: "bold")
  T(470, 565, [哺乳动物（M）], size: 10.5pt, weight: "bold")
  // 绿色植物小图标（方框）
  draw.rect(P(390, 380), P(438, 430), fill: rgb("#3a9a5a"), stroke: none)
  // 茎/叶
  draw.line(P(414, 426), P(414, 388), stroke: (paint: rgb("#1f6a3a"), thickness: 3pt))
  for k in range(3) {
    draw.line(P(414, 412 - k * 10), P(398, 402 - k * 10), stroke: (paint: rgb("#bfe8a0"), thickness: 4pt))
    draw.line(P(414, 412 - k * 10), P(430, 402 - k * 10), stroke: (paint: rgb("#bfe8a0"), thickness: 4pt))
  }
  // 蓝色人形小图标
  draw.rect(P(500, 490), P(545, 545), fill: rgb("#9ad0f0"), stroke: (paint: rgb("#3a8ac0"), thickness: 1pt))
  draw.circle(P(522, 505), radius: 8 * u, fill: rgb("#2b7ab8"), stroke: none)
  draw.line(P(522, 513), P(522, 535), stroke: (paint: rgb("#2b7ab8"), thickness: 6pt))
  draw.line(P(522, 522), P(512, 530), stroke: (paint: rgb("#2b7ab8"), thickness: 4pt))
  draw.line(P(522, 522), P(532, 530), stroke: (paint: rgb("#2b7ab8"), thickness: 4pt))
  draw.line(P(522, 535), P(515, 544), stroke: (paint: rgb("#2b7ab8"), thickness: 4pt))
  draw.line(P(522, 535), P(529, 544), stroke: (paint: rgb("#2b7ab8"), thickness: 4pt))

  // ================= 五个外圈 =================
  // 上：Radiation hormesis 紫
  draw.circle(P(465, 140), radius: 130 * u, fill: rgb("#c8b0d8"), stroke: none)
  T(465, 60, [辐射激效], size: 14pt, weight: "bold")
  T(350, 102, [P——效应显著，已在], size: 10.5pt, anchor: "west")
  T(350, 130, [大量研究中得到证实], size: 10.5pt, anchor: "west")
  T(350, 170, [M——仍需进一步验证], size: 10.5pt, anchor: "west")

  // 左：Overall radiosensitivity 绿
  draw.circle(P(140, 360), radius: 125 * u, fill: rgb("#b0d090"), stroke: none)
  T(140, 300, [总体放射敏感性], size: 12.5pt, weight: "bold")
  T(30, 350, [P——抗辐射，如], size: 10.5pt, anchor: "west")
  T(30, 376, [高剂量 > 10 Gy], size: 10.5pt, anchor: "west")
  T(30, 402, [M——辐射敏感，如], size: 10.5pt, anchor: "west")
  T(30, 428, [高剂量 > 0.1 Gy], size: 10.5pt, anchor: "west")

  // 右：DNA repair mechanisms 青
  draw.circle(P(760, 320), radius: 125 * u, fill: rgb("#8ac8e0"), stroke: none)
  T(760, 262, [DNA 修复机制], size: 13.5pt, weight: "bold")
  T(665, 316, [BER、HR、NHEJ], size: 11pt, anchor: "west")
  T(665, 342, [在 P 与 M 中保守], size: 11pt, anchor: "west")

  // 左下：High-LET vs low-LET 蓝
  draw.circle(P(235, 680), radius: 125 * u, fill: rgb("#a8c4dc"), stroke: none)
  T(130, 628, [高 LET 与低 LET], size: 13pt, anchor: "west", weight: "bold")
  T(130, 658, [电离辐射], size: 13pt, anchor: "west", weight: "bold")
  T(130, 702, [P 与 M 对高 LET], size: 11pt, anchor: "west")
  T(130, 730, [辐射均更敏感], size: 11pt, anchor: "west")

  // 右下：Features conferring radioresistance 橙
  draw.circle(P(730, 680), radius: 125 * u, fill: rgb("#f0b080"), stroke: none)
  T(622, 612, [赋予辐射抗性的], size: 12.5pt, anchor: "west", weight: "bold")
  T(622, 642, [特征], size: 12.5pt, anchor: "west", weight: "bold")
  T(615, 692, [P——细胞壁、多倍体、], size: 10.5pt, anchor: "west")
  T(615, 720, [酚类化合物], size: 10.5pt, anchor: "west")
  T(615, 748, [M——目前尚未明确], size: 10.5pt, anchor: "west")

  // 五个箭头（从中心向外）
  fatarrow(445, 320, 435, 270, rgb("#b090c0"))
  fatarrow(360, 420, 290, 400, rgb("#90b070"))
  fatarrow(600, 420, 660, 390, rgb("#6aa8c0"))
  fatarrow(390, 540, 340, 585, rgb("#8aa8c0"))
  fatarrow(560, 560, 610, 590, rgb("#e09060"))
})
