// 猕猴视觉皮层区域间双向连接密度矩阵（仅行为示意：黑=强、灰=中、白=无）
#set page(width: 14cm, height: 13.64cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 4.5pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 664
#let H = 647
#let K = kit(W, H, wcm: 14.0)
#let (P, txt, rect, ln) = (K.P, K.txt, K.rect, K.ln)
#let areas = ("V1","V2","V3","VP","V3A","V4","V4t","VOT","MT","MSTd","FSTd","FSTv","PITd","PITv","CITd","CITv","AITd","AITv","STPa","STPp","TF","TH","MSTl","MSTi","FST","PIT","FIP","LIP","VIP","MIP","DP","7a","FEF","46")
#context canvas({
  draw.rect(P(0,0), P(W,H), fill: white, stroke: none)
  txt(36, 26, [A], size: 9pt)
  txt(240, 48, [猕猴视觉皮层], size: 8pt)
  txt(330, 66, [ ], size: 6pt)
  // 矩阵网格 34x34，左上 (110, 80)，单元约 12.5 px
  let n = 34
  let gx = 110.0
  let gy = 76.0
  let cs = 12.0
  for i in range(n) {
    for j in range(n) {
      let v = calc.abs(calc.sin((i * 7 + j * 13) * 1.7))
      let v2 = calc.abs(calc.cos((i - j) * 0.9 + i * 0.4))
      let val = calc.max(v, if i == j { 0.9 } else { v2 * 0.6 })
      let col = if val > 0.72 { rgb("#111111") } else if val > 0.42 { rgb("#888888") } else if val > 0.22 { rgb("#cccccc") } else { rgb("#ffffff") }
      rect(gx + j * cs, gy + i * cs, gx + (j + 1) * cs, gy + (i + 1) * cs, fill: col, stroke: st(rgb("#d0d0d0"), 0.2pt))
    }
  }
  // 行标签（左侧）与列标签（底部竖排）
  for i in range(n) {
    let y = gy + i * cs + cs / 2
    txt(gx - 6, y, areas.at(i), size: 4pt, anchor: "end")
    let x = gx + i * cs + cs / 2
    txt(x, gy + n * cs + 8, areas.at(i), size: 4pt, angle: -90deg, anchor: "start")
  }
  txt(22, 360, [(scale of connection)], size: 5pt, angle: -90deg)
})
