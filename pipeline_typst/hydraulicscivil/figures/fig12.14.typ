// =====================================================================
// 图 12.14 —— 阀门快速启闭时引水管末端、中部、起点的测压管水头过程线
// 原图：figures/fig12.14.png（749×531，顶部残留前图标题已裁去 y<25）
// 实线：末端；虚线：中部；点线：起点。三条曲线均呈现周期性振荡衰减。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 749
#let Y0 = 25
#let H = 506
#let k = kit(W, H, wcm: 12.0)
#let (P, rect, ln, arr, pl, txt, u) = (k.P, k.rect, k.ln, k.arr, k.pl, k.txt, k.u)

#set page(width: 12.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let Q(x, y) = P(x, y - Y0)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 绘图区边框
  draw.rect(Q(110, 35), Q(680, 460), stroke: st(ink, 1.0pt))

  // 坐标换算
  let X(t) = 110 + t * 5.7
  let Y(h) = 460 - (h - 280) * (460 - 40) / 120

  // x 轴刻度 0..100
  for t in range(0, 101, step: 20) {
    draw.line(Q(X(t), 460), Q(X(t), 466), stroke: st(ink, 1.0pt))
    txt(X(t), 485 - Y0, str(t), size: 12pt)
  }
  txt(392, 505 - Y0, [t  [s]], size: 14pt)
  // y 轴刻度 280..400
  for h in range(280, 401, step: 20) {
    draw.line(Q(110, Y(h)), Q(104, Y(h)), stroke: st(ink, 1.0pt))
    txt(82, Y(h) - Y0, str(h), size: 12pt)
  }
  draw.content(Q(48, 250), anchor: "center",
    rotate(-90deg, reflow: true, text(size: 14pt)[$h_p$  [m]]))

  // 三条曲线的时间序列
  let ts = (0, 25, 30, 35, 40, 45, 50, 55, 60, 65, 70, 75, 80, 85, 90)
  let end-h = (298, 298, 330, 388, 370, 284, 310, 340, 288, 310, 338, 286, 310, 336, 315)
  let center-h = (306, 306, 325, 382, 365, 294, 312, 338, 296, 312, 336, 294, 312, 334, 314)
  let start-h = (312, 312, 315, 378, 360, 300, 314, 336, 300, 314, 334, 300, 314, 332, 315)

  let endp = range(ts.len()).map(i => Q(X(ts.at(i)), Y(end-h.at(i))))
  let cenp = range(ts.len()).map(i => Q(X(ts.at(i)), Y(center-h.at(i))))
  let strp = range(ts.len()).map(i => Q(X(ts.at(i)), Y(start-h.at(i))))
  draw.line(..endp, stroke: st(ink, 1.8pt))
  draw.line(..cenp, stroke: st(ink, 1.5pt, dash: (6pt, 3pt)))
  draw.line(..strp, stroke: st(ink, 1.5pt, dash: (1.5pt, 2.5pt)))

  // 图例
  draw.line(Q(440, 68), Q(555, 68), stroke: st(ink, 1.8pt))
  txt(560, 68 - Y0, [压力管道终点], size: 14pt, anchor: "west")
  draw.line(Q(440, 95), Q(555, 95), stroke: st(ink, 1.5pt, dash: (6pt, 3pt)))
  txt(560, 95 - Y0, [压力管道中心], size: 14pt, anchor: "west")
  draw.line(Q(440, 122), Q(555, 122), stroke: st(ink, 1.5pt, dash: (1.5pt, 2.5pt)))
  txt(560, 122 - Y0, [压力管道起点], size: 14pt, anchor: "west")
})
