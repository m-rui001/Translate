// =====================================================================
// 图 8.24 —— 斜率 a（左轴）与相变载荷 P_t（右轴）随界面类型变化
// 原图：figures/fig_8_24.png（669×489）
// 三类位置：γ/α′ 界面（方）、γ/γ 晶界（圆）、γ 晶粒内部（菱形）；
// 三种条件颜色：蓝 = 稳定 γ 塑性变形阶段，绿 = 亚稳 γ 第 I 阶段，红 = 亚稳 γ 的 P_t。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_p2r2.typ": p2-kit

#let W = 669
#let H = 489
#let wcm = 12.0
#let (u, P, ln, rect, circ, ell, txt, arrow, marker, err) = p2-kit(W, H, wcm: wcm)

// 坐标映射：绘图框 x 104–573，y 128（0.04 / 2000）–470（0）
#let py(v) = 470 - v / 0.04 * 342

#let cblue = rgb("#23399c")
#let cgreen = rgb("#158f1e")
#let cred = rgb("#e02a22")

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 11pt, lang: "en")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 顶部三行彩色说明文字（右对齐） ----------------
  txt(586, 25, [稳定 $gamma$ 塑性变形阶段的 $a$；], size: 13.5pt, fill: cblue, anchor: "east")
  txt(586, 58, [亚稳 $gamma$ 第 I 阶段的 $a$；], size: 13.5pt, fill: cgreen, anchor: "east")
  txt(586, 91, [亚稳 $gamma$ 的 $P_t$。], size: 13.5pt, fill: cred, anchor: "east")

  // ---------------- 坐标框与坐标轴 ----------------
  rect(104, 128, 573, 470, stroke: black + 1.0pt)

  // 左 y 轴：0–0.04，主刻度 0.01，小刻度 0.005
  for i in range(0, 9) {
    let v = i * 0.005
    let len = if calc.rem(i, 2) == 0 { 7 } else { 4 }
    draw.line(P(104, py(v)), P(104 + len, py(v)), stroke: black + 1.0pt)
  }
  let ylab = ("0.00", "0.01", "0.02", "0.03", "0.04")
  for i in range(0, 5) {
    txt(96, py(i * 0.01), ylab.at(i), size: 11pt, anchor: "east")
  }

  // 右 y 轴：0–2000 µN，刻度 500
  for i in range(0, 5) {
    draw.line(P(573, py(i * 0.01)), P(566, py(i * 0.01)), stroke: black + 1.0pt)
    txt(581, py(i * 0.01), str(i * 500), size: 11pt, anchor: "west")
  }

  // 底部三个分类位置刻度（无文字标签）
  for x in (222, 338, 455) {
    draw.line(P(x, 470), P(x, 461), stroke: black + 1.0pt)
  }

  // 左 / 右轴标题
  txt(28, 300, [斜率 $a$（µN/nm²）], size: 11.5pt, rot: -90deg)
  txt(641, 300, [转变载荷，$P_t$（$mu$N）], size: 11.5pt, rot: 90deg)

  // ---------------- 数据点（误差棒 + 标记） ----------------
  // 每项：(x, y 像素, 误差上端 y, 误差下端 y, 标记种类, 颜色, 是否空心?)
  let data = (
    (222, 176, 154, 198, "square", cred),
    (222, 193, 186, 214, "square", cgreen),
    (338, 222, 192, 247, "circle", cblue),
    (338, 255, 235, 275, "circle", cgreen),
    (338, 291, 262, 321, "circle", cred),
    (455, 256, 233, 279, "diamond", cblue),
    (455, 356, 347, 363, "diamond", cgreen),
    (455, 366, 357, 376, "diamond", cred),
  )
  for (x, y, yt, yb, kind, col) in data {
    // 误差棒用半透明同色
    let bar = col.transparentize(48%)
    draw.line(P(x, yt), P(x, yb), stroke: bar + 1.6pt)
    draw.line(P(x - 6, yt), P(x + 6, yt), stroke: bar + 1.6pt)
    draw.line(P(x - 6, yb), P(x + 6, yb), stroke: bar + 1.6pt)
    let r = if kind == "diamond" { 9.0 } else { 7.5 }
    marker(kind, x, y, r: r, fill: col, stroke: col + 0.6pt)
  }

  // ---------------- 左下角分类图例 ----------------
  let leg = ((357, "square", [$gamma$/$alpha'$ 界面]), (402, "circle", [$gamma$/$gamma$ 晶界]), (441, "diamond", [$gamma$ 晶粒内部]))
  for (ly, kind, label) in leg {
    marker(kind, 160, ly, r: 8.5, fill: black, stroke: black + 0.5pt)
    txt(176, ly, label, size: 11.5pt, anchor: "west")
  }
})
