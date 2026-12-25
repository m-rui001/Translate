// =====================================================================
// 图 42.9  带边界的共享内存（GPU 共享内存 tile 与 ghost 层）
// 原图：pipeline_typst/parallelprogramming/figures/gpusmooth1.png（1093×666 px）
// 灰色外框为 nsize+2 × msize+2；绿色为 nsize × msize 计算域；
// 两个半透明红色块是 bsize+2 的共享内存 tile（内部紫色为 bsize 有效区）。
// =====================================================================
#import "../figkit.typ": *

#let W = 15
#let u = W / 1093
#let H = 666 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1093, 666), fill: white, stroke: none)

  // 外框（含 ghost）与绿色计算域
  rc(P(34, 74), P(908, 570), fill: rgb("#d9d9d9"), stroke: 1.2pt + rgb("#555555"))
  rc(P(68, 102), P(878, 532), fill: rgb("#d5e8d4"), stroke: 1.2pt + rgb("#82b366"))

  // 两个共享内存 tile（半透明红 = tile 含 ghost；紫色 = 有效 bsize 区）
  rc(P(34, 75), P(285, 224), fill: rgb("#f4cccc").transparentize(25%), stroke: 1.1pt + rgb("#c97b7b"))
  rc(P(70, 102), P(248, 190), fill: rgb("#d9c7e8").transparentize(15%), stroke: 1pt + rgb("#8e6aa8"))
  rc(P(222, 166), P(470, 318), fill: rgb("#f4cccc").transparentize(25%), stroke: 1.1pt + rgb("#c97b7b"))
  rc(P(250, 192), P(438, 288), fill: rgb("#d9c7e8").transparentize(15%), stroke: 1pt + rgb("#8e6aa8"))

  // 顶部：tile 宽度 bsize 与偏移箭头
  ln(P(70, 44), P(248, 44), thick: 1pt)
  ln(P(70, 36), P(70, 52), thick: 1pt)
  ln(P(248, 36), P(248, 52), thick: 1pt)
  tx(P(140, 62), "bsize", size: 9.5pt)
  tx(P(430, 20), "x + (nsize+2) + 1", size: 9.5pt)
  ln(P(330, 36), P(72, 100), thick: 1.3pt, arrow: true, scale: 0.75)

  // tile 含 ghost 的宽度 bsize + 2
  ln(P(34, 262), P(285, 262), thick: 1pt)
  ln(P(34, 254), P(34, 270), thick: 1pt)
  tx(P(160, 280), "bsize + 2", size: 9.5pt)

  // 右侧垂直尺寸 msize / msize + 2
  ln(P(968, 102), P(968, 530), thick: 1pt)
  ln(P(958, 102), P(978, 102), thick: 1pt)
  ln(P(958, 530), P(978, 530), thick: 1pt)
  tx(P(950, 316), "msize", size: 9.5pt, anchor: "east")
  ln(P(1048, 74), P(1048, 570), thick: 1pt)
  ln(P(1038, 74), P(1058, 74), thick: 1pt)
  ln(P(1038, 570), P(1058, 570), thick: 1pt)
  tx(P(1040, 316), "msize + 2", size: 9.5pt, anchor: "east")

  // 底部 nsize
  ln(P(68, 630), P(878, 630), thick: 1pt)
  ln(P(68, 620), P(68, 640), thick: 1pt)
  ln(P(878, 620), P(878, 640), thick: 1pt)
  tx(P(473, 650), "nsize", size: 9.5pt)
})
