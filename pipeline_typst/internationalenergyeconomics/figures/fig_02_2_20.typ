// ============================================================
// 图 2.20：不同供应路线 LNG 到岸成本（$/mmbtu）
// 原图 882×335 px；8 根柱分属 Ras Laffan / Sabine Pass / YAMAL 三组
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 6.08cm, margin: 0pt)
#set text(font: font, size: 7.5pt)
#let W = 882
#let H = 335

#canvas(length: 16cm / 882, {
  rect(0, 0, W, H, fill: white)
  let nv = rgb("#202d67")
  let base = 306.0
  let top = 16.0
  let k = (base - top) / 2.5
  // y 轴 0–2.5，每 0.5
  for i in range(0, 6) {
    let y = base - i * 0.5 * k
    txt(54, y, if i == 0 { "0" } else { str(i * 0.5) }, size: 7.6pt, fill: nv, weight: "bold", anchor: "east")
  }
  rtxt(18, 160, "美元/百万英热单位", size: 8pt, fill: nv, weight: "bold")
  seg(64, base, 870, base, col: rgb("#bfbfbf"), w: 0.8pt)

  // 柱：8 根，x 中心、数值
  let bars = ((121, 0.96), (217, 0.99), (292, 0.80), (410, 1.72), (506, 2.31), (614, 0.47), (704, 0.80), (798, 2.27))
  for (xc, v) in bars {
    overline(xc - 17, base - v * k, base, 34, fill: nv)
  }
  // 柱下标签（各自一至两行）
  let labels = (
    (121, ("泽布吕赫（经", "苏伊士）")),
    (217, ("东京", "")),
    (292, ("泽布吕赫", "")),
    (410, ("东京（经", "巴拿马）")),
    (506, ("东京", "")),
    (614, ("泽布吕赫", "")),
    (704, ("东京（经北极航道）", "")),
    (798, ("东京（经苏伊士运河）", "")),
  )
  for (xc, (l1, l2)) in labels {
    txt(xc, 320, l1, size: 6.9pt, fill: nv, weight: "bold")
    if l2 != "" { txt(xc, 334, l2, size: 6.9pt, fill: nv, weight: "bold") }
  }
  // 分组名与分隔线
  let seps = (252, 558)
  for x in seps { seg(x, 312, x, 335, col: rgb("#c8c8c8"), w: 0.7pt) }
  txt(160, 347, "拉斯拉凡", size: 8pt, fill: nv, weight: "bold")
  txt(430, 347, "萨宾帕斯", size: 8pt, fill: nv, weight: "bold")
  txt(700, 347, "亚马尔", size: 8pt, fill: nv, weight: "bold")
})
