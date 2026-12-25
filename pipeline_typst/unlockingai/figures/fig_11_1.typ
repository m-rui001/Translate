// =====================================================================
// 图 11.1  n-back 与 k-drive 驾驶实验流程时间线
// 原图：fig_11_1.png（1087×261 px）。上方为实验阶段（含技术图示与
// 箭头说明），下方为各阶段内具体 block 序列与底部流程条。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 1087
#let H = 261
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.5pt, lang: "zh")
#let purple = rgb("#b9a5c9")
#let red = rgb("#e8b0b0")
#let yellow = rgb("#e8d78a")

#canvas({
  draw.rect(P(0, 0), P(1087, 261), fill: white, stroke: none)
  // 顶部随机顺序双向箭头
  draw.line(P(370, 46), P(370, 8), P(884, 8), P(884, 46), stroke: 1pt + black, mark: (both: ">", fill: black, scale: 0.4))
  draw.content(P(627, 18), text(size: 9pt)[随机顺序的 $n$-back / $k$-drive 任务], anchor: "center")
  // 主阶段框（六边形箭头块）：上排
  let hex(x1, y1, x2, y2, t, fs: 9pt) = {
    let a = 12
    draw.line(P(x1, y1), P(x2 - a, y1), P(x2, (y1 + y2) / 2), P(x2 - a, y2), P(x1, y2), close: true, fill: white, stroke: 0.8pt + black)
    draw.content(P((x1 + x2) / 2, (y1 + y2) / 2), text(size: fs, t), anchor: "center")
  }
  let seg(x1, y1, x2, y2, t, fs: 7.5pt, fill: white) = {
    let a = 10
    draw.line(P(x1, y1), P(x2 - a, y1), P(x2, (y1 + y2) / 2), P(x2 - a, y2), P(x1, y2), P(x1 + a, (y1 + y2) / 2), close: true, fill: fill, stroke: 0.7pt + black)
    draw.content(P((x1 + x2) / 2, (y1 + y2) / 2), text(size: fs, t), anchor: "center")
  }
  // 上排阶段
  hex(28, 46, 152, 128, [基线])
  hex(152, 46, 346, 128, [视觉 $n$-back])
  hex(346, 46, 568, 128, [视听 $n$-back])
  hex(568, 46, 668, 128, [静息])
  hex(668, 46, 792, 128, [单 $k$-drive])
  hex(792, 46, 1018, 128, [双 $k$-drive])
  // 顶部技术小图示：n-back 黑块序列（8 个）
  for i in range(8) {
    let x = 162 + i * 9.5
    draw.rect(P(x, 92), P(x + 8, 102), fill: black, stroke: none)
  }
  draw.circle(P(160, 96), radius: 4 * u, fill: white, stroke: 0.6pt + black)
  // Dual n-back 图示：上方黑块 + 下方字母格 T G P W P K H K
  let letters = ([T], [G], [P], [W], [P], [K], [H], [K])
  for i in range(8) {
    let x = 372 + i * 17
    draw.rect(P(x, 78), P(x + 13, 90), fill: black, stroke: 0.5pt + black)
    draw.rect(P(x, 98), P(x + 13, 112), fill: white, stroke: 0.5pt + black)
    draw.content(P(x + 6.5, 105), text(size: 6.5pt)[#letters.at(i)], anchor: "center")
    // 黑块中的白色小方块（随机位置）
    let offs = (3, 6, 2, 8, 4, 6, 2, 7)
    draw.rect(P(x + offs.at(i), 81), P(x + offs.at(i) + 4, 85), fill: white, stroke: none)
  }
  // 下排 block 序列
  let xs = ((28, 152, [静息]), (152, 190, [教程]), (190, 232, [1-back]), (232, 288, [2-back]), (288, 344, [3-back]), (344, 406, [NASA]),
    (406, 444, [1-back]), (444, 486, [2-back]), (486, 548, [3-back]), (548, 608, [NASA]), (668, 720, [1-drive]), (720, 790, [2-drive]), (790, 862, [3-drive]), (862, 932, [NASA]))
  for s in xs {
    seg(s.at(0), 128, s.at(1), 166, s.at(2), fs: 6.8pt)
  }
  // k-drive 阶段小图示：方向盘/踏板图标（圆形）
  let icons = ((704, 176, red), (790, 176, purple), (806, 176, red), (883, 176, purple), (899, 176, red), (915, 176, purple))
  for (x, y, c) in icons {
    draw.circle(P(x, y + 6), radius: 8 * u, fill: yellow, stroke: 0.8pt + black)
    draw.circle(P(x, y + 6), radius: 4 * u, fill: c, stroke: 0.6pt + black)
  }
  // 底部流程条
  let bx = ((430, 482, [介绍]), (482, 528, [训练]), (528, 590, [结果]), (590, 696, [测试]), (696, 742, [NASA]))
  for s in bx {
    seg(s.at(0), 206, s.at(1), 236, s.at(2), fs: 7.5pt)
  }
})
