// 图 6.3  定义笛卡尔坐标系的单位向量
// 原图 472×470
#import "_kit.typ": *
#fig(472, 470, wcm: 8, h => {
  let (P, txt, arr) = (h.P, h.txt, h.arr)
  let red = rgb("#e02020")
  let blue = rgb("#1c4f9c")
  let o = (200, 278)
  // 坐标轴
  arr(o, (198, 118), col: ink, t: 1.8pt, scale: 0.5)
  arr(o, (330, 278), col: ink, t: 1.8pt, scale: 0.5)
  arr(o, (112, 386), col: ink, t: 1.8pt, scale: 0.5)
  txt(210, 100, [$Z$], size: 12pt)
  txt(336, 304, [$Y$], size: 12pt)
  txt(144, 380, [$X$], size: 12pt)
  // 单位向量 k（Z 向）
  arr((198, 86), (198, 16), col: ink, t: 2pt, scale: 0.5)
  txt(228, 28, [$arrow(k)$], size: 12pt)
  // 单位向量 j（Y 向）
  arr((368, 274), (450, 274), col: ink, t: 2pt, scale: 0.5)
  txt(432, 334, [$arrow(j)$], size: 12pt)
  // 单位向量 i（X 向）
  arr((132, 404), (44, 444), col: ink, t: 2pt, scale: 0.5)
  txt(152, 462, [$arrow(i)$], size: 12pt)
  // i × k（向左红箭头）
  arr((152, 232), (28, 232), col: red, t: 2.5pt, scale: 0.55)
  txt(12, 206, [$arrow(i) times arrow(k)$], size: 12pt, anchor: "west")
  // 指向 a 的蓝色箭头
  arr((288, 324), (350, 372), col: blue, t: 2.5pt, scale: 0.55)
  txt(288, 426, [$arrow(a)$], size: 12pt)
})
