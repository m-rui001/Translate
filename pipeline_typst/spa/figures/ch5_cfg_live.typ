// =====================================================================
// 图 5.x —— 活跃变量分析的示例控制流图（原图 ch5_cfg_live.png，1035×504 px）
// 程序流程：
//   ○ → var x,y,z → x = input → x>1 ─true→ y = x/2 → y>3 → x = x-y → z = x-4 → z>0
//                                  │                         │                 │
//                                  │ false                   └────→ output x   └─→ z = z-1 ─┐
//                                  └──────────────→ output x           ↑        ↑          │
//                                                                        └────────┘（z>0 true）
//   x>1 为 false 时经左下大折线直达 output x；y>3 与 z>0 的 false 分支分别回边到 z=x-4 / z=z-1。
// 左上空心圆为初始节点，箭头沿竖直方向向上进入 var x,y,z 与 x = input。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 17.0
#let PW = 1035
#let PH = 504
#let u = W / PW
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

// 代码方框（等宽字体）
#let node(x0, y0, x1, y1, body) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 1.2pt)
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2),
    text(font: ("Consolas", "DejaVu Sans Mono"), size: 11.5pt, body), anchor: "center")
}

// 带箭头直线
#let arr(a, b) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 1.2pt,
  mark: (end: "stealth", fill: black, scale: 1.5))

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---- 各程序点方框 ----
  node(13, 15, 158, 52, [x = input])
  node(230, 15, 376, 52, [x>1])
  node(448, 15, 593, 52, [y = x/2])
  node(665, 15, 811, 52, [y>3])
  node(882, 15, 1028, 52, [x = x-y])

  node(13, 124, 158, 161, [var x,y,z])
  node(665, 124, 811, 161, [z = x-4])

  node(665, 233, 811, 270, [z>0])
  node(882, 234, 1028, 270, [x = x/2])

  node(665, 341, 811, 378, [z = z-1])
  node(665, 450, 811, 487, [output x])

  // ---- 初始节点（空心圆）及向上的入口边 ----
  draw.circle(P(86, 224), radius: 8 * u, fill: white, stroke: 1.2pt)
  draw.line(P(86, 216), P(86, 163), stroke: 1.2pt,
    mark: (end: "stealth", fill: black, scale: 1.5))
  draw.line(P(86, 124), P(86, 55), stroke: 1.2pt,
    mark: (end: "stealth", fill: black, scale: 1.5))

  // ---- 顶部一行的水平边 ----
  arr((158, 34), (230, 34))
  arr((376, 34), (448, 34))
  arr((593, 34), (665, 34))
  arr((811, 34), (882, 34))

  // ---- y>3 → z = x-4 ----
  arr((738, 52), (738, 124))

  // ---- x = x-y → z = x-4（右侧下折后左行）----
  draw.line(P(955, 52), P(955, 142), stroke: 1.2pt)
  arr((955, 142), (811, 142))

  // ---- z = x-4 → z>0 ----
  arr((738, 161), (738, 233))

  // ---- z>0 → x = x/2（true 分支）----
  arr((811, 251), (882, 251))

  // ---- z>0 → z = z-1（false 分支）----
  arr((738, 270), (738, 341))

  // ---- x = x/2 → z = z-1（右侧下折后左行）----
  draw.line(P(955, 270), P(955, 360), stroke: 1.2pt)
  arr((955, 360), (811, 360))

  // ---- z = z-1 → x>1（回边：左行后沿 x=302 上行进入 x>1 底边）----
  draw.line(P(665, 360), P(302, 360), stroke: 1.2pt)
  arr((302, 360), (302, 53))

  // ---- x>1 的 false 分支：沿 x=258 下行到底部，再右行进入 output x ----
  draw.line(P(258, 53), P(258, 468), stroke: 1.2pt)
  arr((258, 468), (665, 468))

  // ---- output x 向下离开图形（原图在页面下缘截断）----
  draw.line(P(738, 487), P(738, 503), stroke: 1.2pt)
})
