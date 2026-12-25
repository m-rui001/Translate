// 图 13.12 —— “蜘蛛游戏”实验的四个阶段界面（原图 1038×382）
#import "_kit.typ": *
#let W = 1038
#let H = 382
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, arr, circle) = (K.rect, K.txt, K.ln, K.arr, K.circle)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    let titles = (
      ([(一只)], [目标: 选择三动作], [至最大化奖励]),
      ([(b)], [点击高亮的状态], [至揭示奖励]),
      ([(c)], [可点击的状态展开], [带有搜索前沿]),
      ([(d)], [执行规划带有], [箭头键])
    )
    for p in range(4) {
      let x0 = 20 + p * 255
      txt(x0 + 4, 30, titles.at(p).at(0), size: 9pt)
      txt(x0 + 42, 30, titles.at(p).at(1), size: 7.5pt); txt(x0 + 42, 46, titles.at(p).at(2), size: 7.5pt)
      // 圆角方格
      rect(x0 + 8, 68, x0 + 222, 300, fill: white, stroke: st(ink, 1.5pt), radius: 18pt)
      // 3×3 网格节点（灰圆），中心为蜘蛛
      let gx = (x0 + 50, x0 + 115, x0 + 180)
      let gy = (110, 170, 230)
      for (i, x) in gx.enumerate() { for (j, y) in gy.enumerate() {
        circle(x, y, 14, fill: rgb("#c8c8c8"), stroke: none)
        if i == 1 and j == 1 {
          // 蜘蛛
          circle(x, y, 8, fill: ink)
          for k in range(4) { ln((x - 8, y - 4 + k * 3), (x - 18, y - 8 + k * 5), stroke: st(ink, 1.0pt)); ln((x + 8, y - 4 + k * 3), (x + 18, y - 8 + k * 5), stroke: st(ink, 1.0pt)) }
        }
      }}
      // 奖励数字
      let vals = (
        ("10", "5", "10", "-10", "", "5", "5", "-5", "", "-10", "-10", "", "10", "", "", "", "-10", "", "", ""),
        ("", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", ""),
        ("", "", "", "", "", "", "", "", "", "", "", "", "", "10", "", "", "", "", "", "", "", "", "", "", "", "", "", "")
      )
      if p == 0 {
        let nums = ((50, 110, "10", ink), (115, 110, "5", ink), (180, 110, "10", ink), (50, 170, "-10", rgb("#d02020")), (180, 170, "5", ink), (50, 230, "5", ink), (115, 230, "-5", rgb("#d02020")), (180, 230, "5", ink), (115, 285, "-10", rgb("#d02020")))
        for (x, y, s, col) in nums { txt(x, y, s, size: 7pt, fill: col) }
      } else if p == 1 {
        // 黄色光晕 + 鼠标箭头
        for (x, y) in ((115, 110), (180, 170)) {
          (K.ellipse)(x, y, 22, 22, fill: none, stroke: st(rgb("#e8d060"), 3pt))
        }
        (K.polygon)(((148, 258), (168, 268), (158, 272), (164, 286), (158, 289), (152, 276), (144, 282)), fill: white, stroke: st(ink, 1.0pt))
      } else if p == 2 {
        for (x, y) in ((115, 110), (50, 170), (180, 170), (115, 230), (50, 285), (180, 285)) {
          (K.ellipse)(x, y, 22, 22, fill: none, stroke: st(rgb("#e8d060"), 3pt))
        }
        txt(115, 230, "10", size: 7pt)
        txt(115, 285, "-10", size: 7pt, fill: rgb("#d02020"))
      } else {
        // 执行计划：箭头与移动后的蜘蛛
        let small(x, y, s, col) = txt(x, y, s, size: 7pt, fill: col)
        small(50, 170, "10", ink); small(115, 170, "5", ink); small(180, 170, "-10", rgb("#d02020"))
        small(50, 230, "10", ink); small(115, 230, "10", ink); small(115, 285, "-10", rgb("#d02020"))
        circle(50, 230, 8, fill: ink)
        txt(76, 200, [→], size: 9pt); txt(140, 200, [→], size: 9pt); txt(140, 256, [↓], size: 9pt)
      }
      txt(x0 + 12, 322, if p == 0 { [不呈现至被试] } else if p == 3 { [试次分数: +25] } else { [] }, size: 8pt, fill: if p == 3 { rgb("#1a8a3a") } else { ink })
    }
    // 中间大箭头（遮挡奖励）
    (K.polygon)(((244, 158), (274, 158), (274, 228), (290, 228), (268, 252), (246, 228), (262, 228), (262, 168), (244, 168)), fill: white, stroke: st(ink, 1.2pt))
    txt(270, 206, [遮挡], size: 7pt, angle: 90deg)
  })
}
