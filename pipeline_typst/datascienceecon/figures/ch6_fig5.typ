// 图 6.5 欧元区主权债券的净名义敞口
// （a）国家层面聚合；（b）单个实体层面。原图 1200×766。
// 两根面板均为堆叠柱：左面板 IT/FR/ES/DE/PT/IE/NL/GR 从小到大排序；
// 颜色表示交易对手国家（G16 Country）。每根柱的分段按原图逐列量取。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1200
#let H = 766
#let wcm = 14.4
#let u = wcm / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let ink = luma(40)
#let grid = luma(238)

#let cols = (
  CH: rgb("#037819"), DE: rgb("#3a43a3"), FR: rgb("#f6b01c"), GB: rgb("#ea4d22"),
  IE: rgb("#9aa0d0"), IT: rgb("#5d5d5d"), SE: rgb("#713dab"), US: rgb("#62b908"),
)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

// 每个柱的各色段（颜色键，y_top，y_bottom；原图像素）
#let left-0 = (("CH", 67, 67), ("GB", 70, 339), ("IT", 341, 341), ("IE", 342, 353), ("IT", 354, 354), ("IT", 356, 360), ("US", 363, 451), ("FR", 455, 615), ("DE", 618, 630), ("IT", 632, 632))
#let left-1 = (("IT", 266, 266), ("FR", 268, 278), ("GB", 281, 420), ("US", 423, 451), ("IT", 454, 477), ("DE", 480, 491))
#let left-2 = (("US", 429, 451), ("GB", 454, 461), ("FR", 464, 473), ("DE", 476, 482), ("IT", 484, 484))
#let left-3 = (("DE", 355, 356), ("GB", 359, 404), ("US", 407, 451), ("FR", 456, 473))
#let left-4 = (("GB", 347, 451), ("US", 455, 456), ("FR", 459, 491), ("DE", 494, 496), ("IT", 499, 499))
#let left-5 = (("GB", 411, 451), ("FR", 455, 464))
#let left-6 = (("GB", 411, 445), ("US", 448, 451), ("FR", 455, 457), ("DE", 460, 466), ("IE", 468, 468))
#let left-7 = (("DE", 445, 445), ("GB", 451, 451), ("IE", 456, 456))
#let right-0 = (("GB", 72, 174), ("GB", 177, 289), ("GB", 292, 293), ("IE", 299, 304), ("IT", 307, 309), ("US", 313, 383), ("US", 386, 398), ("US", 401, 412), ("US", 417, 451), ("US", 454, 455), ("GB", 462, 508), ("GB", 512, 515), ("FR", 519, 584), ("FR", 588, 616), ("DE", 620, 624), ("DE", 627, 630), ("IT", 633, 633))
#let right-1 = (("FR", 248, 249), ("FR", 253, 253), ("GB", 256, 327), ("GB", 330, 361), ("GB", 364, 367), ("GB", 370, 374), ("GB", 377, 378), ("US", 380, 397), ("US", 400, 407), ("US", 410, 410), ("US", 416, 421), ("US", 424, 427), ("IT", 430, 443), ("GB", 446, 479), ("DE", 482, 488), ("IT", 494, 494))
#let right-2 = (("IT", 342, 342), ("GB", 349, 373), ("GB", 376, 383), ("GB", 386, 387), ("US", 391, 411), ("US", 417, 418), ("GB", 425, 434), ("GB", 437, 445), ("GB", 448, 464), ("GB", 469, 469), ("FR", 472, 473), ("FR", 476, 477), ("DE", 480, 484), ("IT", 488, 488))
#let right-3 = (("GB", 340, 369), ("US", 377, 387), ("US", 391, 398), ("US", 401, 405), ("US", 408, 409), ("US", 416, 421), ("GB", 425, 428), ("FR", 432, 441))
#let right-4 = (("IT", 338, 338), ("GB", 342, 382), ("GB", 385, 401), ("GB", 404, 407), ("GB", 420, 421), ("FR", 425, 444), ("DE", 447, 447))
#let right-5 = (("GB", 378, 407), ("US", 416, 416), ("FR", 425, 431), ("IT", 434, 434))
#let right-6 = (("GB", 387, 395), ("GB", 398, 401), ("US", 411, 411), ("FR", 417, 418), ("DE", 421, 423), ("IT", 426, 426))
#let right-7 = (("DE", 403, 403), ("GB", 408, 409), ("GB", 418, 418), ("IT", 423, 423))
#let lefts = (left-0, left-1, left-2, left-3, left-4, left-5, left-6, left-7)
#let rights = (right-0, right-1, right-2, right-3, right-4, right-5, right-6, right-7)
#let lx = (125.5, 187.5, 250.5, 312.5, 375.5, 437.5, 500.5, 562.5)
#let rx = (725, 787.5, 851, 913.5, 977, 1039.5, 1103, 1164.5)
#let cats = ("IT", "FR", "ES", "DE", "PT", "IE", "NL", "GR")

