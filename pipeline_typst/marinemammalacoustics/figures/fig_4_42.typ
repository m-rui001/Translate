// 图 4.42：中华白海豚哨叫特征相似性树状图示例
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1136
#let H = 1202
#let u = 0.01074
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 树状图：横轴距离 0.2–1.6，右侧叶节点为地点
  let x0 = 520
  let x1 = 1080
  let dmin = 0.0
  let dmax = 1.6
  let fx(v) = x0 + (v - dmin) / (dmax - dmin) * (x1 - x0)
  tx(P, 800, 55, "距离", size: 11pt)
  for (k, v) in ((0, 0.2), (1, 0.4), (2, 0.6), (3, 0.8), (4, 1.0), (5, 1.2), (6, 1.4), (7, 1.6)) {
    let xx = fx(v)
    ln(P, ((xx, 70), (xx, 900)), paint: luma(200), thick: 0.4pt)
    tx(P, xx, 85, (str(v) + if v == 1.0 { "" } else { "" }), size: 9pt)
  }
  // 叶节点
  let leaves = (("中国湛江", 0.10, 0.18), ("中国三娘湾", 0.22, 0.31), ("中国海南", 0.48, 0.58), ("安哥拉弗拉明戈", 0.60, 0.70), ("马来西亚马当", 0.18, 0.26), ("马来西亚兰卡威", 0.30, 0.39), ("澳大利亚莫顿湾", 0.06, 0.12), ("印度马哈拉施特拉", 0.08, 0.14))
  let xs = (fx(0.08), fx(0.26), fx(0.40), fx(0.58), fx(0.22), fx(0.36), fx(0.10), fx(0.16))
  for (k, (lab, _, _)) in leaves.enumerate() {
    let yy = 180 + k * 90
    ln(P, ((fx(0.05), yy), (fx(0.55), yy)), paint: ink, thick: 0.8pt)
    tx(P, 500, yy, lab, size: 9pt, anchor: "east")
  }
  // 树连接（蓝线分层）
  let ybase = 180
  let ystep = 90
  ln(P, ((fx(0.08), ybase), (fx(0.08), ybase + ystep)), paint: blu, thick: 1pt)
  ln(P, ((fx(0.08), ybase + ystep / 2), (fx(0.26), ybase + ystep / 2)), paint: blu, thick: 1pt)
  ln(P, ((fx(0.26), ybase), (fx(0.26), ybase + ystep)), paint: blu, thick: 1pt)
  ln(P, ((fx(0.26), ybase + ystep), (fx(0.40), ybase + ystep)), paint: blu, thick: 1pt)
  ln(P, ((fx(0.40), ybase), (fx(0.40), ybase + 2 * ystep)), paint: blu, thick: 1pt)
  ln(P, ((fx(0.40), ybase + ystep / 2), (fx(0.58), ybase + ystep / 2)), paint: blu, thick: 1pt)
  ln(P, ((fx(0.58), ybase), (fx(0.58), ybase + ystep)), paint: blu, thick: 1pt)
  ln(P, ((fx(0.58), ybase + ystep / 2), (fx(0.55), ybase + ystep / 2)), paint: blu, thick: 1pt)
  ln(P, ((fx(0.55), ybase + 4 * ystep), (fx(0.55), ybase + 7 * ystep)), paint: blu, thick: 1pt)
  ln(P, ((fx(0.10), ybase + 6 * ystep), (fx(0.10), ybase + 7 * ystep)), paint: blu, thick: 1pt)
  ln(P, ((fx(0.10), ybase + 6.5 * ystep), (fx(0.22), ybase + 6.5 * ystep)), paint: blu, thick: 1pt)
  ln(P, ((fx(0.22), ybase + 4 * ystep), (fx(0.22), ybase + 5 * ystep)), paint: blu, thick: 1pt)
  // 连接主干
  ln(P, ((fx(0.40), ybase + ystep), (fx(1.6), ybase + ystep)), paint: blu, thick: 1.2pt)
  ln(P, ((fx(1.6), ybase + ystep), (fx(1.6), ybase + 4.5 * ystep)), paint: blu, thick: 1.2pt)
})
