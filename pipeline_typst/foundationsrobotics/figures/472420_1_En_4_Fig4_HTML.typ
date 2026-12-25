// 图 4.4  简单读取、处理、输出循环流程图
// 原图 472×1321
#import "_kit.typ": *
#fig(472, 1321, wcm: 6.2, h => {
  let (P, rect, circle, txt, pl, arr, ln) = (h.P, h.rect, h.circle, h.txt, h.pl, h.arr, h.ln)
  let sw = st(ink, 1.6pt)
  let fs = 9.5pt
  // Start 终端
  draw-oval(h, 98, 8, 440, 122, stroke: sw)
  txt(269, 65, [开始], size: fs)
  // 汇聚圆点
  circle(268, 236, 62, fill: white, stroke: sw)
  arr((268, 124), (268, 172), col: ink, t: 2pt, scale: 0.6)
  arr((268, 300), (268, 362), col: ink, t: 2pt, scale: 0.6)
  // Read input data 平行四边形
  pl(((130, 366), (460, 366), (404, 478), (74, 478)), stroke: sw, close: true, fill: white)
  txt(267, 408, [读取输入], size: fs)
  txt(267, 444, [数据], size: fs)
  arr((267, 480), (267, 548), col: ink, t: 2pt, scale: 0.6)
  // Process input data 矩形
  rect(98, 552, 440, 672, fill: white, stroke: sw)
  txt(269, 612, [处理输入数据], size: fs)
  arr((269, 674), (269, 740), col: ink, t: 2pt, scale: 0.6)
  // Output the processed data 平行四边形
  pl(((130, 744), (460, 744), (404, 866), (74, 866)), stroke: sw, close: true, fill: white)
  txt(267, 782, [输出], size: 9pt)
  txt(267, 816, [处理后的], size: 9pt)
  txt(267, 850, [数据], size: 9pt)
  arr((267, 868), (267, 920), col: ink, t: 2pt, scale: 0.6)
  // 判断菱形
  pl(((0, 1012), (268, 948), (472, 1012), (268, 1168)), stroke: sw, close: true, fill: white)
  txt(268, 1018, [用户退出？], size: fs)
  // 返回环线 F
  ln((0, 1012), (14, 1012), stroke: sw)
  ln((14, 1012), (14, 236), stroke: sw)
  arr((14, 236), (204, 236), col: ink, t: 2pt, scale: 0.6)
  txt(52, 1060, [F], size: 11pt)
  // T 分支
  arr((268, 1170), (268, 1238), col: ink, t: 2pt, scale: 0.6)
  txt(304, 1188, [T], size: 11pt)
  draw-oval(h, 98, 1240, 440, 1320, stroke: sw)
  txt(269, 1280, [结束], size: fs)
})
