// =====================================================================
// 图 4.6 —— 位移距离（Displacement distance）随应变（Strain s/s_c）的变化曲线
// 原图：figures/fig_4_6.png（669×494 px）
// 主图：空心圆数据点 + 光滑曲线，x 0…1，y 0…0.12 Å；
// 内插图：变形单元示意——平行四边形内 4 个白色空位圈 + 4 个灰色原子及位移箭头。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 669
#let H = 494
#let wcm = 14.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 16pt, lang: "en")

#let ink = rgb("#111111")

// 坐标框
#let x0 = 99
#let x1 = 652
#let y0 = 19
#let y1 = 421
#let DX(d) = x0 + d * (x1 - x0)
#let DY(v) = y1 - v / 0.12 * (y1 - y0)

// 折线
#let pline(pts, col: ink, th: 1.2pt) = {
  for i in range(pts.len() - 1) {
    let a = pts.at(i)
    let b = pts.at(i + 1)
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: col + th)
  }
}

// 位移箭头（针形：细杆 + 实心三角头）
#let varrow(a, b, th: 1.4pt, head: 10, hw: 4.0) = {
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let n = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / n
  let uy = dy / n
  draw.line(P(a.at(0), a.at(1)), P(b.at(0) - ux * head * 0.8, b.at(1) - uy * head * 0.8), stroke: ink + th)
  let tip = (b.at(0), b.at(1))
  let base = (b.at(0) - ux * head, b.at(1) - uy * head)
  let qx = -uy * hw
  let qy = ux * hw
  draw.line(
    P(tip.at(0), tip.at(1)), P(base.at(0) - qx, base.at(1) - qy), P(base.at(0) + qx, base.at(1) + qy),
    close: true, fill: ink, stroke: ink + 0.4pt,
  )
}

// 灰色原子（渐变球）
#let grey-atom(c, r: 7.5) = {
  draw.circle(
    P(c.at(0), c.at(1)), radius: r * u,
    fill: gradient.radial(center: (35%, 35%), radius: 80%, (rgb("#d0d0d0"), 0%), (rgb("#8a8a8a"), 55%), (rgb("#6a6a6a"), 100%)),
    stroke: rgb("#444444") + 1.4pt,
  )
}
// 白色空位圈
#let white-site(c, r: 7.5) = {
  draw.circle(P(c.at(0), c.at(1)), radius: r * u, fill: white, stroke: rgb("#333333") + 1.8pt)
}

// 数据点：应变 s/s_c = 0, 0.05, …, 1.00（按原图逐点量取）
#let data = (
  (0.00, 0.0000), (0.05, 0.0057), (0.10, 0.0121), (0.15, 0.0157), (0.20, 0.0203),
  (0.25, 0.0261), (0.30, 0.0290), (0.35, 0.0330), (0.40, 0.0363), (0.45, 0.0409),
  (0.50, 0.0449), (0.55, 0.0493), (0.60, 0.0542), (0.65, 0.0590), (0.70, 0.0649),
  (0.75, 0.0712), (0.80, 0.0787), (0.85, 0.0866), (0.90, 0.0955), (0.95, 0.1055),
  (1.00, 0.1197),
)

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // —— 坐标框 ——
  draw.rect(P(x0, y0), P(x1, y1), stroke: ink + 1.2pt)

  // x 刻度：主刻度 0.2，次刻度 0.1
  for k in range(0, 6) {
    let d = k * 0.2
    let x = DX(d)
    draw.line(P(x, y1), P(x, y1 - 9), stroke: ink + 1.1pt)
    draw.line(P(x, y0), P(x, y0 + 9), stroke: ink + 1.1pt)
    let lbl = if k == 0 { "0" } else if k == 5 { "1" } else { "0." + str(k * 2) }
    draw.content(P(x, y1 + 19), text(size: 12pt)[#lbl], anchor: "center")
  }
  for k in range(5) {
    let kk = k * 2 + 1
    let x = DX(kk * 0.1)
    draw.line(P(x, y1), P(x, y1 - 4), stroke: ink + 0.9pt)
    draw.line(P(x, y0), P(x, y0 + 4), stroke: ink + 0.9pt)
  }
  // y 刻度：主刻度 0.02，次刻度 0.01
  for k in range(0, 7) {
    let v = k * 0.02
    let y = DY(v)
    draw.line(P(x0, y), P(x0 + 9, y), stroke: ink + 1.1pt)
    draw.line(P(x1, y), P(x1 - 9, y), stroke: ink + 1.1pt)
    let lbl = if k == 0 { "0" } else { str(v) }
    draw.content(P(x0 - 6, y), text(size: 12pt)[#lbl], anchor: "east")
  }
  for k in range(6) {
    let kk = k * 2 + 1
    let y = DY(kk * 0.01)
    draw.line(P(x0, y), P(x0 + 4, y), stroke: ink + 0.9pt)
    draw.line(P(x1, y), P(x1 - 4, y), stroke: ink + 0.9pt)
  }

  // —— 主曲线与空心圆数据点 ——
  let pts = data.map(q => (DX(q.at(0)), DY(q.at(1))))
  pline(pts, th: 1.5pt)
  for c in pts {
    draw.circle(P(c.at(0), c.at(1)), radius: 4.3 * u, fill: white, stroke: ink + 1.1pt)
  }

  // —— 内插图：变形单元（平行四边形 + 8 个占位 + 位移箭头）——
  // 先画箭头（位于原子之下，箭头从原子中心指出）
  varrow((220, 72), (201, 50))
  varrow((257.5, 112.5), (238.8, 91.3))
  varrow((327.5, 100), (345, 118.8))
  varrow((200, 141.3), (217.5, 161.3))
  varrow((295, 153.8), (278.8, 133.8))
  varrow((236.3, 181.3), (253.8, 202.5))
  varrow((167.5, 195), (148.8, 176.3))
  varrow((275, 222.5), (292.5, 242.5))

  // 平行四边形边框（线框不遮挡箭头，仅描边）
  draw.line(
    P(171, 65), P(339, 65), P(323, 230), P(156, 230),
    close: true, fill: none, stroke: ink + 1.2pt,
  )

  // 占位：白色空位圈 / 灰色原子
  white-site((220, 72))
  grey-atom((257.5, 112.5))
  grey-atom((327.5, 100))
  white-site((200, 141.3))
  white-site((295, 153.8))
  grey-atom((236.3, 181.3))
  grey-atom((167.5, 195))
  white-site((275, 222.5))

  // —— 轴标题 ——
  draw.content(P(375, 468), text(size: 13pt)[应变（$s \/ s_c$）], anchor: "center")
  draw.content(
    P(24, 220),
    box(rotate(-90deg, reflow: true, text(size: 13pt)[位移距离（Å）])),
    anchor: "center",
  )
})
