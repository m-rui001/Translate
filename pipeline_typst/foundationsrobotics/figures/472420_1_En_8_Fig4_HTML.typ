// 图 8.4  简化机器人模型（全局 Y-X 与局部 V、phi 定义）
// 原图 591×601
#import "_kit.typ": *
#fig(591, 601, wcm: 8.5, h => {
  let (P, circle, txt, ln, arr, arc, pl, curve) = (h.P, h.circle, h.txt, h.ln, h.arr, h.arc, h.pl, h.curve)
  let redc = rgb("#e02020")
  // 局部坐标框架
  let o = (340, 250)
  arr(o, (334, 12), col: ink, t: 1.6pt, scale: 0.5)
  arr(o, (584, 250), col: ink, t: 1.6pt, scale: 0.5)
  txt(378, 46, [$V(t)$], size: 14pt)
  // 速度方向红色箭头
  arr(o, (488, 46), col: redc, t: 2pt, scale: 0.5)
  // 角速度红色弧形箭头（平滑曲线 + 箭头）
  curve(((342, 130), (410, 118), (470, 148), (486, 198)), stroke: st(redc, 5pt), mark: (end: "stealth", scale: 0.9, fill: redc))
  txt(512, 100, [$dot(phi)(t)$], size: 14pt)
  // phi 角弧
  arc(o.at(0), o.at(1), 82, -90, -44, stroke: st(ink, 1.4pt))
  txt(420, 198, [$phi$], size: 14pt)
  // 机器人三角形与 (x, y)
  let tri = ((340, 250), (236, 224), (286, 358))
  pl(tri, fill: white, stroke: st(ink, 1.8pt), close: true)
  txt(320, 388, [$(x, y)$], size: 14pt)
  // 全局坐标系
  let g = (86, 560)
  arr(g, (86, 386), col: ink, t: 1.6pt, scale: 0.5)
  arr(g, (356, 560), col: ink, t: 1.6pt, scale: 0.5)
  txt(72, 356, [$Y$], size: 14pt)
  txt(390, 560, [$X$], size: 14pt)
})
