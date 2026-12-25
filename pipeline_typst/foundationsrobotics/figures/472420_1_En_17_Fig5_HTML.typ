// 图 17.5  将有符号 16 位整数拆分为两个无符号 8 位整数
// 原图 1358×338
#import "_kit.typ": *
#fig(1358, 338, wcm: 14, h => {
  let (P, rect, txt, ln, pl, arr) = (h.P, h.rect, h.txt, h.ln, h.pl, h.arr)
  let blk = rgb("#111111")
  let lw = st(blk, 2.2pt)
  // 输入菱形
  pl(((138, 2), (275, 162), (138, 322), (0, 162)), fill: white, stroke: lw, close: true)
  txt(138, 140, "输入", size: 30pt, weight: "bold")
  txt(138, 182, "1058", size: 30pt)
  // 16 位二进制平行四边形
  arr((275, 160), (396, 160), col: blk, t: 2.2pt, scale: 0.6)
  pl(((424, 106), (704, 106), (666, 220), (386, 220)), fill: white, stroke: lw, close: true)
  txt(546, 163, "000001000100010", size: 27pt, font: "Consolas")
  // 分叉线
  ln((704, 160), (738, 160), stroke: lw)
  ln((738, 58), (738, 284), stroke: lw)
  arr((738, 62), (792, 62), col: blk, t: 2.2pt, scale: 0.55)
  arr((738, 276), (792, 276), col: blk, t: 2.2pt, scale: 0.55)
  // Upper 平行四边形
  pl(((780, 2), (966, 2), (930, 128), (744, 128)), fill: white, stroke: lw, close: true)
  txt(856, 30, "上", size: 30pt, weight: "bold")
  txt(856, 78, "00000100", size: 27pt, font: "Consolas")
  // Lower 平行四边形
  pl(((744, 250), (930, 250), (966, 376), (780, 376)), fill: white, stroke: lw, close: true)
  txt(856, 272, "下", size: 30pt, weight: "bold")
  txt(856, 322, "00100010", size: 27pt, font: "Consolas")
  // 到 Output 的折线箭头
  pl(((960, 90), (1190, 90), (1190, 110)), stroke: lw)
  arr((1190, 104), (1190, 112), col: blk, t: 2.2pt, scale: 0.55)
  pl(((930, 300), (1190, 300), (1190, 282)), stroke: lw)
  arr((1190, 288), (1190, 280), col: blk, t: 2.2pt, scale: 0.55)
  // 输出框
  rect(1020, 112, 1318, 282, fill: white, stroke: lw)
  ln((1060, 112), (1060, 282), stroke: lw)
  ln((1278, 112), (1278, 282), stroke: lw)
  txt(1169, 152, "输出", size: 30pt, weight: "bold")
  txt(1169, 206, "高字节：4", size: 30pt)
  txt(1169, 254, "低字节：34", size: 30pt)
})
