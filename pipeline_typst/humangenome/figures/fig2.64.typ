// 图 2.64 —— 祖先群体分裂模型：祖先大小 N_A，分裂后 T 代两群体大小 N1、N2
// 原图 1676×1317，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1676
#let H = 1317
#let wcm = 11.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS"), size: 6.8pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let w = 9pt
  // 祖先群体
  ln((650, 170), (650, 850), stroke: st(o, w)); ln((1080, 170), (1080, 850), stroke: st(o, w))
  txt(640, 60, "祖先", size: 8.6pt, anchor: "west"); txt(640, 130, "群体", size: 8.6pt, anchor: "west")
  txt(860, 450, "N", size: 10pt); txt(895, 500, "A", size: 6pt)
  ln((720, 440), (800, 440), stroke: st(o, w)); ln((920, 440), (1020, 440), stroke: st(o, w))
  // 分裂
  ln((650, 850), (485, 1220), stroke: st(o, w)); ln((1080, 850), (1250, 1220), stroke: st(o, w))
  ln((840, 860), (760, 1220), stroke: st(o, w)); ln((840, 860), (920, 1220), stroke: st(o, w))
  // 虚线
  ln((20, 860), (650, 860), stroke: st(o, 5pt), dash: "dashed")
  ln((20, 1210), (485, 1210), stroke: st(o, 5pt), dash: "dashed")
  arr((25, 1210), (25, 860), col: o, t: 4pt, scale: 0.8, both: true)
  txt(230, 930, "T", size: 8.6pt); txt(40, 1030, "世代", size: 8.6pt, anchor: "west")
  // 群体标签
  txt(610, 1010, "−N", size: 8.2pt); txt(670, 1050, "1", size: 6pt); txt(715, 1010, "−", size: 8.2pt)
  txt(970, 1010, "−N", size: 8.2pt); txt(1030, 1050, "2", size: 6pt); txt(1075, 1010, "−", size: 8.2pt)
  txt(540, 1260, "群体 1", size: 8.6pt); txt(830, 1260, "群体 2", size: 8.6pt)
  // 时间轴
  txt(1430, 150, "过去", size: 8.6pt)
  ln((1510, 240), (1510, 640), stroke: st(o, w))
  txt(1440, 680, "时间", size: 8.6pt); ln((1510, 740), (1510, 1150), stroke: st(o, w))
  arr((1510, 1150), (1510, 1210), col: o, t: 5pt, scale: 0.8)
  txt(1430, 1260, "现在", size: 8.6pt)
  txt(1610, 1260, "LP", size: 6.5pt)
})
