// =====================================================================
// 图 2.10 —— 圆筒壁（空心圆柱）稳态导热的几何与温度分布
// 原图：figures/fig02-10.png（1521×803 px）
// 温度分布：(T - Ti)/(To - Ti) = ln(r/ri)/ln(ro/ri)
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let Hpx = 803
#let u = W / 1521
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

// 圆筒截面坐标
#let cx = 370
#let cy = 390
#let ri = 75
#let ro = 185

// 温度分布图坐标换算：r ∈ [ri,ro] → x ∈ [1275,1440]；T* ∈ [0,1] → y ∈ [680,290]
#let xr(r) = 1275 + (r - ri) / (ro - ri) * 165
#let yt(v) = 680 - v * 390

#context canvas({
  draw.rect(P(0, 0), P(1521, 803), fill: white, stroke: none)

  // ================= 左：圆筒横截面 =================
  // 外圆与内圆（环壁）
  draw.circle(P(cx, cy), radius: ro * u * 1cm, fill: white, stroke: 2.6pt)
  draw.circle(P(cx, cy), radius: ri * u * 1cm, fill: white, stroke: 2.6pt)
  // 中心十字线
  draw.line(P(cx - 205, cy), P(cx + 205, cy), stroke: 1.2pt)
  draw.line(P(cx, cy - 205), P(cx, cy + 205), stroke: 1.2pt)

  // 半径 r 小弧/箭头、ri、ro 标注
  draw.line(P(cx, cy), P(cx - 130, cy - 130), stroke: 1.4pt)
  draw.line(P(cx, cy), P(cx + 130, cy + 130), stroke: 1.4pt)
  draw.content(P(cx - 100, cy - 85), text(size: fs(21))[$r_i$], anchor: "center")
  draw.line(P(cx - 85, cy - 80), P(cx - 55, cy - 55), stroke: 1.2pt)
  // r 圆弧标注（内侧虚线弧）
  draw.arc(P(cx, cy), radius: 120 * u * 1cm, start: 200deg, stop: 245deg, stroke: 1.8pt)
  draw.content(P(cx - 135, cy + 95), text(size: fs(21))[$r$], anchor: "center")
  draw.line(P(cx - 120, cy + 90), P(cx - 100, cy + 65), stroke: 1.2pt)

  // ro 标注
  draw.line(P(cx + 105, cy + 105), P(cx + 175, cy + 175), stroke: 1.2pt)
  draw.line(P(cx + 175, cy + 175), P(cx + 215, cy + 175), stroke: 1.2pt)
  draw.content(P(cx + 225, cy + 175), text(size: fs(21))[$r_o$], anchor: "west")

  // Ti / To 引出标注
  draw.line(P(cx + 30, cy - ri + 5), P(cx + 120, cy - 125), stroke: 1.4pt)
  draw.line(P(cx + 120, cy - 125), P(cx + 160, cy - 125), stroke: 1.4pt)
  draw.content(P(cx + 170, cy - 125), text(size: fs(21))[$T_i$], anchor: "west")
  draw.line(P(cx + 130, cy + 145), P(cx + 205, cy + 220), stroke: 1.4pt)
  draw.line(P(cx + 205, cy + 220), P(cx + 240, cy + 220), stroke: 1.4pt)
  draw.content(P(cx + 250, cy + 220), text(size: fs(21))[$T_o$], anchor: "west")

  // 子图题
  draw.content(P(cx, 735), text(size: fs(21))[构型], anchor: "center")

  // ================= 右：温度分布 =================
  // 坐标轴
  draw.line(P(1275, 680), P(1275, 235), stroke: 2pt)
  draw.line(P(1275, 680), P(1490, 680), stroke: 2pt)
  draw.line(P(1275, 235), P(1267, 255), stroke: 2pt)
  draw.line(P(1275, 235), P(1283, 255), stroke: 2pt)
  draw.line(P(1490, 680), P(1468, 672), stroke: 2pt)
  draw.line(P(1490, 680), P(1468, 688), stroke: 2pt)

  // 轴标注
  draw.content(P(1245, 230), text(size: fs(21))[$(T - T_i) / (T_o - T_i)$], anchor: "east")
  draw.content(P(1275, 710), text(size: fs(21))[0], anchor: "center")
  draw.content(P(1510, 680), text(size: fs(21))[$r$], anchor: "center")
  draw.content(P(1250, yt(1)), text(size: fs(21))[1], anchor: "east")
  draw.content(P(1250, yt(0)), text(size: fs(21))[0], anchor: "east")
  draw.line(P(1275, yt(1)), P(1305, yt(1)), stroke: 1.4pt)
  draw.line(P(1275, yt(0)), P(1305, yt(0)), stroke: 1.4pt)

  // 对数温度曲线
  let pts = ()
  for i in range(31) {
    let r = ri + (ro - ri) * i / 30
    let v = calc.ln(r / ri) / calc.ln(ro / ri)
    pts.push(P(xr(r), yt(v)))
  }
  draw.line(..pts, stroke: 2.2pt, curve: "catmull-rom")

  // 竖直虚线：ri、ro 位置
  draw.line(P(xr(ri), yt(0)), P(xr(ri), 730), stroke: (paint: black, thickness: 1.2pt, dash: "dashed"))
  draw.line(P(xr(ro), yt(0)), P(xr(ro), 730), stroke: (paint: black, thickness: 1.2pt, dash: "dashed"))
  draw.content(P(xr(ri), 720), text(size: fs(22))[$r_i$], anchor: "center")
  draw.content(P(xr(ro), 720), text(size: fs(22))[$r_o$], anchor: "center")
  // 曲线两端与轴线的连接
  draw.line(P(1275, yt(1)), P(xr(ro), yt(1)), stroke: (paint: black, thickness: 1.2pt, dash: "dashed"))
  draw.line(P(xr(ro), yt(0)), P(xr(ro), yt(1)), stroke: (paint: black, thickness: 1.2pt, dash: "dashed"))

  // 子图题
  draw.content(P(1345, 775), text(size: fs(21))[温度分布], anchor: "center")
})
