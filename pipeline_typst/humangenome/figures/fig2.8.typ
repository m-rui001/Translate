// 图 2.8 —— SNP 的生命周期：新突变 → p0=1/(2N) → 漂变 → 丢失或固定
// 原图 858×440（含正文的截图）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 858
#let H = 440
#let wcm = 10.5
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(2, 20, "这一近似可简化数学推导，通常也是很好的近似¹⁴⁴。", size: 9.5pt, anchor: "west")
  txt(2, 48, "在此假设下，每个新突变在群体中只有一份拷贝，", size: 9.5pt, anchor: "west")
  txt(2, 76, "起始等位基因频率为 p₀ = 1/(2N)。新等位基因随后漂变，", size: 9.5pt, anchor: "west")
  txt(2, 104, "直至丢失或固定：", size: 9.5pt, anchor: "west")
  // 手绘流程
  let hand = ("Segoe Print", "Comic Sans MS", "Arial")
  let tx(x, y, t, size: 9.5pt, anchor: "west") = txt(x, y, t, size: size, anchor: anchor, font: hand)
  tx(25, 190, "新", size: 9pt)
  tx(25, 225, "突变", size: 9pt)
  arr((110, 215), (180, 215), col: ink, t: 1.6pt, scale: 0.5)
  tx(195, 200, "p₀ = 1", size: 9.5pt)
  ln((245, 212), (265, 212), stroke: st(ink, 1.4pt))
  tx(270, 232, "2N", size: 9pt)
  // 花括号
  curve(((190, 260), (230, 280), (280, 275)), stroke: st(ink, 1.2pt))
  tx(195, 305, "起始", size: 8pt)
  tx(215, 340, "频率", size: 8pt)
  arr((330, 215), (380, 215), col: ink, t: 1.6pt, scale: 0.5)
  tx(395, 215, "p₁ → p₂ → p₃", size: 9.5pt)
  arr((535, 205), (600, 180), col: ink, t: 1.4pt, scale: 0.5)
  arr((535, 225), (600, 260), col: ink, t: 1.4pt, scale: 0.5)
  tx(615, 170, "0（丢失）", size: 9pt)
  tx(615, 265, "1（固定）", size: 9pt)
  curve(((400, 260), (470, 285), (560, 280)), stroke: st(ink, 1.2pt))
  tx(540, 315, "漂变", size: 8pt)
  // 正文
  let body = "下图展示了在 100 个个体的群体中，于不同时间引入的 200\n个突变的演化过程。可以看到，多数突变保持稀有并迅速丢失；\n但少数突变会漂变到较常见，在本例中最终有一个达到固定。"
  txt(2, 388, body, size: 9.2pt, anchor: "north-west")
})
