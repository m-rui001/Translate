// =====================================================================
// 图 ch12_swine_bcs —— 母猪体况评分：5 头猪后视图线描（由瘦到肥）
// 原图：ch12_swine_bcs.png（729 × 264 px，无文字）
// =====================================================================
#set page(width: 10cm, height: 264 / 729 * 10cm, margin: 0pt)
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 10 / 729
#let P(x, y) = (x * u, -y * u)

#let ink = rgb("#141414")
#let ln = (paint: ink, thickness: 1.6pt)

// 后视母猪线描：cx 中心 x，top 顶部 y，w 最大宽度，h 总高，fat 肥瘦系数（0 瘦 .. 1 肥）
#let pig-rear(cx, top, w, h, fat) = {
  let Q(x, y) = P(cx + x, top + y)
  // 身体外轮廓（圆拱形背部 → 两侧髋部 → 后腿）
  draw.catmull(
    Q(-w * 0.34, h * 0.30), Q(-w * 0.26, h * 0.10), Q(-w * 0.10, 0), Q(0, h * 0.02),
    Q(w * 0.10, 0), Q(w * 0.26, h * 0.10), Q(w * 0.34, h * 0.30),
    Q(w * 0.38, h * 0.50), Q(w * 0.40, h * 0.68), Q(w * 0.34, h * 0.82),
    Q(w * 0.26, h * 0.92), Q(w * 0.24, h), Q(w * 0.14, h), Q(w * 0.13, h * 0.80),
    Q(w * 0.08, h * 0.72), Q(-w * 0.08, h * 0.72), Q(-w * 0.13, h * 0.80),
    Q(-w * 0.14, h), Q(-w * 0.24, h), Q(-w * 0.26, h * 0.92), Q(-w * 0.34, h * 0.82),
    Q(-w * 0.40, h * 0.68), Q(-w * 0.38, h * 0.50),
    close: true, fill: white, stroke: ln,
  )
  // 臀沟中线（略有弧度）
  draw.catmull(Q(-w * 0.02, h * 0.18), Q(-w * 0.05, h * 0.42), Q(-w * 0.02, h * 0.62), Q(w * 0.02, h * 0.70), stroke: ln)
  // 尾巴短线（顶部中央下垂）
  draw.catmull(Q(w * 0.03, h * 0.10), Q(w * 0.04, h * 0.24), Q(w * 0.02, h * 0.36), stroke: (paint: ink, thickness: 1.2pt))
  // 两腿间的内弧线（腹下/乳房区）
  if fat > 0.55 {
    // 肥猪：腿间出现皱褶/乳房下缘
    draw.catmull(Q(-w * 0.22, h * 0.74), Q(-w * 0.08, h * 0.66), Q(0, h * 0.70), Q(w * 0.08, h * 0.66), Q(w * 0.22, h * 0.74), stroke: ln)
  } else if fat > 0.2 {
    draw.catmull(Q(-w * 0.16, h * 0.68), Q(-w * 0.06, h * 0.66), Q(-w * 0.02, h * 0.68), stroke: ln)
    draw.catmull(Q(w * 0.16, h * 0.68), Q(w * 0.06, h * 0.66), Q(w * 0.02, h * 0.68), stroke: ln)
  }
  // 蹄（底部短横线）
  draw.line(Q(-w * 0.21, h * 0.97), Q(-w * 0.16, h * 0.97), stroke: ln)
  draw.line(Q(w * 0.16, h * 0.97), Q(w * 0.21, h * 0.97), stroke: ln)
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(729, 264), fill: white, stroke: none)

  // 绿色外框
  draw.rect(P(8, 10), P(721, 256), fill: none, stroke: (paint: rgb("#1fa04a"), thickness: 2.2pt))

  // 五头后视母猪（由瘦到肥）
  pig-rear(63, 28, 78, 218, 0.0)
  pig-rear(178, 26, 92, 220, 0.2)
  pig-rear(300, 24, 112, 222, 0.45)
  pig-rear(458, 22, 142, 224, 0.7)
  pig-rear(654, 20, 190, 226, 1.0)
})
