// 图 2.15 锈蚀预应力钢绞线的本构模型（三维 ρ—σ—ε 示意：不同锈蚀率下的应力—应变骨架）
#set page(width: 13cm, height: 9.25cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 8pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(13, 9.25)

  // 原点、坐标轴端点（cm，y 向上）
  let O = (7.0, 3.0)
  let ex = (12.35, 3.0)
  let ey = (7.0, 8.85)
  let rho-end = (0.85, 0.72)

  // ---------- 四个锈蚀率平面（0 为最前、1 为最左后） ----------
  // t: 沿 ρ 轴的偏移比例；fill: 平面填充色；pts: (ε,σ) 曲线折点（相对该平面原点）
  let planes = (
    (t: 0.00, fill: rgb("#fbe3cf"), edge: luma(170), pts: ((1.55, 4.05), (3.75, 4.75), (4.90, 5.05)), ep: 4.35, epp: 4.60),
    (t: 0.33, fill: rgb("#e39a68"), edge: luma(150), pts: ((1.30, 3.35), (2.95, 3.95), (3.65, 4.20)), ep: 0.22, epp: 0.0),
    (t: 0.66, fill: rgb("#a8795a"), edge: luma(120), pts: ((1.00, 2.60), (2.05, 3.05), (2.55, 3.22)), ep: 0.20, epp: 0.0),
    (t: 1.00, fill: rgb("#9a9a9a"), edge: luma(100), pts: ((0.75, 1.95), (1.40, 2.25), (1.70, 2.35)), ep: 0.18, epp: 0.0),
  )
  let rv = (-3.0, -1.5)
  let org(p) = (O.at(0) + p.t * rv.at(0), O.at(1) + p.t * rv.at(1))

  // 从后往前绘制：背景平面 → 前平面
  for p in planes.rev() {
    let (ox, oy) = org(p)
    let (e3, s3) = p.pts.at(2)
    let W = e3 + 0.42
    let H = s3 + 0.38
    // 平面矩形（虚线边框 + 半透明色块）
    poly(((ox, oy), (ox + W, oy), (ox + W, oy + H), (ox, oy + H)), fill: p.fill, col: p.edge, th: 0.5pt, dash: "dashed", close: true)
  }
  // 各平面上的应力—应变曲线（从后往前）
  for p in planes.rev() {
    let (ox, oy) = org(p)
    let pts = ((ox, oy),) + p.pts.map(q => (ox + q.at(0), oy + q.at(1)))
    ln(pts, col: ink, th: 1.2pt)
  }
  // 各平面的 E_p 坡度三角形（前平面用缩写符号 E_p / E_pp）
  for (i, p) in planes.enumerate() {
    let (ox, oy) = org(p)
    let (e1, s1) = p.pts.at(0)
    let k = s1 / e1
    let base = 0.42
    line((ox + base, oy), (ox + base, oy + base * k), (ox + base + 0.22, oy + base * k), stroke: 0.55pt + ink)
    lbl(ox + base - 0.02, oy + base * k * 0.45 - 0.12, if i == 0 { [$E_p$] } else { [$E_p$] }, size: if i == 0 { 9pt } else { 8pt }, style: "italic")
  }
  // 前平面强化段坡度三角形 E_pp
  {
    let p = planes.at(0)
    let (ox, oy) = org(p)
    let (e2, s2) = p.pts.at(1)
    let (e3, s3) = p.pts.at(2)
    line((ox + e2 + 0.12, oy + s2 + 0.02), (ox + e2 + 0.12, oy + s3 - 0.02), (ox + e3, oy + s3), stroke: 0.55pt + ink)
    lbl(ox + 4.65, oy + 4.70, [$E_(p p)$], size: 9pt, style: "italic")
  }

  // ---------- 坐标轴与 ρ 轴 ----------
  arrow(O, ey, th: 1.25pt)
  arrow(O, ex, th: 1.25pt)
  line(O, rho-end, stroke: 1.15pt + ink)
  // ρ 轴箭头（指向左下）
  arrow((0.95, 0.79), (0.72, 0.66), th: 1.2pt)
  // 轴标
  lbl(ey.at(0) + 0.28, ey.at(1) - 0.15, [σ], size: 10.5pt, style: "italic")
  lbl(ex.at(0) - 0.05, ex.at(1) + 0.28, [ε], size: 10.5pt, style: "italic")
  lbl(0.55, 0.5, [ρ ≤ 27.5%], size: 9.5pt)
  lbl(O.at(0) + 0.28, O.at(1) - 0.26, [0], size: 8.5pt)
  sq(O.at(0), O.at(1), s: 0.07, fill: ink)

  // ---------- 辅助虚线与符号标注 ----------
  // 前平面屈服点/极限点
  let (ox0, oy0) = org(planes.at(0))
  let (e1, s1) = planes.at(0).pts.at(0)
  let (e3, s3) = planes.at(0).pts.at(2)
  let ypy = oy0 + s1
  let ypuy = oy0 + s3
  // f_pu、f_py 水平虚线（向左连到 σ 轴）
  line((O.at(0) - 0.42, ypuy), (ox0 + e3, ypuy), stroke: 0.55pt + ink, dash: "dashed")
  line((O.at(0) - 0.42, ypy), (O.at(0) + 1.72, ypy), stroke: 0.55pt + ink, dash: "dashed")
  // 前平面屈服点竖直虚线（到 ε 轴）
  line((ox0 + e1, oy0), (ox0 + e1, ypy), stroke: 0.5pt + ink, dash: "dashed")
  // 前平面极限点竖直虚线
  line((ox0 + e3, oy0), (ox0 + e3, ypuy), stroke: 0.5pt + ink, dash: "dashed")
  // 斜向虚线：前平面屈服点→后平面疑似屈服点、极限点→后平面极限点（原图透视连线）
  line((ox0 + e1, oy0 - 0.02), (org(planes.at(3)).at(0) + 0.9, org(planes.at(3)).at(1) - 0.02), stroke: 0.45pt + ink, dash: "dashed")
  line((ox0 + e3, oy0), (org(planes.at(1)).at(0) + 3.65, org(planes.at(1)).at(1)), stroke: 0.45pt + ink, dash: "dashed")

  // f 标注（σ 轴左侧）
  lbl(O.at(0) - 0.55, ypuy + 0.12, [$f_(p u)$], size: 9.5pt, style: "italic", anchor: "east")
  lbl(O.at(0) - 0.55, ypy + 0.05, [$f_(p y)$], size: 9.5pt, style: "italic", anchor: "east")
  lbl(O.at(0) - 0.18, ypuy - 0.42, [$f_(p u, c)$], size: 8.5pt, style: "italic", anchor: "east")
  lbl(O.at(0) - 0.18, ypy - 0.34, [$f_(p y, c)$], size: 8.5pt, style: "italic", anchor: "east")
  // 应变标注
  lbl(ox0 + 2.75, oy0 + 0.75, [$ε_(p y)$], size: 9pt, style: "italic")
  lbl(ox0 + 2.75, oy0 - 0.42, [$ε_(p y, c)$], size: 8.5pt, style: "italic")
  lbl(ox0 + 4.75, oy0 + 0.42, [$ε_(p u, c)$], size: 9pt, style: "italic")
  lbl(ex.at(0) - 0.35, ex.at(1) - 0.38, [$ε_(p u)$], size: 9.5pt, style: "italic")
  // ρ_c 标注（对应第三/第四个平面之间的特征锈蚀率）
  lbl(2.35, 1.15, [$ρ_c$], size: 9.5pt, style: "italic")
})
