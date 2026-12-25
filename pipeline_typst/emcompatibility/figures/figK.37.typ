// 图 K.37 IEC 61000-4-6 RF 信号测试发生器（功能框图）
// CeTZ 手绘：虚线分组的信号发生器、衰减器、开关、功放、滤波器与固定衰减器。
#import "./_kit.typ": *

#fig(1031, 202, 16.5, u => {
  let dgrey = rgb("#5a5a5a")
  let boxw(x0, y0, x1, y1, lines, size: 8.2pt) = {
    rect(u, x0, y0, x1, y1, fill: dgrey, stroke: 0.8pt + rgb("#333333"))
    let cy = (y0 + y1) / 2 - (lines.len() - 1) * 5.2
    for (i, s) in lines.enumerate() {
      txt(u, (x0 + x1) / 2, cy + i * 10.4, s, size: size, fill: white)
    }
  }
  // 虚线分组框
  draw.rect(P(u, 2, 2), P(u, 650, 200), stroke: (paint: rgb("#555555"), thickness: 0.8pt, dash: (4pt, 3pt)), fill: none)
  draw.rect(P(u, 650, 2), P(u, 785, 200), stroke: (paint: rgb("#555555"), thickness: 0.8pt, dash: (4pt, 3pt)), fill: none)
  txt(u, 320, 13, [射频测试发生器], size: 8pt, weight: "bold")
  // 水平信号线
  let yl = 88.0
  draw.line(P(u, 18, yl), P(u, 1026, yl), stroke: (paint: rgb("#333333"), thickness: 1.3pt), mark: (end: "stealth", scale: 0.55, fill: rgb("#333333")))
  // 各方框
  boxw(18, 25, 158, 170, ([射频信号发生器], [80% 上午], [(G1)]))
  boxw(175, 42, 283, 135, ([变量], [衰减器], [(T1)]))
  boxw(295, 42, 388, 135, ([射频开关], [(S1)]))
  boxw(404, 25, 530, 170, ([射频宽带], [功率放大器], [（宾夕法尼亚州）]))
  boxw(543, 42, 642, 135, ([低/高], [通过滤波器], [（低通滤波器/高通滤波器）]))
  boxw(668, 45, 765, 135, ([固定6dB], [衰减器], [(T2)]))
})
