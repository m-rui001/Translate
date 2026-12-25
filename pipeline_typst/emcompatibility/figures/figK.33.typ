// 图 K.33 10/700 µs 浪涌电压测试发生器简化电路
// CeTZ 手绘：VDC、Rc/Cc、放电开关、Rs、Rm1/Rm2、S2 切换支路、Cs 与输出。
#import "./_kit.typ": *

#fig(602, 157, 11.5, u => {
  let gcol = rgb("#1f8a3b")
  let ccol = rgb("#9b1c1c")
  let wire(a, b) = ln(u, a, b, stroke: 1.1pt + gcol)
  let node(x, y) = circ(u, x, y, 2.4, fill: gcol)
  let res(x0, y0, x1, y1) = rect(u, x0, y0, x1, y1, fill: white, stroke: 1.4pt + ccol)
  let capv(x, yc) = {
    ln(u, (x - 9, yc - 3), (x + 9, yc - 3), stroke: 1.8pt + ccol)
    ln(u, (x - 9, yc + 3), (x + 9, yc + 3), stroke: 1.8pt + ccol)
  }
  let switchab(x0, x1, y) = {
    ln(u, (x0, y), (x0 + 5, y), stroke: 1.1pt + ccol)
    draw.line(P(u, x0 + 5, y), P(u, x1 - 8, y - 11), stroke: 1.2pt + ccol)
    circ(u, x1, y, 2.0, fill: white, stroke: 1pt + ccol)
  }
  let ground(x, y) = {
    ln(u, (x, y), (x, y + 6), stroke: 1.1pt + ccol)
    ln(u, (x - 8, y + 6), (x + 8, y + 6), stroke: 1.4pt + ccol)
    ln(u, (x - 5, y + 10), (x + 5, y + 10), stroke: 1.2pt + ccol)
    ln(u, (x - 3, y + 14), (x + 3, y + 14), stroke: 1pt + ccol)
  }

  let yt = 55.0
  let yb = 135.0
  txt(u, 301, 9, [10μsec/700μsec 浪涌发生器电路图], size: 8.6pt, fill: blue)

  // VDC
  let xv = 78.0
  circ(u, xv, 23, 11, fill: white, stroke: 1.5pt + ccol)
  ln(u, (xv - 5, 23), (xv + 5, 23), stroke: 1.5pt + ccol)
  ln(u, (xv, 18), (xv, 28), stroke: 1.5pt + ccol)
  txt(u, xv, 6, [VDC], size: 7.6pt, fill: gcol)
  wire((xv, 34), (xv, yb))
  node(xv, yt)

  // Rc
  wire((xv, yt), (128, yt))
  res(128, yt - 5, 165, yt + 5)
  txt(u, 147, yt - 13, [RC], size: 7.6pt, fill: ccol)
  wire((165, yt), (190, yt))
  node(190, yt)
  wire((190, yt), (190, yb))
  capv(190, 68)
  node(190, yb)
  txt(u, 210, 71, [抄送], size: 7.6pt, fill: ccol)

  // 放电开关
  wire((190, yt), (228, yt))
  switchab(226, 280, yt)
  txt(u, 224, yt - 2, [1], size: 6.4pt, fill: ccol)
  txt(u, 285, yt - 2, [2], size: 6.4pt, fill: ccol)
  txt(u, 270, yt + 13, [放电开关], size: 7.6pt, fill: gcol)
  wire((282, yt), (297, yt))
  node(297, yt)
  node(297, yb)

  // Rs 竖直
  wire((297, yt), (297, 76))
  res(291, 76, 303, 106)
  wire((297, 106), (297, yb))
  txt(u, 313, 90, [卢比], size: 7.6pt, fill: ccol)

  // Rm1
  wire((297, yt), (325, yt))
  res(325, yt - 5, 360, yt + 5)
  txt(u, 342, yt - 13, [Rm1], size: 7.6pt, fill: ccol)
  wire((360, yt), (385, yt))
  node(385, yt)
  node(385, yb)

  // Rm2 与 S2 上支路
  wire((385, yt), (385, 22))
  wire((385, 22), (410, 22))
  switchab(410, 452, 22)
  txt(u, 428, 8, [S2], size: 7.6pt, fill: ccol)
  txt(u, 408, 20, [1], size: 6.4pt, fill: ccol)
  txt(u, 458, 20, [2], size: 6.4pt, fill: ccol)
  wire((453, 22), (470, 22))
  wire((470, 22), (470, yt))
  node(470, yt)
  node(470, yb)
  wire((385, yt), (385, yt))
  res(385, yt - 5, 430, yt + 5)
  txt(u, 407, yt - 13, [Rm2], size: 7.6pt, fill: ccol)
  wire((430, yt), (470, yt))

  // Cs 竖直
  wire((470, yt), (470, yb))
  capv(470, 70)
  node(470, yb)
  txt(u, 490, 73, [铯], size: 7.6pt, fill: ccol)

  // 输出与地
  wire((470, yt), (520, yt))
  wire((520, yt), (520, yb))
  node(520, yb)
  ground(520, yb)
  wire((xv, yb), (520, yb))

  txt(u, 8, 78, [浪涌高压：], size: 7.8pt, fill: blue, anchor: "left")
  txt(u, 8, 94, [0.25kV、0.5kV、1kV、2kV、4kV], size: 7.8pt, fill: blue, anchor: "left")
  txt(u, 532, 78, [浪涌发生器输出], size: 7.8pt, fill: blue, anchor: "left")
  txt(u, 532, 94, [10/700 微秒，（40 欧姆）], size: 7.8pt, fill: blue, anchor: "left")
})
