// =====================================================================
// 图 6.6 —— 十字形核的 focal/kernel 运算示意（CeTZ 手工重绘）
// 原图：pipeline_typst/spatialdatascience/figures/fig_6_6.png（1672×591 px）
//
// 左：3 个叠放的 6×7 栅格切片（顶层显示原始像元值）；
// 中：apply_kernel() 箭头与 5 单元十字形核（每格权重 0.2）；
// 右：3 个叠放的 6×7 栅格切片（顶层显示卷积后的加权平均结果）。
// 粗黑线框标出参与计算的十字形 5 个像元。像元颜色按原图取样。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：原图 1672×591，宽 18 cm
#let u = 18 / 1672
#set page(width: 18cm, height: 591 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 栅格尺寸（6 列 × 7 行，共 42 个像元）
#let GW = 345
#let GH = 402
#let cw = GW / 6
#let ch = GH / 7

// 各层像元颜色（原图取样；被遮挡单元沿用同位置取样近似）
#let col-lback = (
  (rgb("#c9e6ed"), rgb("#eef7f9"), rgb("#3eb0c5"), rgb("#c9e6ed"), rgb("#dff0f4"), rgb("#acd9e4"),),
  (rgb("#9bd2de"), rgb("#acd9e4"), rgb("#f5fafc"), rgb("#3eb0c5"), rgb("#4ebacc"), rgb("#d4ebf1"),),
  (rgb("#c1c2d3"), rgb("#bfd2de"), rgb("#9bcad9"), rgb("#97cad9"), rgb("#87c3d3"), rgb("#eef7f9"),),
  (rgb("#bbdfe8"), rgb("#acd9e4"), rgb("#acd9e4"), rgb("#9bc2c5"), rgb("#9bc6cc"), rgb("#dff0f4"),),
  (rgb("#3eb0c5"), rgb("#4ebacc"), rgb("#acd9e4"), rgb("#acbfcc"), rgb("#b7d9e4"), rgb("#c9e6ed"),),
  (rgb("#3eb0c5"), rgb("#3eb0c5"), rgb("#d4ebf1"), rgb("#acd2de"), rgb("#acd9e4"), rgb("#eef7f9"),),
  (rgb("#3eb0c5"), rgb("#4ebacc"), rgb("#bbdfe8"), rgb("#acd2de"), rgb("#bbd2de"), rgb("#c9e6ed"),),
)
#let col-lmid = (
  (rgb("#3eb0c5"), rgb("#dff0f4"), rgb("#3fa6be"), rgb("#9bd2de"), rgb("#87cad9"), rgb("#87cad9"),),
  (rgb("#87cad9"), rgb("#6ec2d3"), rgb("#c9e6ed"), rgb("#acd9e4"), rgb("#acd9e4"), rgb("#9bd2de"),),
  (rgb("#d6e6ec"), rgb("#bbdfe8"), rgb("#aebfcc"), rgb("#acd9e4"), rgb("#6cb0c5"), rgb("#acd9e4"),),
  (rgb("#4ebac5"), rgb("#9dbbc5"), rgb("#3eb0c5"), rgb("#acbfcc"), rgb("#74bacc"), rgb("#acd9e4"),),
  (rgb("#50b0c5"), rgb("#6ebbc5"), rgb("#3eb0c5"), rgb("#bbbfcc"), rgb("#bbdfe8"), rgb("#9bd2de"),),
  (rgb("#3eb0c5"), rgb("#4ebac5"), rgb("#4ebacc"), rgb("#bbdfe8"), rgb("#acd9e4"), rgb("#9bd2de"),),
  (rgb("#6eb8c5"), rgb("#6ebfcc"), rgb("#bfd9e4"), rgb("#c9e6ed"), rgb("#c9e6ed"), rgb("#c9e6ed"),),
)
#let col-lfront = (
  (rgb("#6ec2d3"), rgb("#dff0f4"), rgb("#3fa6be"), rgb("#bbdfe8"), rgb("#acd9e4"), rgb("#acd9e4"),),
  (rgb("#87cad9"), rgb("#4ebacc"), rgb("#c9e6ed"), rgb("#3eb0c5"), rgb("#4ebacc"), rgb("#acd9e4"),),
  (rgb("#6ec2d3"), rgb("#3eb0c5"), rgb("#3fa6be"), rgb("#3eb0c5"), rgb("#3eb0c5"), rgb("#d4ebf1"),),
  (rgb("#3fa6be"), rgb("#3fa6be"), rgb("#6ec2d3"), rgb("#3eb0c5"), rgb("#4ebacc"), rgb("#bbdfe8"),),
  (rgb("#3fa6be"), rgb("#3eb0c5"), rgb("#3eb0c5"), rgb("#4ebacc"), rgb("#c9e6ed"), rgb("#bbdfe8"),),
  (rgb("#3fa6be"), rgb("#3fa6be"), rgb("#6ec2d3"), rgb("#acd9e4"), rgb("#c9e6ed"), rgb("#c9e6ed"),),
  (rgb("#3eb0c5"), rgb("#4ebacc"), rgb("#6ec2d3"), rgb("#d4ebf1"), rgb("#d4ebf1"), rgb("#c9e6ed"),),
)
#let col-rback = (
  (rgb("#87cad9"), rgb("#9bd2de"), rgb("#acd9e4"), rgb("#87cad9"), rgb("#9bd2de"), rgb("#87cad9"),),
  (rgb("#87cad9"), rgb("#c9e6ed"), rgb("#87cad9"), rgb("#acd9e4"), rgb("#9bd2de"), rgb("#acd9e4"),),
  (rgb("#87bfcc"), rgb("#87bdcc"), rgb("#4ebac5"), rgb("#4ebacc"), rgb("#99c7d3"), rgb("#acd9e4"),),
  (rgb("#4ebacc"), rgb("#87cad9"), rgb("#6ec2d3"), rgb("#4ebacc"), rgb("#aaccda"), rgb("#acd9e4"),),
  (rgb("#87cad9"), rgb("#6ec2d3"), rgb("#87cad9"), rgb("#6ec2d3"), rgb("#b9cfdc"), rgb("#c9e6ed"),),
  (rgb("#3eb0c5"), rgb("#6ec2d3"), rgb("#87cad9"), rgb("#87c2d3"), rgb("#cddbe5"), rgb("#bbdfe8"),),
  (rgb("#4ebacc"), rgb("#87cad9"), rgb("#87cad9"), rgb("#94cad9"), rgb("#c3d6e1"), rgb("#acd9e4"),),
)
#let col-rmid = (
  (rgb("#4ebacc"), rgb("#4ebacc"), rgb("#87cad9"), rgb("#3eb0c5"), rgb("#4ebacc"), rgb("#4ebacc"),),
  (rgb("#3eb0c5"), rgb("#9bd2de"), rgb("#4ebacc"), rgb("#4ebacc"), rgb("#4ebacc"), rgb("#4ebacc"),),
  (rgb("#87c2d3"), rgb("#87bdcc"), rgb("#87c2ce"), rgb("#87c2d3"), rgb("#3eb0c5"), rgb("#6ec2d3"),),
  (rgb("#4ebacc"), rgb("#4ebacc"), rgb("#6ec2d3"), rgb("#87c2d3"), rgb("#6ec2d3"), rgb("#6ec2d3"),),
  (rgb("#3eb0c5"), rgb("#4ebac5"), rgb("#6ebfcc"), rgb("#87cad9"), rgb("#87cad9"), rgb("#87cad9"),),
  (rgb("#3eb0c5"), rgb("#4ebacc"), rgb("#87c2d3"), rgb("#accad9"), rgb("#acd9e4"), rgb("#87cad9"),),
  (rgb("#6ebac5"), rgb("#6ec2d3"), rgb("#acd9e4"), rgb("#b1d9e4"), rgb("#9bd2de"), rgb("#6ec2d3"),),
)
#let col-rfront = (
  (rgb("#6ec2d3"), rgb("#6ec2d3"), rgb("#87cad9"), rgb("#4ebacc"), rgb("#87cad9"), rgb("#6ec2d3"),),
  (rgb("#4ebacc"), rgb("#9bd2de"), rgb("#4ebacc"), rgb("#87cad9"), rgb("#6ec2d3"), rgb("#87cad9"),),
  (rgb("#3eb0c5"), rgb("#3eb0c5"), rgb("#4ebacc"), rgb("#3eb0c5"), rgb("#6ec2d3"), rgb("#87cad9"),),
  (rgb("#3fa6be"), rgb("#3eb0c5"), rgb("#3eb0c5"), rgb("#4ebacc"), rgb("#87cad9"), rgb("#87cad9"),),
  (rgb("#3fa6be"), rgb("#3fa6be"), rgb("#4ebacc"), rgb("#6ec2d3"), rgb("#acd9e4"), rgb("#acd9e4"),),
  (rgb("#3fa6be"), rgb("#3eb0c5"), rgb("#6ec2d3"), rgb("#acd9e4"), rgb("#c9e6ed"), rgb("#acd9e4"),),
  (rgb("#3fa6be"), rgb("#3eb0c5"), rgb("#6ec2d3"), rgb("#9bd2de"), rgb("#acd9e4"), rgb("#87cad9"),),
)

