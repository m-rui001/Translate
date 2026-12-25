// ============================================================
// 图 2.2 “E 护通”上门护理服务列表截图（矢量重绘）
// 原图：mhealthanthropology/figures/fig2-2.jpg（265×424）
// 说明：按原截图重绘顶部导航与六项护理套餐列表，图标用简化白色线条示意。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 8.0
#let H = W * 424 / 265
#let u = W / 265
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Arial"), lang: "zh")

#let P(x, y) = (x * u, -y * u)

#context canvas({
  import draw: *
  // 满幅白色底板
  draw.rect(P(0, 0), P(265, 424), fill: white, stroke: none)

  // 顶部标题栏
  draw.rect(P(0, 0), P(265, 44), fill: rgb("#fbfbfb"), stroke: none)
  // 关闭按钮 ×
  draw.line(P(10, 14), P(21, 25), stroke: 1.6pt + luma(25))
  draw.line(P(10, 25), P(21, 14), stroke: 1.6pt + luma(25))
  draw.content(P(132.5, 19), anchor: "center", text(size: 11.2pt, weight: "bold", fill: luma(20))[E 护通])
  // 右上角省略号
  for k in range(3) {
    draw.circle(P(243 + k * 5, 19), radius: 1.5 * u, fill: luma(25), stroke: none)
  }
  draw.line(P(0, 43.5), P(265, 43.5), stroke: 0.5pt + rgb("#ebebeb"))

  // 二级标题栏：汉堡菜单 + “预约护士”
  draw.rect(P(0, 44), P(265, 84), fill: rgb("#fbfbfb"), stroke: none)
  for k in range(3) {
    draw.line(P(6, 54 + k * 6), P(24, 54 + k * 6), stroke: 1.7pt + luma(25))
    draw.circle(P(5, 54 + k * 6), radius: 1.2 * u, fill: luma(25), stroke: none)
  }
  draw.content(P(132.5, 63), anchor: "center", text(size: 10.4pt, weight: "bold", fill: luma(20))[预约护士])

  // 列表背景
  draw.rect(P(0, 84), P(265, 424), fill: rgb("#f5f5f5"), stroke: none)

  // 卡片数据：图标颜色、标题、副标题
  let items = (
    (rgb("#c99bcb"), "造口护理套餐", "造口护理套餐（包括上门服务三次）"),
    (rgb("#8d86c4"), "导尿管护理套餐", "导尿管护理套餐（包括上门服务三次）建议泌尿..."),
    (rgb("#f5c65a"), "肌注套餐", "肌注套餐（包括上门肌肉注射三次）"),
    (rgb("#ef8079"), "医院陪诊", "陪伴病人去医院就诊、代挂号、排队、付费、做..."),
    (rgb("#f5c65a"), "新生儿脐带护理", "保持脐部清洁，预防新生儿脐炎的发生"),
    (rgb("#f5c65a"), "新生儿便秘护理", "缓解新生儿便秘问题"),
  )

  // 简化白色线条图标：i=0 造口、1 导尿管、2 注射器、3 陪诊人群、4/5 婴儿
  let icon(kind, cx, cy) = {
    let st = 1.3pt + white
    if kind == 0 {
      // 造口：左右弧线 + 中央小环
      draw.line(..(( -5, -6), (-7, -1), (-6, 3), (-3, 6)).map(p => P(cx + p.at(0), cy + p.at(1))), stroke: st)
      draw.line(..((-2, -6), (0, -1), (1, 3), (-1, 6)).map(p => P(cx + p.at(0), cy + p.at(1))), stroke: st)
      draw.line(..((4, -6), (6, -1), (6, 3), (4, 6)).map(p => P(cx + p.at(0), cy + p.at(1))), stroke: st)
      draw.circle(P(cx + 1.5, cy), radius: 2.2 * u, stroke: 1.1pt + white, fill: none)
    } else if kind == 1 {
      // 导尿管：弯曲导管与集尿袋示意
      draw.line(..((-6, -6), (-6, 0), (-2, 0)).map(p => P(cx + p.at(0), cy + p.at(1))), stroke: st)
      draw.line(..((-6, -6), (-2, -2), (0, 2), (2, 6)).map(p => P(cx + p.at(0), cy + p.at(1))), stroke: st)
      draw.line(..((2, -6), (2, -1), (5, 1), (2, 6)).map(p => P(cx + p.at(0), cy + p.at(1))), stroke: st)
      draw.line(..((6, -5), (6, 2), (8, 6)).map(p => P(cx + p.at(0), cy + p.at(1))), stroke: st)
      draw.circle(P(cx - 3, cy + 4), radius: 2.0 * u, stroke: 1.0pt + white, fill: none)
    } else if kind == 2 {
      // 注射器：斜向放置
      draw.line(P(cx - 6, cy + 5), P(cx + 5, cy - 6), stroke: st)
      draw.line(P(cx - 2, cy - 1), P(cx + 2, cy + 3), stroke: st)
      draw.line(P(cx + 2, cy - 4), P(cx + 6, cy - 1), stroke: st)
      draw.line(P(cx - 5, cy + 6), P(cx - 2, cy + 3), stroke: st)
      draw.line(P(cx + 3, cy - 8), P(cx + 8, cy - 3), stroke: st)
    } else if kind == 3 {
      // 三个人形
      let person(px, py, s) = {
        draw.circle(P(cx + px, cy + py - 5 * s), radius: 2.4 * s * u, stroke: 1.0pt + white, fill: none)
        draw.line(..((px - 4 * s, py + 4 * s), (px - 4 * s, py + 1 * s), (px - 2 * s, py - 1 * s), (px + 2 * s, py - 1 * s), (px + 4 * s, py + 1 * s), (px + 4 * s, py + 4 * s)).map(p => P(cx + p.at(0), cy + p.at(1))), stroke: 1.0pt + white)
      }
      person(0, 2, 1.0)
      person(-8, 0, 0.85)
      person(8, 0, 0.85)
    } else {
      // 婴儿：头 + 襁褓身体 + 手脚
      draw.circle(P(cx, cy - 7), radius: 3.2 * u, stroke: st, fill: none)
      draw.line(..((-5, -3), (-6, 3), (-3, 7), (3, 7), (6, 3), (5, -3)).map(p => P(cx + p.at(0), cy + p.at(1))), stroke: st)
      draw.line(P(cx - 5, cy - 1), P(cx - 8, cy + 3), stroke: 1.0pt + white)
      draw.line(P(cx + 5, cy - 1), P(cx + 8, cy + 3), stroke: 1.0pt + white)
    }
  }

  for (i, it) in items.enumerate() {
    let top = 89 + i * 64
    let h = 58
    draw.rect(P(6, top), P(259, top + h), fill: white, stroke: none, radius: 6 * u)
    let (col, title, sub) = it
    draw.circle(P(27, top + 29), radius: 17.5 * u, fill: col, stroke: none)
    icon(i, 27, top + 29)
    draw.content(P(48, top + 22), anchor: "west", text(size: 9.8pt, weight: "bold", fill: luma(35))[#title])
    draw.content(P(48, top + 41), anchor: "west", text(size: 6.6pt, fill: rgb("#7a7a7a"))[#sub])
  }
})
