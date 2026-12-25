// =====================================================================
// 图 2.14 —— 总热阻随临界半径比 rcrit/ri 的变化（导热+对流）
// 原图：figures/fig02-14.png（1182×759 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let Hpx = 759
#let u = W / 1182
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

// 坐标：r过ri ∈ [0,3] → x ∈ [180,1100]；Rt ∈ [0,4] → y ∈ [700,160]
#let xr(v) = 180 + v / 3 * 920
#let yt(v) = 700 - v / 4 * 540

#context canvas({
  draw.rect(P(0, 0), P(1182, 759), fill: white, stroke: none)

  // 图框
  draw.rect(P(180, 160), P(1100, 700), stroke: 2pt)

  // 纵轴刻度与标题
  for v in (0, 1, 2, 3, 4) {
    draw.line(P(170, yt(v)), P(180, yt(v)), stroke: 1.4pt)
    draw.content(P(160, yt(v)), text(size: fs(22))[#v], anchor: "east")
  }
  draw.content(P(70, 430), rotate(-90deg, reflow: true, text(size: fs(25))[热阻 $R_t$（K/W）]), anchor: "center")
  // 横轴刻度（无数字），x 轴标题缺失于原图
  for v in (0.5, 1.0, 1.5, 2.0, 2.5) {
    draw.line(P(xr(v), 700), P(xr(v), 690), stroke: 1.2pt)
  }
  draw.line(P(xr(1.5), 700), P(xr(1.5), 690), stroke: 1.2pt)

  // 总热阻实线（U 形：约 3.2 起步，在 rcrit/ri 处最低约 3.0，再上升）
  let pts = ()
  for i in range(41) {
    let r = i / 40 * 3
    let rt = 3.15 - 0.35 * calc.exp(-((r - 1.0) / 0.55) * ((r - 1.0) / 0.55)) + 0.11 * r
    pts.push(P(xr(r), yt(rt)))
  }
  draw.line(..pts, stroke: 2.2pt, curve: "catmull-rom")

  // 水平虚线（总热阻渐近线）~3.15
  draw.line(P(xr(0), yt(3.15)), P(xr(3), yt(3.15)), stroke: (paint: black, thickness: 1.4pt, dash: "dashed"))

  // Rt_cond 虚线：从 0 线性上升至 ~2.4
  draw.line(P(xr(0), yt(0)), P(xr(3), yt(2.4)), stroke: (paint: black, thickness: 1.6pt, dash: "dashed"))
  draw.content(P(xr(2.55), yt(2.35)), text(size: fs(20))[$R_("tcond")$], anchor: "west")

  // Rt_conv 虚线：从 ~3.15 下降至 ~1.0（双曲线 1/r）
  let pts2 = ()
  for i in range(41) {
    let r = 0.1 + i / 40 * 2.9
    let rt = 3.15 / r
    if rt <= 4 {
      pts2.push(P(xr(r), yt(rt)))
    }
  }
  draw.line(..pts2, stroke: (paint: black, thickness: 1.6pt, dash: "dashed"), curve: "catmull-rom")
  draw.content(P(xr(2.45), yt(0.95)), text(size: fs(20))[$R_("tconv")$], anchor: "west")

  // 竖直虚线 rcrit/ri（红色）与另一条黑虚线
  draw.line(P(xr(1.0), yt(0)), P(xr(1.0), yt(3.15)), stroke: (paint: rgb("#a21c1c"), thickness: 1.8pt, dash: "dashed"))
  draw.content(P(xr(1.15), yt(2.65)), text(size: fs(21), fill: rgb("#a21c1c"))[$r_("crit") \/ r_i$], anchor: "west")
  draw.line(P(xr(2.2), yt(0)), P(xr(2.2), yt(3.15)), stroke: (paint: black, thickness: 1.4pt, dash: "dashed"))

  // 顶部标注
  draw.content(P(xr(1.7), yt(3.55)), text(size: fs(22))[$R_t = R_("tconv") + R_("tcond")$], anchor: "center")
})
