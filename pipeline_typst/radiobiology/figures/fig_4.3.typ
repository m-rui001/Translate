// =====================================================================
// 图 4.3 —— 电离信号响应随外加电压的变化
// 上曲线（蓝）为强电离粒子（α），下曲线（紫）为弱电离粒子（β）；
// 由左至右依次为电离室区、正比区、盖革区与放电区。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let u = W / 800
#set page(width: W * 1cm, height: 540 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

#let c-alpha = rgb(40, 95, 170)
#let c-beta = rgb(160, 60, 150)

// 绘图映射：电压 0..1000 V → x 90..730；离子对数 10^0..10^10 → y 470..70
#let vx(v) = 90 + v / 1000 * 640
#let iy(e) = 470 - e / 10 * 400

#context canvas({
  draw.rect(P(0, 0), P(800, 540), fill: white, stroke: none)

  // ================= 坐标轴 =================
  draw.line(P(90, 70), P(90, 470), P(735, 470), stroke: 1.4pt + black)
  // y 轴对数刻度
  for k in range(6) {
    let e = k * 2
    let y = iy(e)
    draw.line(P(82, y), P(90, y), stroke: 1pt + black)
    draw.content(P(76, y), text(size: 9.5pt)[10#super[#e]], anchor: "mid-east")
  }
  draw.content(P(35, 270), rotate(-90deg, reflow: true, text(size: 11.5pt)[离子对数]), anchor: "center")
  // x 轴刻度
  for k in range(5) {
    let v = k * 250
    let x = vx(v)
    draw.line(P(x, 470), P(x, 462), stroke: 1pt + black)
    draw.content(P(x, 490), text(size: 9.5pt)[#v], anchor: "center")
  }
  draw.content(P(410, 520), text(size: 12pt)[工作电压 (V)], anchor: "center")

  // ================= 各工作区间的竖虚线 =================
  for v in (135, 410, 620, 880) {
    draw.line(P(vx(v), 70), P(vx(v), 470), stroke: (paint: black, thickness: 1pt, dash: "dashed"))
  }
  // 区域标签（竖排）
  draw.content(P(vx(270), 300), rotate(-90deg, reflow: true, text(size: 10.5pt)[电离室区]), anchor: "center")
  draw.content(P(vx(515), 300), rotate(-90deg, reflow: true, text(size: 10.5pt)[正比区]), anchor: "center")
  draw.content(P(vx(750), 300), rotate(-90deg, reflow: true, text(size: 10.5pt)[盖革区]), anchor: "center")
  draw.content(P(vx(940), 300), rotate(-90deg, reflow: true, text(size: 10.5pt)[放电区]), anchor: "center")

  // ================= α 曲线（蓝） =================
  let alpha-pts = ((25, 1.6), (50, 2.6), (80, 3.6), (130, 4.1), (200, 4.25), (300, 4.35), (400, 4.55),
    (480, 5.2), (550, 6.0), (610, 6.8), (660, 7.4), (712, 8.2), (752, 8.7), (800, 9.3), (855, 10.0), (880, 10.5))
  let ap = ()
  for (v, e) in alpha-pts { ap.push(P(vx(v), iy(e))) }
  draw.line(..ap, stroke: 2.2pt + c-alpha)

  // ================= β 曲线（紫） =================
  let beta-pts = ((30, 0.5), (60, 1.4), (100, 2.5), (140, 3.1), (220, 3.2), (320, 3.35), (410, 3.5),
    (480, 4.3), (540, 5.3), (590, 6.3), (630, 6.9), (680, 7.4), (750, 8.0), (820, 8.8), (880, 9.6), (905, 10.2))
  let bp = ()
  for (v, e) in beta-pts { bp.push(P(vx(v), iy(e))) }
  draw.line(..bp, stroke: 2.2pt + c-beta)

  // ================= 图例 =================
  draw.line(P(120, 105), P(160, 105), stroke: 2.2pt + c-alpha)
  draw.content(P(170, 105), text(size: 11pt)[α（强电离粒子）], anchor: "mid-west")
  draw.line(P(120, 132), P(160, 132), stroke: 2.2pt + c-beta)
  draw.content(P(170, 132), text(size: 11pt)[β（弱电离粒子）], anchor: "mid-west")
})