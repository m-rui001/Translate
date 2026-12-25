// 图 4.1  简单程序：输入（感知）→ 处理（思考）→ 输出（行动）
// 原图 1181×191
#import "_kit.typ": *
#fig(1181, 191, wcm: 14, h => {
  let (P, rect, txt, arr, ln) = (h.P, h.rect, h.txt, h.arr, h.ln)
  let f = 17pt
  // 圆角终端框（用椭圆近似胶囊）
  draw-oval(h, 8, 8, 302, 183)
  rect(444, 6, 742, 184, fill: white, stroke: st(ink, 1pt))
  draw-oval(h, 892, 8, 1174, 183)
  txt(155, 96, [输入], size: f)
  txt(155, 138, [（感知）], size: f)
  txt(593, 96, [处理], size: f)
  txt(593, 138, [（思考）], size: f)
  txt(1033, 96, [输出], size: f)
  txt(1033, 138, [（行动）], size: f)
  arr((304, 95), (441, 95), col: ink, t: 2pt, scale: 0.6)
  arr((745, 95), (889, 95), col: ink, t: 2pt, scale: 0.6)
})
