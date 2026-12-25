// =====================================================================
// 图 3.2 —— 重复的最终生态毒理学测试的典型实验设计
// 原图：figures/fig3.2.jpg（950×742 px，书内中文版）
// 5 行 × 6 列共 30 个烧杯，杯中蓝色液体与浓度数字（μg/L）。
// 全部用 CeTZ 手绘，坐标取原图像素（左上原点、y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let px-w = 950
#let px-h = 742
#let u = W / px-w
#let P(x, y) = (x * u, -y * u)
#let L(v) = v * u * 1cm          // 像素长度 → CeTZ 长度

#set page(width: W * 1cm, height: px-h * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let c-glass = rgb("#8c8c8c")       // 玻璃杯轮廓
#let c-glass-fill = rgb("#eef4f8")
#let c-liq = rgb("#9ecade")          // 液体浅蓝
#let c-liq-edge = rgb("#5f9bb8")
#let c-num = rgb("#1f1f1f")

// 下半个椭圆的采样点（从左端到右端，y 向下）
#let lower-arc(cx, cy, rx, ry, n: 20) = {
  let pts = ()
  for k in range(n + 1) {
    let a = 180deg + 180deg * k / n      // 180° → 360°（屏幕下半）
    pts.push(P(cx + rx * calc.cos(a), cy - ry * calc.sin(a)))
  }
  pts
}

// 单个烧杯：玻璃杯 + 蓝色液体 + 浓度数字
#let beaker(cx, top, label) = {
  let rx = 59
  let ry = 15.5
  let h = 108                        // 杯身高度（顶/底椭圆中心距）
  let cyTop = top + 18
  let cyBot = cyTop + h
  // 玻璃杯内浅色背景
  let body = (
    P(cx - rx, cyTop), P(cx - rx, cyBot),
    ..lower-arc(cx, cyBot, rx, ry),
    P(cx + rx, cyTop),
  )
  draw.line(..body, close: true, fill: c-glass-fill, stroke: none)
  // 杯口椭圆
  draw.circle(P(cx, cyTop), radius: (L(rx), L(ry)),
    fill: rgb("#f7fafc"), stroke: (paint: c-glass, thickness: 1.2pt))
  // 杯壁与杯底轮廓
  draw.line(P(cx - rx, cyTop), P(cx - rx, cyBot), stroke: (paint: c-glass, thickness: 1.2pt))
  draw.line(P(cx + rx, cyTop), P(cx + rx, cyBot), stroke: (paint: c-glass, thickness: 1.2pt))
  draw.line(..lower-arc(cx, cyBot, rx, ry), stroke: (paint: c-glass, thickness: 1.2pt))

  // 液体：顶部椭圆位于杯口下方（约 45% 液面高度）
  let lrx = 56
  let lry = 13
  let cyLiq = cyTop + 45
  let cyLBot = cyBot
  let liq = (
    P(cx - lrx, cyLiq), P(cx - lrx, cyLBot),
    ..lower-arc(cx, cyLBot, lrx, lry),
    P(cx + lrx, cyLiq),
  )
  draw.line(..liq, close: true, fill: c-liq, stroke: none)
  draw.circle(P(cx, cyLiq), radius: (L(lrx), L(lry)),
    fill: c-liq, stroke: (paint: c-liq-edge, thickness: 1.1pt))

  // 浓度数字（位于液体区中下部）
  draw.content(P(cx, top + 95), anchor: "center",
    text(size: 13pt, fill: c-num, label))
}

// 30 个烧杯的浓度（5 行 × 6 列，与原图逐格一致）
#let values = (
  ("0", "15", "30", "75", "0", "60"),
  ("45", "45", "30", "15", "15", "15"),
  ("60", "30", "45", "60", "0", "30"),
  ("15", "0", "60", "45", "75", "0"),
  ("75", "75", "45", "30", "75", "60"),
)

#context canvas({
  draw.rect(P(0, 0), P(px-w, px-h), fill: white, stroke: none)

  // 列中心与行顶（由原图量取）
  let colx = (68, 232, 396, 558, 721, 882)
  let rowtop = (5, 159, 313, 467, 621)
  for r in range(5) {
    for c in range(6) {
      beaker(colx.at(c), rowtop.at(r), values.at(r).at(c))
    }
  }
})
