#import "../_vec_common.typ": *
// 普鲁斯特《追忆似水年华》书名页卡片（米色底、双线边框、斜体衬线字）
#fig(1950, 1138, 12 / 1950, P => {
  draw.rect(P(0, 0), P(1950, 1138), fill: rgb("#fdf0dc"), stroke: none)
  draw.rect(P(30, 30), P(1920, 1108), fill: none, stroke: (paint: rgb("#6b4a2b"), thickness: 2.2pt))
  draw.rect(P(52, 52), P(1898, 1086), fill: none, stroke: (paint: rgb("#6b4a2b"), thickness: 1pt))
  let serif = ("Georgia", "Times New Roman")
  draw.content(P(300, 190), anchor: "center", text(font: serif, style: "italic", size: 21pt, fill: rgb("#3a2a1a"))[À la recherche])
  draw.content(P(430, 340), anchor: "center", text(font: serif, style: "italic", size: 21pt, fill: rgb("#3a2a1a"))[du temps perdu])
  draw.content(P(1050, 760), anchor: "center", text(font: serif, style: "italic", size: 17pt, fill: rgb("#b23a2a"))[Marcel Proust])
})
