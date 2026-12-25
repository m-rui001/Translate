// =====================================================================
// 图 6.7 —— reduce 操作：时间 / 波段 / 空间归约（CeTZ 手工重绘）
// 原图：pipeline_typst/spatialdatascience/figures/fig_6_7.png（1736×1622 px）
//
// 顶部：3 个时间 × 4 个波段（blue/green/red/nir）的 6×7 栅格切片。
// 三条粗箭头分别表示 按时间归约 / 按波段归约 / 按空间归约。
// 下部三组结果：
//   左：按时间归约 → 仅剩 1 个时间层的 4 个波段栅格；
//   中：按波段归约 → 3 个时间层的灰度栅格；
//   右：按空间归约 → 3×4 个像元汇总数值（40,61,…）。
// 原图还用红笔划掉了被移除的维度标签（time、bands、y、x）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：原图 1736×1622，宽 18 cm
#let u = 18 / 1736
#set page(width: 18cm, height: 1622 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 栅格尺寸（6 列 × 7 行）
#let GW = 94
#let GH = 108
#let cw = GW / 6
#let ch = GH / 7

// 数据颜色矩阵（按原图取样）
#let top-data = (
  (
  (
  (rgb("#87cad9"), rgb("#bbdfe8"), rgb("#409cb6"), rgb("#87cad9"), rgb("#9bd2de"), rgb("#6ec2d3"),),
  (rgb("#4ebacc"), rgb("#6ec2d3"), rgb("#bbdfe8"), rgb("#409cb6"), rgb("#3fa6be"), rgb("#9bd2de"),),
  (rgb("#3eb0c5"), rgb("#4ebacc"), rgb("#4091ad"), rgb("#3eb0c5"), rgb("#3fa6be"), rgb("#bbdfe8"),),
  (rgb("#4091ad"), rgb("#3fa6be"), rgb("#3eb0c5"), rgb("#4091ad"), rgb("#3fa6be"), rgb("#acd9e4"),),
  (rgb("#409cb6"), rgb("#3fa6be"), rgb("#409cb6"), rgb("#3eb0c5"), rgb("#bbdfe8"), rgb("#87cad9"),),
  (rgb("#4091ad"), rgb("#4091ad"), rgb("#3fa6be"), rgb("#4ebacc"), rgb("#9bd2de"), rgb("#bbdfe8"),),
  (rgb("#3fa6be"), rgb("#6ec2d3"), rgb("#6ec2d3"), rgb("#bbdfe8"), rgb("#bbdfe8"), rgb("#87cad9"),),
),
  (
  (rgb("#86c493"), rgb("#b5dabc"), rgb("#5db271"), rgb("#86c493"), rgb("#73bb82"), rgb("#5db271"),),
  (rgb("#73bb82"), rgb("#73bb82"), rgb("#c2e0c7"), rgb("#86c493"), rgb("#5db271"), rgb("#98cca1"),),
  (rgb("#73bb82"), rgb("#73bb82"), rgb("#b0bbb1"), rgb("#b1bcb4"), rgb("#b0bbb1"), rgb("#a7d3af"),),
  (rgb("#92b396"), rgb("#5db271"), rgb("#95b79e"), rgb("#96b096"), rgb("#5db271"), rgb("#a7d3af"),),
  (rgb("#5db271"), rgb("#bfbfbf"), rgb("#aeb9ae"), rgb("#73bb82"), rgb("#b5dabc"), rgb("#86c493"),),
  (rgb("#bfbfbf"), rgb("#bfbfbf"), rgb("#73bb82"), rgb("#86c493"), rgb("#a7d3af"), rgb("#c2e0c7"),),
  (rgb("#0f2a12"), rgb("#5db271"), rgb("#86c493"), rgb("#c2e0c7"), rgb("#c2e0c7"), rgb("#a7d3af"),),
),
  (
  (rgb("#e8a3b1"), rgb("#f3c6ce"), rgb("#d2667f"), rgb("#edafbb"), rgb("#df8799"), rgb("#e495a5"),),
  (rgb("#e495a5"), rgb("#df8799"), rgb("#f5d0d6"), rgb("#d2667f"), rgb("#d9788d"), rgb("#edafbb"),),
  (rgb("#df8799"), rgb("#df8799"), rgb("#ca5472"), rgb("#df8799"), rgb("#d9788d"), rgb("#f0bbc5"),),
  (rgb("#ca5472"), rgb("#d2667f"), rgb("#e495a5"), rgb("#d2667f"), rgb("#d9788d"), rgb("#f3c6ce"),),
  (rgb("#ca5472"), rgb("#d9788d"), rgb("#d2667f"), rgb("#df8799"), rgb("#f3c6ce"), rgb("#edafbb"),),
  (rgb("#ca5472"), rgb("#d2667f"), rgb("#df8799"), rgb("#e8a3b1"), rgb("#f0bbc5"), rgb("#f5d0d6"),),
  (rgb("#d9788d"), rgb("#e495a5"), rgb("#e495a5"), rgb("#f5d0d6"), rgb("#f5d0d6"), rgb("#edafbb"),),
),
  (
  (rgb("#c68bd4"), rgb("#d3a7de"), rgb("#e3c8ea"), rgb("#c68bd4"), rgb("#b356c4"), rgb("#b356c4"),),
  (rgb("#cd99d9"), rgb("#d3a7de"), rgb("#d3a7de"), rgb("#e8d2ee"), rgb("#d3a7de"), rgb("#cd99d9"),),
  (rgb("#d3a7de"), rgb("#d3a7de"), rgb("#d8b2e3"), rgb("#b356c4"), rgb("#b356c4"), rgb("#b86ac9"),),
  (rgb("#d8b2e3"), rgb("#d8b2e3"), rgb("#b86ac9"), rgb("#b356c4"), rgb("#d3a7de"), rgb("#cd99d9"),),
  (rgb("#e3c8ea"), rgb("#b356c4"), rgb("#b356c4"), rgb("#d8b2e3"), rgb("#d3a7de"), rgb("#cd99d9"),),
  (rgb("#debee6"), rgb("#b356c4"), rgb("#d3a7de"), rgb("#d8b2e3"), rgb("#d8b2e3"), rgb("#d8b2e3"),),
  (rgb("#b86ac9"), rgb("#b356c4"), rgb("#d3a7de"), rgb("#d8b2e3"), rgb("#d8b2e3"), rgb("#d8b2e3"),),
),
),
  (
  (
  (rgb("#3fa6be"), rgb("#bbdfe8"), rgb("#409cb6"), rgb("#87cad9"), rgb("#6ec2d3"), rgb("#6ec2d3"),),
  (rgb("#6ec2d3"), rgb("#4ebacc"), rgb("#acd9e4"), rgb("#4091ad"), rgb("#409cb6"), rgb("#6ec2d3"),),
  (rgb("#3eb0c5"), rgb("#409cb6"), rgb("#409cb6"), rgb("#409cb6"), rgb("#3fa6be"), rgb("#9bd2de"),),
  (rgb("#4091ad"), rgb("#4091ad"), rgb("#3fa6be"), rgb("#4091ad"), rgb("#3eb0c5"), rgb("#87cad9"),),
  (rgb("#4091ad"), rgb("#4091ad"), rgb("#409cb6"), rgb("#3fa6be"), rgb("#9bd2de"), rgb("#6ec2d3"),),
  (rgb("#4091ad"), rgb("#409cb6"), rgb("#3eb0c5"), rgb("#4ebacc"), rgb("#87cad9"), rgb("#87cad9"),),
  (rgb("#3fa6be"), rgb("#3eb0c5"), rgb("#3fa6be"), rgb("#9bd2de"), rgb("#acd9e4"), rgb("#acd9e4"),),
),
  (
  (rgb("#122d19"), rgb("#c2e0c7"), rgb("#5db271"), rgb("#98cca1"), rgb("#b6bdb8"), rgb("#5db271"),),
  (rgb("#86c493"), rgb("#73bb82"), rgb("#b5dabc"), rgb("#86c493"), rgb("#5db271"), rgb("#86c493"),),
  (rgb("#86c493"), rgb("#5db271"), rgb("#5db271"), rgb("#bdbfbd"), rgb("#bdbfbd"), rgb("#86c493"),),
  (rgb("#85b491"), rgb("#bfbfbf"), rgb("#85b491"), rgb("#96b096"), rgb("#86c493"), rgb("#a7d3af"),),
  (rgb("#5db271"), rgb("#bfbfbf"), rgb("#9bb39b"), rgb("#73bb82"), rgb("#a7d3af"), rgb("#86c493"),),
  (rgb("#b6bdb8"), rgb("#bfbfbf"), rgb("#86c493"), rgb("#98cca1"), rgb("#a7d3af"), rgb("#a7d3af"),),
  (rgb("#1b4325"), rgb("#bfbfbf"), rgb("#73bb82"), rgb("#b5dabc"), rgb("#c2e0c7"), rgb("#c2e0c7"),),
),
  (
  (rgb("#df8799"), rgb("#f5d0d6"), rgb("#d2667f"), rgb("#edafbb"), rgb("#d2667f"), rgb("#e495a5"),),
  (rgb("#e8a3b1"), rgb("#df8799"), rgb("#f3c6ce"), rgb("#ca5472"), rgb("#d9788d"), rgb("#e8a3b1"),),
  (rgb("#df8799"), rgb("#d2667f"), rgb("#d2667f"), rgb("#d9788d"), rgb("#d9788d"), rgb("#edafbb"),),
  (rgb("#ca5472"), rgb("#ca5472"), rgb("#e495a5"), rgb("#d2667f"), rgb("#df8799"), rgb("#f0bbc5"),),
  (rgb("#ca5472"), rgb("#d2667f"), rgb("#d2667f"), rgb("#d9788d"), rgb("#f3c6ce"), rgb("#edafbb"),),
  (rgb("#ca5472"), rgb("#d2667f"), rgb("#e495a5"), rgb("#e8a3b1"), rgb("#f0bbc5"), rgb("#f3c6ce"),),
  (rgb("#d9788d"), rgb("#df8799"), rgb("#d9788d"), rgb("#f3c6ce"), rgb("#f5d0d6"), rgb("#f3c6ce"),),
),
  (
  (rgb("#c68bd4"), rgb("#d3a7de"), rgb("#e3c8ea"), rgb("#c68bd4"), rgb("#b356c4"), rgb("#b356c4"),),
  (rgb("#cd99d9"), rgb("#cd99d9"), rgb("#d3a7de"), rgb("#e8d2ee"), rgb("#d3a7de"), rgb("#c68bd4"),),
  (rgb("#d3a7de"), rgb("#d3a7de"), rgb("#d8b2e3"), rgb("#b356c4"), rgb("#b356c4"), rgb("#b86ac9"),),
  (rgb("#d8b2e3"), rgb("#d8b2e3"), rgb("#b86ac9"), rgb("#b356c4"), rgb("#d3a7de"), rgb("#cd99d9"),),
  (rgb("#e3c8ea"), rgb("#b356c4"), rgb("#b356c4"), rgb("#d8b2e3"), rgb("#d3a7de"), rgb("#c68bd4"),),
  (rgb("#debee6"), rgb("#b356c4"), rgb("#d3a7de"), rgb("#d8b2e3"), rgb("#d8b2e3"), rgb("#d3a7de"),),
  (rgb("#b86ac9"), rgb("#b356c4"), rgb("#d3a7de"), rgb("#d8b2e3"), rgb("#d8b2e3"), rgb("#d8b2e3"),),
),
),
  (
  (
  (rgb("#3eb0c5"), rgb("#bbdfe8"), rgb("#4091ad"), rgb("#87cad9"), rgb("#87cad9"), rgb("#87cad9"),),
  (rgb("#3eb0c5"), rgb("#3fa6be"), rgb("#9bd2de"), rgb("#409cb6"), rgb("#3fa6be"), rgb("#87cad9"),),
  (rgb("#3eb0c5"), rgb("#409cb6"), rgb("#4091ad"), rgb("#4091ad"), rgb("#409cb6"), rgb("#acd9e4"),),
  (rgb("#4091ad"), rgb("#4091ad"), rgb("#3eb0c5"), rgb("#4091ad"), rgb("#3fa6be"), rgb("#87cad9"),),
  (rgb("#4091ad"), rgb("#409cb6"), rgb("#409cb6"), rgb("#3fa6be"), rgb("#9bd2de"), rgb("#9bd2de"),),
  (rgb("#4091ad"), rgb("#4091ad"), rgb("#3eb0c5"), rgb("#6ec2d3"), rgb("#acd9e4"), rgb("#acd9e4"),),
  (rgb("#409cb6"), rgb("#3fa6be"), rgb("#3eb0c5"), rgb("#acd9e4"), rgb("#acd9e4"), rgb("#9bd2de"),),
),
  (
  (rgb("#5db271"), rgb("#c2e0c7"), rgb("#7ab288"), rgb("#98cca1"), rgb("#b6bdb8"), rgb("#73bb82"),),
  (rgb("#73bb82"), rgb("#5db271"), rgb("#b5dabc"), rgb("#98cca1"), rgb("#73bb82"), rgb("#98cca1"),),
  (rgb("#73bb82"), rgb("#bfbfbf"), rgb("#bfbfbf"), rgb("#bfbfbf"), rgb("#bfbfbf"), rgb("#98cca1"),),
  (rgb("#74b183"), rgb("#bfbfbf"), rgb("#7ab288"), rgb("#96b096"), rgb("#73bb82"), rgb("#98cca1"),),
  (rgb("#5db271"), rgb("#bfbfbf"), rgb("#8aad8a"), rgb("#86c493"), rgb("#a7d3af"), rgb("#98cca1"),),
  (rgb("#9eb9a5"), rgb("#bfbfbf"), rgb("#86c493"), rgb("#98cca1"), rgb("#c2e0c7"), rgb("#b5dabc"),),
  (rgb("#1e5425"), rgb("#bfbfbf"), rgb("#73bb82"), rgb("#c2e0c7"), rgb("#c2e0c7"), rgb("#c2e0c7"),),
),
  (
  (rgb("#df8799"), rgb("#f5d0d6"), rgb("#ca5472"), rgb("#edafbb"), rgb("#d2667f"), rgb("#e495a5"),),
  (rgb("#e495a5"), rgb("#d9788d"), rgb("#f3c6ce"), rgb("#d2667f"), rgb("#df8799"), rgb("#edafbb"),),
  (rgb("#df8799"), rgb("#d2667f"), rgb("#ca5472"), rgb("#d9788d"), rgb("#d2667f"), rgb("#f0bbc5"),),
  (rgb("#ca5472"), rgb("#ca5472"), rgb("#e8a3b1"), rgb("#d9788d"), rgb("#d9788d"), rgb("#f0bbc5"),),
  (rgb("#ca5472"), rgb("#d2667f"), rgb("#d2667f"), rgb("#d9788d"), rgb("#f3c6ce"), rgb("#f0bbc5"),),
  (rgb("#ca5472"), rgb("#d2667f"), rgb("#df8799"), rgb("#edafbb"), rgb("#f3c6ce"), rgb("#f5d0d6"),),
  (rgb("#d9788d"), rgb("#d9788d"), rgb("#df8799"), rgb("#f5d0d6"), rgb("#f5d0d6"), rgb("#f3c6ce"),),
),
  (
  (rgb("#c68bd4"), rgb("#cd99d9"), rgb("#e3c8ea"), rgb("#c68bd4"), rgb("#b356c4"), rgb("#b356c4"),),
  (rgb("#cd99d9"), rgb("#cd99d9"), rgb("#d3a7de"), rgb("#e8d2ee"), rgb("#d3a7de"), rgb("#c68bd4"),),
  (rgb("#d3a7de"), rgb("#d3a7de"), rgb("#d8b2e3"), rgb("#b356c4"), rgb("#b356c4"), rgb("#b86ac9"),),
  (rgb("#d8b2e3"), rgb("#d8b2e3"), rgb("#b86ac9"), rgb("#b356c4"), rgb("#d3a7de"), rgb("#cd99d9"),),
  (rgb("#e3c8ea"), rgb("#b356c4"), rgb("#b356c4"), rgb("#d8b2e3"), rgb("#cd99d9"), rgb("#c68bd4"),),
  (rgb("#debee6"), rgb("#b356c4"), rgb("#d3a7de"), rgb("#d8b2e3"), rgb("#d8b2e3"), rgb("#d3a7de"),),
  (rgb("#b86ac9"), rgb("#b356c4"), rgb("#d3a7de"), rgb("#d8b2e3"), rgb("#d3a7de"), rgb("#d8b2e3"),),
),
),
)
#let left-data = (
  (
  (rgb("#4ebacc"), rgb("#bbdfe8"), rgb("#409cb6"), rgb("#87cad9"), rgb("#87cad9"), rgb("#6ec2d3"),),
  (rgb("#4ebacc"), rgb("#3eb0c5"), rgb("#acd9e4"), rgb("#409cb6"), rgb("#3fa6be"), rgb("#87cad9"),),
  (rgb("#3eb0c5"), rgb("#3fa6be"), rgb("#4091ad"), rgb("#409cb6"), rgb("#3fa6be"), rgb("#acd9e4"),),
  (rgb("#4091ad"), rgb("#409cb6"), rgb("#3eb0c5"), rgb("#4091ad"), rgb("#3fa6be"), rgb("#9bd2de"),),
  (rgb("#4091ad"), rgb("#409cb6"), rgb("#409cb6"), rgb("#3fa6be"), rgb("#acd9e4"), rgb("#87cad9"),),
  (rgb("#4091ad"), rgb("#4091ad"), rgb("#3eb0c5"), rgb("#6ec2d3"), rgb("#9bd2de"), rgb("#acd9e4"),),
  (rgb("#3fa6be"), rgb("#3eb0c5"), rgb("#4ebacc"), rgb("#acd9e4"), rgb("#bbdfe8"), rgb("#9bd2de"),),
),
  (
  (rgb("#73bb82"), rgb("#c2e0c7"), rgb("#5db271"), rgb("#98cca1"), rgb("#5db271"), rgb("#5db271"),),
  (rgb("#73bb82"), rgb("#73bb82"), rgb("#b5dabc"), rgb("#86c493"), rgb("#5db271"), rgb("#98cca1"),),
  (rgb("#73bb82"), rgb("#5db271"), rgb("#89b593"), rgb("#a5b8a8"), rgb("#bfbfbf"), rgb("#98cca1"),),
  (rgb("#61ad74"), rgb("#83b48f"), rgb("#6db07d"), rgb("#69a169"), rgb("#73bb82"), rgb("#a7d3af"),),
  (rgb("#5db271"), rgb("#a7b7a7"), rgb("#66a166"), rgb("#73bb82"), rgb("#a7d3af"), rgb("#98cca1"),),
  (rgb("#74b183"), rgb("#7ea97e"), rgb("#73bb82"), rgb("#98cca1"), rgb("#b5dabc"), rgb("#b5dabc"),),
  (rgb("#2d7d37"), rgb("#94b49a"), rgb("#86c493"), rgb("#c2e0c7"), rgb("#c2e0c7"), rgb("#c2e0c7"),),
),
  (
  (rgb("#e495a5"), rgb("#f5d0d6"), rgb("#d2667f"), rgb("#edafbb"), rgb("#d9788d"), rgb("#e495a5"),),
  (rgb("#e495a5"), rgb("#df8799"), rgb("#f3c6ce"), rgb("#d2667f"), rgb("#d9788d"), rgb("#edafbb"),),
  (rgb("#df8799"), rgb("#d9788d"), rgb("#ca5472"), rgb("#d9788d"), rgb("#d2667f"), rgb("#f0bbc5"),),
  (rgb("#ca5472"), rgb("#ca5472"), rgb("#e495a5"), rgb("#d2667f"), rgb("#df8799"), rgb("#f3c6ce"),),
  (rgb("#ca5472"), rgb("#d2667f"), rgb("#d2667f"), rgb("#d9788d"), rgb("#f3c6ce"), rgb("#f0bbc5"),),
  (rgb("#ca5472"), rgb("#d2667f"), rgb("#df8799"), rgb("#edafbb"), rgb("#f3c6ce"), rgb("#f5d0d6"),),
  (rgb("#d9788d"), rgb("#df8799"), rgb("#df8799"), rgb("#f5d0d6"), rgb("#f5d0d6"), rgb("#f3c6ce"),),
),
  (
  (rgb("#c68bd4"), rgb("#cd99d9"), rgb("#e3c8ea"), rgb("#c68bd4"), rgb("#b356c4"), rgb("#b356c4"),),
  (rgb("#cd99d9"), rgb("#cd99d9"), rgb("#d3a7de"), rgb("#e8d2ee"), rgb("#d3a7de"), rgb("#c68bd4"),),
  (rgb("#d3a7de"), rgb("#d3a7de"), rgb("#d8b2e3"), rgb("#b356c4"), rgb("#b356c4"), rgb("#b86ac9"),),
  (rgb("#d8b2e3"), rgb("#d8b2e3"), rgb("#b86ac9"), rgb("#b356c4"), rgb("#d3a7de"), rgb("#cd99d9"),),
  (rgb("#e3c8ea"), rgb("#b356c4"), rgb("#b356c4"), rgb("#d8b2e3"), rgb("#d3a7de"), rgb("#c68bd4"),),
  (rgb("#debee6"), rgb("#b356c4"), rgb("#d3a7de"), rgb("#d8b2e3"), rgb("#d8b2e3"), rgb("#d3a7de"),),
  (rgb("#b86ac9"), rgb("#b356c4"), rgb("#d3a7de"), rgb("#d8b2e3"), rgb("#d8b2e3"), rgb("#d8b2e3"),),
),
)
#let mid-data = (
  (
  (rgb("#c9c9c9"), rgb("#c9c9c9"), rgb("#d9d9d9"), rgb("#c9c9c9"), rgb("#959595"), rgb("#ababab"),),
  (rgb("#d1d1d1"), rgb("#d1d1d1"), rgb("#c9c9c9"), rgb("#d9d9d9"), rgb("#d9d9d9"), rgb("#c9c9c9"),),
  (rgb("#d1d1d1"), rgb("#d1d1d1"), rgb("#d9d9d9"), rgb("#ababab"), rgb("#959595"), rgb("#ababab"),),
  (rgb("#d9d9d9"), rgb("#d9d9d9"), rgb("#b6b6b6"), rgb("#a0a0a0"), rgb("#d9d9d9"), rgb("#c9c9c9"),),
  (rgb("#d9d9d9"), rgb("#a0a0a0"), rgb("#888888"), rgb("#d9d9d9"), rgb("#c9c9c9"), rgb("#c9c9c9"),),
  (rgb("#d9d9d9"), rgb("#7c7c7c"), rgb("#d1d1d1"), rgb("#d1d1d1"), rgb("#d1d1d1"), rgb("#c9c9c9"),),
  (rgb("#bfbfbf"), rgb("#a0a0a0"), rgb("#d1d1d1"), rgb("#c9c9c9"), rgb("#c9c9c9"), rgb("#d1d1d1"),),
),
  (
  (rgb("#d9d9d9"), rgb("#d9d9d9"), rgb("#d9d9d9"), rgb("#d9d9d9"), rgb("#7c7c7c"), rgb("#c9c9c9"),),
  (rgb("#d9d9d9"), rgb("#d9d9d9"), rgb("#d9d9d9"), rgb("#d9d9d9"), rgb("#d9d9d9"), rgb("#d9d9d9"),),
  (rgb("#d9d9d9"), rgb("#d9d9d9"), rgb("#d9d9d9"), rgb("#c9c9c9"), rgb("#bfbfbf"), rgb("#d1d1d1"),),
  (rgb("#d9d9d9"), rgb("#d9d9d9"), rgb("#d1d1d1"), rgb("#bfbfbf"), rgb("#d9d9d9"), rgb("#d9d9d9"),),
  (rgb("#d9d9d9"), rgb("#bfbfbf"), rgb("#a0a0a0"), rgb("#d9d9d9"), rgb("#d9d9d9"), rgb("#d9d9d9"),),
  (rgb("#d9d9d9"), rgb("#b6b6b6"), rgb("#d9d9d9"), rgb("#d9d9d9"), rgb("#d9d9d9"), rgb("#d9d9d9"),),
  (rgb("#d1d1d1"), rgb("#bfbfbf"), rgb("#d9d9d9"), rgb("#d9d9d9"), rgb("#d9d9d9"), rgb("#d9d9d9"),),
),
  (
  (rgb("#d1d1d1"), rgb("#c9c9c9"), rgb("#d9d9d9"), rgb("#c9c9c9"), rgb("#7c7c7c"), rgb("#ababab"),),
  (rgb("#d1d1d1"), rgb("#d9d9d9"), rgb("#d1d1d1"), rgb("#d9d9d9"), rgb("#d9d9d9"), rgb("#c9c9c9"),),
  (rgb("#d1d1d1"), rgb("#d9d9d9"), rgb("#d9d9d9"), rgb("#ababab"), rgb("#7c7c7c"), rgb("#ababab"),),
  (rgb("#d9d9d9"), rgb("#d9d9d9"), rgb("#b6b6b6"), rgb("#a0a0a0"), rgb("#d9d9d9"), rgb("#c9c9c9"),),
  (rgb("#d9d9d9"), rgb("#a0a0a0"), rgb("#7c7c7c"), rgb("#d9d9d9"), rgb("#c9c9c9"), rgb("#c9c9c9"),),
  (rgb("#d9d9d9"), rgb("#7c7c7c"), rgb("#d1d1d1"), rgb("#d1d1d1"), rgb("#d1d1d1"), rgb("#c9c9c9"),),
  (rgb("#bfbfbf"), rgb("#888888"), rgb("#d1d1d1"), rgb("#d1d1d1"), rgb("#c9c9c9"), rgb("#d1d1d1"),),
),
)

