// =====================================================================
// 图 11.75 —— 研究的观察期与观察期内/外的事件示意图
// 原图：figures/11.75.png（1593×570）
// 红线标出开始/停止测量，青色箭头表示事件与观测区间。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 1593
#let H = 570
#let wcm = 16.6
#let K = kit(W, H, wcm)
#let (P, L, line, txt, arrow, bg, st) = (K.P, K.L, K.line, K.txt, K.arrow, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(34), lang: "zh", region: "cn")

#context canvas({
  bg()
  let cyan = rgb("#18e0e8")
  let redc = rgb("#e01820")
  let lw = 3.4
  // 两条红色竖线：开始测量 / 停止测量
  draw.line(P(516, 40), P(516, 486), stroke: st(c: redc, w: lw))
  draw.line(P(1024, 40), P(1024, 486), stroke: st(c: redc, w: lw))
  txt(516, 520, [开始测量], px: 36)
  txt(516, 560, [t=0], px: 28)
  txt(1024, 520, [停止测量], px: 36)
  // 顶部双向青色箭头（观测值周期）
  arrow((520, 62), (684, 62), c: cyan, w: lw)
  arrow((1006, 62), (850, 62), c: cyan, w: lw)
  txt(768, 52, [观测值], px: 38)
  txt(768, 98, [周期], px: 38)
  // 未审查受试者：开始测量后经历事件
  txt(360, 210, [未审查], px: 38)
  txt(360, 256, [受试者], px: 38)
  arrow((520, 230), (684, 230), c: cyan, w: lw)
  txt(780, 210, [主体], px: 38)
  txt(780, 256, [经历事件], px: 38)
  // 非受试者观测值：停止测量后
  txt(1300, 160, [非受试者], px: 38)
  txt(1300, 206, [观测值], px: 38)
  arrow((1028, 160), (1164, 160), c: cyan, w: lw)
  arrow((1368, 160), (1562, 160), c: cyan, w: lw)
  // 右删失受试者：开始测量后到停止测量后才发生事件
  txt(350, 350, [右删失], px: 38)
  txt(350, 396, [受试者], px: 38)
  arrow((520, 350), (1156, 350), c: cyan, w: lw)
  txt(1220, 330, [主体], px: 38)
  txt(1220, 376, [经历事件], px: 38)
  // 底部时间轴（分成三段，最终右箭头）
  draw.line(P(206, 480), P(376, 480), stroke: st(c: cyan, w: lw))
  draw.line(P(652, 480), P(882, 480), stroke: st(c: cyan, w: lw))
  arrow((1188, 480), (1562, 480), c: cyan, w: lw)
  txt(1430, 440, [时间], px: 38)
})
