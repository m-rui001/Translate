// 图 5.10 胀裂力与摩擦力之间的力矩平衡（七丝钢绞线横截面受力）
#set page(width: 15cm, height: 6.55cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.4pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 6.55)
  let cx = 3.7
  let cy = 3.25
  let R = 0.82
  // 中心丝与外丝
  circle((cx, cy), radius: 0.62, fill: rgb("#e8e8e8"), stroke: 0.7pt + ink)
  for k in range(6) {
    let a = (90 - k * 60) * calc.pi / 180
    circle((cx + 1.15 * calc.cos(a), cy + 1.15 * calc.sin(a)), radius: 0.62, fill: rgb("#e8e8e8"), stroke: 0.7pt + ink)
  }
  // 三个红色胀裂力箭头（外丝外侧）
  for k in range(3) {
    let a = (30 - k * 120) * calc.pi / 180
    let p0 = (cx + 1.85 * calc.cos(a), cy + 1.85 * calc.sin(a))
    let p1 = (cx + 2.25 * calc.cos(a), cy + 2.25 * calc.sin(a))
    arrow(p0, p1, col: red, th: 1.1pt)
  }
  // 外丝上摩擦/承压箭头与角度 θ_p
  for k in range(6) {
    let a = (90 - k * 60) * calc.pi / 180
    let ox = cx + 1.15 * calc.cos(a)
    let oy = cy + 1.15 * calc.sin(a)
    // 切向小箭头
    let ta = a + calc.pi / 2
    arrow((ox + 0.45 * calc.cos(a), oy + 0.45 * calc.sin(a)), (ox + 0.45 * calc.cos(a) + 0.42 * calc.cos(ta), oy + 0.45 * calc.sin(a) + 0.42 * calc.sin(ta)), th: 0.65pt)
  }
  lbl(cx + 0.15, cy + 1.85, [$F_p$], size: 7.4pt, style: "italic")
  lbl(cx + 0.55, cy + 1.25, [$θ_p$], size: 7.4pt, style: "italic")
  lbl(cx - 1.55, cy - 1.55, [$F_p$], size: 7.4pt, style: "italic")
  lbl(cx + 1.5, cy - 1.6, [$F_p$], size: 7.4pt, style: "italic")

  // 右侧公式
  content((7.2, 5.5), anchor: "north-west", text(size: 7.4pt)[$F_p = 2 frac(d F_(r i b) sin θ_p, cos θ_p)$])
  content((7.2, 4.9), anchor: "north-west", text(size: 7.4pt)[$F_p = 2 frac(F_(r i b) s i n θ_p, cos θ_p)$])
  // 下部受力示意（三个外丝接触）
  let bx = 9.6
  let by = 2.3
  circle((bx, by + 1.0), radius: 0.55, fill: rgb("#e8e8e8"), stroke: 0.7pt + ink)
  circle((bx - 0.8, by - 0.1), radius: 0.55, fill: rgb("#e8e8e8"), stroke: 0.7pt + ink)
  circle((bx + 0.8, by - 0.1), radius: 0.55, fill: rgb("#e8e8e8"), stroke: 0.7pt + ink)
  arrow((bx - 0.55, by + 0.75), (bx + 0.7, by + 1.45), col: red, th: 0.9pt)
  arrow((bx - 0.9, by + 0.35), (bx + 0.4, by + 1.25), col: ink, th: 0.8pt)
  lbl(bx - 1.0, by + 0.15, [$F_p$], size: 7.4pt, style: "italic")
  lbl(bx + 0.35, by + 1.65, [$F_(r i b)$], size: 7.4pt, style: "italic")
  lbl(bx - 0.2, by - 0.75, [$θ_p$], size: 7.4pt, style: "italic")
})
