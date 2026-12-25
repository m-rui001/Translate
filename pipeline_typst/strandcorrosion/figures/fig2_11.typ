// 图 2.11 蚀坑最大宽度与腐蚀损失的关系（散点 + 拟合直线）
#set page(width: 12cm, height: 8.1cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 8pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(12, 8.1)
  let m = mapper(1.35, 1.15, 9.5, 6.1, (0, 32), (0, 8))
  axes(1.35, 1.15, 9.5, 6.1, xr: (0, 32), yr: (0, 8), xt: (0, 4, 8, 12, 16, 20, 24, 28, 32), yt: (0, 1, 2, 3, 4, 5, 6, 7, 8),
       xl: [腐蚀损失（%）], yl: [最大宽度（mm）], fs: 7.2pt, yl-pos: (0.5, 4.2))
  let pts = ((2.2, 1.15), (4.1, 1.42), (5.5, 1.68), (7.3, 2.05), (8.6, 1.92), (9.8, 2.45), (11.5, 2.32), (12.7, 2.88),
             (14.2, 2.75), (15.8, 3.35), (17.1, 3.05), (18.6, 3.72), (20.2, 3.55), (21.8, 4.08), (23.5, 3.88), (25.1, 4.42), (27.4, 4.35), (29.6, 4.92))
  marks(m, pts, col: ink, kind: "square", r: 0.055)
  curry(m, ((0, 0.85), (32, 5.25)), col: red, th: 1.0pt, dash: "dashed")
  line((7.4, 6.85), (8.0, 6.85), stroke: 0.9pt + red)
  lbl(8.1, 6.85, [线性拟合], anchor: "west", size: 7.4pt)
  sq(7.6, 6.5, s: 0.1, fill: ink)
  lbl(8.1, 6.5, [试验数据], anchor: "west", size: 7.4pt)
})
