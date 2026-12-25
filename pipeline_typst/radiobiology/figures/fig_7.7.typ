// =====================================================================
// 图 7.7 —— 共聚焦 Raman 光谱检测细胞分子振动的原理示意
// 原图：fig_7.7.png（1247×855 px）
// 纯 CeTZ 手绘：左侧 CO2 分子振动与入射光/Stokes/Anti-Stokes/Rayleigh
// 散射箭头；中部 100× 物镜、载玻片与细胞；右侧显示器光谱（725–1725
// cm^-1）与 Raman 显微镜主机。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1247
#let H = 855
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.22pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 5.22pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

// 粗箭头（多边形块状，支持任意方向）
#let block-arrow(x1, y1, x2, y2, color, shaft: 22, head: 48, hlen: 34) = {
  let dx = x2 - x1
  let dy = y2 - y1
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  let nx = -uy
  let ny = ux
  let bx = x2 - ux * hlen
  let by = y2 - uy * hlen
  let s = shaft / 2
  let h = head / 2
  let poly = (
    P(x1 + nx * s, y1 + ny * s), P(bx + nx * s, by + ny * s),
    P(bx + nx * h, by + ny * h), P(x2, y2),
    P(bx - nx * h, by - ny * h), P(bx - nx * s, by - ny * s), P(x1 - nx * s, y1 - ny * s),
  )
  draw.line(..poly, close: true, fill: color, stroke: (paint: rgb("#1a2a5a"), thickness: 1.4pt))
}

