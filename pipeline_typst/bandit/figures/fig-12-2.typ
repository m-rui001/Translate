// =====================================================================
// 图 12.2 —— Exp3-IX 的遗憾箱须图（与图 11.4 相同实验设置）
// 原图：figures/fig-12-2.png（884×803，ggplot 风格）
// 纵轴遗憾（−400..−800），横轴 α ∈ {0.28, 0.285, 0.29, 0.295, 0.3}。
// 方框为四分位数、菱形为均值、圆点为离群值（部分组中位数与上四分位数重合）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 884
#let H = 803
#let WCM = 13.5
#let (P, rect, ln, txt, u) = {
  let k = kit(W, H, wcm: WCM)
  (k.P, k.rect, k.ln, k.txt, k.u)
}

#set page(width: WCM * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10.5pt, lang: "zh", region: "cn")

#let fillc = rgb("#7f7f7f")
#let gridc = rgb("#b4b4b4")

// 五组箱须图数据（像素坐标）：
// (中心 x, 箱顶, 箱底, 中位线, 上须帽, 下须帽, 均值菱形 y, 离群点列表 (x, y))
#let groups = (
  (282, 280, 381, 332.5, 168, 467, 325.5, (110,)),
  (397, 288, 392, 341, 171, 482, 349.5, ()),
  (512, 357, 409.5, 357, 300, 458.5, 369, (183, 245, 502)),
  (626, 380, 434, 380, 322, 484, 399.5, (201, 261, 321)),
  (741, 410, 464.5, 410, 350, 516, 420, (290, 558)),
)
#let labels = ("0.28", "0.285", "0.29", "0.295", "0.3")
#let bw = 44.5
#let cw = 36

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 水平网格线
  for y in (77, 187, 298, 408, 519) {
    draw.line(P(181, y), P(842, y), stroke: st(gridc, 0.8pt))
  }
  // 左侧纵轴（带箭头）与刻度
  draw.line(P(181, 613), P(181, 54), stroke: st(ink, 1.2pt))
  draw.line(P(172, 68), P(181, 52), P(190, 68), fill: ink, stroke: none, close: true)
  for (y, lab) in ((77, "−400"), (187, "−500"), (298, "−600"), (408, "−700"), (519, "−800")) {
    draw.line(P(181, y), P(203, y), stroke: st(ink, 1pt))
    txt(170, y, lab, size: 10.5pt, anchor: "east")
  }

  // 各组箱须图
  for (i, g) in groups.enumerate() {
    let (cx, top, bot, med, capt, capb, my, outs) = g
    // 须线与须帽
    draw.line(P(cx, top), P(cx, capt), stroke: st(ink, 1.2pt))
    draw.line(P(cx, bot), P(cx, capb), stroke: st(ink, 1.2pt))
    draw.line(P(cx - cw, capt), P(cx + cw, capt), stroke: st(ink, 1.2pt))
    draw.line(P(cx - cw, capb), P(cx + cw, capb), stroke: st(ink, 1.2pt))
    // 箱体
    rect(cx - bw, top, cx + bw, bot, fill: fillc, stroke: st(ink, 1.2pt))
    // 中位线（与上四分位数重合时加粗）
    if med > top + 2 {
      draw.line(P(cx - bw, med), P(cx + bw, med), stroke: st(ink, 2.6pt))
    } else {
      draw.line(P(cx - bw, top), P(cx + bw, top), stroke: st(ink, 2.6pt))
    }
    // 均值菱形
    draw.line(P(cx, my - 7.5), P(cx + 7.5, my), P(cx, my + 7.5), P(cx - 7.5, my), fill: fillc, stroke: st(ink, 1pt), close: true)
    // 离群点（圆点）
    for y in outs {
      let ox = if i == 2 and y == 502 { cx - 5 } else { cx }
      draw.circle(P(ox, y), radius: 8 * u, fill: fillc, stroke: st(ink, 1pt))
    }
    // 横轴刻度与旋转标签
    draw.line(P(cx, 613), P(cx, 621), stroke: st(ink, 1pt))
    txt(cx - 12, 668, labels.at(i), size: 10.5pt, angle: -45deg)
  }
  txt(505, 770, [α], size: 11pt)
})
