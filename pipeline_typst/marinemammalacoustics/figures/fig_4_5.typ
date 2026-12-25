// 图 4.5：垂直与水平平面内的发射波束图样及离轴 click 波形
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1094
#let H = 1400
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 4 个面板：垂直/水平极坐标波束与两个离轴波形
  for (k, lab) in ("(a) 垂直", "(b) 水平").enumerate() {
    let cx = 280 + k * 520
    let cy = 260
    circ(P, cx, cy, 150, fill: white, stroke: luma(90), sw: 0.7pt)
    circ(P, cx, cy, 100, fill: none, stroke: luma(180), sw: 0.5pt)
    circ(P, cx, cy, 50, fill: none, stroke: luma(180), sw: 0.5pt)
    ln(P, ((cx - 160, cy), (cx + 160, cy)), paint: luma(180), thick: 0.5pt)
    ln(P, ((cx, cy - 160), (cx, cy + 160)), paint: luma(180), thick: 0.5pt)
    let pts = ()
    for i in range(0, 180) {
      let ang = i / 179 * 2 * calc.pi
      let r = 45 + 110 * calc.pow(calc.abs(calc.cos(ang / 2)), if k == 0 { 3.5 } else { 2.2 })
      pts = pts + ((cx + r * calc.cos(ang), cy - r * calc.sin(ang)),)
    }
    ln(P, pts, paint: blu, thick: 1.4pt)
    tx(P, cx, cy + 195, lab, size: 10pt)
    tx(P, cx, cy - 170, "0°", size: 7pt)
    tx(P, cx + 165, cy, "90°", size: 7pt)
  }
  // 下方：离轴 click 波形（0°, 10°, 20°, 30°）
  for item in ((0, "0°"), (1, "10°"), (2, "20°"), (3, "30°")) {
    let (k, ang) = item
    let y0 = 620 + k * 185
    sp-panel(P, 110, y0, 1000, y0 + 130, xmin: -20, xmax: 20, ymin: -1, ymax: 1, xt: (-20, -10, 0, 10, 20), xl: ("", "", "0", "10", "20"), yt: (-1, 0, 1), yl: ("−1", "0", "1"), xlab: if k == 3 { "时间 (μs)" } else { none }, ylab: "振幅", gray: false, fs: 6pt)
    let wf = ()
    for i in range(0, 150) {
      let t = i / 149 * 40 - 20
      let env = if k == 0 { 1 } else if k == 1 { 0.72 } else if k == 2 { 0.45 } else { 0.28 }
      let v = env * calc.exp(-calc.pow((t + 2) / 5, 2)) * calc.cos(t / 20 * 2 * calc.pi * 4.2)
      wf = wf + ((110 + (t + 20) / 40 * 890, y0 + 65 - v * 50),)
    }
    ln(P, wf, paint: ink, thick: 1pt)
    tx(P, 1050, y0 + 65, ang, size: 10pt, anchor: "west")
  }
})