// 带文字方向的小箭头：沿箭头方向旋转文字
#let lab-arrow(x1, y1, x2, y2, color, text-str, ang: 0deg) = {
  block-arrow(x1, y1, x2, y2, color)
  let mx = (x1 + x2) / 2
  let my = (y1 + y2) / 2
  draw.content(P(mx, my), text(size: 5.8pt, rotate(ang, reflow: true)[#text-str]), anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左侧：CO2 分子振动圆 =================
  draw.circle(P(194, 452), radius: 182 * u, fill: rgb("#f2eef8"), stroke: (paint: rgb("#3a4a8a"), thickness: 2.4pt))
  // O=C=O 分子（圆球 + 键）
  draw.line(P(122, 435), P(194, 435), stroke: (paint: rgb("#8a3a7a"), thickness: 8pt))
  draw.line(P(194, 435), P(266, 435), stroke: (paint: rgb("#8a3a7a"), thickness: 8pt))
  for (cx, lab, r) in ((122, "O", 26), (194, "C", 30), (266, "O", 26)) {
    draw.circle(P(cx, 435), radius: r * u, fill: rgb("#8a3a8a"), stroke: rgb("#4a2a6a"))
    T(cx, 435, lab, size: 8.12pt, fill: white)
  }
  // 两侧振动箭头（紫）
  block-arrow(40, 560, 40, 350, rgb("#8a3a8a"))
  T(72, 545, [振动], size: 5.8pt)
  block-arrow(350, 560, 350, 350, rgb("#8a3a8a"))
  T(312, 540, [振动], size: 5.8pt)
  // 入射光束（下方浅蓝向上）
  block-arrow(215, 600, 215, 480, rgb("#a8dcf0"))
  T(240, 585, [入射光], size: 5.8pt, anchor: "west")
  // Stokes 散射（上方浅蓝向上，虚线边）
  block-arrow(215, 330, 215, 210, rgb("#a8dcf0"))
  T(236, 195, [斯托克斯散射], size: 5.8pt, anchor: "west")

  // ================= 中部：物镜与载玻片 =================
  // 入射束（上向下）
  block-arrow(505, 30, 505, 160, rgb("#a8dcf0"))
  T(525, 95, [入射光], size: 5.8pt, anchor: "west")
  // 物镜
  draw.rect(P(446, 170), P(636, 236), fill: rgb("#c9a0c9"), stroke: rgb("#5a2a5a"), radius: 8pt)
  for k in range(3) {
    draw.line(P(446, 188 + k * 16), P(636, 188 + k * 16), stroke: (paint: rgb("#8a5a8a"), thickness: 2pt))
  }
  draw.rect(P(430, 236), P(650, 286), fill: rgb("#d8b8d8"), stroke: rgb("#5a2a5a"), radius: 6pt)
  for k in range(24) {
    draw.line(P(444 + k * 8.4, 244), P(444 + k * 8.4, 278), stroke: (paint: rgb("#8a5a8a"), thickness: 1.4pt))
  }
  T(540, 204, [100×], size: 7.54pt)
  // 物镜下方粗光束（向下）
  block-arrow(540, 292, 540, 430, rgb("#a8dcf0"), shaft: 26, head: 60, hlen: 36)
  // 反射向上的 Stokes 光（虚线边框，向上）
  block-arrow(552, 600, 552, 350, rgb("#a8dcf0"), shaft: 26, head: 60, hlen: 36)
  // 虚线描边
  draw.line(P(526, 590), P(580, 590), stroke: (paint: black, thickness: 2pt, dash: (4pt, 4pt)))
  draw.line(P(552, 360), P(552, 600), stroke: (paint: black, thickness: 2pt, dash: (4pt, 4pt)))
  draw.line(P(552, 350), P(538, 372), stroke: (paint: black, thickness: 2pt))
  draw.line(P(552, 350), P(566, 372), stroke: (paint: black, thickness: 2pt))
  // Stokes scattering 文字
  T(525, 510, [斯托克斯散射], size: 5.8pt, anchor: "east")

  // 斜向散射箭头（左：Anti-stokes 蓝；右：Rayleigh 蓝）
  block-arrow(540, 470, 392, 346, rgb("#3a5ab5"), shaft: 20, head: 46, hlen: 32)
  T(316, 300, [反斯托克斯散射], size: 5.8pt, anchor: "west")
  block-arrow(620, 486, 724, 588, rgb("#3a5ab5"), shaft: 20, head: 46, hlen: 32)
  T(734, 530, [瑞利散射], size: 5.8pt, anchor: "west")
  // 两个小斜箭头
  block-arrow(420, 560, 300, 494, rgb("#3a5ab5"), shaft: 12, head: 30, hlen: 22)
  block-arrow(744, 720, 672, 674, rgb("#3a5ab5"), shaft: 12, head: 30, hlen: 22)

  // 载玻片与细胞
  let slide = (P(360, 606), P(680, 588), P(700, 648), P(374, 688))
  draw.line(..slide, close: true, fill: rgb("#cfe8f6"), stroke: (paint: rgb("#4a8ab8"), thickness: 2.4pt))
  draw.line(..slide, close: true, fill: none, stroke: (paint: rgb("#4a8ab8"), thickness: 2.4pt))
  // 细胞簇（紫色圆）
  for (dx, dy, r) in ((0, 0, 19), (30, -8, 17), (-26, 10, 16), (14, 22, 18), (-8, -22, 14), (40, 18, 14)) {
    draw.circle(P(512 + dx, 632 + dy), radius: r * u, fill: rgb("#c08ab8"), stroke: rgb("#6a3a7a"))
    draw.circle(P(512 + dx, 632 + dy), radius: r * 0.5 * u, fill: rgb("#8a4a8a"), stroke: none)
  }

  // ================= 右侧：显示器光谱 =================
  draw.rect(P(866, 116), P(1234, 440), fill: rgb("#1a2a4a"), stroke: rgb("#0a1a3a"), radius: 8pt)
  draw.rect(P(886, 136), P(1214, 412), fill: white, stroke: none)
  // 光谱坐标轴
  let sx0 = 950
  let sy1 = 372
  let sx1 = 1208
  let sy0 = 166
  draw.line(P(sx0, sy1), P(sx0, sy0), stroke: (paint: black, thickness: 1.6pt))
  draw.line(P(sx0, sy1), P(sx1, sy1), stroke: (paint: black, thickness: 1.6pt))
  for (lab, yy) in (("0", 372), ("0.05", 310), ("0.1", 246), ("0.15", 180)) {
    draw.line(P(sx0 - 4, yy), P(sx0, yy), stroke: 1pt)
    T(sx0 - 8, yy, lab, size: 5.52pt, anchor: "east")
  }
  for (lab, xx) in (("700", 962), ("900", 1006), ("1100", 1050), ("1300", 1094), ("1500", 1138), ("1700", 1182)) {
    T(xx, sy1 + 6, lab, size: 5.52pt)
  }
  draw.content(P(904, 270), text(size: 5.95pt, rotate(-90deg, reflow: true)[强度（a.u.）]), anchor: "center")
  T(1079, 400, [波数（cm⁻¹）], size: 5.95pt)
  // 两条光谱曲线（上：紫色 00，下：浅蓝 90）
  let p1 = ()
  let p2 = ()
  for i in range(0, 140) {
    let t = i / 139
    let x = 950 + t * 258
    let base1 = 292 + 4 * calc.sin(t * 14)
    let base2 = 360 + 3 * calc.sin(t * 16)
    let pk(t, c, w, h) = h * calc.exp(-((t - c) / w) * ((t - c) / w))
    let y1 = base1 - pk(t, 0.15, 0.025, 10) - pk(t, 0.33, 0.025, 14) - pk(t, 0.45, 0.03, 16) - pk(t, 0.56, 0.03, 20) - pk(t, 0.68, 0.025, 22) - pk(t, 0.80, 0.028, 26) - pk(t, 0.9, 0.03, 10)
    let y2 = base2 - pk(t, 0.18, 0.03, 14) - pk(t, 0.42, 0.04, 18) - pk(t, 0.58, 0.035, 22) - pk(t, 0.70, 0.03, 26) - pk(t, 0.82, 0.035, 40) - pk(t, 0.92, 0.03, 12)
    p1.push((x, y1))
    p2.push((x, y2))
  }
  for i in range(p1.len() - 1) {
    draw.line(P(p1.at(i).at(0), p1.at(i).at(1)), P(p1.at(i + 1).at(0), p1.at(i + 1).at(1)), stroke: (paint: rgb("#3a3a8a"), thickness: 1.8pt))
    draw.line(P(p2.at(i).at(0), p2.at(i).at(1)), P(p2.at(i + 1).at(0), p2.at(i + 1).at(1)), stroke: (paint: rgb("#8a7ac8"), thickness: 1.8pt))
  }
  // 显示器支架
  draw.rect(P(1036, 440), P(1060, 480), fill: rgb("#2a3a5a"), stroke: none)
  draw.line(P(986, 494), P(1112, 494), stroke: (paint: rgb("#2a3a5a"), thickness: 18pt))
  // 向上蓝色箭头
  draw.line(P(1048, 646), P(1048, 520), stroke: (paint: rgb("#3a5ab5"), thickness: 7pt))
  draw.line(P(1048, 520), P(1034, 546), stroke: (paint: rgb("#3a5ab5"), thickness: 7pt))
  draw.line(P(1048, 520), P(1062, 546), stroke: (paint: rgb("#3a5ab5"), thickness: 7pt))

  // ================= 右下：Raman 显微镜 =================
  // 底座（深紫斜板）
  let base = (P(700, 790), P(760, 742), P(900, 760), P(1020, 820), P(980, 842), P(820, 846), P(700, 796))
  draw.line(..base, close: true, fill: rgb("#5a3a6a"), stroke: rgb("#2a1a3a"))
  // 主机身（浅紫）
  draw.rect(P(810, 590), P(1140, 790), fill: rgb("#d8b4d8"), stroke: rgb("#5a2a5a"), radius: 12pt)
  draw.rect(P(1080, 600), P(1180, 670), fill: rgb("#c9a0c9"), stroke: rgb("#5a2a5a"), radius: 8pt)
  draw.line(P(1060, 590), P(1060, 690), stroke: (paint: rgb("#8a5a8a"), thickness: 6pt))
  // 显微镜圆顶
  let dome = ()
  for i in range(20) {
    let t = i / 19
    let x = 820 + t * 240
    let y = 760 - 70 * calc.sin(t * 180deg)
    dome.push((x, y))
  }
  let dpts = ()
  for (x, y) in dome { dpts.push(P(x, y)) }
  draw.line(..dpts, stroke: (paint: rgb("#d8b4d8"), thickness: 44pt))
  draw.line(..dpts, stroke: (paint: rgb("#5a2a5a"), thickness: 3pt))
  // 目镜
  draw.line(P(760, 660), P(806, 640), stroke: (paint: rgb("#8a5a8a"), thickness: 16pt, cap: "round"))
  draw.line(P(786, 650), P(816, 676), stroke: (paint: rgb("#8a5a8a"), thickness: 14pt, cap: "round"))
})
