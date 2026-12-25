// 图 9.1：暂时性阈移（TTS）与永久性阈移（PTS）示意
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 853
#let H = 304
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 左右两联：TTS（可恢复）与 PTS（不可恢复）
  for (k, tag) in ((0, "暂时性阈值偏移 TTS"), (1, "永久性阈值偏移 PTS")) {
    let x0 = 70 + k * 400
    let x1 = x0 + 300
    let y0 = 70
    let y1 = 260
    ln(P, ((x0, y0), (x0, y1), (x1, y1)), paint: ink, thick: 0.8pt)
    tx(P, x0 - 8, y0 + 20, "阈值 (dB)", size: 6pt, rot: -90deg)
    tx(P, (x0 + x1) / 2, y1 + 22, "暴露后时间", size: 6pt)
    // 暴露点
    ln(P, ((x0 + 50, y0), (x0 + 50, y1)), paint: luma(60), thick: 0.7pt, dash: "dashed")
    tx(P, x0 + 50, y1 + 10, "×", size: 9pt)
    // 基线阈值
    let base = y0 + 150
    ln(P, ((x0 + 5, base), (x1 - 5, base)), paint: luma(190), thick: 0.6pt, dash: "dotted")
    circ(P, x0 + 18, base, 3.2, fill: white, stroke: ink, sw: 0.7pt)
    // 暴露后阈值：先高后恢复/不恢复
    let pts = if k == 0 { ((x0 + 50, y0 + 10), (x0 + 58, y0 + 40), (x0 + 70, y0 + 72), (x0 + 85, y0 + 55), (x0 + 110, y0 + 70), (x0 + 140, y0 + 55), (x0 + 170, y0 + 100), (x0 + 200, y0 + 105), (x0 + 260, y0 + 120), (x0 + 290, y0 + 150)) } else { ((x0 + 50, y0 + 5), (x0 + 60, y0 + 25), (x0 + 80, y0 + 60), (x0 + 100, y0 + 80), (x0 + 130, y0 + 95), (x0 + 160, y0 + 110), (x0 + 190, y0 + 118), (x0 + 230, y0 + 120), (x0 + 260, y0 + 110)) }
    for pt in pts { circ(P, pt.at(0), pt.at(1), 3.6, fill: ink, stroke: none) }
    if k == 1 {
      ln(P, ((x0 + 230, y0 + 112), (x0 + 230, y0 + 132)), paint: ink, thick: 0.8pt)
      ln(P, ((x0 + 222, y0 + 112), (x0 + 238, y0 + 112)), paint: ink, thick: 0.8pt)
      ln(P, ((x0 + 222, y0 + 132), (x0 + 238, y0 + 132)), paint: ink, thick: 0.8pt)
    }
    tx(P, x0 + 150, 35, tag, size: 10pt, weight: "bold")
    tx(P, x1 - 10, y1 - 20, if k == 0 { "reversible" } else { "permanent" }, size: 6pt, anchor: "east")
  }
})