// 竖排/斜排文字辅助（顶层定义，避免与 CeTZ draw.rotate 冲突）
#let vtext(s, size: 9pt) = rotate(-90deg, reflow: true, text(size: size, s))
#let rtext(s, deg, size: 9pt) = rotate(deg, reflow: true, text(size: size, s))

// 绘制一个 6×7 栅格：cols 为颜色矩阵；filled: true 时填色块并加细格线
#let pgrid(x0, y0, cols, gap: 0.6) = {
  for r in range(0, 7) {
    for c in range(0, 6) {
      draw.rect(P(x0 + c * cw + gap, y0 + r * ch + gap), P(x0 + (c + 1) * cw - gap, y0 + (r + 1) * ch - gap),
        fill: cols.at(r).at(c), stroke: none)
    }
  }
  draw.rect(P(x0, y0), P(x0 + GW, y0 + GH), fill: none, stroke: 2.2pt + black)
}

// 白色数值框（94×109，粗黑框 + 居中数字）
#let valbox(x0, y0, s) = {
  draw.rect(P(x0, y0), P(x0 + GW, y0 + GH + 1), fill: white, stroke: 2.2pt + black)
  draw.content(P(x0 + GW / 2, y0 + (GH + 1) / 2), text(size: 8.8pt, s))
}

