// Hikosaka 基底节门控：Caudate → SNr → Superior Colliculus → 眼跳，及右侧神经放电示意
#set page(width: 14cm, height: 8.87cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 606
#let H = 384
#let K = kit(W, H, wcm: 14.0)
#let (P, txt, rect, ln, arr, curve, dash) = (K.P, K.txt, K.rect, K.ln, K.arr, K.curve, K.dash)
// 用短竖线表示脉冲发放
#let spikes(x0, x1, y, n, seed) = {
  ln((x0, y), (x1, y), stroke: st(ink, 0.8pt))
  for i in range(n) {
    let x = x0 + (x1 - x0) * (i + 0.5) / n + calc.rem(i * 3.7 + seed, 5)
    ln((x, y - 10), (x, y + 10), stroke: st(ink, 0.9pt))
  }
}
#context canvas({
  draw.rect(P(0,0), P(W,H), fill: white, stroke: none)
  // 左侧流程框
  rect(64, 20, 206, 58, fill: white, stroke: st(ink, 1.2pt), radius: 6pt)
  txt(135, 42, [尾状核], size: 9pt)
  rect(64, 80, 206, 128, fill: white, stroke: st(ink, 1.2pt), radius: 6pt)
  txt(135, 104, [黑质], size: 9pt)
  txt(135, 118, [网状部], size: 9pt)
  rect(86, 160, 200, 198, fill: white, stroke: st(ink, 1.2pt), radius: 6pt)
  txt(143, 182, [上丘], size: 8pt)
  arr((135, 58), (135, 80), scale: 0.45)
  txt(152, 70, [(-)], size: 8pt)
  arr((135, 128), (135, 160), t: 1.6pt, scale: 0.5, col: rgb("#1a1a1a"))
  txt(152, 146, [(-)], size: 8pt)
  arr((38, 180), (86, 180), scale: 0.45)
  arr((143, 198), (143, 236), scale: 0.45)
  txt(190, 246, [扫视眼动], size: 8pt)
  // 右侧活动轨迹
  // Caudate Nucleus 放电：中间一段密集
  spikes(270, 570, 40, 42, 1.0)
  for i in range(14) {
    let x = 400 + i * 3
    ln((x, 30), (x, 50), stroke: st(ink, 1.0pt))
  }
  // SNr：全程高频（Tonic Inhibition），中间暂停 → Disinhibition，再恢复
  spikes(270, 570, 100, 60, 2.0)
  for i in range(20) { ln((430 + i * 4, 90), (430 + i * 4, 110), stroke: st(ink, 0)) }
  txt(340, 130, [强直抑制], size: 7pt, style: "italic")
  txt(460, 130, [去抑制], size: 7pt, style: "italic")
  txt(540, 130, [强直抑制], size: 7pt, style: "italic")
  // Superior Colliculus：在去抑制期间短暂爆发
  spikes(270, 570, 180, 12, 3.0)
  for i in range(14) { ln((440 + i * 3, 170), (440 + i * 3, 190), stroke: st(ink, 1.0pt)) }
  // 眼跳位置阶跃
  ln((270, 270), (470, 270), stroke: st(ink, 1.2pt))
  curve(((470, 270), (480, 268), (486, 262), (492, 244), (540, 244), (570, 244)), stroke: st(ink, 1.2pt))
})
