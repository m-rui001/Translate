// =====================================================================
//  图 ch12_fig07 —— 压电/压阻梁的非线性动力学测量与反馈控制
//  (a) 1. 电输出测量（n = 1,2,3 / 6,7,8 / 9,10,12 九种状态波形）；
//      (b) 2. 施加电激励（O-ring、底板、PVDF、夹具、作动器、DAQ）；
//          3. 反馈控制振荡（n=2 阻尼、n=3 放大、n=4 阻尼）；
//      (b) 振荡系统在 n=2/3/4 下 opposite/in-phase/opposite 响应
//  原图：figures/ch12_fig07.png（685×391）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray

#let kit = kit(685, 391, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)
#set page(width: 14.0cm, height: 391 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let bluec = rgb("#2f5fb0")
#let redc = rgb("#c03030")
#let greenc = rgb("#2f8a4a")

// 小波形框
#let wavebox(x, y, w: 54, h: 32, freq: 1.5, amp: 0.7, col: bluec, phase: 0, label: none) = {
  rect(x, y, x + w, y + h, fill: white, stroke: st(rgb("#555555"), 0.6pt), radius: 4pt)
  let pts = ()
  for i in range(30) {
    let t = i / 29
    let yy = y + h / 2 - amp * h / 2 * calc.sin(2 * 3.14159 * freq * t + phase)
    pts.push((x + 3 + t * (w - 6), yy))
  }
  curve(pts, stroke: st(col, 1.0pt))
  if label != none { txt(x + w / 2, y + h + 8, label, size: 7pt) }
}

#context canvas({
  draw.rect(P(0, 0), P(685, 391), fill: white, stroke: none)

  // ================= (a) 电输出测量 =================
  txt(8, 18, [(a)], size: 11pt)
  txt(140, 18, [1. 测量电输出], size: 8pt, weight: "bold")
  // 3x3 波形网格
  let ns = ((1, 2, 3), (6, 7, 8), (9, 10, 12))
  let cols = (0, 1, 2)
  let rows = (0, 1, 2)
  for r in range(3) {
    for c in range(3) {
      let fx = 1.0 + c * 0.7 + r * 0.25
      wavebox(18 + c * 66, 34 + r * 48, freq: fx, amp: 0.6 + 0.12 * r, col: (if r == 2 { greenc } else { bluec }), label: [n = #ns.at(r).at(c)])
    }
  }
  // 右侧“electrical output”线与时域输出图
  txt(230, 64, [电], size: 7pt, anchor: "west")
  txt(230, 74, [输出], size: 7pt, anchor: "west")
  draw.line(P(225, 54), P(245, 54), stroke: st(bluec, 0.8pt))
  // 输出衰减波形（小框）
  rect(268, 34, 352, 118, fill: white, stroke: st(rgb("#555555"), 0.6pt))
  let dec = ()
  for i in range(60) {
    let t = i / 59
    let x = 270 + t * 80
    let y = 86 + 26 * calc.exp(-3.5 * t) * calc.sin(t * 32)
    dec.push((x, y))
  }
  curve(dec, stroke: st(bluec, 1.0pt))
  // 引线到下方芯片
  draw.line(P(244, 92), P(270, 92), stroke: st(bluec, 0.8pt))
  draw.line(P(310, 118), P(310, 132), stroke: st(bluec, 0.8pt))

  // ================= (b) 振荡系统立体示意 =================
  txt(362, 18, [(b) 振荡系统], size: 8pt)
  // 底板（灰色斜四边形）
  draw.line(P(386, 76), P(482, 52), P(540, 78), P(444, 104), stroke: st(rgb("#777777"), 0.8pt), fill: rgb("#c8c8c8"), close: true)
  // 夹具（绿色/灰色块）
  draw.line(P(410, 62), P(486, 44), P(520, 60), P(444, 80), stroke: st(rgb("#666666"), 0.8pt), fill: rgb("#8a9a7a"), close: true)
  // PVDF 压电片（浅蓝）
  draw.line(P(430, 70), P(470, 60), P(496, 74), P(456, 86), stroke: st(rgb("#2f6fb0"), 0.8pt), fill: rgb("#9cc8e0"), close: true)
  // O-ring（红色圆环）
  draw.circle(P(466, 66), radius: 8 * u, fill: none, stroke: st(redc, 1.4pt))
  txt(490, 104, [基板], size: 7pt)
  txt(556, 60, [PVDF], size: 7pt)
  txt(550, 74, [夹具], size: 7pt)
  txt(398, 42, [O 形圈], size: 7pt)
  draw.line(P(420, 44), P(458, 60), stroke: st(ink, 0.5pt))
  txt(556, 96, [执行器], size: 7pt)
  draw.line(P(540, 86), P(520, 74), stroke: st(ink, 0.5pt))

  // ================= 2. 施加电激励 =================
  txt(315, 150, [2. 施加电刺激], size: 8pt, weight: "bold")
  // 3x1 小波形：n=2 opposite, n=3 in-phase, n=4 opposite
  wavebox(300, 164, w: 40, h: 26, freq: 1.5, col: bluec, label: [n = 2])
  wavebox(350, 164, w: 40, h: 26, freq: 1.5, col: bluec, label: [n = 3])
  wavebox(400, 164, w: 40, h: 26, freq: 1.5, col: bluec, label: [n = 4])
  txt(320, 204, [（相反）], size: 6.5pt)
  txt(370, 204, [（同相）], size: 6.5pt)
  txt(420, 204, [（相反）], size: 6.5pt)
  // 电激励线连接到振荡芯片
  draw.line(P(336, 256), P(336, 312), stroke: st(redc, 0.8pt))
  draw.line(P(336, 312), P(430, 312), stroke: st(redc, 0.8pt))
  txt(268, 280, [电], size: 7pt)
  txt(268, 290, [刺激], size: 7pt)
  // 中间振荡系统芯片（红色框）
  txt(236, 228, [振荡], size: 7pt)
  txt(236, 238, [系统—(b)], size: 7pt)
  rect(270, 250, 380, 330, fill: rgb("#e8f0e8"), stroke: st(rgb("#666666"), 0.7pt))
  // 芯片内电极条纹
  for i in range(7) {
    draw.line(P(284 + i * 13, 264), P(284 + i * 13, 316), stroke: st(redc, 0.8pt))
  }
  txt(325, 278, [电], size: 6.5pt)
  txt(325, 288, [输出], size: 6.5pt)
  txt(325, 302, [DAQ], size: 6.5pt)
  draw.line(P(380, 290), P(400, 290), stroke: st(ink, 0.6pt))
  txt(530, 290, [DAQ], size: 7pt)
  // 红框与双向连接
  arr((380, 264), (470, 264), col: ink, t: 0.7pt, scale: 0.4)
  txt(430, 252, [电], size: 6.5pt)
  txt(430, 262, [输出], size: 6.5pt)

  // ================= 数据显示小框 DAQ =================
  rect(482, 210, 560, 262, fill: white, stroke: st(rgb("#555555"), 0.7pt))

  // ================= 3. 反馈控制 =================
  txt(18, 330, [3. 振荡反馈控制], size: 8pt, weight: "bold")
  wavebox(40, 342, w: 48, h: 30, freq: 1.2, col: bluec, label: [n = 2])
  wavebox(120, 342, w: 48, h: 30, freq: 2.0, col: bluec, label: [n = 3])
  wavebox(200, 342, w: 48, h: 30, freq: 1.5, col: bluec, label: [n = 4])
  txt(64, 386, [阻尼], size: 7pt)
  txt(144, 386, [放大], size: 7pt)
  txt(224, 386, [阻尼], size: 7pt)
})