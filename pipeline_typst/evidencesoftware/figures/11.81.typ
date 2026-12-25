// =====================================================================
// 图 11.81 —— Linux 与 FreeBSD 一天中每 3 小时提交次数的玫瑰图
// 原图：figures/11.81.png（756×1763，裁去上方留白，保留两幅玫瑰图）
// 上：Linux；下：FreeBSD；24 扇形表示各小时，绿色箭头为均值向量。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red

#let W = 756
#let H = 1390
#let oy = 360
#let wcm = 10.0
#let K = kit(W, H, wcm, ox: 0, oy: oy)
#let (P, L, line, circle, rect, txt, arrow, bg, st) = (K.P, K.L, K.line, K.circle, K.rect, K.txt, K.arrow, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(30), lang: "zh", region: "cn")

#context canvas({
  bg()
  // 绘制一个玫瑰图：cx,cy 圆心，R 半径，vals 24 个小时的值（0..1），标题
  let rose(cx, cy, R, vals, title) = {
    // 外圈橙色轮廓
    circle(cx, cy, R, c: rgb("#c87860"), w: 4.0)
    // 24 个扇区（时刻 0 在右侧，顺时针）
    let r0 = R * 0.30
    for h in range(24) {
      let a0 = h * 15deg
      let a1 = (h + 1) * 15deg - 0.6deg
      let a = h * 15deg + 7.5deg
      let r = R * (0.16 + 0.70 * vals.at(h))
      let p0 = (cx + r0 * calc.cos(a0), cy + r0 * calc.sin(a0))
      let p1 = (cx + r * calc.cos(a0), cy + r * calc.sin(a0))
      let p2 = (cx + r * calc.cos(a1), cy + r * calc.sin(a1))
      let p3 = (cx + r0 * calc.cos(a1), cy + r0 * calc.sin(a1))
      line((p0, p1, p2, p3), close: true, c: rgb("#f02020"), w: 3.2, fill: rgb("#f01010"))
    }
    // 刻度环与 24 个数字
    circle(cx, cy, R * 0.80, c: rgb("#888888"), w: 2.4)
    for h in range(24) {
      let a = h * 15deg
      let q0 = (cx + R * 0.80 * calc.cos(a - 0.6deg), cy + R * 0.80 * calc.sin(a - 0.6deg))
      let q1 = (cx + R * 0.80 * calc.cos(a + 0.6deg), cy + R * 0.80 * calc.sin(a + 0.6deg))
      line((q0, q1), c: ink, w: 2.4)
      let a2 = a + 7.5deg
      txt(cx + R * 0.88 * calc.cos(a2), cy + R * 0.88 * calc.sin(a2), str(h), px: 28)
    }
    // 绿色均值向量
    let a = -119deg
    let tip = (cx + R * 0.42 * calc.cos(a), cy + R * 0.42 * calc.sin(a))
    arrow((cx, cy), tip, c: rgb("#10e810"), w: 5.0, head: 18)
    // 标题
    txt(cx + R * 0.93, cy - R * 0.93, title, px: 38, anchor: "west")
    // 圆周日期标签（周日至周六）
    let days = ("周日", "周一", "周二", "周三", "周四", "周五", "周六")
    for d in range(7) {
      let ang = -90deg + d * 51.4deg
      txt(cx + R * 1.06 * calc.cos(ang), cy + R * 1.06 * calc.sin(ang), days.at(d), px: 28)
    }
  }
  // Linux：工作日白天更大，周末较小
  let linux = range(24).map(h => {
    let day = calc.floor((h + 24 * 0.0) / 24 * 7)
    let hour = calc.rem(h, 24)
    let base = 0.35 + 0.45 * calc.exp(-calc.pow((hour - 14) / 6, 2))
    0.25 + 0.55 * base
  })
  // FreeBSD：较均匀
  let freebsd = range(24).map(h => 0.42 + 0.10 * calc.sin(h * 15deg))
  rose(378, 470, 300, linux, [Linux])
  rose(378, 1110, 300, freebsd, [FreeBSD])
})
