// =====================================================================
// 图 10.28 —— 离子微束（ion microbeam）装置示意图：
// 离子源 → 加速器 → 能量选择磁铁 → 光阑（aperture）→ 束流开关
// （beam switch）→ 束流扫描（beam scanning）→ 聚焦单元 → 样品 → 探测器，
// 由控制单元（control unit）闭环控制；另有信号输出。
// 原图：fig_10.28.png（933×706 px）
// 纯 CeTZ：装置组件为几何形状，文字标注与箭头/连线方向逐项重现。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 933
#let H = 706
#let wcm = 14
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 10pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)

#let purple = rgb("#9a3088")
#let magenta = rgb("#a33a96")
#let dblue = rgb("#2a4a8a")
#let lblue = rgb("#a8d4ea")
#let beamc = rgb("#8a9ab4")
#let ink = rgb("#1a1a1a")

// 自由多边形（填充）
#let fpg(..pts, fill: none, stroke: none, th: 1pt) = draw.line(..pts, close: true, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: th) })
// 椭圆（多边形逼近）
#let ell(cx, cy, rx, ry, fill: none) = {
  let pts = ()
  for i in range(48) {
    let a = i / 48 * 2 * calc.pi
    pts.push(P(cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: none)
}
// 线段
#let L(x1, y1, x2, y2, fill: ink, th: 1.6pt) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: fill, thickness: th))
// 箭头（蓝色，dir: l/r/u/d）
#let arow(x1, y1, x2, y2, fill: rgb("#3a3aff"), th: 1.8pt) = {
  L(x1, y1, x2, y2, fill: fill, th: th)
  let dx = x2 - x1
  let dy = y2 - y1
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  let s = 9
  L(x2, y2, x2 - ux * s - uy * s * 0.6, y2 - uy * s + ux * s * 0.6, fill: fill, th: th)
  L(x2, y2, x2 - ux * s + uy * s * 0.6, y2 - uy * s - ux * s * 0.6, fill: fill, th: th)
}
// 通用箭头尖端（给已有线的末端加）
#let head(x, y, dx, dy, fill: rgb("#3a3aff"), th: 1.8pt) = {
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  let s = 9
  L(x, y, x - ux * s - uy * s * 0.6, y - uy * s + ux * s * 0.6, fill: fill, th: th)
  L(x, y, x - ux * s + uy * s * 0.6, y - uy * s - ux * s * 0.6, fill: fill, th: th)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 能量选择磁铁（紫色弯楔） =================
  // 外弧：左下 (118,235) → 左上 (125,175) → 顶 (215,140)
  // 内弧：顶右 (215,205) → (165,205) → 左下 (150,235)
  fpg(P(118, 235), P(122, 190), P(140, 165), P(170, 150), P(215, 140), P(215, 205), P(180, 203), P(155, 212), P(150, 235), fill: purple)
  // 磁铁上的浅色斜纹（示意阴影）
  fpg(P(140, 215), P(160, 185), P(185, 172), P(205, 165), P(205, 185), P(175, 195), P(155, 225), fill: rgb("#b05aa8"))

  // ================= 加速器（紫色长椭圆）与离子源（紫色圆） =================
  ell(150, 450, 48, 102, fill: magenta)
  // 加速器内竖排文字（旋转 -90°，向下读数）
  draw.content(P(150, 450), text(size: 10.5pt, rotate(-90deg, reflow: true)[加速器]))
  draw.circle(P(150, 625), radius: 23 * u, fill: magenta, stroke: none)
  T(150, 662, [离子], size: 11pt, weight: "bold")
  T(150, 690, [源], size: 11pt, weight: "bold")
  // 离子源 → 加速器 之间的锥形束（灰色）
  fpg(P(143, 602), P(157, 602), P(160, 560), P(140, 560), fill: beamc)
  // 加速器 → 磁铁 之间的锥形束（灰色，向上变宽后被磁铁偏转）
  fpg(P(140, 350), P(160, 350), P(160, 265), P(140, 265), fill: beamc)
  fpg(P(148, 265), P(153, 265), P(152, 230), P(146, 230), fill: beamc)

  // ================= 磁铁出口到光阑的束流 =================
  fpg(P(215, 158), P(272, 166), P(272, 172), P(215, 168), fill: beamc)

  // ================= 光阑（aperture）：x≈272 的竖线 + 狭缝小横线 =================
  L(272, 128, 272, 165, fill: ink, th: 1.6pt)
  L(272, 175, 272, 208, fill: ink, th: 1.6pt)
  L(266, 166, 278, 166, fill: ink, th: 1.6pt)
  L(266, 174, 278, 174, fill: ink, th: 1.6pt)
  T(260, 232, [光阑], size: 10.5pt)

  // ================= 束流开关（beam switch）：x≈340 的两个 T 形电极 =================
  L(335, 148, 345, 148, fill: ink, th: 2pt)
  L(340, 148, 340, 162, fill: ink, th: 2pt)
  L(335, 178, 345, 178, fill: ink, th: 2pt)
  L(340, 178, 340, 192, fill: ink, th: 2pt)
  T(305, 72, [束流], size: 10.5pt)
  T(305, 102, [开关], size: 10.5pt)

  // ================= 从开关到扫描线圈的细束（灰色长带） =================
  fpg(P(345, 164), P(690, 164), P(690, 172), P(345, 172), fill: beamc)

  // ================= 束流扫描（beam scanning）：两块竖直电极 =================
  L(695, 148, 695, 198, fill: ink, th: 2pt)
  L(710, 148, 710, 198, fill: ink, th: 2pt)
  T(618, 72, [束流], size: 10.5pt)
  T(618, 102, [扫描], size: 10.5pt)

  // ================= 聚焦单元（focusing unit）：紫色矩形 + 交叉线 =================
  draw.rect(P(718, 125), P(747, 212), fill: rgb("#b04aa8"), stroke: (paint: ink, thickness: 1.6pt))
  L(720, 130, 745, 208, fill: rgb("#3a1a3a"), th: 1.6pt)
  L(745, 130, 720, 208, fill: rgb("#3a1a3a"), th: 1.6pt)
  T(760, 18, [聚焦], size: 10.5pt, weight: "bold")
  T(760, 46, [单元], size: 10.5pt, weight: "bold")
  L(748, 58, 735, 122, fill: ink, th: 1.4pt)

  // ================= 样品（sample）：浅蓝小块 =================
  draw.rect(P(775, 150), P(795, 194), fill: lblue, stroke: (paint: ink, thickness: 1.4pt))
  T(820, 102, [样品], size: 10.5pt, weight: "bold")
  L(805, 122, 785, 148, fill: ink, th: 1.4pt)

  // ================= 探测器（detector）：深蓝块 =================
  draw.rect(P(795, 158), P(858, 186), fill: dblue, stroke: none)
  T(815, 222, [探测器], size: 10.5pt, weight: "bold")
  L(825, 195, 825, 158, fill: ink, th: 1.4pt)

  // ================= 控制单元（control unit）：深蓝小块 + 文字 =================
  draw.rect(P(685, 352), P(716, 380), fill: dblue, stroke: none)
  T(700, 400, [控制], size: 10.5pt, weight: "bold")
  T(700, 430, [单元], size: 10.5pt, weight: "bold")

  // ================= 回路连线 =================
  // 开关 → 下折 → 右 → 控制单元
  L(340, 175, 340, 365, fill: ink, th: 1.6pt)
  L(340, 365, 685, 365, fill: ink, th: 1.6pt)
  // 向左的蓝色箭头（线上）
  arow(520, 380, 488, 380, fill: rgb("#2a4ab0"), th: 1.8pt)
  // 控制单元 → 向上到扫描区（蓝色箭头向上）
  L(710, 352, 710, 240, fill: rgb("#2a4ab0"), th: 1.8pt)
  head(710, 232, 0, -1, fill: rgb("#2a4ab0"), th: 1.8pt)
  // 探测器 → 右 → 下 → 控制单元；信号标注
  L(858, 172, 900, 172, fill: ink, th: 1.6pt)
  L(900, 172, 900, 365, fill: ink, th: 1.6pt)
  L(900, 365, 716, 365, fill: ink, th: 1.6pt)
  draw.content(P(912, 300), text(size: 10.5pt, rotate(-90deg, reflow: true)[信号]))
  head(900, 345, 0, 1, fill: rgb("#2a4ab0"), th: 1.8pt)

  // ================= 左右两侧文字标注 =================
  T(42, 118, [能量], size: 11pt, weight: "bold", anchor: "west")
  T(38, 150, [选择], size: 11pt, weight: "bold", anchor: "west")
  T(42, 182, [磁铁], size: 11pt, weight: "bold", anchor: "west")
})
