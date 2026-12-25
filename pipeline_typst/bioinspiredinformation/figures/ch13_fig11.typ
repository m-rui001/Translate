// =====================================================================
//  图 ch13_fig11 —— 5 单元 HRD 阵列及其脉冲耦合电路
//  顶部 5 个 HRD 模块（各带 4 路输入、输出 Os），红/绿反馈线接至下方
//  由 Os 单元、电容、MOS 开关与运放构成的可重构互连/抑制网络
//  原图：figures/ch13_fig11.png（685×491）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let kit = kit(685, 491, wcm: 13.0)
#let (P, rect, circle, txt, ln, arr, pl, u) = (kit.P, kit.rect, kit.circle, kit.txt, kit.ln, kit.arr, kit.pl, kit.u)
#set page(width: 13.0cm, height: 491 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let redc = rgb("#c04040")
#let greenc = rgb("#20a060")

#context canvas({
  draw.rect(P(0, 0), P(685, 491), fill: white, stroke: none)

  // ---------- 顶部 5 个 HRD 模块 ----------
  for i in range(5) {
    let x = 22 + i * 132
    for j in range(4) {
      let cx = x + 18 + j * 26
      draw.line(P(cx, 26), P(cx, 40), stroke: st(ink, 0.7pt))
      draw.line(P(cx - 6, 26), P(cx, 34), P(cx + 6, 26), stroke: st(ink, 0.7pt))
    }
    rect(x + 4, 40, x + 112, 74, fill: white, stroke: st(ink, 0.9pt))
    txt(x + 58, 57, [HRD], size: 10pt)
    draw.line(P(x + 58, 74), P(x + 58, 92), stroke: st(ink, 0.8pt))
    circle(x + 58, 96, 3, fill: white, stroke: st(ink, 0.8pt))
  }

  // ---------- 红/绿互连总线 ----------
  let gy = 112
  draw.line(P(80, 96), P(80, gy), stroke: st(greenc, 1.0pt))
  draw.line(P(80, gy), P(612, gy), stroke: st(greenc, 1.0pt))
  draw.line(P(80, 96), P(90, 120), P(612, 120), stroke: st(ink, 0.7pt))
  draw.line(P(80, 144), P(80, 96), stroke: st(redc, 1.0pt))
  draw.line(P(80, 144), P(612, 144), stroke: st(redc, 1.0pt))
  for i in range(5) {
    let cx = 80 + i * 132
    draw.line(P(cx, 96), P(cx, gy), stroke: st(greenc, 0.9pt))
    circle(cx, gy, 2.2, fill: greenc, stroke: none)
  }
  for i in range(4) {
    let cx = 146 + i * 132
    draw.line(P(cx, 120), P(cx, 196), stroke: st(redc, 0.9pt))
  }
  for i in range(4) {
    let x1 = 80 + i * 132 + 40
    let x2 = x1 + 92
    draw.line(P(x1, 112), P(x1, 190), P(x2, 190), P(x2, 144), stroke: st(greenc, 0.8pt))
  }

  // ---------- 下部电路 ----------
  draw.line(P(80, 196), P(80, 240), stroke: st(greenc, 0.9pt))
  draw.line(P(68, 240), P(92, 240), stroke: st(greenc, 1.6pt))
  draw.line(P(68, 248), P(92, 248), stroke: st(greenc, 1.6pt))
  draw.line(P(80, 248), P(80, 300), stroke: st(greenc, 0.9pt))
  draw.line(P(110, 300), P(110, 356), P(160, 328), close: true, fill: rgb("#e8f4e8"), stroke: st(greenc, 1.1pt))
  draw.line(P(80, 328), P(110, 328), stroke: st(greenc, 0.9pt))
  rect(200, 312, 262, 348, fill: white, stroke: st(ink, 0.9pt))
  txt(231, 330, [Os], size: 9pt)
  draw.line(P(160, 328), P(200, 328), stroke: st(greenc, 0.9pt))
  draw.line(P(262, 328), P(300, 328), stroke: st(ink, 0.8pt))
  draw.line(P(280, 328), P(280, 280), P(80, 280), stroke: st(greenc, 0.8pt))
  circle(80, 280, 2.5, fill: greenc, stroke: none)

  draw.line(P(500, 144), P(500, 200), stroke: st(redc, 0.9pt))
  draw.line(P(488, 200), P(512, 200), stroke: st(redc, 1.6pt))
  draw.line(P(488, 208), P(512, 208), stroke: st(redc, 1.6pt))
  draw.line(P(500, 208), P(500, 250), stroke: st(redc, 0.9pt))
  draw.line(P(500, 250), P(500, 262), stroke: st(redc, 0.9pt))
  draw.line(P(488, 262), P(512, 262), stroke: st(redc, 1.4pt))
  draw.line(P(500, 262), P(500, 300), stroke: st(redc, 0.9pt))
  draw.line(P(556, 300), P(556, 356), P(606, 328), close: true, fill: rgb("#f8e8e8"), stroke: st(redc, 1.1pt))
  draw.line(P(500, 328), P(556, 328), stroke: st(redc, 0.9pt))
  rect(470, 390, 532, 426, fill: white, stroke: st(ink, 0.9pt))
  txt(501, 408, [Os], size: 9pt)
  draw.line(P(606, 328), P(620, 328), P(620, 408), P(532, 408), stroke: st(redc, 0.8pt))
  rect(180, 390, 242, 426, fill: white, stroke: st(ink, 0.9pt))
  txt(211, 408, [Os], size: 9pt)
  draw.line(P(211, 348), P(211, 390), stroke: st(ink, 0.8pt))
  draw.line(P(80, 360), P(80, 430), stroke: st(ink, 0.8pt))
  draw.line(P(80, 430), P(600, 430), stroke: st(ink, 0.8pt))
  draw.line(P(80, 430), P(80, 460), stroke: st(ink, 0.8pt))
  draw.line(P(70, 460), P(90, 460), stroke: st(ink, 0.9pt))
  draw.line(P(75, 466), P(85, 466), stroke: st(ink, 0.9pt))
})