// 图 2.12 蚀坑深宽比与腐蚀损失的关系（散点 + 拟合直线）
#set page(width: 12cm, height: 8.1cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 8pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(12, 8.1)
  let m = mapper(1.35, 1.15, 9.5, 6.1, (0, 32), (0, 0.5))
  axes(1.35, 1.15, 9.5, 6.1, xr: (0, 32), yr: (0, 0.5), xt: (0, 4, 8, 12, 16, 20, 24, 28, 32), yt: (0, 0.1, 0.2, 0.3, 0.4, 0.5),
       xl: [腐蚀损失（%）], yl: [深宽比 H/L], fs: 7.2pt, yl-pos: (0.5, 4.2))
  let pts = ((2.2, 0.34), (4.1, 0.37), (5.5, 0.35), (7.3, 0.39), (8.6, 0.36), (9.8, 0.37), (11.5, 0.40), (12.7, 0.37),
             (14.2, 0.36), (15.8, 0.38), (17.1, 0.35), (18.6, 0.39), (20.2, 0.37), (21.8, 0.38), (23.5, 0.36), (25.1, 0.40), (27.4, 0.39), (29.6, 0.38))
  marks(m, pts, col: ink, kind: "square", r: 0.055)
  curry(m, ((0, 0.385), (32, 0.365)), col: red, th: 1.0pt, dash: "dashed")
  line((7.4, 6.85), (8.0, 6.85), stroke: 0.9pt + red)
  lbl(8.1, 6.85, [线性拟合], anchor: "west", size: 7.4pt)
  sq(7.6, 6.5, s: 0.1, fill: ink)
  lbl(8.1, 6.5, [试验数据], anchor: "west", size: 7.4pt)
})
