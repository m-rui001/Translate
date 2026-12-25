// 图 K.32 1.2/50 µs 浪涌电压测试发生器简化电路
// CeTZ 手绘：VDC 电源、Rc/Cc 储能、放电开关、Rs1/Rm/Lr/Rs2 网络与接地符号。
#import "./_kit.typ": *

#fig(789, 174, 13.5, u => {
  let gcol = rgb("#1f8a3b")   // 导线绿色
  let ccol = rgb("#9b1c1c")   // 元件暗红
  let wire(a, b) = ln(u, a, b, stroke: 1.1pt + gcol)
  let node(x, y) = circ(u, x, y, 2.6, fill: gcol)
  let res(x0, y0, x1, y1) = rect(u, x0, y0, x1, y1, fill: white, stroke: 1.4pt + ccol)
  let capv(x, yc) = {
    ln(u, (x - 9, yc - 3), (x + 9, yc - 3), stroke: 1.8pt + ccol)
    ln(u, (x - 9, yc + 3), (x + 9, yc + 3), stroke: 1.8pt + ccol)
  }
  let switchab(x0, x1, y) = {
    ln(u, (x0, y), (x0 + 5, y), stroke: 1.1pt + ccol)
    draw.line(P(u, x0 + 5, y), P(u, x1 - 8, y - 12), stroke: 1.2pt + ccol)
    circ(u, x1, y, 2.2, fill: white, stroke: 1pt + ccol)
  }
  let coil(x0, x1, y) = {
    // 电感：四个连续上半圆弧
    let n = 4
    let w = (x1 - x0) / n
    for i in range(n) {
      let cx = x0 + i * w
      draw.arc(P(u, cx + w / 2, y), start: 0deg, stop: 180deg, radius: w / 2, stroke: 1.2pt + ccol)
    }
  }
  let ground(x, y) = {
    ln(u, (x, y), (x, y + 7), stroke: 1.1pt + ccol)
    ln(u, (x - 9, y + 7), (x + 9, y + 7), stroke: 1.4pt + ccol)
    ln(u, (x - 6, y + 11), (x + 6, y + 11), stroke: 1.2pt + ccol)
    ln(u, (x - 3, y + 15), (x + 3, y + 15), stroke: 1pt + ccol)
  }

  let yt = 58.0
  let yb = 146.0
  // 标题
  txt(u, 394, 10, [1.2μsec/50μsec 浪涌发生器电路图], size: 9pt, fill: blue)

  // 左侧 VDC 电源
  let xv = 97.0
  circ(u, xv, 27, 12, fill: white, stroke: 1.6pt + ccol)
  ln(u, (xv - 6, 27), (xv + 6, 27), stroke: 1.6pt + ccol)
  ln(u, (xv, 21), (xv, 33), stroke: 1.6pt + ccol)
  txt(u, xv, 8, [VDC], size: 8pt, fill: gcol)
  wire((xv, 39), (xv, yb))
  node(xv, yt)

  // Rc 与节点 / Cc
  wire((xv, yt), (160, yt))
  res(160, yt - 6, 200, yt + 6)
  txt(u, 180, yt - 15, [RC], size: 8pt, fill: ccol)
  wire((200, yt), (247, yt))
  node(247, yt)
  wire((247, yt), (247, 95))
  capv(247, 98)
  wire((247, 104), (247, yb))
  node(247, yb)
  txt(u, 270, 101, [抄送], size: 8pt, fill: ccol)

  // 放电开关
  wire((247, yt), (290, yt))
  switchab(288, 345, yt)
  txt(u, 285, yt - 2, [1], size: 7pt, fill: ccol)
  txt(u, 350, yt - 2, [2], size: 7pt, fill: ccol)
  txt(u, 336, yt + 14, [放电开关], size: 8pt, fill: gcol)
  wire((347, yt), (387, yt))
  node(387, yt)
  node(387, yb)

  // Rs1 竖直电阻
  wire((387, yt), (387, 80))
  res(381, 80, 393, 110)
  wire((387, 110), (387, yb))
  txt(u, 405, 96, [Rs1], size: 8pt, fill: ccol)

  // Rm 与 Lr
  wire((387, yt), (424, yt))
  res(424, yt - 6, 462, yt + 6)
  txt(u, 443, yt - 15, [室], size: 8pt, fill: ccol)
  wire((462, yt), (482, yt))
  coil(482, 524, yt)
  txt(u, 503, yt - 15, [左], size: 8pt, fill: ccol)
  wire((524, yt), (555, yt))
  node(555, yt)
  node(555, yb)

  // Rs2 竖直电阻
  wire((555, yt), (555, 80))
  res(549, 80, 561, 110)
  wire((555, 110), (555, yb))
  txt(u, 573, 96, [Rs2], size: 8pt, fill: ccol)

  // 输出与地
  wire((555, yt), (680, yt))
  wire((680, yt), (680, yb))
  node(680, yb)
  ground(680, yb)
  // 底部母线
  wire((xv, yb), (680, yb))

  // 文字说明
  txt(u, 10, 86, [浪涌高压：], size: 8.4pt, fill: blue, anchor: "left")
  txt(u, 10, 104, [0.25kV、0.5kV、1kV、2kV、4kV], size: 8.4pt, fill: blue, anchor: "left")
  txt(u, 700, 86, [浪涌发生器输出], size: 8.4pt, fill: blue, anchor: "left")
  txt(u, 700, 104, [1.2/50 微秒，（2 欧姆）], size: 8.4pt, fill: blue, anchor: "left")
})
