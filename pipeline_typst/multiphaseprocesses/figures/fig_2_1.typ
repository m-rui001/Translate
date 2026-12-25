// =====================================================================
// 图 2.1 —— 单相 / 双相 / 可切换混合物与多相系统的关系示意（维恩图式）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_2_1.png（620×324 px）
//
// 构成（全部按原图像素坐标定位，左上原点、y 向下）：
//   * 左侧蓝色椭圆  «单相混合物»；
//   * 右侧黄色椭圆  «双相混合物»（与蓝色椭圆相切并排）；
//   * 中间绿色椭圆  «可切换混合物»（覆盖在蓝/黄两椭圆交界处的最上层）；
//   * 底部居中标题    «多相系统»；
//   * 蓝、黄椭圆内上部各有一行细小的屏摄残留文字（照原样保留），
//     字号极小、仅作位置与灰度的示意性复现。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：原图 620×324，宽 16 cm，保持原图宽高比
#let W = 16
#let u = W / 620
#set page(width: W * 1cm, height: 324 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 配色（PIL 取自原图）
#let c-blue   = rgb("#0EAEE5") // 单相混合物：亮蓝
#let c-yellow = rgb("#FDBD29") // 双相混合物：金黄
#let c-green  = rgb("#89C763") // 可切换混合物：草绿
#let c-ink    = rgb("#111111") // 文字：近黑

// 椭圆（本版 CeTZ 无 draw.ellipse：以非等比缩放的圆实现，仅填充、不描边）
#let ellipse-fill(cx, cy, rx, ry, col) = {
  draw.scale(x: rx * u, y: ry * u, origin: P(cx, cy))
  draw.circle(P(cx, cy), radius: 1, fill: col, stroke: none)
  draw.set-transform(none)
}

// 居中文字辅助
#let label(cx, cy, size, body) = draw.content(P(cx, cy), anchor: "center",
  text(fill: c-ink, size: size, body))

// 原图蓝/黄椭圆内上部的细小残留文字（两处内容相同，仅在 x 方向平移）
#let stray-tiny(cx, cy) = draw.content(P(cx, cy), anchor: "center",
  text(fill: rgb("#1B3A44"), size: 4.2pt, [您即将永久删除此项目。] + "\\n" + [ “取消”停止，“确定”删除]))

#context canvas({
  // 白色底板，固定画布范围
  draw.rect(P(0, 0), P(620, 324), fill: white, stroke: none)

  // --- 三个互叠椭圆：蓝 → 黄 → 绿（绿最上层） ---
  // 原图蓝、黄为等大的宽椭圆并被中间绿色透镜大幅重叠：
  //   蓝椭圆中心 (200,135)、黄椭圆中心 (420,135)，rx = 188 px、ry = 122 px；
  //   绿色透镜中心 (309.5,135)、rx = 80、ry = 100（与两椭圆交点吻合）。
  ellipse-fill(200, 135, 188, 122, c-blue)
  ellipse-fill(420, 135, 188, 122, c-yellow)
  // 绿色椭圆压在二者交界处：中心 (309.5, 135)，半径 80 × 100 px
  ellipse-fill(309.5, 135, 80, 100, c-green)

  // --- 蓝椭圆内文字 ---
  stray-tiny(145, 115)                       // 细小残留行
  label(83, 145, 14pt)[单相]
  label(109, 172, 14pt)[混合物]

  // --- 黄椭圆内文字 ---
  stray-tiny(507, 115)                       // 细小残留行
  label(466, 146, 14pt)[双相]
  label(474, 173, 14pt)[混合物]

  // --- 绿椭圆内文字 ---
  label(279, 129, 14pt)[可切换]
  label(290, 158, 14pt)[混合物]

  // --- 底部居中标题 ---
  label(357.5, 305, 15pt)[多相系统]
})
