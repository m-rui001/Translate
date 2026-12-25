// ============================================================
// 图 3.2 样本均值与标准误随样本量的变化
// 原图：ch03_ch03-0043_0_simulse-1.png（1344×480）
// 左右两面板：Mean ~ Sample Size；Standard Error ~ Sample Size。
// 折线为固定伪随机序列（确定性公式）生成的锯齿曲线。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gridc

#let W = 1344
#let H = 480
#let k = kit(W, H, wcm: 12.0)
#let P = k.P
#let txt = k.txt
#let ln = k.ln
#let vline = k.vline
#let hline = k.hline

#set page(width: 12.0cm, height: 12.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")

// 确定性伪随机数（-1,1）
#let z(i) = calc.fract(calc.sin(i * 12.9898) * 43758.5453) * 2 - 1

// 左面板映射：x：n=0→125, n=500→645；y：9.0→345, 11.0→138
#let lx(n) = 125 + n / 500 * 520
#let ly(v) = 345 - (v - 9.0) / 2.0 * 207
// 右面板映射：x：0→795, 500→1300；y：0→390, 1.0→195
#let rx(n) = 795 + n / 500 * 505
#let ry(v) = 390 - v * 195

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 左面板 ----------
  for x in (125, 229, 333, 437, 541, 645) { vline(x, 25, 390, col: gridc, t: 0.5pt) }
  for y in (138, 190, 242, 293, 345) { hline(100, 670, y, col: gridc, t: 0.5pt) }
  let pts-l = ()
  for i in range(1, 501) {
    let n = i
    let noise = (2.2 / calc.sqrt(n)) * z(i) + 0.35 / calc.sqrt(n) * z(i + 1000)
    let v = calc.max(8.72, calc.min(11.2, 10 + noise))
    pts-l.push((lx(n), ly(v)))
  }
  draw.line(..pts-l.map(p => P(p.at(0), p.at(1))), stroke: st(rgb("#333333"), 0.45pt))
  ln((125, 390), (645, 390), stroke: st(rgb("#666666"), 0.6pt))
  ln((125, 25), (125, 390), stroke: st(rgb("#666666"), 0.6pt))
  for (y, lab) in ((345, "9.0"), (293, "9.5"), (242, "10.0"), (190, "10.5"), (138, "11.0")) {
    txt(105, y, lab, size: 8pt, anchor: "east")
  }
  for (x, lab) in ((125, "0"), (229, "100"), (333, "200"), (437, "300"), (541, "400"), (645, "500")) {
    txt(x, 420, lab, size: 8pt)
  }
  txt(25, 230, [Mean], size: 9pt, angle: -90deg)
  txt(385, 465, [Sample Size], size: 9pt)

  // ---------- 右面板 ----------
  for x in (795, 896, 997, 1098, 1199, 1300) { vline(x, 25, 390, col: gridc, t: 0.5pt) }
  for y in (195, 290) { hline(770, 1320, y, col: gridc, t: 0.5pt) }
  let pts-r = ()
  for i in range(1, 501) {
    let n = i
    let se = 5 / calc.sqrt(n)
    let v = se * (1 + 0.12 * z(i + 2000))
    pts-r.push((rx(n), ry(calc.min(1.3, v))))
  }
  draw.line(..pts-r.map(p => P(p.at(0), p.at(1))), stroke: st(rgb("#333333"), 0.45pt))
  ln((795, 390), (1300, 390), stroke: st(rgb("#666666"), 0.6pt))
  ln((795, 25), (795, 390), stroke: st(rgb("#666666"), 0.6pt))
  for (y, lab) in ((290, "0.5"), (195, "1.0")) { txt(775, y, lab, size: 8pt, anchor: "east") }
  for (x, lab) in ((795, "0"), (896, "100"), (997, "200"), (1098, "300"), (1199, "400"), (1300, "500")) {
    txt(x, 420, lab, size: 8pt)
  }
  txt(708, 230, [Standard Error], size: 9pt, angle: -90deg)
  txt(1048, 465, [Sample Size], size: 9pt)
})
