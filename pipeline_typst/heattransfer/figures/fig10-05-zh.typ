// =====================================================================
// 图 10.5 —— 两块无限大平行平板（板 1 与板 2）之间的辐射
// 原图：figures/fig10-05-zh.png（370×1058）
// 说明：两平板竖直平行、上下延伸至无穷远，温度分别为 T1 与 T2。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 370
#let H = 1058
#let wcm = 5.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.2pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 板 1 与板 2（粗竖线，双向箭头表示延伸至无穷）
  for (x, lab, tlabel, lxpos) in ((88, [1], [板(1), 温度 $T_1$], 55), (258, [2], [板(2), 温度 $T_2$], 230)) {
    // 竖直主线
    draw.line(P(x, 95), P(x, 1010), stroke: st(ink, 3.2pt))
    // 上下箭头
    arr((x, 130), (x, 78), t: 2.2pt, scale: 0.8)
    arr((x, 975), (x, 1025), t: 2.2pt, scale: 0.8)
    txt(x, 52, [至 $infinity$], size: 7pt)
    txt(x, 1045, [至 $infinity$], size: 7pt)
    txt(x + 26, 570, lab, size: 10pt)
    txt(lxpos + 25, 500, tlabel, size: 5.8pt, anchor: "west")
  }
  // 两板上标注之间的短竖线（对应 t1/t2 标记）
  pl(((88, 280), (112, 280)), stroke: st(ink, 0.9pt))
  pl(((258, 280), (282, 280)), stroke: st(ink, 0.9pt))
  txt(100, 360, [$t_1$], size: 6pt, angle: 90deg)
  txt(270, 360, [$t_2$], size: 6pt, angle: 90deg)
})
