// =====================================================================
// 图 1.2 —— 神经科学解释中的“填充动词”表（CeTZ 文字重绘）
// 原图：figures/fig1.2.png（934×405 px，顶部残留正文 “or neutrons.” 已裁除）
// 内容：标题 + 4 列 × 5 行英文动词短语。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_eb.typ": *

#let W = 934
#let H = 355
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)

#let rows = (
  ("Reflects", "Encodes", "Reveals", "Induces"),
  ("Involves", "Enables", "Regulates", "Ensures"),
  ("Mediates", "Supports", "Generates", "Promotes"),
  ("Modulates", "Determines", "Shapes", "Plays a role in"),
  ("Contributes to", "Underlies", "Produces", "Is associated with"),
)

#context canvas({
  draw.rect(P(0, 0, u), P(W, H, u), fill: white, stroke: none)
  // 标题（两行）
  txt(467, 54, u, [Filler verbs used 内], size: 15.5pt)
  txt(467, 92, u, [神经科学解释], size: 15.5pt)
  // 四列 × 五行
  let cols = (58, 300, 510, 698)
  for ci in range(0, 4) {
    for ri in range(0, 5) {
      txt(cols.at(ci), 160 + ri * 42, u, rows.at(ri).at(ci), size: 13.8pt, anchor: "west")
    }
  }
})
