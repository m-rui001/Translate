// =====================================================================
// 图 4.44 —— 张拉整体杆件试验台实物照片（灰阶矢量示意）
// 原图：pipeline_typst/uncertaintyengineering/figures/fig04-44.png（673×474 px）
// 画面：铝型材框架（顶梁与四立柱）、底板、中央张拉整体/六杆并联机构
// 以及若干球形铰节点与作动器；保留原图整体构图，以深浅灰阶表现金属件。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 673
#set page(width: 14cm, height: 474 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let c-bg = rgb("#f4f4f4")
#let c-a = rgb("#9a9a9a")
#let c-b = rgb("#7e7e7e")
#let c-c = rgb("#c4c4c4")
#let c-d = rgb("#5e5e5e")
#let c-e = rgb("#3e3e3e")

// 粗杆（金属圆柱近似）：两端圆 + 中间矩形带高光
#let rod(x0, y0, x1, y1, w: 8) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: w * u * 1cm + c-b)
  draw.line(P(x0, y0), P(x1, y1), stroke: (w * u * 0.35 * 1cm) + rgb("#d0d0d0"))
}
// 细拉索
#let cable(x0, y0, x1, y1) = draw.line(P(x0, y0), P(x1, y1), stroke: 1.2pt + c-d)
// 球形节点
#let ball(x, y, r: 7) = {
  draw.circle(P(x, y), radius: r * u, fill: c-e, stroke: 0.8pt + rgb("#222222"))
  draw.circle(P(x - r * 0.3, y - r * 0.3), radius: r * 0.35 * u, fill: rgb("#9a9a9a"), stroke: none)
}

#canvas({
  draw.rect(P(0, 0), P(673, 474), fill: c-bg, stroke: none)

  // ===================== 铝型材框架 =====================
  // 顶梁
  draw.rect(P(88, 52), P(640, 90), fill: c-c, stroke: 1.0pt + c-d)
  for k in range(3) {
    draw.line(P(96, 60 + k * 9), P(632, 60 + k * 9), stroke: 0.8pt + rgb("#8a8a8a"))
  }
  // 左立柱
  draw.rect(P(86, 90), P(112, 350), fill: c-a, stroke: 1.0pt + c-d)
  draw.line(P(94, 96), P(94, 344), stroke: 1.2pt + rgb("#d8d8d8"))
  // 右立柱
  draw.rect(P(598, 90), P(624, 350), fill: c-a, stroke: 1.0pt + c-d)
  draw.line(P(606, 96), P(606, 344), stroke: 1.2pt + rgb("#d8d8d8"))
  // 后立柱（较细、浅色）
  draw.rect(P(528, 90), P(546, 330), fill: c-c, stroke: 0.8pt + c-d)
  draw.rect(P(150, 90), P(166, 320), fill: c-c, stroke: 0.8pt + c-d)

  // ===================== 底板 =====================
  draw.line(..((40, 350), (620, 342), (640, 372), (60, 384)).map(p => P(p.at(0), p.at(1))), close: true, fill: c-b, stroke: 1.0pt + c-e)
  draw.line(..((40, 350), (620, 342), (600, 338), (25, 346)).map(p => P(p.at(0), p.at(1))), close: true, fill: c-c, stroke: 0.8pt + c-d)
  // 地脚
  for (x, y) in ((70, 392), (190, 398), (420, 396), (560, 388)) {
    draw.rect(P(x - 12, y - 6), P(x + 12, y + 8), fill: c-e, stroke: 0.8pt + c-e)
  }
  // 底板上的安装座/立柱底座
  draw.rect(P(92, 320), P(132, 356), fill: c-a, stroke: 1.0pt + c-d)
  draw.rect(P(580, 318), P(620, 352), fill: c-a, stroke: 1.0pt + c-d)
  draw.rect(P(330, 330), P(390, 362), fill: c-d, stroke: 1.0pt + c-e)
  draw.rect(P(446, 328), P(494, 360), fill: c-d, stroke: 1.0pt + c-e)

  // ===================== 中央张拉整体/并联机构 =====================
  // 上平台与下平台（椭圆近似）
  let pts-ell(cx, cy, rx, ry, n: 40) = range(n).map(k => {
    let t = 360deg * k / n
    (cx + rx * calc.cos(t), cy + ry * calc.sin(t))
  })
  draw.line(..pts-ell(395, 148, 108, 22).map(p => P(p.at(0), p.at(1))), close: true, fill: c-c, stroke: 1.0pt + c-d)
  draw.line(..pts-ell(395, 296, 120, 24).map(p => P(p.at(0), p.at(1))), close: true, fill: c-a, stroke: 1.0pt + c-d)
  // 平台上的节点
  let top = ((330, 138), (390, 152), (462, 140))
  let mid = ((286, 218), (388, 186), (500, 214))
  let low = ((308, 286), (392, 304), (478, 286))
  // 细拉索
  for a in top {
    for b in mid {
      cable(a.at(0), a.at(1), b.at(0), b.at(1))
    }
  }
  for a in mid {
    for b in low {
      cable(a.at(0), a.at(1), b.at(0), b.at(1))
    }
  }
  // 粗压杆（斜撑）
  rod(330, 138, 286, 218, w: 11)
  rod(390, 152, 500, 214, w: 11)
  rod(462, 140, 388, 186, w: 10)
  rod(286, 218, 392, 304, w: 11)
  rod(500, 214, 478, 286, w: 11)
  rod(388, 186, 308, 286, w: 10)
  // 中央竖直作动器
  draw.rect(P(370, 150), P(416, 300), fill: c-b, stroke: 1.0pt + c-e)
  draw.rect(P(376, 164), P(410, 286), fill: c-a, stroke: 0.8pt + c-d)
  draw.line(P(393, 168), P(393, 282), stroke: 2pt + rgb("#dcdcdc"))
  for k in range(5) {
    draw.line(P(374, 190 + k * 18), P(412, 190 + k * 18), stroke: 1.0pt + c-d)
  }
  // 节点球
  for p in top { ball(p.at(0), p.at(1), r: 9) }
  for p in mid { ball(p.at(0), p.at(1), r: 9) }
  for p in low { ball(p.at(0), p.at(1), r: 9) }
  // 顶部悬挂横杆与传感器
  draw.rect(P(388, 108), P(400, 152), fill: c-e, stroke: 0.8pt + c-e)
  draw.line(P(394, 90), P(394, 112), stroke: 2pt + c-d)
  // 右侧线缆
  draw.line(..((500, 214), (540, 230), (566, 300), (600, 336)).map(p => P(p.at(0), p.at(1))), stroke: 1.6pt + c-e)
  draw.line(..((500, 206), (536, 220), (560, 290), (592, 330)).map(p => P(p.at(0), p.at(1))), stroke: 1.0pt + c-e)
})
