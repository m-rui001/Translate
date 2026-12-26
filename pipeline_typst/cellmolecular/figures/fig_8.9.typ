// =====================================================================
// 图 8.9 —— 中期染色体的端粒与着丝粒（显微照片 + 中文标注）
// 原图：figures/fig_8.9.jpeg（524×305）
// 底图采用已清除原英文标注的显微照片 fig_8.9_clean.png，
// 再用 CeTZ 叠加中文标签与引线：端粒（两端）、着丝粒（中央缢缩）。
// =====================================================================
#import "_kit.typ": *

#let W = 524
#let H = 305
#let u = 11.0 / W

#set page(
  width: 11.0cm,
  height: H * u * 1cm,
  margin: 0pt,
  // 底图：已清除英文标注的染色体显微照片
  background: image("fig_8.9_clean.png", width: 11.0cm, height: H * u * 1cm),
)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas(length: u * 1cm, {
  let P(x, y) = (x, -y)
  // 透明满幅锚定框：保证 canvas 包围盒与页面重合，像素坐标不偏移
  draw.rect(P(0, 0), P(W, H), fill: none, stroke: none)

  // ---------------- 端粒（染色体两端） ----------------
  txt(P(266, 86), [端粒], size: 10pt, weight: "bold")
  arrow(P(243, 92), P(58, 116), lw: 1.6pt, head: 13)
  arrow(P(289, 91), P(468, 100), lw: 1.6pt, head: 13)

  // ---------------- 着丝粒（中央缢缩） ----------------
  txt(P(300, 160), [着丝粒], size: 10pt, weight: "bold")
  arrow(P(306, 177), P(308, 266), lw: 1.6pt, head: 13)
})
