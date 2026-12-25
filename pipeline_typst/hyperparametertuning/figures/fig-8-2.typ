// 图 8.2：数据获取流程示意（start → getDataCensus → dfCensus 数据结构输出）
#set page(width: 14cm, height: 14cm * 755 / 1421, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 1421
#let H = 755
#let u = 14cm / W

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)
  // 顶部横线
  seg(u, 42, 22, 1390, 22, color: luma(90), thick: 1.0pt)

  // start 节点
  circ(u, 938, 88, 11, fill: rgb("#595959"), color: none)
  lbl(u, 975, 85, [开始], size: 9pt)
  arr(u, 938, 100, 938, 152, color: luma(80), thick: 1.1pt)

  // 流程框
  rect(u, 810, 160, 1068, 226, fill: rgb("#E7EDED"), color: rgb("#8C9A9A"), thick: 1.0pt, radius: 0.12cm)
  seg(u, 810, 180, 1068, 180, color: rgb("#8C9A9A"), thick: 0.8pt)
  lbl(u, 939, 171, [1 数据获取], size: 7.5pt)
  lbl(u, 939, 204, [getDataCensus], size: 9pt)
  arr(u, 938, 226, 938, 286, color: luma(80), thick: 1.1pt)

  // 输出框
  rect(u, 55, 297, 1372, 508, fill: rgb("#EAF2F2"), color: rgb("#8C9A9A"), thick: 1.0pt)
  let fs = 8.5pt
  let fmono = ("Courier New", "Noto Sans SC")
  lbl(u, 940, 314, [dfCensus:], size: 9pt, font: fmono)
  lbl(u, 940, 336, ['data.frame'：1e4 个观测，23 个变量：], size: 8.5pt, font: fmono)
  lbl(u, 62, 362, [\$ class_of_worker: 因子（7 个水平） "Federal government",..: 4 4 5 4 5 4 4 4 1 5 ...], size: fs, font: fmono, anchor: "west")
  lbl(u, 62, 386, [\$ industry_code: 因子（24 个水平） "0","4","5","7",..: 1 1 3 1 1 1 1 1 16 19 ...], size: fs, font: fmono, anchor: "west")
  lbl(u, 62, 410, [\$ occupation_code: 因子（26 个水平） "0","1","2","3",..: 1 1 7 1 3 1 1 1 9 16 ...], size: fs, font: fmono, anchor: "west")
  lbl(u, 62, 434, [....], size: fs, font: fmono, anchor: "west")
})
