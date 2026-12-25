// Kobatake & Tanaka 1994 形状选择性不变性：按 V2/V4/IT 分区的直方图
#set page(width: 12cm, height: 15.68cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let K = kit(697, 911, wcm: 12.0)
#let (P, txt, arr, ln, rect) = (K.P, K.txt, K.arr, K.ln, K.rect)
#let panel(ox, oy, vals) = {
  arr((ox, oy), (ox + 210, oy), scale: 0.35)
  arr((ox, oy), (ox, oy - 90), scale: 0.35)
  for v in (0, 50, 100) {
    let y = oy - v * 0.85
    ln((ox - 4, y), (ox, y), stroke: st(ink, 0.5pt)); txt(ox - 8, y, [#v], size: 5.5pt, anchor: "end")
  }
  let bw = 21.0
  for i in range(vals.len()) {
    let h = vals.at(i) * 0.85
    rect(ox + i * bw, oy - h, ox + (i + 1) * bw - 1, oy, fill: rgb("#222222"), stroke: none)
  }
}
#context canvas({
  draw.rect(P(0,0), P(697,911), fill: white, stroke: none)
  txt(100, 26, [(%)], size: 7pt); txt(100, 40, [Smax/MAX], size: 7pt)
  txt(420, 40, [(%)  receptive field size], size: 7pt)
  let labels = (("V2", 53, (0,0,0,0,0,0,0,0,10,90), (0,0,0,0,0,0,0,0,62,38)),
                ("V4", 87, (0,0,0,0,0,0,4,6,18,72), (0,0,0,0,0,0,4,8,10,78)),
                ("IT 后部", 47, (10,18,12,8,6,6,8,12,16,34), (22,36,24,12,8,6,6,6,8,22)),
                ("IT 前部", 41, (28,22,14,8,6,6,6,8,12,20), (18,28,22,14,10,8,6,6,8,20)))
  for (i, r) in labels.enumerate() {
    let oy = 200 + i * 190
    let (name, nval, lv, rv) = r
    txt(85, oy - 120, name, size: 7.5pt, anchor: "end")
    txt(110, oy - 100, [#nval], size: 6pt)
    panel(100, oy, lv)
    panel(420, oy, rv)
  }
  // 每个 IT 面板内 N= 标签
  for i in range(4) {
    let oy = 200 + i * 190
    txt(205, oy - 106, [N=#labels.at(i).at(1)], size: 6pt)
    txt(525, oy - 106, [N=#labels.at(i).at(1)], size: 6pt)
  }
  for v in (0, 0.2, 0.4, 0.6, 0.8, 1.0) { txt(100 + v * 205, 890, [#v], size: 5.5pt) }
  for v in (0, 10, 20, 30, 40) { txt(420 + v * 5.0, 890, [#v], size: 5.5pt) }
})
