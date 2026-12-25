// =====================================================================
// 图 10.7 —— 进一步加载阶段 III：裂纹尾迹处 ε-马氏体生长示意
// 原图：figures/fig_10_7.png（460×294）
// 两条 HCP 马氏体带沿裂纹尾迹上下张开；黑色竖条与文字为原图标注。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_plaston1.typ": book-kit

#let W = 460
#let H = 294
#let wcm = 10.0
#let (u, P, ln, rect, circ, ell, txt, arrow) = book-kit(W, H, wcm: wcm)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "en")

#let lb = rgb("#cdd8ee")
#let red = rgb("#d02020")

#let lerp(a, b, t) = (a.at(0) + (b.at(0) - a.at(0)) * t, a.at(1) + (b.at(1) - a.at(1)) * t)

// 一条 HCP 马氏体带：四边形按原图测量；内部沿带长方向画黑/红平行线，端部有短横线
#let hcp-band(tl, tr, br, bl, lab, labpos, labrot) = {
  ln((tl, tr, br, bl), fill: lb, stroke: black + 0.9pt)
  // 带内平行线：黑、红、黑、红（按原图线型顺序）
  let specs = ((0.22, black, 1.0pt), (0.42, red, 1.0pt), (0.62, black, 1.0pt), (0.82, red, 1.0pt))
  for (t, col, th) in specs {
    let a = lerp(tl, tr, t)
    let b = lerp(bl, br, t)
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: col + th)
    // 端部短横线（垂直于带长方向，略微外伸）
    let dx = b.at(0) - a.at(0)
    let dy = b.at(1) - a.at(1)
    let d = calc.sqrt(dx * dx + dy * dy)
    let px = -dy / d * 6
    let py = dx / d * 6
    draw.line(P(a.at(0) - px, a.at(1) - py), P(a.at(0) + px, a.at(1) + py), stroke: col + th)
    draw.line(P(b.at(0) - px, b.at(1) - py), P(b.at(0) + px, b.at(1) + py), stroke: col + th)
  }
  txt(labpos.at(0), labpos.at(1), lab, size: 12pt, font: "Times New Roman", rot: labrot)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 左上黑色竖条
  rect(179, 0, 193, 72, fill: black, stroke: none)

  // 右上说明文字（缩小字号避免出界与压住马氏体带）
  txt(215, 17, [裂纹尾迹处 $epsilon$ 马氏体的生长], size: 10.5pt, anchor: "west")
  txt(215, 42, [缓解了宏观应力], size: 10.5pt, anchor: "west")
  txt(215, 67, [集中], size: 10.5pt, anchor: "west")
  txt(215, 92, [], size: 10.5pt, anchor: "west")

  // 左侧说明文字
  txt(88, 120, [继续加载 III], size: 11pt)
  txt(88, 144, [（$epsilon$ 马氏体在], size: 11pt)
  txt(88, 168, [裂纹尾迹处生长）], size: 11pt)

  // 裂纹面与张开的虚线楔形
  draw.line(P(180, 143), P(272, 158), stroke: black + 1.1pt)
  draw.line(P(182, 216), P(283, 202), stroke: black + 1.1pt)
  draw.line(P(176, 178), P(292, 190), stroke: (paint: black, thickness: 1.0pt, dash: "dashed"))
  draw.line(P(176, 204), P(292, 190), stroke: (paint: black, thickness: 1.0pt, dash: "dashed"))

  // 上带（HCP）：左上 (312,70)、右上 (364,94)、右下 (334,187)、左下 (269,158)
  hcp-band(
    (312, 70), (364, 94), (334, 187), (269, 158),
    [HCP], (318, 128), -68deg,
  )
  // 下带（HCP）：左上 (279,203)、右上 (334,188)、右下 (368,260)、左下 (318,284)
  hcp-band(
    (279, 203), (334, 188), (368, 260), (318, 284),
    [HCP], (325, 235), 64deg,
  )
})
