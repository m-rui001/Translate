// =====================================================================
// 图 8.52 —— 伊朗西北部与美索不达米亚青铜时代铜器铅同位素比值分布
// 原图：figures/fig_8.52.jpg（1135×192）
// 说明：三个并列直方图（面板）分别对应 Mesopotamia Akkadian、
//       Mesopotamia ED I - III 与 Luristan；横轴为 207Pb/206Pb，
//       纵轴为案例数（Number of cases，0–16），堆叠显示不同来源组。
//       坐标按原图像素量取，y 轴翻转。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1135
#let H = 192
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.0pt, lang: "zh", region: "cn")

#let ink = rgb("#1c1c1c")
#let lite = rgb("#ededed")
#let mid = rgb("#9a9a9a")

// 直方图绘图参数
#let ybase = 143
#let ytop = 20.5
#let yscale = (ybase - ytop) / 16   // 每例对应像素
#let yv(v) = ybase - v * yscale
#let binw = 0.0025

// 每个面板：左边界、右边界、0.82 刻度 x、0.90 刻度 x
#let panels = (
  (x0: 40, x1: 407, t0: 40, t1: 397, title: "美索不达米亚 阿卡德", ylabels: true),
  (x0: 407, x1: 763, t0: 407, t1: 763, title: "美索不达米亚早王朝 I–III", ylabels: false),
  (x0: 774, x1: 1130, t0: 774, t1: 1130, title: "卢里斯坦", ylabels: false),
)

// 各面板柱数据：(区间左值, 总高, 深色部分高)
#let p1 = (
  (0.8263, 1, 0), (0.8288, 2, 0), (0.8313, 3, 0), (0.8338, 1, 0), (0.8363, 7, 0),
  (0.8388, 4, 0), (0.8413, 1, 0), (0.8438, 3, 1), (0.8463, 4, 2), (0.8488, 2, 1),
  (0.8513, 2, 1), (0.8538, 1, 0), (0.8563, 1, 0), (0.8713, 1, 1), (0.8738, 1, 1),
  (0.8763, 1, 1), (0.8813, 1, 1), (0.8838, 1, 1), (0.8863, 1, 1), (0.8888, 1, 1),
)
#let p2 = (
  (0.8238, 1, 0), (0.8263, 1, 0), (0.8288, 2, 0), (0.8313, 6, 5), (0.8338, 4, 1),
  (0.8363, 9, 2), (0.8388, 10, 0), (0.8413, 11, 0), (0.8438, 5, 0), (0.8463, 8, 0),
  (0.8488, 7, 0), (0.8513, 3, 0), (0.8538, 2, 0), (0.8563, 1, 0), (0.8588, 1, 0),
  (0.8613, 1, 0), (0.8638, 2, 0), (0.8663, 1, 0), (0.8688, 1, 0), (0.8713, 1, 0),
  (0.8738, 2, 1), (0.8763, 1, 1), (0.8788, 1, 0), (0.8813, 1, 0), (0.8838, 2, 2),
  (0.8863, 2, 1), (0.8888, 1, 0), (0.8913, 1, 0), (0.8938, 1, 0), (0.8963, 1, 1),
)
#let p3 = (
  (0.8288, 1, 0), (0.8338, 1, 0), (0.8363, 5, 1), (0.8388, 7, 0), (0.8413, 6, 0),
  (0.8438, 5, 1), (0.8463, 8, 4), (0.8488, 16, 9), (0.8513, 7, 3), (0.8538, 7, 3),
  (0.8563, 1, 0), (0.8588, 3, 0), (0.8613, 1, 1), (0.8638, 4, 2), (0.8663, 2, 1),
  (0.8688, 1, 0), (0.8713, 2, 2), (0.8738, 2, 1), (0.8763, 2, 2),
)

// 绘制一根柱子
#let bar(px0, px1, v, tot, dark) = {
  let xa = px0 + (v - 0.82) / 0.08 * (px1 - px0)
  let xb = xa + binw / 0.08 * (px1 - px0) - 0.5
  if tot > 0 {
    draw.rect(P(xa, yv(tot)), P(xb, ybase), fill: lite, stroke: (paint: rgb("#555555"), thickness: 0.35pt))
    if dark > 0 {
      draw.rect(P(xa + 0.3, yv(dark)), P(xb - 0.3, ybase - 0.3), fill: ink, stroke: none)
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 三个面板 ----------------
  for (pi, pan) in panels.enumerate() {
    let (x0, x1, t0, t1) = (pan.x0, pan.x1, pan.t0, pan.t1)
    // 顶边与右侧边框
    draw.line(P(x0, ytop), P(x1, ytop), P(x1, ybase), stroke: (paint: ink, thickness: 0.5pt))
    // 纵轴
    draw.line(P(x0, ytop), P(x0, ybase), stroke: (paint: ink, thickness: 0.5pt))
    // 纵轴刻度（每 2 例一条，主刻度 4）
    for k in range(0, 17, step: 2) {
      let yy = yv(k)
      draw.line(P(x0 - (if calc.rem(k, 4) == 0 { 4 } else { 2 }), yy), P(x0, yy), stroke: (paint: ink, thickness: 0.45pt))
      if pan.ylabels and calc.rem(k, 4) == 0 {
        draw.content(P(x0 - 7, yy), text(size: 5.2pt)[#k], anchor: "east")
      }
    }
    // 横轴刻度
    for k in range(0, 33) {
      let v = 0.82 + k * binw
      if v > 0.9001 { break }
      let xx = t0 + (v - 0.82) / 0.08 * (t1 - t0)
      let major = calc.rem(k, 4) == 0
      draw.line(P(xx, ybase), P(xx, ybase + (if major { 4 } else { 2 })), stroke: (paint: ink, thickness: 0.4pt))
      if major {
        let lab = (0.82 + k * binw)
        draw.content(P(xx, ybase + 12), text(size: 5.2pt)[#calc.round(lab, digits: 2)], anchor: "center")
      }
    }
    // 面板标题
    draw.content(P(x0 + 22, 29), text(size: 5.8pt, weight: "bold")[#pan.title], anchor: "west")
    // 横轴标题
    draw.content(P((x0 + x1) / 2, ybase + 28), text(size: 5.8pt)[$""^207 "Pb" \/ ""^206 "Pb"$], anchor: "center")
    // 柱子
    let data = (p1, p2, p3).at(pi)
    for d in data {
      bar(t0, t1, d.at(0), d.at(1), d.at(2))
    }
  }

  // 纵轴总标题（仅第一面板左侧）
  draw.content(P(13, 82), text(size: 5.8pt, rotate(-90deg, reflow: true)[数量 的 cases]), anchor: "center")
})
