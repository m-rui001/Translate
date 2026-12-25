// =====================================================================
// 图（第 16 章 图 7）—— 十字/树形符号（第 16 章图版线描）
// 原图：pipeline_typst/livedreligion/figures/ga_p339.jpg（222×547）
// 四端分叉的十字立于三角形、双横线与长竖杆之上，杆底分叉。
// 纯线描：以 CeTZ 折线照原图比例重绘，线端圆头。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 4.6
#let u = W / 222
#set page(width: W * 1cm, height: 547 * u * 1cm, margin: 0pt)
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")

#context canvas({
  draw.rect(P(0, 0), P(222, 547), fill: white, stroke: none)
  let st = (paint: ink, thickness: 3.2pt, cap: "round", join: "round")

  // 十字竖臂（上端分叉 V 形）
  draw.line(P(108, 12), P(102, 30), P(108, 88), stroke: st)
  draw.line(P(122, 12), P(124, 30), P(108, 88), stroke: st)
  // 竖臂下段（分叉倒 V 指向中心）
  draw.line(P(104, 88), P(102, 152), P(72, 148), stroke: st)
  draw.line(P(104, 88), P(112, 152), P(140, 148), stroke: st)
  // 水平横臂（左右两端分叉）
  draw.line(P(44, 78), P(108, 88), P(176, 60), stroke: st)
  draw.line(P(44, 98), P(108, 88), P(176, 80), stroke: st)
  draw.line(P(44, 78), P(34, 84), P(44, 98), stroke: st)
  draw.line(P(176, 60), P(190, 66), P(176, 80), stroke: st)
  // 中心连接点
  draw.circle(P(108, 88), radius: 2.2pt, fill: ink, stroke: none)
  // 三角形
  draw.line(P(108, 162), P(84, 228), P(132, 228), close: true, fill: white, stroke: st)
  // 三条水平短横线
  draw.line(P(88, 258), P(122, 268), stroke: st)
  draw.line(P(78, 278), P(138, 286), stroke: st)
  draw.line(P(66, 308), P(146, 300), stroke: st)
  // 中央长竖杆与底部叉
  draw.line(P(108, 316), P(108, 524), stroke: st)
  draw.line(P(108, 524), P(86, 544), stroke: st)
  draw.line(P(108, 524), P(130, 540), stroke: st)
})
