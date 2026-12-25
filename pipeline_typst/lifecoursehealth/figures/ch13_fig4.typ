// ============================================================
//  图 13.4（原 ch13_fig4.png） 按社会风险因素数量划分的健康较差儿童
//  百分比（来源：Larson et al.）。四面板折线图：
//   左上 良好/一般/较差健康；右上 良好/一般/较差牙齿；
//   左下 社会/情绪问题；右下 超重。
//  原图 1303×816；各面板数据点数值直接取自原图标注。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_figkit.typ": *

#let W = 1303
#let H = 816
#let wcm = 16
#let u = wcm / W
#let K = make-kit(u)
#let (rect, circle, ellipse, ln, arr, pl, curve, bez, txt, mtext, tick, tagbox) = K

#figpage(W, H, wcm, context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)

  let xs = ("0", "1", "2", "3", "4", "5", "6+")

  // 单个面板绘制：ox 为面板横向偏移；oy 为标题基线；vals 为 7 个百分比
  let panel(ox, oy, title, vals, kind, xstart, dx) = {
    // 坐标映射
    let ytop = oy + 24
    let ybot = oy + 241
    let y(v) = ybot - v * (ybot - ytop) / 70
    // 标题
    txt(ox + 315, oy, title, size: 13.2pt, weight: "bold")
    // 纵轴与刻度
    ln((ox + 88, ytop), (ox + 88, ybot), stroke: st(c-ink, 1.2pt))
    ln((ox + 88, ybot), (ox + 545, ybot), stroke: st(c-ink, 1.2pt))
    for v in (0, 10, 20, 30, 40, 50, 60, 70) {
      let yy = y(v)
      ln((ox + 88, yy), (ox + 96, yy), stroke: st(c-ink, 1.0pt))
      txt(ox + 82, yy, str(v), size: 8.6pt, anchor: "east")
    }
    // 纵轴标题（旋转）
    txt(ox + 18, (ytop + ybot) / 2, [儿童百分比], size: 9.6pt, weight: "bold", angle: -90deg)
    // 横轴刻度与标签
    for (i, lab) in xs.enumerate() {
      let xx = xstart + i * dx
      ln((xx, ybot), (xx, ybot + 7), stroke: st(c-ink, 1.0pt))
      txt(xx, ybot + 26, lab, size: 8.8pt)
    }
    txt(xstart + 3 * dx, ybot + 58, [社会风险因素数量], size: 9.6pt, weight: "bold")

    // 折线与数据点
    let pts = vals.enumerate().map(p => (xstart + p.at(0) * dx, y(p.at(1))))
    ln(pts.at(0), pts.at(1), stroke: st(luma(100), 1.8pt))
    for i in range(1, pts.len()) {
      ln(pts.at(i - 1), pts.at(i), stroke: st(luma(100), 1.8pt))
    }
    // 数据点标记
    for (i, pt) in pts.enumerate() {
      let (xx, yy) = pt
      let r = 6.0
      if kind == "diamond" {
        pl(((xx, yy - r), (xx + r, yy), (xx, yy + r), (xx - r, yy)), fill: luma(90), stroke: none, close: true)
      } else if kind == "triangle" {
        pl(((xx, yy - r), (xx + r, yy + r), (xx - r, yy + r)), fill: luma(90), stroke: none, close: true)
      } else if kind == "circle" {
        circle(xx, yy, r, fill: luma(90), stroke: none)
      } else {
        rect(xx - r, yy - r, xx + r, yy + r, fill: luma(90), stroke: none)
      }
      // 数值标注在点上方
      txt(xx, yy - 15, str(vals.at(i)), size: 9.0pt)
    }
  }

  // 上左：Good/Fair/Poor Health
  panel(0, 16, [良好/一般/较差健康], (5, 6, 10, 17, 26, 35, 46), "diamond", 135, 59.0)
  // 上右：Good/Fair/Poor Teeth
  panel(650, 16, [良好/一般/较差牙齿], (14, 20, 28, 36, 46, 54, 64), "triangle", 755, 64.0)
  // 下左：Social/Emotional Problem
  panel(0, 438, [社会/情绪问题], (9, 13, 19, 21, 25, 26, 30), "circle", 135, 59.0)
  // 下右：Overweight
  panel(650, 438, [超重], (18, 19, 25, 28, 32, 35, 36), "square", 755, 64.0)
}, length: 1cm))
