// Hasselmo 等 θ 节律模型：Encoding 与 Retrieval 两种相位下的 EEG、内嗅输入、CA3 输入
#set page(width: 14cm, height: 6.62cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 873
#let H = 413
#let K = kit(W, H, wcm: 14.0)
#let (P, txt, ln, curve, rect, arr, dash) = (K.P, K.txt, K.ln, K.curve, K.rect, K.arr, K.dash)
// 正弦波形
#let sine(x0, x1, y0, amp, cycles) = {
  let pts = ()
  for i in range(80) {
    let x = x0 + (x1 - x0) * i / 79
    let y = y0 + amp * calc.sin(2 * calc.pi * cycles * i / 79)
    pts.push((x, y))
  }
  curve(pts, stroke: st(ink, 1.6pt))
}
// 柱状输入示意（内部随机高低柱）
#let bars(x0, x1, y0, n, seed) = {
  ln((x0, y0), (x1, y0), stroke: st(ink, 0.8pt))
  let w = (x1 - x0) / n
  for i in range(n) {
    let h = 8 + 14 * calc.abs(calc.sin(i * 0.9 + seed * 1.7)) + 4 * calc.abs(calc.cos(i * 2.3 + seed))
    rect(x0 + i * w + 0.5, y0 - h, x0 + (i + 1) * w - 0.5, y0, stroke: st(ink, 0.5pt))
  }
}
#context canvas({
  draw.rect(P(0,0), P(W,H), fill: white, stroke: none)
  for col in range(2) {
    let ox = 20 + col * 430
    // 标题
    txt(ox + 210, 30, if col == 0 { [编码] } else { [提取] }, size: 10pt)
    // EEG at fissure
    txt(ox + 20, 84, [裂隙处 EEG], size: 9pt)
    sine(ox + 180, ox + 350, 78, 24, 2)
    // 虚线相位标记（向下箭头）
    dash((ox + 220, 46), (ox + 220, 240), d: (2pt, 2pt))
    arr((ox + 220, 220), (ox + 220, 250), scale: 0.4)
    // Entorhinal Input
    txt(ox + 20, 142, [内嗅输入], size: 9pt)
    bars(ox + 180, ox + 350, 160, 22, col * 3.1)
    // CA3 Input
    txt(ox + 20, 200, [CA3 输入], size: 9pt)
    bars(ox + 180, ox + 350, 225, 22, col * 5.3 + 1.0)
    // 底部结论
    if col == 0 {
      txt(ox + 230, 300, [强 EC 输入], size: 10pt)
      txt(ox + 230, 322, [弱 CA3], size: 10pt)
    } else {
      txt(ox + 230, 300, [弱 EC 输入], size: 10pt)
      txt(ox + 230, 322, [强 CA3], size: 10pt)
    }
  }
  // 右侧 EEG 轴标签（刻度线）
  ln((58, 44), (58, 110), stroke: st(ink, 0.6pt))
  ln((54, 44), (62, 44), stroke: st(ink, 0.6pt))
  ln((54, 110), (62, 110), stroke: st(ink, 0.6pt))
  txt(46, 78, [0], size: 7pt, anchor: "end")
})
