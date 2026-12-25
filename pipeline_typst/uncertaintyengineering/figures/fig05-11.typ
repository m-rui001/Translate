// =====================================================================
// 图 5.11 —— 制造系统（操作过程）的输入-输出与扰动因素框图
// 原图：figures/fig05-11.png（859×515）
// 说明：虚线框为系统边界；实心箭头为操作数/状态流，空心箭头为作用与反馈。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 859
#let H = 515
#let wcm = 13.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 6pt, anchor: "center", fill: black, rot: 0deg) = draw.content(
  P(x, y), text(size: size, fill: fill, lang: "zh", region: "cn", rotate(rot, reflow: true)[#s]), anchor: anchor, padding: 0pt,
)
#let ln(a, b, t: 0.9pt, paint: black, arrow: false) = draw.line(
  P(a.at(0), a.at(1)), P(b.at(0), b.at(1)),
  stroke: st(t, paint),
  mark: if arrow { (end: "stealth", fill: paint, scale: 0.45) } else { none },
)
#let arr(a, b, t: 0.9pt) = ln(a, b, t: t, arrow: true)
#let biarr(a, b, t: 0.9pt) = draw.line(
  P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, black),
  mark: (start: "stealth", end: "stealth", fill: black, scale: 0.45),
)
#let ell(cx, cy, rx, ry, fill: white, t: 0.9pt) = draw.circle(P(cx, cy), radius: (rx * u, ry * u), fill: fill, stroke: st(t, black))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 系统边界（虚线框）----------
  draw.rect(P(108, 38), P(792, 398), fill: none, stroke: (paint: black, thickness: 0.6pt, dash: "dashed"))
  txt(665, 24, [系统边界], size: 8.5pt)

  // ---------- 上排：操作数 → 初始状态 → 过程 → 最终状态 ----------
  arr((0, 96), (130, 96), t: 2.2pt)
  txt(50, 80, [操作数], size: 8pt)
  ell(179, 96, 40, 40)
  txt(179, 86, [初始], size: 7.5pt)
  txt(179, 107, [状态], size: 7.5pt)
  arr((219, 96), (272, 96))

  // 过程框：带左右深灰三角端帽
  draw.rect(P(292, 64), P(620, 146), fill: white, stroke: st(1.1pt, black))
  draw.line(P(292, 64), P(312, 64), P(290, 105), P(312, 146), P(292, 146), close: true, fill: rgb("#555555"), stroke: none)
  draw.line(P(620, 64), P(600, 64), P(622, 105), P(600, 146), P(620, 146), close: true, fill: rgb("#555555"), stroke: none)
  txt(456, 105, [过程], size: 8.5pt)

  arr((620, 104), (692, 104))
  ell(735, 104, 40, 40)
  txt(735, 95, [最终], size: 7.5pt)
  txt(735, 116, [状态], size: 7.5pt)
  arr((775, 104), (852, 104), t: 2.2pt)

  // ---------- 中部：工件/设备及其与过程的相互作用 ----------
  draw.rect(P(288, 236), P(382, 338), fill: white, stroke: st(1.1pt, black))
  txt(335, 266, [工件], size: 8pt)
  txt(335, 302, [设备], size: 8pt)

  // 工作因素（上）与过程反馈（下）
  biarr((316, 236), (316, 148))
  biarr((358, 236), (358, 148))
  txt(286, 186, [工作], size: 7.5pt)
  txt(298, 210, [因素], size: 7.5pt)
  txt(388, 170, [过程], size: 7.5pt)
  txt(388, 194, [反馈], size: 7.5pt)

  // Interactions 斜向双箭头
  biarr((382, 230), (464, 150))
  txt(408, 185, [交互作用], size: 7pt, rot: -45deg)

  // 来自右侧的长反馈箭头（工程因素/过程反馈）
  biarr((561, 398), (561, 160))
  biarr((577, 398), (577, 160))
  txt(608, 258, [过程], size: 7.5pt, rot: 90deg)
  txt(608, 302, [反馈], size: 7.5pt, rot: 90deg)

  // ---------- 左侧环境与底部资源、用户 ----------
  ell(62, 326, 30, 106)
  txt(62, 326, [环境], size: 8.5pt, rot: 90deg)
  arr((126, 320), (94, 320))
  txt(205, 284, [扰动], size: 7.5pt)
  txt(210, 308, [参数、], size: 7.5pt)
  txt(210, 332, [副作用], size: 7.5pt)
  arr((360, 268), (298, 295))
  arr((360, 318), (288, 337))

  // 资源椭圆
  ell(222, 480, 96, 28)
  txt(222, 480, [资源], size: 8.5pt)
  // 用户（操作员）椭圆
  ell(495, 480, 165, 28)
  txt(495, 480, [用户（操作员）], size: 8.5pt)

  // 扰动/噪声箭头
  arr((165, 402), (205, 448))
  txt(302, 348, [噪声], size: 7.5pt, rot: 90deg)
  txt(292, 385, [干扰], size: 7.5pt, rot: 90deg)
  txt(380, 348, [噪声], size: 7.5pt, rot: 90deg)
  txt(372, 385, [干扰], size: 7.5pt, rot: 90deg)
  biarr((292, 362), (292, 452))
  biarr((362, 362), (362, 452))
  arr((438, 362), (438, 452))
  arr((500, 362), (500, 452))
  txt(442, 338, [扰动], size: 7.5pt)
  txt(465, 362, [参数、], size: 7.5pt)
  txt(465, 386, [副作用], size: 7.5pt)
  biarr((590, 340), (590, 452))
  arr((642, 340), (642, 452))
})
