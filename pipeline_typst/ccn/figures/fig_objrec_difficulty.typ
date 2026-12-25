// 物体识别难度：No Overlap 与 High Overlap 的视觉输入网格与输出
#set page(width: 12cm, height: 7.19cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, lgray, st
#let K = kit(397, 238, wcm: 12.0)
#let (P, txt, rect, arr, ln) = (K.P, K.txt, K.rect, K.arr, K.ln)
// 7x5 网格与红色字母形状（像素坐标）
#let grid(x0, y0, w, h, cols, rows, cells) = {
  for i in range(cols + 1) { ln((x0 + i * w / cols, y0), (x0 + i * w / cols, y0 + h), stroke: st(lgray, 0.6pt)) }
  for j in range(rows + 1) { ln((x0, y0 + j * h / rows), (x0 + w, y0 + j * h / rows), stroke: st(lgray, 0.6pt)) }
  for c in cells {
    let (cc, rr) = c
    rect(x0 + cc * w / cols, y0 + rr * h / rows, x0 + (cc + 1) * w / cols, y0 + (rr + 1) * h / rows, fill: rgb("#d32f2f"), stroke: none)
  }
}
#context canvas({
  draw.rect(P(0,0), P(397,238), fill: white, stroke: none)
  txt(190, 24, [无重叠], size: 10pt)
  // 上行：A 形（红）与 F 形（蓝）
  grid(70, 40, 75, 55, 5, 4, ((0,0),(0,1),(0,2),(0,3),(1,0),(2,0),(1,1),(1,2),(2,1),(2,2)))
  grid(220, 40, 75, 55, 5, 4, ((0,0),(1,0),(2,0),(0,1),(0,2),(0,3),(1,2),(2,2)))
  txt(340, 66, [输出 = "A"], size: 8pt, anchor: "start")
  // 下行：F 形（红）与 F 形（蓝）高重叠
  txt(100, 104, [高], size: 8pt, anchor: "end")
  txt(100, 118, [重叠], size: 8pt, anchor: "end")
  grid(70, 110, 75, 55, 5, 4, ((0,0),(1,0),(2,0),(0,1),(0,2),(0,3),(1,2),(2,2)))
  grid(220, 110, 75, 55, 5, 4, ((0,0),(1,0),(2,0),(0,1),(0,2),(0,3),(1,2),(2,2)))
  txt(340, 136, [输出 = "F"], size: 8pt, anchor: "start")
  txt(190, 190, [视觉输入], size: 10pt)
  // 弧形箭头
  draw.arc(P(150, 40), start: 180deg, stop: 0deg, radius: 40 * K.u, stroke: st(ink, 0.9pt))
  arr((110, 42), (100, 30), t: 0.7pt, scale: 0.35)
})
