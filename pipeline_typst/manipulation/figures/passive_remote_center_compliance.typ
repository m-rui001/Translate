// =====================================================================
// passive_remote_center_compliance —— 被动远程柔顺中心（RCC）机构示意
// 原图：pipeline_typst/manipulation/figures/passive_remote_center_compliance.png（807×713 px）
// 顶梁、中央立柱、两侧斜梁、底座及三个特征中心（顶梁、柔顺中心、瞬时中心）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let u = W / 807
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: 713 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

// 带斜线阴影的固定块
#let hatch-block(x1, y1, x2, y2) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: none, stroke: 1.6pt)
  let n = int((x2 - x1) / 10)
  for i in range(n + 1) {
    let x = x1 + i * 10
    let ya = y1 + 2
    let yb = y2 - 2
    draw.line(P(x + 4, ya), P(x - 4, yb), stroke: 1.2pt)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(807, 713), fill: white, stroke: none)

  // 阴影固定地面块
  hatch-block(245, 258, 325, 288)
  hatch-block(435, 258, 520, 288)

  // 顶梁（左右凸缘）
  draw.rect(P(275, 86), P(488, 98), stroke: 2pt, fill: white)
  draw.rect(P(275, 80), P(288, 92), stroke: 2pt, fill: white)
  draw.rect(P(475, 80), P(488, 92), stroke: 2pt, fill: white)
  // 顶梁中心圆与十字
  draw.circle(P(376, 95), radius: 8 * u * 1cm, stroke: 2pt, fill: white)
  draw.line(P(369, 95), P(383, 95), stroke: 1.4pt)
  draw.line(P(376, 88), P(376, 102), stroke: 1.4pt)

  // 中央立柱
  draw.line(P(338, 100), P(338, 272), stroke: 2pt)
  draw.line(P(381, 100), P(381, 272), stroke: 2pt)
  // 底脚
  draw.rect(P(338, 272), P(432, 284), stroke: 2pt, fill: white)
  // 两侧斜梁
  draw.line(P(287, 100), P(272, 245), stroke: 2pt)
  draw.line(P(302, 100), P(294, 245), stroke: 2pt)
  draw.line(P(460, 100), P(468, 245), stroke: 2pt)
  draw.line(P(477, 100), P(482, 245), stroke: 2pt)
  // 侧块
  draw.rect(P(272, 242), P(324, 256), stroke: 2pt, fill: white)
  draw.rect(P(435, 242), P(490, 256), stroke: 2pt, fill: white)

  // 虚线：侧梁中心到下方瞬时中心
  draw.line(P(322, 287), P(372, 652), stroke: (paint: black, thickness: 1.8pt, dash: "dashed"))
  draw.line(P(446, 287), P(384, 652), stroke: (paint: black, thickness: 1.8pt, dash: "dashed"))

  // 柔顺中心（黑圆）与瞬时中心（黑圆）
  draw.circle(P(378, 419), radius: 8 * u * 1cm, fill: black, stroke: none)
  draw.circle(P(380, 660), radius: 8 * u * 1cm, stroke: 2pt, fill: white)
  draw.line(P(373, 660), P(387, 660), stroke: 1.4pt)
  draw.line(P(380, 653), P(380, 667), stroke: 1.4pt)

  // 引出线与文字
  draw.line(P(388, 50), P(505, 16), stroke: 1.2pt)
  draw.content(P(520, 14), text(size: 7pt)[顶梁中心 \ 挠度], anchor: "west")

  draw.line(P(272, 235), P(195, 198), stroke: 1.2pt)
  draw.content(P(20, 165), text(size: 7pt)[与装配机的 \ 接口], anchor: "west")

  draw.line(P(355, 282), P(192, 322), stroke: 1.2pt)
  draw.content(P(20, 320), text(size: 7pt)[与工装的 \ 接口], anchor: "west")

  draw.line(P(398, 428), P(512, 448), stroke: 1.2pt)
  draw.content(P(515, 455), text(size: 7pt)[总结构的顺应中心 \ 将位于另外两个中心 \ 之间的某点，具体取决于 \ 顶梁与侧梁结构的 \ 相对柔度], anchor: "west")

  draw.line(P(336, 640), P(270, 620), stroke: 1.2pt)
  draw.content(P(20, 605), text(size: 7pt)[侧梁挠度的 \ 瞬心], anchor: "west")
})
