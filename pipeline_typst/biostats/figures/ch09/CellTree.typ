#import "../_vec_common.typ": *
// CellTree：单细胞分化谱系示意图（PS → NP → HF → 4SG / 4SFG-）
#fig(1260, 602, 12 / 1260, P => {
  // 柔和的蓝/绿背景晕染（由多层半透明椭圆近似）
  draw.circle(P(420, 330), radius: 2.65cm, fill: rgb("#4ea3d8").transparentize(72%), stroke: none)
  draw.circle(P(300, 330), radius: 2.2cm, fill: rgb("#2e86c1").transparentize(78%), stroke: none)
  draw.circle(P(800, 140), radius: 1.55cm, fill: rgb("#3fa34d").transparentize(68%), stroke: none)
  draw.circle(P(760, 420), radius: 1.15cm, fill: rgb("#c9a0dc").transparentize(72%), stroke: none)

  // 五个节点圆
  let node(x, y, r, fill, label, sz: 9pt) = {
    draw.circle(P(x, y), radius: r * 1cm, fill: fill, stroke: none)
    t(P, x, y, label, size: sz, anchor: "center", fill: white)
  }
  node(92, 302, 0.78, rgb("#1f5fa8"), [PS])
  node(297, 302, 0.78, rgb("#4fa35a"), [NP])
  node(492, 302, 0.78, rgb("#e0a03a"), [HF])
  node(700, 175, 0.72, rgb("#c0392b"), [4SG])
  node(700, 518, 0.72, rgb("#8e6bb0"), [4SFG\(^-\)], sz: 7pt)

  // 分化箭头（黑色粗箭头）
  arrow(P, 150, 302, 232, 302, sw: 2.0pt, hs: 18)
  arrow(P, 356, 302, 432, 302, sw: 2.0pt, hs: 18)
  arrow(P, 528, 262, 648, 188, sw: 2.0pt, hs: 18)
  arrow(P, 528, 344, 648, 496, sw: 2.0pt, hs: 18)
})