#let draw-bars(xs, data) = {
  for (i, segs) in data.enumerate() {
    let cx = xs.at(i)
    for (k, yt, yb) in segs {
      draw.rect(P(cx - 17, yt), P(cx + 17, yb + 1), fill: cols.at(k), stroke: 0.12pt + ink)
    }
  }
}

#canvas({
  draw.rect(P(0, H), P(W, 0), fill: white, stroke: none)

  // 左面板水平网格（9B…-4B，每 1B 一条）与右侧标签
  let ly-labs = ("9B", "8B", "7B", "6B", "5B", "4B", "3B", "2B", "1B", "0B", "−1B", "−2B", "−3B", "−4B")
  for (k, lab) in ly-labs.enumerate() {
    let yy = 63.5 + k * 43.3
    draw.line(P(94.5, yy), P(565, yy), stroke: 1pt + grid)
    draw.content(P(82, yy), text(size: 10.5pt)[#lab], anchor: "east")
  }
  // 右面板水平网格（12B…-8B，每 2B 一条）
  let ry-labs = ("12B", "10B", "8B", "6B", "4B", "2B", "0B", "−2B", "−4B", "−6B", "−8B")
  for (k, lab) in ry-labs.enumerate() {
    let yy = 89.5 + k * 54.1
    draw.line(P(693, yy), P(1180, yy), stroke: 1pt + grid)
    draw.content(P(681, yy), text(size: 10.5pt)[#lab], anchor: "east")
  }
  // 轴线
  draw.line(P(94.5, 45), P(94.5, 660), stroke: 1pt + grid)
  draw.line(P(693, 45), P(693, 660), stroke: 1pt + grid)
  draw.line(P(94.5, 659.5), P(565, 659.5), stroke: 1pt + grid)
  draw.line(P(693, 659.5), P(1180, 659.5), stroke: 1pt + grid)

  // 堆叠柱
  draw-bars(lx, lefts)
  draw-bars(rx, rights)

  // 类别标签
  for (i, c) in cats.enumerate() {
    draw.content(P(lx.at(i), 680), text(size: 11.5pt)[#c], anchor: "center")
    draw.content(P(rx.at(i), 680), text(size: 11.5pt)[#c], anchor: "center")
  }

  // 面板标题与 y 轴标题
  draw.content(P(8, 14), text(size: 10pt)[净名义额—G16 国家层面汇总], anchor: "west")
  draw.content(P(599, 14), text(size: 10pt)[净名义额—G16 单一层面], anchor: "west")
  draw.content(P(25, 350), text(size: 11pt, weight: "bold", rotate(-90deg, reflow: true)[净名义额 [€ bn]]), anchor: "center")
  draw.content(P(626, 350), text(size: 11pt, weight: "bold", rotate(-90deg, reflow: true)[净名义额 [€ bn]]), anchor: "center")

  // 底部图例
  draw.content(P(0, 724), text(size: 11pt, weight: "bold")[G16 国家], anchor: "west")
  let legend = (
    (11, "CH"), (133, "DE"), (255, "FR"), (377, "GB"),
    (499, "IE"), (621, "IT"), (743, "SE"), (865, "US"),
  )
  for (lx0, key) in legend {
    draw.rect(P(lx0, 746), P(lx0 + 14, 760), fill: cols.at(key), stroke: none)
    draw.content(P(lx0 + 25, 753), text(size: 10.5pt)[#key], anchor: "west")
  }
})
