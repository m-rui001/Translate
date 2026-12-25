// ── 图 8.1  寄生虫影响群落的三种基本方式（直接、密度介导间接、性状介导间接）──
// 原图 1671×2225：三行 × 两列面板，(a) 直接效应、(b) 密度介导间接效应、
// (c) 性状介导间接效应。每行左侧为「Parasites absent」群落柱状图（物种 A–D），
// 右侧为「Parasites present」柱状图，中间以标有作用途径的空心箭头连接。
// 坐标直接沿用原图像素（左上原点、y 向下）。
#set page(width: 14.6cm, height: 19.241cm, margin: 0.3cm)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1671
#let H = 2225
#let u = 14.0cm / W
#let P(x, y) = (x * u, -(y * u))

// 原图配色：A 深蓝、B 白（黑边）、C 青绿、D 珊瑚红
#let cA = rgb("#42618d")
#let cB = white
#let cC = rgb("#59c9c3")
#let cD = rgb("#eb6e6c")

// 文字辅助：在像素坐标 (x, y) 处居中放置文字，可指定字号、粗细与旋转角
#let T(x, y, body, size: 10pt, weight: "regular", ang: 0deg, fill: black) = draw.content(
  P(x, y),
  text(size: size, weight: weight, fill: fill, rotate(ang, reflow: true, body)),
  anchor: "center",
)

// 空心箭头头（与原图一致：仅描边的三角形，指向右侧）
#let open-arrow(x0, x1, y, th: 1.1pt) = {
  let hw = 19      // 箭头头部半高（px）
  let hl = 34      // 箭头头部长度（px）
  draw.line(P(x0, y), P(x1, y), stroke: (paint: black, thickness: th))
  draw.line(
    P(x1 - hl, y - hw), P(x1, y), P(x1 - hl, y + hw),
    stroke: (paint: black, thickness: th), join: "miter",
  )
}

// 五角星（外接半径 R、内接半径 r），填充色与描边色分别指定
#let star(cx, cy, fill, R: 23, r: 9.5) = {
  let pts = ()
  for i in range(10) {
    let a = -90deg + i * 36deg
    let rad = if calc.even(i) { R } else { r }
    pts.push(P(cx + rad * calc.cos(a), cy + rad * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: (paint: black, thickness: 1.1pt))
}

// 黑色描边小圆（寄生虫符号）
#let symb-circle(cx, cy, fill, R: 16) = draw.circle(
  P(cx, cy), radius: R * u, fill: fill, stroke: (paint: black, thickness: 1.1pt),
)

// 关键种 K 标记：白底黑边圆圈 + 粗体 K
#let key-symbol(cx, cy) = {
  draw.circle(P(cx, cy), radius: 25 * u, fill: white, stroke: (paint: black, thickness: 1.4pt))
  T(cx, cy, [K], size: 11pt, weight: "bold")
}

// 单组柱状图：五条轴线 + 四根相邻柱（A–D）
// ybase 为基线 y，ytop 为纵轴顶端 y；tops 为四根柱顶 y（A、B、C、D）
#let community-chart(xaxis, xend, ybase, ytop, tops, x0) = {
  // 坐标轴（横轴略粗）
  draw.line(P(xaxis, ytop), P(xaxis, ybase), stroke: (paint: black, thickness: 1.2pt))
  draw.line(P(xaxis, ybase), P(xend, ybase), stroke: (paint: black, thickness: 1.2pt))
  // 四根柱：宽 73px，相邻贴合；B 为白底黑边
  let fills = (cA, cB, cC, cD)
  for i in range(4) {
    let xa = x0 + i * 73
    draw.rect(
      P(xa, tops.at(i)), P(xa + 73, ybase),
      fill: fills.at(i), stroke: (paint: black, thickness: 1.1pt),
    )
  }
}

