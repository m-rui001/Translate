// 图 11.26 常用铁氧体磁环/夹扣磁芯（矢量示意近似照片）
#import "./_kit.typ": *
#fig(816, 206, 13.5, u => {
  let dark = rgb("#4a4a4a")
  let mid = rgb("#7a7a7a")
  let light = rgb("#d8d8d8")
  // 左侧双孔磁珠（黑色）
  pl(u, ((32, 120), (40, 98), (78, 92), (92, 110), (84, 136), (46, 142)), close: true, fill: dark, stroke: 0.5pt + ink)
  circ(u, 52, 116, 7, fill: rgb("#222222"), stroke: 0.4pt + ink)
  circ(u, 72, 112, 7, fill: rgb("#222222"), stroke: 0.4pt + ink)
  // 白色卡扣磁芯
  pl(u, ((120, 96), (140, 82), (162, 92), (158, 122), (136, 130), (120, 118)), close: true, fill: light, stroke: 0.5pt + mid)
  circ(u, 140, 106, 9, fill: rgb("#7a7a7a"), stroke: 0.4pt + mid)
  pl(u, ((112, 142), (132, 132), (152, 148), (146, 172), (124, 176), (108, 160)), close: true, fill: light, stroke: 0.5pt + mid)
  circ(u, 130, 154, 8, fill: rgb("#5a5a5a"), stroke: 0.4pt + mid)
  // 中间长条形扣式磁环（黑色）
  pl(u, ((190, 110), (230, 96), (420, 100), (428, 126), (386, 150), (200, 140)), close: true, fill: rgb("#3a3a3a"), stroke: 0.5pt + ink)
  pl(u, ((204, 118), (238, 106), (410, 108), (416, 124), (382, 140), (212, 134)), close: true, fill: rgb("#555555"), stroke: 0.4pt + ink)
  // 小夹扣
  pl(u, ((268, 166), (300, 152), (336, 170), (330, 196), (294, 202), (266, 188)), close: true, fill: dark, stroke: 0.5pt + ink)
  circ(u, 298, 178, 12, fill: rgb("#e8e8e8"), stroke: 0.4pt + mid)
  pl(u, ((340, 168), (374, 152), (408, 172), (402, 198), (366, 204), (340, 190)), close: true, fill: light, stroke: 0.5pt + mid)
  circ(u, 372, 180, 14, fill: rgb("#3a3a3a"), stroke: 0.4pt + ink)
  // 白色圆柱夹扣
  circ(u, 468, 132, 28, fill: rgb("#e4e4e4"), stroke: 0.5pt + mid)
  circ(u, 468, 132, 12, fill: rgb("#666666"), stroke: 0.4pt + mid)
  rect(u, 456, 96, 480, 110, fill: rgb("#d0d0d0"), stroke: 0.4pt + mid)
  // 白色方形磁芯
  rect(u, 530, 100, 590, 156, fill: rgb("#e6e6e6"), stroke: 0.5pt + mid)
  rect(u, 548, 116, 572, 138, fill: rgb("#555555"), stroke: 0.4pt + mid)
  // 右下方黑白夹扣
  circ(u, 640, 140, 24, fill: rgb("#dcdcdc"), stroke: 0.5pt + mid)
  circ(u, 640, 132, 12, fill: rgb("#4a4a4a"), stroke: 0.4pt + ink)
  pl(u, ((650, 150), (686, 142), (700, 170), (676, 190), (648, 184)), close: true, fill: dark, stroke: 0.5pt + ink)
  circ(u, 674, 168, 10, fill: rgb("#222222"), stroke: 0.4pt + ink)
  // 白色卡扣（中上）
  pl(u, ((500, 80), (540, 70), (556, 92), (526, 108), (498, 100)), close: true, fill: light, stroke: 0.5pt + mid)
  circ(u, 526, 88, 9, fill: rgb("#666666"), stroke: 0.4pt + mid)
})
