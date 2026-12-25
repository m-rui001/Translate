// V1 方位调谐数据：不同朝向的条状刺激、神经元放电响应与调谐曲线
#set page(width: 13cm, height: 11.07cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.5pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let K = kit(694, 591, wcm: 13.0)
#let (P, txt, rect, ln, arr, curve, circle) = (K.P, K.txt, K.rect, K.ln, K.arr, K.curve, K.circle)
// 倾斜条（矩形旋转用四顶点）
#let bar(cx, cy, ang, len, wid) = {
  let ca = calc.cos(ang); let sa = calc.sin(ang)
  let pts = ((-len/2, -wid/2), (len/2, -wid/2), (len/2, wid/2), (-len/2, wid/2))
  let q = pts.map(p => (cx + p.at(0) * ca - p.at(1) * sa, cy + p.at(0) * sa + p.at(1) * ca))
  draw.line(..q.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#555555"), stroke: st(ink, 0.4pt))
}
#context canvas({
  draw.rect(P(0,0), P(694,591), fill: white, stroke: none)
  txt(40, 24, [刺激], size: 7pt)
  txt(240, 24, [反应], size: 7pt)
  txt(520, 24, [调谐曲线], size: 7pt)
  txt(280, 40, [刺激  刺激  刺激], size: 5pt)
  txt(260, 50, [关        开          关], size: 5pt)
  // 左列：多个朝向条
  let angs = (-1.0, -0.7, -0.35, 0.0, 0.35, 0.7, 1.0)
  for (i, a) in angs.enumerate() {
    bar(60, 80 + i * 62, a, 60, 12)
  }
  // 中列：脉冲响应栅格
  for i in range(7) {
    let y = 80 + i * 62
    ln((160, y), (450, y), stroke: st(ink, 0.6pt))
    ln((230, y - 12), (230, y + 12), stroke: st(ink, 0.7pt))
    ln((370, y - 12), (370, y + 12), stroke: st(ink, 0.7pt))
    let n = (2, 2, 4, 7, 7, 4, 2).at(i)
    for k in range(n) {
      let x = 250 + calc.rem(k * 9 + i * 3, 95)
      ln((x, y - 14), (x, y + 14), stroke: st(ink, 1.2pt))
    }
  }
  // 右侧调谐曲线
  let ox = 500.0; let oy = 380.0
  arr((ox, oy), (670, oy), scale: 0.4)
  arr((ox, oy), (ox, 80), scale: 0.4)
  txt(580, 410, [光条朝向], size: 7pt)
  txt(470, 220, [细胞反应], size: 7pt, angle: -90deg)
  curve(((ox + 10, oy - 8), (ox + 40, oy - 12), (ox + 70, oy - 50), (ox + 85, oy - 190), (ox + 100, oy - 250),
         (ox + 115, oy - 190), (ox + 130, oy - 50), (ox + 160, oy - 12), (ox + 180, oy - 8)), stroke: st(ink, 1.6pt))
  txt(20, 540, [图 4.8　单个皮层细胞对呈现于不同朝向光条的响应。], size: 5.5pt, anchor: "start")
})
