// =====================================================================
// 图 4.5 —— 半导体 p-n 结（单结与多层）及整流 I–V 特性
// 原图：pipeline_typst/radiobiology/figures/fig_4.5.png（617×782 px）
// a：p-n 结与 p-n-p-n 结构的耗尽区电荷分布及偏置；
// b：电流 I 随电压 V 的整流曲线（反向 ~−30 V 击穿，正向 ~0.6 V 导通）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 11
#let u = W / 617
#set page(width: W * 1cm, height: 782 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 11pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

#let c-p = rgb(45, 95, 165)
#let c-n = rgb(45, 105, 175)
#let c-dep = rgb(160, 160, 160)
#let c-red = rgb(205, 40, 45)

// 绘制一层 p-n-p-n（或单 p-n）结构的电荷与电极
#let pn-cell(x0, y0, w, h, wdep, nside: 1) = {
  // 左侧 p 区
  draw.rect(P(x0, y0), P(x0 + w * 0.28, y0 + h), fill: c-p, stroke: none)
  // 右侧 n 区
  draw.rect(P(x0 + w * 0.72, y0), P(x0 + w, y0 + h), fill: c-n, stroke: none)
  // 中间耗尽区（灰）
  draw.rect(P(x0 + w * 0.28, y0), P(x0 + w * 0.72, y0 + h), fill: c-dep, stroke: none)
  // 负号（左半耗尽区）
  for i in range(3) {
    let yy = y0 + h * (0.25 + i * 0.25)
    draw.line(P(x0 + w * 0.34, yy), P(x0 + w * 0.42, yy), stroke: 2.5pt + black)
  }
  // 正电荷圈（右半）
  for i in range(3) {
    let yy = y0 + h * (0.25 + i * 0.25)
    let cxx = x0 + w * 0.585
    draw.circle(P(cxx, yy), radius: 9 * u, fill: white, stroke: black + 1.4pt)
    draw.line(P(cxx - 4, yy), P(cxx + 4, yy), stroke: 1.4pt + black)
    draw.line(P(cxx, yy - 4), P(cxx, yy + 4), stroke: 1.4pt + black)
  }
  // p / n 文字
  draw.content(P(x0 + w * 0.10, y0 + h * 0.5), text(size: 13pt, fill: white)[p], anchor: "center")
  draw.content(P(x0 + w * 0.90, y0 + h * 0.5), text(size: 13pt, fill: white)[n], anchor: "center")
  // 外电路 + 电池符号
  let ly = y0 + h + 32
  draw.line(P(x0, y0 + h * 0.5), P(x0 - 34, y0 + h * 0.5), P(x0 - 34, ly), P(x0 + w * 0.42, ly), stroke: 1.4pt + black)
  draw.line(P(x0 + w, y0 + h * 0.5), P(x0 + w + 34, y0 + h * 0.5), P(x0 + w + 34, ly), P(x0 + w * 0.58, ly), stroke: 1.4pt + black)
  // 电池（长线 + 短线）
  draw.line(P(x0 + w * 0.42, ly - 22), P(x0 + w * 0.42, ly + 22), stroke: 2.4pt + black)
  draw.line(P(x0 + w * 0.48, ly - 12), P(x0 + w * 0.48, ly + 12), stroke: 4pt + black)
  draw.line(P(x0 + w * 0.58, ly - 20), P(x0 + w * 0.58, ly + 20), stroke: 2.4pt + black)
  draw.line(P(x0 + w * 0.44, ly), P(x0 + w * 0.48, ly), stroke: 1.4pt + black)
}

