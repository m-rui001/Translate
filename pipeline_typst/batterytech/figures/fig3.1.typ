// =====================================================================
// 图 3.1 —— 基于放电时间的储能技术及潜在电力系统应用（CeTZ 手工重绘）
// 原图：figures/fig3.1.png（1376×550 px）
// 左图 Technologies：各类储能技术的放电时间–储能规模范围；
// 右图 Applications：储能应用场景的放电时间–储能规模范围。
// 横轴为对数刻度的储能规模（10 kW / 1 MW / 1 GW），纵轴为放电时间。
// 坐标沿用原图像素（左上原点，y 向下），由 P(x, y) 换算。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1376
#let H = 550
#let u = 16.2 / W
#set page(width: 16.2cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.3pt, fill: black, lang: "en")
#let P(x, y) = (x * u, -y * u)

// 左图（技术）颜色
#let c-bat = rgb("#194574")
#let c-blue = rgb("#256bb0")
#let c-lfly = rgb("#86bfdd")
#let c-super = rgb("#7a90a8")
#let c-pumped = rgb("#a9cde0")
#let c-caes = rgb("#5289bd")
// 右图（应用）颜色
#let c-other = rgb("#7a964c")
#let c-black = rgb("#c2dc6e")
#let c-td = rgb("#a7c341")
#let c-load = rgb("#179345")
#let c-freq = rgb("#6ec247")
#let c-volt = rgb("#0f7243")

// 画一个实心椭圆并标注多行文字（84 点闭合折线近似椭圆）
#let bubble(cx, cy, rx, ry, col, body, size: 5.6pt, tx: auto, ty: auto) = {
  let tx = if tx == auto { cx } else { tx }
  let ty = if ty == auto { cy } else { ty }
  let pts = range(0, 84).map(i => {
    let a = 2 * calc.pi * i / 84
    P(cx + rx * calc.cos(a), cy + ry * calc.sin(a))
  })
  draw.line(..pts, close: true, fill: col, stroke: none)
  draw.content(P(tx, ty), text(size: size, fill: white, weight: "bold", body), anchor: "center")
}

// 绘制一组坐标轴：y 轴（带向上箭头）与 x 轴（带向右箭头）
#let axes(x0, yb, x1, yt, show-ylabels: true) = {
  draw.line(P(x0, yb), P(x0, yt), stroke: 1.1pt, mark: (end: (symbol: ">", fill: black, scale: 0.7)))
  draw.line(P(x0, yb), P(x1, yb), stroke: 1.1pt, mark: (end: (symbol: ">", fill: black, scale: 0.7)))
  // y 轴刻度（Days / Hours / Minutes / Seconds / Miliseconds）
  for (yy, lab) in ((61, "天"), (158, "小时"), (258, "分钟"), (371, "秒"), (467, "毫秒")) {
    draw.line(P(x0 - 7, yy), P(x0 + 7, yy), stroke: 0.9pt)
    if show-ylabels {
      draw.content(P(x0 - 12, yy), text(size: 6.3pt, lab), anchor: "east")
    }
  }
}

#context canvas({
  // 白色满幅底板，固定画布包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 左图：Technologies ----------------
  axes(119, 467, 740, 15)
  draw.content(P(425, 16), text(size: 7.0pt)[技术], anchor: "center")
  draw.content(P(19, 240), text(size: 7.0pt, rotate(-90deg, reflow: true)[放电时间]), anchor: "center")
  draw.content(P(410, 535), text(size: 7.0pt)[储能容量], anchor: "center")
  for (xx, lab) in ((145, "10 kW"), (407, "1 MW"), (657, "1 GW")) {
    draw.content(P(xx, 492), text(size: 6.3pt, lab), anchor: "center")
  }

  // 技术椭圆（后画的在上层）
  bubble(400, 234, 220, 179, c-bat, [电池], size: 7.0pt)
  bubble(193.5, 177.5, 73.5, 70.5, c-lfly, [长时 \ 飞轮])
  bubble(285.5, 111.5, 107.5, 41.5, c-blue, [高能量 \ 超级电容])
  bubble(623.5, 89.5, 96.5, 61.5, c-pumped, [抽水 \ 蓄能], ty: 78)
  bubble(584.5, 137.5, 72.5, 32.5, c-caes, [CAES])
  bubble(327.5, 326, 89.5, 47, c-blue, [高功率 \ 飞轮])
  bubble(323.5, 415, 136.5, 48, c-super, [高功率 \ 超级电容])
  bubble(521, 430, 66, 25, c-blue, [SMES])

  // ---------------- 右图：Applications ----------------
  axes(753, 467, 1368, 15, show-ylabels: false)
  draw.content(P(1053, 16), text(size: 7.0pt)[应用], anchor: "center")
  draw.content(P(1050, 535), text(size: 7.0pt)[储能容量], anchor: "center")
  for (xx, lab) in ((795, "10 kW"), (1055, "1 MW"), (1313, "1 GW")) {
    draw.content(P(xx, 492), text(size: 6.3pt, lab), anchor: "center")
  }

  // 应用椭圆
  bubble(1171.5, 221, 171.5, 136, c-other, [其他 \ 备用服务], ty: 262)
  bubble(1131.5, 125.5, 91.5, 27.5, c-black, [黑启动])
  bubble(992.5, 165, 187.5, 15, c-td, [输配电 \ 延迟])
  bubble(1089, 195.5, 161, 18, c-load, [负荷跟踪])
  bubble(1002.5, 361, 217.5, 62, c-freq, [频率支撑 \ 一次备用])
  bubble(985, 443, 195, 26, c-volt, [电压控制])
})