// 粗箭头（直线 + 手绘开放箭头翼）
#let big-arrow(a, b) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 2.4pt + black)
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let L = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / L
  let uy = dy / L
  for sgn in (-1, 1) {
    let wx = b.at(0) - 26 * ux + sgn * 9 * (-uy)
    let wy = b.at(1) - 26 * uy + sgn * 9 * ux
    draw.line(P(b.at(0), b.at(1)), P(wx, wy), stroke: 2.4pt + black)
  }
}

// 红笔划线
#let redline(a, b) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 2.2pt + rgb("#ff0000"))

#context canvas({
  import draw: *
  rect(P(0, 0), P(1736, 1622), fill: white, stroke: none)

  // -------------------------------------------------------------------
  // 1. 顶部输入：3 时间 × 4 波段栅格
  // -------------------------------------------------------------------
  let xs = (655, 759, 863, 966)
  let ys = (77, 225, 373)
  for ti in range(0, 3) {
    for bi in range(0, 4) {
      pgrid(xs.at(bi), ys.at(ti), top-data.at(ti).at(bi))
    }
  }
  draw.content(P(865, 20), text(size: 9pt, "bands"))
  draw.content(P(613, 287), vtext("time", size: 9pt))
  draw.content(P(1101, 434), text(size: 9pt, "y"))
  draw.content(P(1012, 523), text(size: 9pt, "x"))

  // -------------------------------------------------------------------
  // 2. 三条归约箭头
  // -------------------------------------------------------------------
  big-arrow((605, 567), (268, 1085))
  big-arrow((865, 545), (865, 1085))
  big-arrow((1125, 567), (1452, 1085))
  draw.content(P(405, 840), rtext("按时间归约", 58deg, size: 9pt))
  draw.content(P(832, 830), vtext("按波段归约", size: 9pt))
  draw.content(P(1240, 840), rtext("按空间归约", -58deg, size: 9pt))

  // -------------------------------------------------------------------
  // 3. 左下：时间归约结果（1 时间 × 4 波段，仅保留 1 组栅格）
  // -------------------------------------------------------------------
  draw.content(P(865, 1093), text(size: 9pt, "bands"))
  for bi in range(0, 4) {
    pgrid(63 + bi * 103.7, 1306, left-data.at(bi))
  }
  draw.content(P(20, 1361), vtext("time", size: 9pt))
  draw.content(P(509, 1367), text(size: 9pt, "y"))
  draw.content(P(420, 1456), text(size: 9pt, "x"))

  // -------------------------------------------------------------------
  // 4. 中下：波段归约结果（3 个时间层的灰度栅格）
  // -------------------------------------------------------------------
  draw.content(P(865, 1093), text(size: 9pt, "bands"))
  for ti in range(0, 3) {
    pgrid(818, 1158 + ti * 148, mid-data.at(ti))
  }
  draw.content(P(613, 1361), vtext("time", size: 9pt))
  draw.content(P(953, 1515), text(size: 9pt, "y"))
  draw.content(P(864, 1604), text(size: 9pt, "x"))

  // -------------------------------------------------------------------
  // 5. 右下：空间归约结果（3 时间 × 4 波段的像元汇总值）
  // -------------------------------------------------------------------
  draw.content(P(1457, 1093), text(size: 9pt, "bands"))
  let vals = (
    ("40", "61", "56", "257"),
    ("24", "45", "39", "240"),
    ("31", "52", "47", "248"),
  )
  for ti in range(0, 3) {
    for bi in range(0, 4) {
      valbox(1248 + bi * 103.7, 1158 + ti * 148, vals.at(ti).at(bi))
    }
  }
  draw.content(P(1205, 1361), vtext("time", size: 9pt))
  draw.content(P(1690, 1515), text(size: 9pt, "y"))
  draw.content(P(1605, 1604), text(size: 9pt, "x"))

  // -------------------------------------------------------------------
  // 6. 红笔划线（划掉被归约掉的维度标签）
  // -------------------------------------------------------------------
  redline((759, 1118), (970, 1118))          // 划掉中下 bands（该维已消失）
  redline((26, 1276), (26, 1444))            // 划掉左下 time（时间被归约）
  redline((1662, 1527), (1726, 1510))        // 划掉右下 y
  redline((1573, 1610), (1637, 1593))        // 划掉右下 x

  // 中下 bands 标签重绘在红线上方（原图文字被红线穿过仍可读）
  draw.content(P(865, 1093), text(size: 9pt, "bands"))
})
