// 图 5.3 钢绞线微段：a 纵向投影；b 外丝肋有效承压面
#set page(width: 12cm, height: 2.3cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.4pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(12, 2.3)
  // ---------- (a) 横截面扭转投影 ----------
  // 6 根外丝圆 + 中心丝
  let cx = 2.4
  let cy = 1.2
  circle((cx, cy), radius: 0.24, fill: white, stroke: 0.7pt + ink)
  for k in range(6) {
    let a = (90 - k * 60) * calc.pi / 180
    let ox = cx + 0.48 * calc.cos(a)
    let oy = cy + 0.48 * calc.sin(a)
    circle((ox, oy), radius: 0.25, fill: white, stroke: 0.7pt + ink)
    // 扭转角箭头（蓝色弧）
  }
  // 扭转方向
  lbl(0.65, 1.55, [扭转方向], size: 7pt)
  // 蓝色弯曲箭头（扭转）
  let arc(cx0, cy0, r, a0, a1, col, th: 0.9pt) = {
    let ps = ()
    for i in range(17) {
      let t = a0 + (a1 - a0) * i / 16
      ps.push((cx0 + r * calc.cos(t), cy0 + r * calc.sin(t)))
    }
    line(..ps, stroke: (paint: col, thickness: th))
    let pe = ps.at(16)
    let pprev = ps.at(15)
    let ang = calc.atan2(pe.at(1) - pprev.at(1), pe.at(0) - pprev.at(0))
    line(pe, (pe.at(0) - 0.12 * calc.cos(ang - 0.5rad), pe.at(1) - 0.12 * calc.sin(ang - 0.5rad)), stroke: th + col)
    line(pe, (pe.at(0) - 0.12 * calc.cos(ang + 0.5rad), pe.at(1) - 0.12 * calc.sin(ang + 0.5rad)), stroke: th + col)
  }
  arc(cx, cy, 0.9, 200deg, 330deg, blue, th: 1.0pt)
  arc(cx, cy, 0.9, 20deg, 150deg, blue, th: 1.0pt)
  // 微段投影与 dθ
  line((cx - 0.85, cy), (cx + 0.95, cy), stroke: 0.5pt + red, dash: "dashed")
  line((cx, cy - 0.85), (cx, cy + 0.85), stroke: 0.5pt + red, dash: "dashed")
  lbl(cx + 0.95, cy + 0.25, [$r$], size: 7.5pt, style: "italic")
  lbl(cx + 0.25, cy + 0.35, [$d θ$], size: 7pt, style: "italic")
  lbl(cx + 0.55, cy - 0.35, [$d A$], size: 7pt, style: "italic")
  lbl(cx, 0.15, [(a)], size: 9pt)

  // ---------- (b) 外丝肋有效承压面（扇形截面） ----------
  let bx = 7.1
  let by = 1.15
  let R = 0.9
  // 右侧半圆扇面（从 -30° 到 90°）
  let p0 = (bx + R * calc.cos(-30deg), by + R * calc.sin(-30deg))
  let p1 = (bx + R * calc.cos(90deg), by + R * calc.sin(90deg))
  let ps = ()
  for i in range(25) {
    let t = -30deg + (120deg) * i / 24
    ps.push((bx + R * calc.cos(t), by + R * calc.sin(t)))
  }
  // 阴影承压面（蓝色弧 + 弦）
  poly(ps + ((bx, by),), fill: rgb("#3157a4"), col: ink, th: 0.7pt, close: true)
  // 白色细弧面（外轮廓）
  line(..ps, stroke: 1.6pt + rgb("#e8eef8"))
  line((bx, by), (bx + R * calc.cos(-30deg), by + R * calc.sin(-30deg)), stroke: 0.7pt + ink)
  line((bx, by), (bx, by + R), stroke: 0.7pt + ink)
  // 坐标轴 x 向右，标注 -π/6、π/2
  arrow((bx, by), (bx + R + 0.55, by), th: 0.7pt)
  lbl(bx + R + 0.62, by + 0.06, [$x$], size: 8pt, style: "italic")
  lbl(bx - 0.05, by - 0.25, [$2r_e$], size: 7.5pt, style: "italic")
  lbl(bx + 0.22, by + 0.62, [$θ$], size: 7.5pt, style: "italic")
  lbl(bx + 0.52, by + 0.35, [$d_0$], size: 7.5pt, style: "italic")
  lbl(bx + 0.15, by + R + 0.12, [$h_w$], size: 7.5pt, style: "italic")
  lbl(bx + R * 0.55, by - 0.25, [$π\/2$], size: 6.6pt)
  lbl(bx + R * 0.98, by - 0.05, [$-π\/6$], size: 6.6pt)
  lbl(bx, 0.15, [(b)], size: 9pt)
})