// 多结（p-n-p-n-p-n 三结）结构：4 个蓝区 + 3 个耗尽区
#let multi-cell(x0, y0, w, h) = {
  let segs = 4
  let depw = w * 0.14
  let bw = (w - 3 * depw) / 4
  // 蓝色区与耗尽区交替
  for s in range(4) {
    let bx = x0 + s * (bw + depw)
    draw.rect(P(bx, y0), P(bx + bw, y0 + h), fill: if calc.rem(s, 2) == 0 { c-p } else { c-n }, stroke: none)
    if s < 3 {
      let dx = bx + bw
      draw.rect(P(dx, y0), P(dx + depw, y0 + h), fill: c-dep, stroke: none)
      // 负号两行
      for r in range(2) {
        let yy = y0 + h * (0.3 + r * 0.35)
        draw.line(P(dx + depw * 0.15, yy), P(dx + depw * 0.42, yy), stroke: 2.2pt + black)
      }
      // 正电荷圈两列两行
      for r in range(2) {
        for c in range(2) {
          let yy = y0 + h * (0.3 + r * 0.35)
          let cxx = dx + depw * (0.6 + c * 0.24)
          draw.circle(P(cxx, yy), radius: 6.5 * u, fill: white, stroke: black + 1.2pt)
          draw.line(P(cxx - 3, yy), P(cxx + 3, yy), stroke: 1.2pt + black)
          draw.line(P(cxx, yy - 3), P(cxx, yy + 3), stroke: 1.2pt + black)
        }
      }
    }
  }
  draw.content(P(x0 + bw * 0.5, y0 + h * 0.5), text(size: 12pt, fill: white)[p], anchor: "center")
  draw.content(P(x0 + w - bw * 0.5, y0 + h * 0.5), text(size: 12pt, fill: white)[n], anchor: "center")
  // 外电路
  let ly = y0 + h + 34
  draw.line(P(x0, y0 + h * 0.5), P(x0 - 30, y0 + h * 0.5), P(x0 - 30, ly), P(x0 + w * 0.42, ly), stroke: 1.4pt + black)
  draw.line(P(x0 + w, y0 + h * 0.5), P(x0 + w + 30, y0 + h * 0.5), P(x0 + w + 30, ly), P(x0 + w * 0.58, ly), stroke: 1.4pt + black)
  draw.line(P(x0 + w * 0.42, ly - 20), P(x0 + w * 0.42, ly + 20), stroke: 2.4pt + black)
  draw.line(P(x0 + w * 0.48, ly - 12), P(x0 + w * 0.48, ly + 12), stroke: 4pt + black)
  draw.line(P(x0 + w * 0.58, ly - 20), P(x0 + w * 0.58, ly + 20), stroke: 2.4pt + black)
  draw.line(P(x0 + w * 0.44, ly), P(x0 + w * 0.48, ly), stroke: 1.4pt + black)
}

#context canvas({
  draw.rect(P(0, 0), P(617, 782), fill: white, stroke: none)

  // ================= 面板 a =================
  draw.content(P(30, 24), text(size: 14pt, weight: "bold")[a], anchor: "center")
  pn-cell(40, 50, 310, 82, 130)
  multi-cell(40, 360, 310, 82)

  // ================= 面板 b（I–V 曲线） =================
  draw.content(P(335, 24), text(size: 14pt, weight: "bold")[b], anchor: "center")
  let ox = 500
  let oy = 300
  // 坐标轴（带箭头）
  draw.line(P(ox, 610), P(ox, 34), stroke: 2pt + black)
  draw.line(P(ox, 34), P(ox - 6, 48), stroke: 2pt + black)
  draw.line(P(ox, 34), P(ox + 6, 48), stroke: 2pt + black)
  draw.line(P(95, oy), P(602, oy), stroke: 2pt + black)
  draw.line(P(602, oy), P(588, oy - 6), stroke: 2pt + black)
  draw.line(P(602, oy), P(588, oy + 6), stroke: 2pt + black)
  draw.content(P(520, 28), text(size: 13pt)[I], anchor: "center")
  draw.content(P(596, 322), text(size: 13pt)[V], anchor: "center")

  // 反向击穿 ~-30 V 与正向导通 ~0.6 V 的竖直点线
  draw.line(P(168, 270), P(168, 540), stroke: (paint: black, thickness: 1.6pt, dash: "dotted"))
  draw.line(P(535, 130), P(535, 285), stroke: (paint: black, thickness: 1.6pt, dash: "dotted"))
  draw.content(P(120, 258), text(size: 11pt)[~-30V], anchor: "center")
  draw.content(P(555, 345), text(size: 11pt)[~0.6V], anchor: "center")

  // 红色 I–V 曲线
  let pts = ()
  // 反向：从右向左平缓后骤降
  let rev = ((0, 0), (-5, 0.3), (-15, 1.0), (-25, 2.5), (-28, 5), (-29.5, 15), (-30, 40), (-30.4, 88))
  let rpts = ()
  for (v, cur) in rev {
    rpts.push(P(ox + v * 6.6, oy + cur * 3.2))
  }
  draw.line(..rpts, stroke: 2.6pt + c-red)
  // 正向：约 0.6 V 后指数上升
  let fwd = ((0, 0), (0.2, 0.1), (0.4, 0.3), (0.55, 1.2), (0.65, 4), (0.75, 11), (0.85, 24), (0.95, 46), (1.05, 86))
  let fpts = ()
  for (v, cur) in fwd {
    fpts.push(P(ox + v * 105, oy - cur * 3.2))
  }
  draw.line(..fpts, stroke: 2.6pt + c-red)
})