// 像元数值（顶层）
#let vals-l = (
  ("296", "642", "138", "465", "440", "434",),
  ("317", "229", "508", "178", "236", "445",),
  ("282", "175", "103", "156", "172", "564",),
  ("113", "147", "299", "154", "226", "459",),
  ("123", "168", "172", "249", "518", "496",),
  ("142", "140", "274", "404", "543", "536",),
  ("184", "222", "295", "568", "572", "529",),
)
#let vals-r = (
  ("251", "261", "350", "244", "315", "264",),
  ("225", "374", "231", "308", "294", "336",),
  ("177", "187", "248", "152", "270", "328",),
  ("133", "180", "175", "216", "305", "349",),
  ("109", "150", "232", "299", "406", "402",),
  ("118", "189", "257", "407", "514", "421",),
  ("110", "168", "272", "368", "442", "327",),
)

// 十字形外轮廓（单元边界坐标 (col, row)）：上格、中三格、下格
#let cross-poly = ((2, 1), (3, 1), (3, 2), (4, 2), (4, 3), (3, 3), (3, 4), (2, 4), (2, 3), (1, 3), (1, 2), (2, 2))

// 绘制一个栅格面板：左上角 (x0, y0)，颜色矩阵 cols，数值矩阵 vals（none 则不写数字）
#let pgrid(x0, y0, cols, vals, show-cross: true) = {
  for r in range(0, 7) {
    for c in range(0, 6) {
      draw.rect(P(x0 + c * cw, y0 + r * ch), P(x0 + (c + 1) * cw, y0 + (r + 1) * ch),
        fill: cols.at(r).at(c), stroke: 0.45pt + rgb("#9db4bb"))
    }
  }
  // 外框
  draw.rect(P(x0, y0), P(x0 + GW, y0 + GH), fill: none, stroke: 2.2pt + black)
  // 数值
  if vals != none {
    for r in range(0, 7) {
      for c in range(0, 6) {
        draw.content(P(x0 + (c + 0.5) * cw, y0 + (r + 0.5) * ch),
          text(size: 8.3pt, vals.at(r).at(c)))
      }
    }
  }
  // 十字形像元粗黑框
  if show-cross {
    let pts = cross-poly.map(q => P(x0 + q.at(0) * cw, y0 + q.at(1) * ch))
    draw.line(..pts, close: true, stroke: 2.4pt + black)
  }
}

