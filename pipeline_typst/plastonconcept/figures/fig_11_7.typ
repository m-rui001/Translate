// =====================================================================
// 图 11.7 —— 马氏体相变热力学/力学判据示意
// 原图：figures/fig_11_7.png（1019×529）
// (a) γ 与 ε 相吉布斯自由能随温度变化及 Ms、T0、As；(b) 应力-温度图上的 Ms^σ、Md 与屈服方式
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_plaston1.typ": book-kit

#let W = 1019
#let H = 529
#let wcm = 15.0
#let (u, P, ln, rect, circ, ell, txt, arrow) = book-kit(W, H, wcm: wcm)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Serif SC"), size: 10pt, lang: "en")

#let dsh = (paint: black, thickness: 1.1pt, dash: "dashed")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) Gibbs 自由能-温度 =================
  // 坐标轴
  draw.line(P(48, 462), P(48, 68), stroke: black + 1.6pt)
  draw.line(P(48, 462), P(432, 462), stroke: black + 1.6pt)
  txt(16, 270, [Gibbs 自由能], size: 12pt, rot: 90deg, font: "Arial")
  txt(255, 502, [温度], size: 12.5pt, font: "Arial")
  txt(80, 406, [(a)], size: 13pt, font: "Arial")

  // 两条自由能曲线：ε 相（陡降）与 γ 相（缓降）
  draw.line(P(58, 89), P(418, 385), stroke: black + 1.6pt)
  draw.line(P(58, 200), P(425, 264), stroke: black + 1.6pt)

  // 特征温度虚线
  draw.line(P(110, 104), P(110, 462), stroke: dsh)
  draw.line(P(240, 232), P(240, 462), stroke: dsh)
  draw.line(P(345, 256), P(345, 462), stroke: dsh)
  txt(102, 478, [$M_s$], size: 12pt)
  txt(242, 478, [$T_0$], size: 12pt)
  txt(348, 478, [$A_s$], size: 12pt)

  // ΔG 标注与竖向双向箭头
  draw.line(P(118, 124), P(118, 194), stroke: black + 1.2pt)
  ln(((118, 118), (113, 128), (123, 128)), fill: black, stroke: none)
  ln(((118, 200), (113, 190), (123, 190)), fill: black, stroke: none)
  draw.line(P(112, 122), P(124, 122), stroke: black + 1.0pt)
  draw.line(P(112, 196), P(124, 196), stroke: black + 1.0pt)
  txt(128, 98, [$Delta G^(gamma -> epsilon)(M_s)$], size: 10pt, rot: 90deg)
  draw.line(P(352, 278), P(352, 340), stroke: black + 1.2pt)
  ln(((352, 272), (347, 282), (357, 282)), fill: black, stroke: none)
  ln(((352, 346), (347, 336), (357, 336)), fill: black, stroke: none)
  draw.line(P(346, 276), P(358, 276), stroke: black + 1.0pt)
  draw.line(P(346, 342), P(358, 342), stroke: black + 1.0pt)
  txt(366, 228, [$Delta G^(gamma -> epsilon)(A_s)$], size: 10pt, rot: 90deg)

  // ================= (b) 应力-温度 =================
  draw.line(P(515, 460), P(515, 68), stroke: black + 1.6pt)
  draw.line(P(515, 460), P(962, 460), stroke: black + 1.6pt)
  txt(490, 260, [应力], size: 13pt, rot: 90deg, font: "Arial")
  txt(762, 502, [温度], size: 12.5pt, font: "Arial")
  txt(537, 406, [(b)], size: 13pt, font: "Arial")

  // 屈服应力 σy（缓降直线）
  draw.line(P(556, 190), P(970, 255), stroke: black + 1.6pt)
  txt(600, 186, [$sigma_y$], size: 13pt)

  // 相变开始应力 σM（陡升 + 虚线延伸）
  draw.line(P(598, 460), P(696, 172), stroke: black + 1.6pt)
  draw.line(P(696, 172), P(722, 92), stroke: dsh)
  txt(735, 102, [$sigma_M$], size: 13pt)

  // 应变诱发形核曲线（先略降后上升）
  draw.line(P(700, 178), P(740, 190), P(790, 192), P(840, 182), P(900, 158), stroke: black + 1.6pt)
  txt(818, 148, [应变诱发], size: 12pt, font: "Arial")
  txt(800, 171, [形核], size: 12pt, font: "Arial")

  // 沿线标注
  txt(624, 334, [应力协助形核], size: 9.5pt, rot: -66deg, font: "Arial")
  txt(637, 350, [相变屈服], size: 9.5pt, rot: -66deg, font: "Arial")
  txt(775, 222, [滑移屈服], size: 11pt, rot: 12deg, font: "Arial")

  // Ms^σ 与 Md 竖向虚线
  draw.line(P(696, 172), P(696, 460), stroke: dsh)
  draw.line(P(930, 100), P(930, 460), stroke: dsh)
  txt(592, 479, [$M_s$], size: 12pt)
  txt(700, 479, [$M_s^sigma$], size: 12pt)
  txt(922, 479, [$M_d$], size: 12pt)
})