#context canvas({
  // 白色满幅底板，固定画布包围盒
  draw.rect((0pt, 0pt), (14.0cm, -18.641cm), fill: white, stroke: none)

  // ── 顶部两列表头 ─────────────────────────────────────────────
  T(410, 30, [无寄生虫], size: 15.5pt, weight: "bold")
  T(1322, 30, [有寄生虫], size: 15.5pt, weight: "bold")

  // 各行纵向基准（原图像素）：轴线顶、基线
  let rows = (
    (top: 188, base: 628, lettermid: 656, speciesy: 714, abundancey: 408, lefttops: (196, 282, 459, 545), righttops: (458, 367, 547, 584)),
    (top: 878, base: 1318, lettermid: 1362, speciesy: 1420, abundancey: 1119, lefttops: (885, 968, 1148, 1234), righttops: (1148, 885, 1236, 1289)),
    (top: 1649, base: 2089, lettermid: 2137, speciesy: 2205, abundancey: 1875, lefttops: (1657, 1740, 1920, 2006), righttops: (1660, 1743, 2008, 1876)),
  )

  for (ri, r) in rows.enumerate() {
    // ── 左侧「无寄生虫」柱状图：轴线 x=240，柱从 x=314 起 ──
    community-chart(240, 681, r.base, r.top, r.lefttops, 314)
    // ── 右侧「有寄生虫」柱状图：轴线 x=1214，柱从 x=1287 起 ──
    community-chart(1214, 1654, r.base, r.top, r.righttops, 1287)

    // 横轴物种字母 A、B、C、D（左右两图同一 x 位置）
    for (i, l) in ("A", "B", "C", "D").enumerate() {
      T(345 + i * 73, r.lettermid, l, size: 10.5pt, weight: "bold")
    }
    // 横轴标题 Species
  T(447, r.speciesy, [物种], size: 10.5pt, weight: "bold")
  T(1417, r.speciesy, [物种], size: 10.5pt, weight: "bold")

    // 纵轴标题 Abundance（逆时针旋转 90°，自下而上阅读）
    T(198, r.abundancey, [多度], size: 10.5pt, weight: "bold", ang: -90deg)
  }

  // ── 行注：左侧竖排效应类别 ───────────────────────────────────
  T(15, 439, [直接效应], size: 8.5pt, ang: -90deg)
  T(8, 1129, [间接], size: 8.5pt, ang: -90deg)
  T(52, 1129, [密度介导], size: 8.5pt, ang: -90deg)
  T(96, 1129, [效应], size: 8.5pt, ang: -90deg)
  T(8, 1891, [间接], size: 8.5pt, ang: -90deg)
  T(52, 1891, [性状介导], size: 8.5pt, ang: -90deg)
  T(96, 1891, [效应], size: 8.5pt, ang: -90deg)

  // ── 面板 (a)：直接效应 ───────────────────────────────────────
  T(1643, 183, [a], size: 15pt, weight: "bold")
  open-arrow(780, 1119, 368)
  T(949, 342, [存活], size: 10.5pt, weight: "bold")
  T(949, 400, [繁殖], size: 10.5pt, weight: "bold")
  // 右侧柱顶寄生虫符号：A 圆形、B 方形、C 与 D 五角星
  symb-circle(1321, 428, cA)
  draw.rect(P(1383, 320), P(1414, 351), fill: white, stroke: (paint: black, thickness: 1.1pt))
  star(1470, 506, cC)
  star(1544, 544, cD)
  // 物种丰度变化符号：全部为 –
  for (i, l) in ("–", "–", "–", "–").enumerate() {
    T(1322 + i * 73, 655, l, size: 12pt, weight: "bold")
  }

  // ── 面板 (b)：密度介导间接效应 ───────────────────────────────
  T(1645, 868, [b], size: 15pt, weight: "bold")
  open-arrow(780, 1119, 1057)
  T(949, 1031, [种间], size: 10.5pt, weight: "bold")
  T(949, 1085, [相互作用], size: 10.5pt, weight: "bold")
  // 关键种 K 位于左侧 A 柱内；右侧 A 柱内同样标 K，柱顶另有一枚圆形寄生虫符号
  key-symbol(351, 926)
  symb-circle(1321, 1102, cA)
  key-symbol(1321, 1187)
  // 丰度变化：–、+、0、–
  T(1322, 1356, [–], size: 12pt, weight: "bold")
  T(1394, 1356, [+], size: 12pt, weight: "bold")
  T(1469, 1356, [0], size: 12pt, weight: "bold")
  T(1542, 1356, [–], size: 12pt, weight: "bold")

  // ── 面板 (c)：性状介导间接效应 ───────────────────────────────
  T(1641, 1610, [c], size: 15pt, weight: "bold")
  open-arrow(780, 1119, 1939)
  T(949, 1910, [表型], size: 10.5pt, weight: "bold")
  T(949, 1966, [变化], size: 10.5pt, weight: "bold")
  key-symbol(351, 1693)
  symb-circle(1321, 1620, cA)
  key-symbol(1322, 1713)
  // 丰度变化：0、0、–、+
  T(1322, 2131, [0], size: 12pt, weight: "bold")
  T(1394, 2131, [0], size: 12pt, weight: "bold")
  T(1469, 2131, [–], size: 12pt, weight: "bold")
  T(1541, 2131, [+], size: 12pt, weight: "bold")
})