#context canvas({
  import draw: *
  rect(P(0, 0), P(1672, 591), fill: white, stroke: none)

  // 1. 左侧输入层叠（后层 <- 中层 <- 前层，前层覆盖）
  pgrid(179, 9, col-lback, none, show-cross: false)
  pgrid(94, 94, col-lmid, none, show-cross: false)
  pgrid(9, 180, col-lfront, vals-l)

  // 2. 中部箭头与十字形核
  draw.line(P(634, 295), P(992, 295), stroke: 2.3pt + black, mark: (end: "stealth", scale: 1.1))
  draw.content(P(760, 323), text(size: 11.5pt, "apply_kernel()"))
  // 核：3×3 单元中 5 个十字形单元，边长 59 px
  let kx = 736
  let ky = 350
  let ks = 59
  let kcells = ((0, 1), (1, 0), (1, 1), (1, 2), (2, 1))
  for kc in kcells {
    draw.rect(P(kx + kc.at(1) * ks, ky + kc.at(0) * ks), P(kx + (kc.at(1) + 1) * ks, ky + (kc.at(0) + 1) * ks),
      fill: white, stroke: none)
    draw.content(P(kx + (kc.at(1) + 0.5) * ks, ky + (kc.at(0) + 0.5) * ks), text(size: 9pt, "0.2"))
  }
  let kpoly = ((1, 0), (2, 0), (2, 1), (3, 1), (3, 2), (2, 2), (2, 3), (1, 3), (1, 2), (0, 2), (0, 1), (1, 1))
  let kpts = kpoly.map(q => P(kx + q.at(0) * ks, ky + q.at(1) * ks))
  draw.line(..kpts, close: true, stroke: 2.4pt + black)

  // 3. 右侧输出层叠
  pgrid(1317, 9, col-rback, none, show-cross: false)
  pgrid(1232, 94, col-rmid, none, show-cross: false)
  pgrid(1147, 180, col-rfront, vals-r)
})
