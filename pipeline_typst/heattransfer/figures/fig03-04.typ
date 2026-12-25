// =====================================================================
// 图 3.4 —— 螺旋盘管换热器：实物照片与流动图案平面图
// 原图：figures/fig03-04.png（1630×921 px）
// 说明：左侧实物照片用灰阶矢量螺旋示意近似；右侧为平面流动图。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let Hpx = 921
#let u = W / 1630
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

// 阿基米德螺旋线
#let spiral(cx, cy, r0, r1, turns, n: 180) = {
  let pts = ()
  for i in range(n) {
    let t = i / (n - 1)
    let a = t * turns * 2 * calc.pi
    let r = r0 + (r1 - r0) * t
    pts.push(P(cx + r * calc.cos(a), cy + r * calc.sin(a)))
  }
  pts
}

#context canvas({
  draw.rect(P(0, 0), P(1630, 921), fill: white, stroke: none)

  // ================= 左：照片（灰阶示意） =================
  let px0 = 60
  let py0 = 215
  let px1 = 660
  let py1 = 760
  draw.rect(P(px0, py0), P(px1, py1), fill: rgb("#dedede"), stroke: 1.4pt)
  // 背景深浅
  draw.rect(P(px0 + 10, py0 + 10), P(px1 - 10, py1 - 10), fill: rgb("#e9e9e9"), stroke: none)
  let cx = 360
  let cy = 500
  // 螺旋盘管的亮/暗线（多层）
  for k in range(8) {
    let pts = spiral(cx, cy, 35 + k * 4, 265 - k * 3, 4.2, n: 220)
    draw.line(..pts, stroke: (paint: if calc.rem(k, 2) == 0 { rgb("#f5f5f5") } else { rgb("#555") }, thickness: (if calc.rem(k, 2) == 0 { 4pt } else { 2pt })))
  }
  // 中心立管
  draw.rect(P(cx - 60, cy - 135), P(cx + 10, cy - 25), fill: rgb("#c9c9c9"), stroke: 1.4pt)
  draw.arc(P(cx - 25, cy - 135), radius: 17 * u * 1cm, start: 180deg, stop: 360deg, stroke: 1.4pt)
  // 底部引出弯管
  draw.line(..(P(330, 640), P(300, 720), P(250, 760), P(250, 810)), curve: "catmull-rom", stroke: (paint: rgb("#8a8a8a"), thickness: 10pt))
  draw.line(..(P(330, 640), P(300, 720), P(250, 760), P(250, 810)), curve: "catmull-rom", stroke: (paint: rgb("#d8d8d8"), thickness: 4pt))
  draw.content(P(360, 805), text(size: fs(24))[内部管束], anchor: "center")

  // ================= 右：平面流动图 =================
  let ox = 1230
  let oy = 450
  // 外壳圆
  draw.circle(P(ox, oy), radius: 330 * u * 1cm, fill: white, stroke: 2.4pt)
  // 外壳边缘的 6 个螺栓孔
  for i in range(6) {
    let a = i / 6 * 2 * calc.pi + 0.4
    draw.circle(P(ox + 290 * calc.cos(a), oy + 290 * calc.sin(a)), radius: 16 * u * 1cm, fill: white, stroke: 1.6pt)
  }
  // 内部盘管（多层螺旋，灰色带）
  for k in range(6) {
    let pts = spiral(ox, oy, 40, 235, 5.5, n: 300)
    draw.line(..pts, stroke: (paint: rgb("#c9c9c9"), thickness: 6pt))
  }
  for k in range(6) {
    let pts = spiral(ox, oy, 40, 235, 5.5, n: 300)
    draw.line(..pts, stroke: (paint: rgb("#333"), thickness: 1.2pt))
  }
  // 外壳内壁斜线环
  for i in range(90) {
    let a = i / 90 * 2 * calc.pi
    draw.line(P(ox + 238 * calc.cos(a), oy + 238 * calc.sin(a)), P(ox + 285 * calc.cos(a + 0.1), oy + 285 * calc.sin(a + 0.1)), stroke: 0.9pt)
  }
  // 流动箭头（沿螺旋）
  let flowpts = spiral(ox, oy, 120, 190, 2.0, n: 60)
  // 取几个箭头方向
  for idx in (8, 22, 36, 50) {
    let p1 = flowpts.at(idx)
    let p2 = flowpts.at(calc.min(idx + 3, 59))
    draw.line(p1, p2, stroke: 2pt)
    draw.circle(p2, radius: 3 * u * 1cm, fill: black, stroke: none)
  }
  // 内部小螺旋中心
  draw.circle(P(ox, oy), radius: 35 * u * 1cm, fill: white, stroke: 1.6pt)
  let pts0 = spiral(ox, oy, 4, 30, 2.5, n: 60)
  draw.line(..pts0, stroke: 1.4pt)

  // Shell 标注
  draw.line(P(ox + 250, oy - 195), P(1470, 175), stroke: 1.4pt)
  draw.content(P(1480, 165), text(size: fs(24))[壳体], anchor: "west")
  // Internal tubing 标注（左下）
  draw.line(P(ox - 195, oy + 105), P(990, 720), stroke: 1.4pt)
  draw.content(P(860, 745), text(size: fs(21))[内部], anchor: "center")
  draw.content(P(860, 775), text(size: fs(21))[管束], anchor: "center")
  draw.content(P(1190, 850), text(size: fs(22))[显示流动形式的俯视图], anchor: "center")
})
