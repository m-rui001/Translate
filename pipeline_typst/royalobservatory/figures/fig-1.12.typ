// ============================================================
// 图 1.12 黄铜望远镜筒与木盒（照片矢量示意）
// 原图：figures/fig-1.12.jpg（901×2050 px）
// 白底上斜放的黄铜镜筒（左上）与深色木盒（右下）；以分段色带近似金属与木材。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 901
#let PH = 2050
#let W = 9.0
#let u = W / PW
#let P(x, y) = (x * u, -y * u)
#let S(col, t) = (paint: col, thickness: t)

#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "en")

// 沿斜轴定义局部坐标：p0 为起点，v 为单位方向，n 为法向
#let p0 = (58, 72)
#let p1 = (824, 1992)
#let dx = p1.at(0) - p0.at(0)
#let dy = p1.at(1) - p0.at(1)
#let L = calc.sqrt(dx * dx + dy * dy)
#let vx = dx / L
#let vy = dy / L
#let nx = -vy
#let ny = vx
// 局部 (t 沿轴像素, s 法向像素) → 画布坐标
#let L2P(t, s) = (p0.at(0) + vx * t + nx * s, p0.at(1) + vy * t + ny * s)
#let quad(t0, t1, s0, s1, fill, stroke: none) = {
  let a = L2P(t0, s0)
  let b = L2P(t1, s0)
  let c = L2P(t1, s1)
  let d = L2P(t0, s1)
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), P(c.at(0), c.at(1)), P(d.at(0), d.at(1)),
    fill: fill, stroke: stroke, close: true)
}
// 椭圆端盖（法向半径 rs，轴向半径 rt）
#let cap(t, rs, rt, fill) = {
  let c = L2P(t, 0)
  draw.circle(P(c.at(0), c.at(1)), radius: (rt * u, rs * u), fill: fill, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---- 木盒（右下方，深棕）----
  quad(1185, 1955, -94, 94, rgb("#4a2a18"))
  quad(1185, 1955, -94, -62, rgb("#6a4128"))
  quad(1185, 1955, 58, 94, rgb("#2e1a10"))
  quad(1185, 1955, -94, -82, rgb("#7a5235"))
  // 盒底端面
  quad(1935, 1965, -94, 94, rgb("#2a1810"))
  // 木盒上的铜牌
  quad(1590, 1665, -42, 42, rgb("#c9a444"))
  quad(1598, 1657, -32, 32, rgb("#b08c34"))
  // 木盒侧面金属小件
  quad(1410, 1520, 58, 82, rgb("#8a7a55"))
  quad(1760, 1790, 72, 94, rgb("#9a8a60"))
  // 盒口铜片与铆钉
  quad(1170, 1215, -100, 100, rgb("#8a6a3a"))
  for k in range(4) {
    let c = L2P(1192, -70 + k * 46)
    draw.circle(P(c.at(0), c.at(1)), radius: 8 * u, fill: rgb("#b89a5a"), stroke: none)
  }
  // 盒左/右边缘金属包边
  quad(1215, 1930, -94, -86, rgb("#8a8a82"))
  quad(1215, 1930, 86, 94, rgb("#75736c"))

  // ---- 黄铜镜筒分段 ----
  // 主筒：顶段细、中段略粗、分段环
  // 顶段（目镜端）
  quad(0, 120, -36, 36, rgb("#c9971e"))
  quad(0, 120, -36, -16, rgb("#e2b53c"))
  quad(0, 120, 22, 36, rgb("#8f6a12"))
  cap(0, 36, 10, rgb("#a87d18"))
  // 缎面分段
  let segs = ((120, 330, 38), (330, 750, 40), (750, 1180, 41))
  for (t0, t1, r) in segs {
    quad(t0, t1, -r, r, rgb("#c28f1c"))
    quad(t0, t1, -r, -r * 0.38, rgb("#dfb23a"))
    quad(t0, t1, -r * 0.38, r * 0.1, rgb("#cfa12a"))
    quad(t0, t1, r * 0.45, r, rgb("#8e6712"))
    // 高光细条
    quad(t0, t1, -r * 0.28, -r * 0.12, rgb("#f0d074"))
  }
  // 各分段铜环
  for t in (118, 328, 748, 1178) {
    quad(t - 7, t + 7, -45, 45, rgb("#a87d18"))
    quad(t - 7, t + 7, -45, -28, rgb("#d8ad3a"))
  }
  // 白色标签纸（中部）
  quad(765, 810, -41, 7, rgb("#f2f0ea"))
  // 筒身小旋钮/卡扣
  quad(150, 175, -62, -36, rgb("#b08a24"))
  quad(156, 170, 36, 56, rgb("#8e6712"))
  quad(1100, 1126, 41, 66, rgb("#a87d18"))
  quad(1150, 1168, 41, 60, rgb("#8e6712"))
  quad(1000, 1020, -52, -41, rgb("#9a7418"))
  quad(1050, 1070, 41, 56, rgb("#8e6712"))

  // 镜筒与盒子的铜接头（底部）
  quad(1160, 1210, -43, 43, rgb("#b98a22"))
  quad(1160, 1210, -43, -20, rgb("#d9ab3c"))
  quad(1160, 1210, 22, 43, rgb("#8a6412"))
})
