// 图 5.12：阴极催化剂层结构与过电位 η、氧浓度 C 的分布示意（未按比例）。
// 顶部为气体扩散层与流道（O₂ 由上方扩散进入，H⁺ 由下方膜侧进入），
// 左侧为被水淹没的碳载催化剂颗粒团聚体，右侧为 η(x)、⟨C⟩(x) 与 C_R(x) 曲线。
// 原图 685 × 1158 px
#set page(width: 11cm, height: 11 * 1158 / 685 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 30pt, lang: "zh", region: "cn")
#set math.equation(numbering: none)
#show math.equation: set text(font: "Times New Roman")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 685
#let H = 1158
#let CW = 11
#let u = CW / W
#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#000000")
#let c-lblue = rgb("#bcd6ed")
#let c-dblue = rgb("#1b5d8e")
#let c-sphere = rgb("#deeaf7")
#let c-orange = rgb("#f4b68b")

// 碳载催化剂球：浅色圆 + 深蓝描边 + 内部若干黑色催化剂小点
#let _sphere(cx, cy, r) = {
  draw.circle(P(cx, cy), radius: r * u, fill: c-sphere, stroke: 2.2pt + c-dblue)
  for (dx, dy) in ((-0.45, -0.4), (0.05, -0.52), (0.48, -0.25), (-0.4, 0.15),
                   (-0.02, 0.05), (0.42, 0.22), (-0.18, 0.5), (0.25, 0.48)) {
    draw.circle(P(cx + dx * r, cy + dy * r), radius: 0.16 * r * u, fill: c-ink, stroke: none)
  }
}

// 团聚体：若干重叠圆的并集轮廓（浅蓝填充 + 深蓝粗边）
#let _blob(circles) = {
  for (cx, cy, r) in circles {
    draw.circle(P(cx, cy), radius: r * u, fill: c-sphere, stroke: 2.6pt + c-dblue)
  }
  for (cx, cy, r) in circles {
    draw.circle(P(cx, cy), radius: (r - 3) * u, fill: c-lblue, stroke: none)
  }
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ==================== 顶部气体流道与扩散层 ====================
  draw.rect(P(84, 80), P(580, 137), fill: c-lblue, stroke: none)
  // O₂ 向下箭头
  draw.line(P(295, 38), P(295, 108), stroke: 3.0pt + c-ink,
    mark: (end: (symbol: "stealth", fill: c-ink, scale: 1.5)))
  draw.content(P(340, 50), text(size: 30pt)[O#sub[2]], anchor: "center")

  // 外框（催化剂层 + 扩散层）
  draw.rect(P(84, 143), P(580, 1045), fill: none, stroke: 1.5pt + c-ink)
  draw.content(P(322, 295), text(size: 32pt)[扩散层], anchor: "center")

  // 虚线：x = L（催化剂层与扩散层交界）
  draw.line(P(84, 440), P(580, 440), stroke: (paint: c-ink, thickness: 2.8pt, dash: (10pt, 10pt)))
  draw.content(P(612, 450), text(size: 30pt)[$L$], anchor: "center")

  // ==================== 左侧：被水淹没的团聚体（若干组） ====================
  // 每组团聚体用重叠的浅蓝圆表示，内部再放若干碳载催化剂球
  let groups = (
    // (团聚体圆列表, 球心列表)
    (((145, 500, 62), (110, 525, 45), (185, 505, 48)), ((112, 492), (150, 480), (188, 492), (110, 524), (148, 528), (184, 518))),
    (((248, 555, 46), (245, 595, 40)), ((238, 548), (266, 560), (240, 585), (268, 592))),
    (((125, 610, 58), (155, 640, 42)), ((105, 600), (145, 595), (125, 625), (160, 630), (135, 645))),
    (((150, 770, 62), (115, 790, 40), (180, 785, 45)), ((110, 758), (150, 750), (186, 762), (116, 785), (150, 790), (175, 800))),
    (((230, 790, 52), (240, 830, 40)), ((212, 780), (245, 778), (220, 810), (250, 815))),
    (((140, 880, 60), (110, 905, 40), (175, 895, 45)), ((108, 872), (146, 865), (182, 878), (118, 898), (155, 898), (168, 915))),
    (((250, 880, 48), (245, 925, 38)), ((236, 865), (266, 870), (242, 898), (268, 905))),
    (((140, 960, 58), (175, 975, 42)), ((112, 948), (148, 942), (180, 952), (118, 972), (152, 978), (175, 988))),
    (((220, 970, 44),), ((202, 962), (228, 970), (206, 992))),
  )
  for (blobs, spheres) in groups {
    _blob(blobs)
    for (sx, sy) in spheres {
      _sphere(sx, sy, 30)
    }
  }

  // 黑色波浪箭头：沿团聚体表面/内部向下（反应生成水输运的示意）
  let wavy = ((222, 445), (232, 470), (252, 495), (265, 525), (255, 555), (265, 585),
    (255, 615), (235, 650), (210, 690), (200, 725), (212, 760), (230, 790),
    (220, 820), (195, 855), (170, 890), (168, 905))
  draw.line(..wavy.map(((x, y)) => P(x, y)), stroke: 2.6pt + c-ink,
    mark: (end: (symbol: "stealth", fill: c-ink, scale: 1.2)))

  // ==================== 右侧：η、⟨C⟩、C_R 分布曲线 ====================
  // 过电位 η（黑色粗线，x = 0 处最大，随 x 减小）
  let eta-pts = ((286, 455), (293, 520), (302, 600), (312, 680), (325, 760), (342, 830),
    (365, 890), (395, 940), (430, 990), (470, 1020), (512, 1042))
  draw.line(..eta-pts.map(((x, y)) => P(x, y)), stroke: 3.0pt + c-ink)
  // 平均氧浓度 ⟨C⟩（浅蓝，向流道侧升高）
  let cme = ((270, 1036), (320, 1000), (370, 950), (415, 890), (455, 820), (490, 750),
    (515, 680), (530, 610), (540, 540), (545, 480), (547, 450))
  draw.line(..cme.map(((x, y)) => P(x, y)), stroke: 3.0pt + c-lblue)
  // 团聚体表面溶解氧浓度 C_R（橙色，近似恒定）
  draw.line(P(520, 450), P(525, 1045), stroke: 3.0pt + c-orange)

  // 曲线名称
  draw.content(P(338, 505), text(size: 30pt)[$eta$], anchor: "center")
  draw.content(P(420, 680), text(size: 30pt)[$⟨upright("C")⟩$], anchor: "center")
  draw.content(P(495, 900), text(size: 30pt)[$upright("C")_R$], anchor: "center")

  // ==================== 坐标与底部标注 ====================
  // 右侧 x 向上箭头
  draw.line(P(605, 820), P(605, 645), stroke: 2.4pt + c-ink,
    mark: (end: (symbol: "stealth", fill: c-ink, scale: 1.3)))
  draw.content(P(622, 760), text(size: 30pt)[$x$], anchor: "center")
  draw.content(P(604, 1012), text(size: 30pt)[$0$], anchor: "center")
  // 底部 H⁺ 由膜侧向上进入
  draw.line(P(270, 1070), P(270, 1010), stroke: 2.6pt + c-ink,
    mark: (end: (symbol: "stealth", fill: c-ink, scale: 1.4)))
  draw.content(P(332, 1102), text(size: 30pt)[H#super[+]], anchor: "center")
})
