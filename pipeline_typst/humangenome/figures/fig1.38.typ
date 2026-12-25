// 图 1.38 —— 王室血友病突变机制：g→a 创建新的 3′ ag 剪接位点导致移码
// 原图 804×402（序列文本图）；重排为清晰分行布局，标注不压序列。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 804
#let H = 470
#let wcm = 12.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let hl = rgb("#fff200")
  let m = 8.2pt
  let seqfont = ("Consolas", "DejaVu Sans Mono", "Noto Sans SC")
  // 野生型
  txt(12, 26, "野生型凝血因子 IX（DNA 序列）：", size: m, anchor: "west")
  txt(70, 66, "...AAG CAG TAT GTT G gtaagca ... ctatctcaa", size: m, anchor: "west", font: seqfont)
  rect(320, 53, 348, 79, fill: hl, stroke: none)
  txt(70, 100, "野生型：外显子边界处为 gt，剪接正常。", size: 7pt, anchor: "west", fill: rgb("#444444"))
  txt(70, 126, "剪接后 mRNA：", size: m, anchor: "west")
  txt(70, 158, "...AAG CAG TAT GTT GAT GGA GAT CAG ...", size: m, anchor: "west", font: seqfont)
  // 分隔线
  ln((20, 190), (780, 190), stroke: st(rgb("#bbbbbb"), 0.8pt, dash: "dashed"))
  // 王室突变
  txt(12, 228, "王室突变：", size: m, anchor: "west")
  txt(70, 268, "...AAG CAG TAT GTT G gtaagca ... ctatctca", size: m, anchor: "west", font: seqfont)
  rect(318, 255, 348, 281, fill: hl, stroke: none)
  txt(70, 304, "突变 g→a 创建新的 ag 剪接位点，使外显子边界偏移并造成移码。", size: 7pt, anchor: "west", fill: rgb("#444444"))
  txt(70, 334, "剪接后 mRNA：", size: m, anchor: "west")
  txt(70, 366, "...AAG CAG TAT GTT GAC ATG GAC TGT ...", size: m, anchor: "west", font: seqfont)
  rect(300, 352, 382, 380, fill: none, stroke: st(rgb("#c00000"), 0.9pt, dash: "dotted"))
  txt(70, 402, "移码后产生新的氨基酸序列（ATG GAC TGT …）。", size: 7pt, anchor: "west", fill: rgb("#444444"))
})
