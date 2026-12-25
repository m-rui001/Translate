// 图 1.6 控制回路（Plant / Feedback 与周期采样）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 141 / 741, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(741, 141, wcm: 14)
  bg()

  // —— 控制器求和点（小圆 + 负号）——
  circ(44, 34, 16, fill: white, lw: 0.8)
  txt(44, 34, [−], px: 22)

  // 参考输入箭头 -> 求和点
  arr(0, 34, 27, 34, lw: 0.8)
  // 求和点 -> Plant
  arr(60, 34, 117, 34, lw: 0.8)

  // —— Plant 与 Feedback 两个方框 ——
  box(118, 11, 289, 58, [Plant], px: 22, lw: 0.8)
  box(118, 69, 289, 116, [Feedback], px: 22, lw: 0.8)

  // Plant 输出 -> 绕行 -> 反馈输入（下折再向左）
  pl(((289, 34), (324, 34), (324, 92), (291, 92)), lw: 0.8)
  arr(325, 92, 289, 92, lw: 0.8)
  // Feedback 输出 -> 回到求和点（左行再上折）
  pl(((118, 92), (44, 92)), lw: 0.8)
  arr(44, 92, 44, 51, lw: 0.8)

  // —— 右侧：周期采样时间轴 ——
  txt(475, 68, [periodic sampling], px: 24, anchor: "center")
  arr(403, 101, 338, 68, lw: 0.8, scale: 0.5)
  // 时间轴与刻度
  arr(395, 103, 741, 103, lw: 0.8)
  for i in range(11) {
    let x = 432 + i * 28
    ln(x, 93, x, 108, lw: 0.6)
  }
  txt(722, 72, [t], px: 22, style: "italic")
})
