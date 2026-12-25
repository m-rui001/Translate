// 图 18.5 大型组织中质量解决方案设计阶段的治理模型示例：
// 质量部门作为质量任务力量的“解决方案”提供者，与科研社区中的质量倡导者（质量冠军）协作。
#set page(width: 14cm, height: 7.82cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let PXW = 1403
#let PXH = 784
#let u = W / PXW
#let P(x, y) = (x * u, -y * u)
#let fs(px) = px * u * 28.3465 * 1pt

// 配色
#let c-bg = rgb("#e7e7e7")
#let c-blue = rgb("#1e4c8a")
#let c-box = rgb("#d6d6d6")
#let c-green = rgb("#52c171")
#let c-red = rgb("#e8402a")
#let c-navy = rgb("#17294b")
#let c-arrow = rgb("#b9b9b9")

#context canvas({
  import draw: *
  // 浅灰画布底板与细边框
  rect(P(0, 0), P(PXW, PXH), fill: c-bg, stroke: (paint: rgb("#8aa1c0"), thickness: 1.0pt))

  // 蓝色大圆角背景（左：科研社区；右：质量部门）
  rect(P(30, 45), P(1370, 665), radius: 55 * u, fill: c-blue, stroke: none)
  // 底部中央与两侧的白色/浅灰缺口（形成两个下凹的圆角区）
  rect(P(388, 545), P(690, 672), radius: 22 * u, fill: c-bg, stroke: none)
  rect(P(785, 545), P(1235, 672), radius: 22 * u, fill: c-bg, stroke: none)

  // 顶部：高级决策者
  rect(P(455, 60), P(1042, 133), radius: 10 * u, fill: c-box, stroke: (paint: rgb("#9a9a9a"), thickness: 1.0pt))
  content(P(748, 84), text(size: fs(30), weight: "bold")[高层决策者])
  content(P(748, 113), text(size: fs(27), fill: c-red, style: "italic", weight: "bold")[“支持与决策”])

  // 中上：质量任务力量
  rect(P(515, 160), P(972, 428), radius: 22 * u, fill: c-box, stroke: (paint: rgb("#9a9a9a"), thickness: 1.0pt))
  content(P(743, 190), text(size: fs(27), weight: "bold")[质量工作组])
  content(P(743, 218), text(size: fs(26), fill: c-red, style: "italic", weight: "bold")[“解决方案”])
  // 内层白色框与条目
  rect(P(540, 243), P(946, 415), radius: 14 * u, fill: rgb("#f5f5f5"), stroke: (paint: rgb("#8a8a8a"), thickness: 1.0pt))
  content(P(556, 266), anchor: "west", text(size: fs(22))[•])
  content(P(585, 266), anchor: "west", text(size: fs(22))[提供并实施])
  content(P(585, 292), anchor: "west", text(size: fs(22))[解决方案的工作流])
  // 三条深蓝箭头条
  let bars = (("存储空间", 322), ("报告流程", 354), ("培训项目", 386))
  for (s, y) in bars {
    rect(P(632, y), P(815, y + 22), fill: c-navy, stroke: none)
    // 箭头头部
    line(P(815, y), P(815, y + 22), P(862, y + 11), close: true, fill: c-navy, stroke: none)
    content(P(648, y + 11), anchor: "west", text(size: fs(19), fill: white)[#s])
  }

  // 左右两侧文字标签
  content(P(250, 195), anchor: "center", text(size: fs(38), fill: white, weight: "bold")[科研社区])
  content(P(1155, 195), anchor: "center", text(size: fs(38), fill: white, weight: "bold")[质量部门])

  // 左侧绿色团队
  let teams = (
    ("团队 2", 115, 328, 378, 410),
    ("团队 1", 356, 459, 378, 410),
    ("团队 3", 116, 184, 460, 492),
    ("团队 4", 126, 212, 536, 568),
    ("团队 5", 120, 224, 612, 644),
  )
  for (s, x0, x1, y0, y1) in teams {
    rect(P(x0, y0), P(x1, y1), radius: 5 * u, fill: c-green, stroke: (paint: rgb("#2f8a4c"), thickness: 1.0pt))
    content(P((x0 + x1) / 2, (y0 + y1) / 2), text(size: fs(22), fill: white, weight: "bold")[#s])
  }
  // 团队指向质量冠军的蓝色小箭头
  let small-arrows = (
    (prev: (328, 398), tip: (310, 430)),
    (prev: (408, 412), tip: (408, 436)),
    (prev: (186, 480), tip: (262, 482)),
    (prev: (214, 554), tip: (262, 556)),
    (prev: (225, 628), tip: (258, 622)),
  )
  for a in small-arrows {
    let (x0, y0) = a.prev
    let (x1, y1) = a.tip
    let ang = calc.atan2(-(y1 - y0), x1 - x0)
    let dx = calc.cos(ang)
    let dy = -calc.sin(ang)
    // 箭杆
    line(P(x0, y0), P(x1, y1), stroke: (paint: rgb("#2a5da0"), thickness: 2.2pt))
    // 箭头三角
    let bx = x1 - dx * 13
    let by = y1 - dy * 13
    let nx = -dy
    let ny = dx
    line(P(x1, y1), P(bx + nx * 7, by + ny * 7), P(bx - nx * 7, by - ny * 7), close: true, fill: rgb("#2a5da0"), stroke: none)
  }

  // 中下左：质量冠军
  rect(P(268, 445), P(692, 646), radius: 20 * u, fill: c-box, stroke: (paint: rgb("#9a9a9a"), thickness: 1.0pt))
  content(P(480, 475), text(size: fs(27), weight: "bold")[质量冠军])
  content(P(480, 502), text(size: fs(26), fill: c-red, style: "italic", weight: "bold")[“想法、最佳实践”])
  rect(P(286, 528), P(686, 632), radius: 12 * u, fill: rgb("#f5f5f5"), stroke: (paint: rgb("#8a8a8a"), thickness: 1.0pt))
  let champ = ("发现机会", "形成概念", "交叉互鉴")
  for (i, s) in champ.enumerate() {
    let y = 552 + i * 26
    content(P(305, y), anchor: "west", text(size: fs(21))[•])
    content(P(324, y), anchor: "west", text(size: fs(21))[#s])
  }

  // 中下右：质量专业人员
  rect(P(786, 430), P(1234, 656), radius: 20 * u, fill: c-box, stroke: (paint: rgb("#9a9a9a"), thickness: 1.0pt))
  content(P(1010, 462), text(size: fs(27), weight: "bold")[质量专业人员])
  content(P(1010, 490), text(size: fs(26), fill: c-red, style: "italic", weight: "bold")[“分析”])
  rect(P(805, 535), P(1206, 626), radius: 12 * u, fill: rgb("#f5f5f5"), stroke: (paint: rgb("#8a8a8a"), thickness: 1.0pt))
  let prof = ("分析", "指标", "建议、支持、培训")
  for (i, s) in prof.enumerate() {
    let y = 556 + i * 26
    content(P(822, y), anchor: "west", text(size: fs(21))[•])
    content(P(841, y), anchor: "west", text(size: fs(21))[#s])
  }

  // 底部：质量合作伙伴长条
  rect(P(150, 690), P(1232, 744), radius: 10 * u, fill: c-box, stroke: (paint: rgb("#8a8a8a"), thickness: 1.0pt))
  content(P(300, 717), anchor: "west", text(size: fs(23), weight: "bold")[质量合作伙伴：])
  content(P(492, 717), anchor: "west", text(size: fs(23))[IT、生物统计师、专利律师、传播专家……])

  // 双向灰色箭头：顶部 ↔ 任务力量
  let varrow(x, y0, y1) = {
    let ym = (y0 + y1) / 2
    rect(P(x - 13, ym), P(x + 13, ym), fill: c-arrow, stroke: none)
    // 双向三角
    line(P(x - 24, y0), P(x + 24, y0), P(x, y0 + 24), close: true, fill: c-arrow, stroke: none)
    line(P(x - 24, y1), P(x + 24, y1), P(x, y1 - 24), close: true, fill: c-arrow, stroke: none)
    rect(P(x - 20, y0 + 20), P(x + 20, y1 - 20), fill: c-arrow, stroke: none)
  }
  varrow(745, 137, 160)
  varrow(615, 428, 450)
  varrow(872, 428, 450)

  // 冠军 ↔ 专业人员的粗双向箭头
  let hx0 = 690
  let hx1 = 792
  let hy = 512
  rect(P(hx0 + 20, hy - 26), P(hx1 - 20, hy + 26), fill: c-arrow, stroke: none)
  line(P(hx0, hy), P(hx0 + 34, hy - 34), P(hx0 + 34, hy + 34), close: true, fill: c-arrow, stroke: none)
  line(P(hx1, hy), P(hx1 - 34, hy - 34), P(hx1 - 34, hy + 34), close: true, fill: c-arrow, stroke: none)
  // 白色描边高亮（与原图的白色轮廓一致）
  line(P(hx0 + 8, hy - 30), P(hx0 + 36, hy - 30), stroke: (paint: white, thickness: 1.4pt))
  line(P(hx0 + 8, hy + 30), P(hx0 + 36, hy + 30), stroke: (paint: white, thickness: 1.4pt))

  // 底部合作伙伴 ↔ 上方盒子的双向箭头
  varrow(420, 648, 690)
  varrow(990, 658, 690)
})
