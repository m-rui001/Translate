// Schultz 1997 VTA 多巴胺神经元对奖赏预测的反应：三组脉冲栅格与直方图
#set page(width: 11cm, height: 17.6cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let K = kit(640, 1024, wcm: 11.0)
#let (P, txt, rect, ln, circle, arr) = (K.P, K.txt, K.rect, K.ln, K.circle, K.arr)
// 单个面板：顶部直方图 + 下方多行 raster
#let panel(y0, title, cs: true, r: false, hist_peak: 0.5, n_spikes: 40) = {
  txt(30, y0, title, size: 8pt, anchor: "start")
  // 直方图框
  rect(100, y0 + 10, 520, y0 + 80, stroke: st(ink, 0.6pt))
  for i in range(18) {
    let h = if i == 5 { hist_peak * 60 } else { 6 + 14 * calc.abs(calc.sin(i * 1.3 + y0)) }
    rect(105 + i * 22, y0 + 78 - h, 120 + i * 22, y0 + 78, fill: rgb("#555555"), stroke: none)
  }
  // raster 多行
  for row in range(14) {
    let yy = y0 + 90 + row * 12
    for k in range(calc.floor(n_spikes / 14) + 2) {
      let x = 104 + calc.rem(k * 37 + row * 53 + y0 * 3, 410)
      ln((x, yy), (x, yy + 7), stroke: st(ink, 0.9pt))
    }
  }
  // 事件标记
  if cs { ln((210, y0 + 10), (210, y0 + 260), stroke: st(ink, 1.0pt)); txt(210, y0 + 272, [CS], size: 7pt) }
  if r { ln((390, y0 + 10), (390, y0 + 260), stroke: st(ink, 1.0pt)); txt(390, y0 + 272, [R], size: 7pt) }
}
#context canvas({
  draw.rect(P(0,0), P(640,1024), fill: white, stroke: none)
  // 1 No prediction, Reward occurs
  panel(30, [无预测], cs: false, r: true, hist_peak: 0.1)
  txt(560, 310, [出现奖励], size: 8pt)
  txt(560, 330, [(no CS)], size: 8pt)
  // 2 Reward predicted, Reward occurs
  panel(370, [预测奖励], cs: true, r: true, hist_peak: 0.9)
  txt(560, 650, [预测奖励], size: 8pt); txt(560, 670, [出现奖励], size: 8pt)
  // 3 Reward predicted, no reward occurs
  panel(710, [预测奖励], cs: true, r: false, hist_peak: 0.4)
  txt(540, 990, [未出现奖励], size: 8pt)
  txt(540, 1008, [(no R)], size: 8pt)
  // 底部时间轴
  arr((60, 340), (540, 340), scale: 0.5)
  txt(120, 356, [1s], size: 7pt); txt(330, 356, [CS], size: 7pt); txt(520, 356, [2s], size: 7pt)
})
