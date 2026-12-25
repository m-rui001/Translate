// 图 2.25 —— 脚注：样本上方 i 个样本的期望树长为 4N/i
// 原图 2339×? （纯文字脚注截图，重排为矢量文字）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 2339
#let H = 520
#let wcm = 11.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.1pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(20, 60, "j", size: 6pt, anchor: "west", style: "italic")
  txt(120, 140, "这一结果还意味着：在恰好 i 个样本上方的", size: 10pt, anchor: "west", style: "italic")
  txt(120, 270, "期望树长为 4N/i。", size: 10pt, anchor: "west", style: "italic")
})
