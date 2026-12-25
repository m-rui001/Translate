// 图 10.8  2 自由度平面并联机构的奇异位形与非奇异位形
// 原图 1360×798
#import "_kit.typ": *
#fig(1360, 798, wcm: 14, h => {
  let (P, circle, txt, ln, pl) = (h.P, h.circle, h.txt, h.ln, h.pl)
  let blk = rgb("#111111")
  let red = rgb("#e02020")
  let blue = rgb("#2a5ca8")
  let lw = st(blk, 1.8pt)
  // 图例
  circle(760, 16, 12, fill: blue, stroke: st(blk, 1.2pt))
  txt(784, 16, "末端执行器", size: 15pt, anchor: "west", style: "italic")
  circle(760, 62, 12, fill: red, stroke: st(blk, 1.2pt))
  txt(784, 62, "actuated joint", size: 15pt, anchor: "west", style: "italic")
  // 接地斜线
  let ground(x0, x1, y, left: true) = {
    ln((x0, y), (x1, y), stroke: lw)
    let n = int((x1 - x0) / 22)
    for i in range(0, n) {
      let x = x0 + 16 + i * 22
      if left {
        ln((x, y), (x - 16, y + 22), stroke: lw)
      } else {
        ln((x, y), (x - 16, y + 22), stroke: lw)
      }
    }
  }
  // ---- Type-I singularity（左侧）----
  let L1 = (154, 468)
  let L2 = (300, 468)
  let W1a = (185, 324)
  let W2a = (266, 324)
  let E1 = (224, 160)
  ground(0, 190, 468)
  ground(300, 472, 468)
  ln(L1, W1a, stroke: lw)
  ln(W1a, E1, stroke: lw)
  ln(L2, W2a, stroke: lw)
  ln(W2a, E1, stroke: lw)
  circle(L1.at(0), L1.at(1), 10, fill: red, stroke: st(blk, 1.4pt))
  circle(L2.at(0), L2.at(1), 10, fill: red, stroke: st(blk, 1.4pt))
  circle(W1a.at(0), W1a.at(1), 10, fill: white, stroke: st(blk, 1.4pt))
  circle(W2a.at(0), W2a.at(1), 10, fill: white, stroke: st(blk, 1.4pt))
  circle(E1.at(0), E1.at(1), 12, fill: blue, stroke: st(blk, 1.4pt))
  txt(225, 532, "I 型奇异", size: 16pt)
  // ---- non-singular posture（中间下方）----
  let L3 = (590, 726)
  let L4 = (732, 726)
  let W1b = (554, 586)
  let W2b = (770, 586)
  let E2 = (660, 450)
  ground(438, 610, 726)
  ground(720, 900, 726)
  ln(L3, W1b, stroke: lw)
  ln(W1b, E2, stroke: lw)
  ln(L4, W2b, stroke: lw)
  ln(W2b, E2, stroke: lw)
  circle(L3.at(0), L3.at(1), 10, fill: red, stroke: st(blk, 1.4pt))
  circle(L4.at(0), L4.at(1), 10, fill: red, stroke: st(blk, 1.4pt))
  circle(W1b.at(0), W1b.at(1), 10, fill: white, stroke: st(blk, 1.4pt))
  circle(W2b.at(0), W2b.at(1), 10, fill: white, stroke: st(blk, 1.4pt))
  circle(E2.at(0), E2.at(1), 12, fill: blue, stroke: st(blk, 1.4pt))
  txt(670, 782, "非奇异位形", size: 16pt)
  // ---- Type-II singularity（右侧）----
  let L5 = (1038, 468)
  let L6 = (1182, 468)
  let W1c = (940, 360)
  let W2c = (1280, 360)
  let E3 = (1110, 358)
  ground(882, 1050, 468)
  ground(1145, 1358, 468)
  ln(L5, W1c, stroke: lw)
  ln(W1c, E3, stroke: lw)
  ln(E3, W2c, stroke: lw)
  ln(W2c, L6, stroke: lw)
  circle(L5.at(0), L5.at(1), 10, fill: red, stroke: st(blk, 1.4pt))
  circle(L6.at(0), L6.at(1), 10, fill: red, stroke: st(blk, 1.4pt))
  circle(W1c.at(0), W1c.at(1), 10, fill: white, stroke: st(blk, 1.4pt))
  circle(W2c.at(0), W2c.at(1), 10, fill: white, stroke: st(blk, 1.4pt))
  circle(E3.at(0), E3.at(1), 12, fill: blue, stroke: st(blk, 1.4pt))
  txt(1110, 532, "II 型奇异", size: 16pt)
})
