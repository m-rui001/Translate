// 图 2.17 —— 临床诊断用 SPECT（a）与 PET（b）成像技术比较
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1200
#let H = 420
#let wcm = 15
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 9pt, anchor: "center", weight: "regular", fill: rgb("#1d1d1d")) = draw.content(P(x, y), anchor: anchor, text(size: size, weight: weight, fill: fill, s))
#let ink = rgb("#243447")
#let blue = rgb("#2f6fb2")
#let lblue = rgb("#b9d3ec")
#let amber = rgb("#e69138")
#let red = rgb("#c0392b")

#let arrow(a, b, col: ink, th: 1.8pt, scale: 0.55) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: col, thickness: th),
    mark: (end: "stealth", scale: scale, fill: col))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) SPECT =================
  draw.rect(P(22, 14), P(588, 406), fill: rgb("#f8fafc"), stroke: (paint: rgb("#b7c6d6"), thickness: 1pt), radius: 0.08)
  T(305, 40, [(a) SPECT（单光子发射计算机断层成像）], size: 10.5pt, weight: "bold")

  // 检查床与患者
  draw.rect(P(55, 292), P(555, 318), fill: rgb("#dfe5ec"), stroke: (paint: rgb("#77879a"), thickness: 0.9pt), radius: 0.12)
  // 身体与头部
  draw.line(P(100, 254), P(350, 254), P(390, 268), P(390, 292), P(100, 292), close: true,
    fill: rgb("#f4d9d0"), stroke: (paint: rgb("#b58b80"), thickness: 1pt))
  draw.circle(P(95, 270), radius: 24 * u, fill: rgb("#f4d9d0"), stroke: (paint: rgb("#b58b80"), thickness: 1pt))
  // 体内放射性核素
  draw.circle(P(265, 276), radius: 5.5 * u, fill: red, stroke: none)
  draw.circle(P(265, 276), radius: 12 * u, fill: red.transparentize(82%), stroke: none)

  // γ 相机探头
  draw.rect(P(145, 95), P(375, 160), fill: rgb("#51657a"), stroke: (paint: ink, thickness: 1.1pt), radius: 0.06)
  draw.rect(P(160, 160), P(360, 174), fill: rgb("#c9d4df"), stroke: (paint: ink, thickness: 1pt))
  for k in range(11) {
    let x = 172 + k * 18
    draw.line(P(x, 161), P(x, 173), stroke: (paint: ink.transparentize(45%), thickness: 0.7pt))
  }
  T(260, 76, [γ 相机（准直器 + 晶体）], size: 9.0pt, weight: "bold")

  // 单光子 γ 射线（向上进入探头）
  arrow((245, 255), (222, 180), col: blue, th: 1.6pt)
  arrow((265, 255), (265, 180), col: blue, th: 1.6pt)
  arrow((285, 255), (308, 180), col: blue, th: 1.6pt)
  T(385, 192, [单光子 γ 射线], size: 8.8pt, anchor: "west", fill: blue)
  draw.line(P(352, 204), P(380, 196), stroke: (paint: blue.transparentize(35%), thickness: 0.7pt))
  // 放射性核素标注
  draw.line(P(270, 278), P(360, 265), stroke: (paint: ink.transparentize(35%), thickness: 0.7pt))
  T(365, 267, [体内放射性核素], size: 9pt, anchor: "west")
  T(305, 382, [单光子发射 → 探头旋转采集], size: 8.8pt)

  // ================= (b) PET =================
  draw.rect(P(612, 14), P(1178, 406), fill: rgb("#f8fafc"), stroke: (paint: rgb("#b7c6d6"), thickness: 1pt), radius: 0.08)
  T(895, 40, [(b) PET（正电子发射断层成像）], size: 10.5pt, weight: "bold")

  let (cx, cy) = (805, 220)
  let rr = 130
  // 探测器环
  draw.circle(P(cx, cy), radius: rr * u, stroke: (paint: lblue, thickness: 12pt))
  draw.circle(P(cx, cy), radius: (rr - 9) * u, stroke: (paint: rgb("#6f95bd"), thickness: 0.8pt))
  for k in range(16) {
    let a = k * 22.5deg
    draw.line(P(cx + (rr - 7) * calc.cos(a), cy + (rr - 7) * calc.sin(a)),
      P(cx + (rr + 7) * calc.cos(a), cy + (rr + 7) * calc.sin(a)),
      stroke: (paint: rgb("#4f79a8"), thickness: 1.6pt))
  }
  T(660, 105, [符合探测环], size: 9.2pt, weight: "bold")
  draw.line(P(720, 116), P(752, 132), stroke: (paint: ink.transparentize(35%), thickness: 0.7pt))

  // 患者头部与颈肩
  draw.line(P(752, 336), P(780, 300), P(805, 285), P(830, 300), P(858, 336), close: true,
    fill: rgb("#f4d9d0"), stroke: (paint: rgb("#b58b80"), thickness: 1pt))
  draw.circle(P(805, 232), radius: 56 * u, fill: rgb("#f4d9d0"), stroke: (paint: rgb("#b58b80"), thickness: 1pt))
  // 正电子核素与湮灭点
  draw.circle(P(805, 228), radius: 5.5 * u, fill: red, stroke: none)
  draw.circle(P(805, 228), radius: 13 * u, fill: amber.transparentize(72%), stroke: none)

  // 一对反向 511 keV 光子
  arrow((805, 228), (805 + 118, 228 + 48), col: amber, th: 2.2pt)
  arrow((805, 228), (805 - 118, 228 - 48), col: amber, th: 2.2pt)
  T(882, 298, [511 keV], size: 8.5pt, fill: rgb("#9a5a13"))
  T(712, 160, [511 keV], size: 8.5pt, fill: rgb("#9a5a13"))

  // 右侧：湮灭反应小插图
  draw.rect(P(978, 106), P(1158, 334), fill: white, stroke: (paint: rgb("#b7c6d6"), thickness: 0.9pt), radius: 0.08)
  T(1068, 128, [湮灭反应], size: 9.2pt, weight: "bold")
  draw.circle(P(1068, 212), radius: 34 * u, fill: amber.transparentize(70%), stroke: none)
  draw.circle(P(1058, 212), radius: 8 * u, fill: blue, stroke: none)
  draw.circle(P(1078, 212), radius: 8 * u, fill: red, stroke: none)
  arrow((1068, 212), (1004, 182), col: blue, th: 1.6pt)
  arrow((1068, 212), (1132, 242), col: blue, th: 1.6pt)
  T(1025, 165, [511 keV], size: 7.8pt, fill: blue)
  T(1110, 260, [511 keV], size: 7.8pt, fill: blue)
  T(1068, 304, [e⁺ + e⁻ → 2γ], size: 9pt)

  T(895, 382, [正电子湮灭 → 两个 511 keV 光子], size: 8.8pt)
})
