// ============================================================
// 《积极心理学、宗教与灵性手册》全书插图（CeTZ 重绘，中文标注）
// 对应原书 Fig. 5.1–5.3, 9.1, 18.1, 20.1, 22.1, 27.1, 30.1
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let ink = rgb("#1c2630")
#let blue = rgb("#1f4e6b")
#let blue-l = rgb("#eaf2f7")
#let teal = rgb("#287b76")
#let teal-l = rgb("#e8f4f2")
#let amber = rgb("#a86418")
#let amber-l = rgb("#fdf4e6")
#let rose = rgb("#9c4555")
#let rose-l = rgb("#fbeef1")
#let gray = rgb("#5f6b75")
#let gray-l = rgb("#f2f5f7")
#let line-c = rgb("#3e4c58")
#let fnt = ("Times New Roman", "Noto Serif SC")

#let tbox(x, y, w, h, body, fill: white, stroke-c: line-c, size: 7.3pt, bang: 1.0, rad: 0.06) = {
  draw.rect((x - w / 2, y - h / 2), (x + w / 2, y + h / 2),
    fill: fill,
    stroke: (paint: stroke-c, thickness: if bang > 1 { bang * 0.36pt } else { 0.62pt }),
    radius: rad)
  draw.content((x, y), block(width: (w - 0.14) * 1cm, {
    set par(first-line-indent: 0pt, justify: false, leading: 0.5em, spacing: 0.35em)
    set text(font: fnt, size: size, fill: ink)
    align(center, body)
  }))
}

#let oo(x, y, w, h, body, fill: white, size: 7.4pt) = {
  draw.rect((x - w / 2, y - h / 2), (x + w / 2, y + h / 2), fill: fill, stroke: 0.7pt + line-c, radius: h / 2)
  draw.content((x, y), block(width: (w - 0.16) * 1cm, {
    set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
    set text(font: fnt, size: size, fill: ink)
    align(center, body)
  }))
}

#let arw(a, b, dashed: false, col: line-c, thick: 0.72pt, scale: 0.42, both: false, curve: none) = {
  let st = if dashed { (paint: col, thickness: thick, dash: "dashed") } else { (paint: col, thickness: thick) }
  if curve == none {
    draw.line(a, b, stroke: st, mark: (end: "stealth", scale: scale, fill: col))
  } else {
    draw.bezier(a, b, ..curve, stroke: st, mark: (end: "stealth", scale: scale, fill: col))
  }
  if both { draw.line(b, a, stroke: st, mark: (end: "stealth", scale: scale, fill: col)) }
}

#let bidir(a, b, col: line-c) = {
  let st = (paint: col, thickness: 0.68pt)
  draw.line(a, b, stroke: st, mark: (start: "stealth", end: "stealth", scale: 0.38, fill: col))
}

#let head(x, y, body, size: 8.4pt, fill: blue) = {
  draw.content((x, y), text(font: fnt, size: size, weight: "bold", fill: fill, body))
}

// ---------------- Fig. 5.1 科尼格模型简化版 ----------------
#let fig51() = canvas({
  tbox(8.1, 12.25, 15.0, 0.72, "生活经历与环境境况", fill: gray-l, size: 7.8pt)
  // 层叠容器：心理社会与宗教资源
  tbox(7.4, 8.35, 5.0, 6.7, [], fill: white, stroke-c: rgb("#9aa8b3"), size: 7pt)
  draw.content((7.4, 11.35), text(font: fnt, size: 7.4pt, weight: "bold", fill: blue)[心理社会资源与品质])
  tbox(7.4, 10.65, 4.4, 0.72, "世俗教育与同伴影响", fill: blue-l, size: 7.1pt)
  tbox(5.85, 9.25, 1.9, 1.6, [人生\ 选择与\ 应对], fill: white, size: 6.9pt)
  tbox(8.95, 9.25, 1.9, 1.6, [社会\ 关系], fill: white, size: 6.9pt)
  tbox(7.4, 7.25, 4.4, 1.45, [人类美德\ 诚实、宽恕、利他、感恩、\ 耐心、可靠], fill: teal-l, size: 6.9pt)
  // 宗教/灵性
  tbox(1.95, 8.35, 3.35, 6.7, [], fill: blue-l, stroke-c: blue)
  draw.content((1.95, 11.35), text(font: fnt, size: 7.4pt, weight: "bold", fill: blue)[宗教 / 灵性])
  draw.content((1.95, 8.35), block(width: 2.75cm, {
    set par(first-line-indent: 0pt, justify: false, leading: 0.6em, spacing: 0.5em)
    set text(font: fnt, size: 6.8pt, fill: ink)
    align(center)[宗教训练与社会化\ 作为信仰与依附之源\ \ 宗教美德：信、望、爱\ \ 宗教实践、委身、\ 体验与宗教应对]
  }))
  // 认知评价
  tbox(11.25, 8.25, 2.15, 2.1, [认知\ 评价], fill: amber-l, stroke-c: amber, size: 7.3pt)
  // 积极心理健康
  tbox(14.15, 8.35, 3.5, 6.7, [], fill: teal-l, stroke-c: teal)
  draw.content((14.15, 11.35), text(font: fnt, size: 7.4pt, weight: "bold", fill: teal)[积极心理健康])
  draw.content((14.15, 8.35), block(width: 2.95cm, {
    set par(first-line-indent: 0pt, justify: false, leading: 0.6em, spacing: 0.4em)
    set text(font: fnt, size: 6.8pt, fill: ink)
    align(center)[内心平静\ \ 和谐与福祉\ \ 幸福 / 喜悦\ \ 希望 / 乐观\ \ 意义 / 目的\ \ 应对与适应]
  }))
  // 气质与品格
  tbox(3.2, 2.45, 2.9, 1.25, [气质\ （情绪与行为倾向）], fill: gray-l, size: 6.9pt)
  tbox(8.6, 2.45, 3.4, 1.25, [品格\ （自我控制、德行习惯）], fill: gray-l, size: 6.9pt)
  tbox(8.0, 0.55, 3.4, 0.9, "遗传与生物基础", fill: gray-l, size: 7.1pt)
  // 连线
  arw((1.95,12.6), (8.1,12.6), thick: 0.65pt)
  arw((8.1,11.88), (8.1,11.72), thick: 0.65pt)
  arw((3.65,8.35), (4.85,8.35), thick: 0.75pt)
  arw((9.9,8.35), (10.12,8.35), thick: 0.75pt)
  arw((10.25,8.25), (12.35,8.25), thick: 0.8pt)
  arw((8.6,3.1), (8.6,4.95), thick: 0.65pt)
  arw((10.3,2.75), (12.55,4.98), thick: 0.62pt)
  bidir((3.2,3.1), (3.2,4.95), col: gray)
  bidir((4.65,2.45), (6.85,2.45), col: gray)
  bidir((8.0,1.05), (8.0,1.8), col: gray)
  arw((6.3,0.75), (4.25,1.8), thick: 0.55pt)
})

// ---------------- Fig. 5.2 麦克唐纳模型 ----------------
#let fig52() = canvas({
  oo(2.75, 10.25, 3.0, 1.75, [宗教性\ （社会层面）], fill: blue-l, size: 7.3pt)
  oo(2.75, 6.25, 3.0, 1.75, [灵性体验\ （生物层面）], fill: teal-l, size: 7.3pt)
  oo(7.8, 8.25, 2.75, 1.75, [灵性\ 认同], fill: amber-l, size: 7.4pt)
  oo(13.25, 8.25, 3.0, 1.75, [福祉], fill: rose-l, size: 7.5pt)
  arw((4.25,10.6), (6.42,8.85), thick: 0.95pt)
  arw((4.25,5.9), (6.42,7.65), thick: 0.95pt)
  arw((4.2,10.05), (11.8,8.65), thick: 0.55pt)
  arw((4.2,6.45), (11.8,7.85), thick: 0.55pt)
  arw((9.18,8.25), (11.75,8.25), thick: 0.95pt)
  arw((1.85,9.32), (1.85,7.25), thick: 0.82pt)
  arw((2.65,7.25), (2.65,9.32), thick: 0.82pt)
  // 底部三个递进方框
  tbox(2.8, 3.05, 4.55, 4.45, [], fill: gray-l, size: 6.8pt)
  tbox(8.0, 3.05, 4.55, 4.45, [], fill: gray-l, size: 6.8pt)
  tbox(13.2, 3.05, 4.55, 4.45, [], fill: gray-l, size: 6.8pt)
  draw.content((2.8,3.05), block(width: 4.0cm, {
    set par(first-line-indent: 0pt, justify: false, leading: 0.55em, spacing: 0.45em)
    set text(font: fnt, size: 6.8pt, fill: ink)
    align(center)[*原初灵性*\ \ 促成灵性涌现的生物社会因素；\ 通过信仰体系社会化获得的\ 宗教性；神经生物学事件\ 所显现的灵性体验；二者\ 相互影响、彼此强化]
  }))
  draw.content((8.0,3.05), block(width: 4.0cm, {
    set par(first-line-indent: 0pt, justify: false, leading: 0.55em, spacing: 0.45em)
    set text(font: fnt, size: 6.8pt, fill: ink)
    align(center)[*自我结构灵性*\ \ 与初发因素对自我功能、\ 自我表征和世界观影响\ 相关的信念、态度图式\ 与人格特质；塑造并\ 影响生活方式]
  }))
  draw.content((13.2,3.05), block(width: 4.0cm, {
    set par(first-line-indent: 0pt, justify: false, leading: 0.55em, spacing: 0.45em)
    set text(font: fnt, size: 6.8pt, fill: ink)
    align(center)[*自我评价灵性*\ \ 个体对生活质量的主观感知，\ 以及自我应对逆境的\ 准备程度]
  }))
  arw((5.12,3.05), (5.68,3.05), thick: 0.8pt)
  arw((10.32,3.05), (10.88,3.05), thick: 0.8pt)
})

// ---------------- Fig. 5.3 范德韦勒人类繁荣理论 ----------------
#let fig53() = canvas({
  tbox(4.0, 5.75, 6.2, 5.1, [], fill: blue-l, stroke-c: blue)
  draw.content((4.0,7.8), text(font: fnt, size: 8pt, weight: "bold", fill: blue)[福祉的决定因素])
  tbox(4.0, 7.1, 5.2, 0.68, "家庭", fill: white, size: 7.2pt)
  tbox(4.0, 6.25, 5.2, 0.68, "工作", fill: white, size: 7.2pt)
  tbox(4.0, 5.4, 5.2, 0.68, "教育", fill: white, size: 7.2pt)
  tbox(4.0, 4.55, 5.2, 0.68, "宗教 / 灵性", fill: white, size: 7.2pt)
  tbox(12.0, 5.65, 6.2, 6.95, [], fill: teal-l, stroke-c: teal)
  draw.content((12.0,8.65), text(font: fnt, size: 8pt, weight: "bold", fill: teal)[福祉的领域])
  for (i, lab) in ("幸福与生活满意度", "身心健康", "意义与目的", "品格与美德", "亲密社会关系", "财务与物质稳定").enumerate() {
    tbox(12.0, 7.85 - i * 0.92, 5.2, 0.7, lab, fill: white, size: 7.1pt)
  }
  arw((7.2,5.75), (8.78,5.75), thick: 1.05pt)
  tbox(4.0, 1.05, 6.2, 1.35, [*福祉的决定因素*\ \ 通往总体福祉及其各领域的因果路径], fill: gray-l, size: 6.9pt)
  tbox(12.0, 1.05, 6.2, 1.35, [*福祉的领域*\ \ 总体福祉及其各组成成分], fill: gray-l, size: 6.9pt)
})

// ---------------- Fig. 9.1 文化、宗教性与灵性的整合模型 ----------------
#let fig91() = canvas({
  // 三层宏观/中观/微观背景
  tbox(8.1, 9.35, 10.4, 1.0, [*宏观文化背景*\ 价值观、规范、生态系统、历史与制度], fill: blue-l, stroke-c: blue, size: 7.0pt)
  tbox(3.4, 6.55, 6.0, 2.55, [], fill: amber-l, stroke-c: amber)
  draw.content((3.4,7.35), text(font: fnt, size: 7.5pt, weight: "bold", fill: amber)[宗教性 / 灵性（R/S）])
  draw.content((3.4,6.25), block(width: 5.3cm, {
    set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
    set text(font: fnt, size: 6.8pt, fill: ink)
    align(center)[宗教实践 · 灵性体验 · 意义系统\ \ 归属 · 仪式 · 超越性价值]
  }))
  tbox(12.6, 6.55, 5.4, 2.55, [], fill: teal-l, stroke-c: teal)
  draw.content((12.6,7.35), text(font: fnt, size: 7.5pt, weight: "bold", fill: teal)[积极发展（P）])
  draw.content((12.6,6.25), block(width: 4.7cm, {
    set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
    set text(font: fnt, size: 6.8pt, fill: ink)
    align(center)[品格优势 · 能力与胜任\ \ 关怀与联结 · 意义与目的\ \ 韧性 · 贡献]
  }))
  tbox(8.1, 3.55, 11.0, 1.35, [*文化与情境的调节作用*\ 文化价值观、宗教传统、社会结构与历史境况塑造 R/S 与积极发展的联结], fill: gray-l, size: 6.9pt)
  bidir((6.4,6.55), (9.9,6.55), col: gray)
  arw((8.1,4.25), (8.1,6.42), thick: 0.7pt, scale: 0.38)
  arw((3.4,8.83), (3.4,7.85), thick: 0.65pt)
  arw((12.6,8.83), (12.6,7.85), thick: 0.65pt)
  tbox(8.1, 0.75, 12.0, 0.95, [*核心命题*：文化并非背景变量，而是意义、能动性与宗教 / 灵性发展的构成性条件], fill: white, size: 6.9pt)
})

// ---------------- Fig. 18.1 积极宗教与灵性发展理论 ----------------
#let fig181() = canvas({
  // 调节因素
  tbox(8.3, 17.15, 15.6, 1.55, [], fill: blue-l, stroke-c: blue)
  draw.content((8.3,17.15), block(width: 14.7cm, {
    set par(first-line-indent: 0pt, justify: false, leading: 0.55em, spacing: 0.3em)
    set text(font: fnt, size: 6.7pt, fill: ink)
    align(center)[*调节因素（R/S 发展过程与结果的影响因素）*\ \ 个人资产与脆弱性（生理、心理韧性与风险） · 社会文化资产与脆弱性 · 年龄、性别、种族 / 族裔、文化等背景因素]
  }))
  // 左侧习惯
  tbox(4.2, 13.75, 7.2, 2.0, [], fill: amber-l, stroke-c: amber)
  draw.content((4.2,13.75), block(width: 6.5cm, {
    set par(first-line-indent: 0pt, justify: false, leading: 0.55em, spacing: 0.25em)
    set text(font: fnt, size: 6.6pt, fill: ink)
    align(center)[*其他类型的习惯（非 R/S）*\ \ • 心理社会：思维、感受与关系模式\ \ • 行为：行为模式\ \ • 生理：身体反应模式]
  }))
  tbox(4.2, 9.2, 7.2, 6.45, [], fill: amber-l, stroke-c: amber)
  draw.content((4.2,11.72), text(font: fnt, size: 7.2pt, weight: "bold", fill: amber)[宗教 / 灵性习惯])
  draw.content((4.2,9.05), block(width: 6.55cm, {
    set par(first-line-indent: 0pt, justify: false, leading: 0.52em, spacing: 0.25em)
    set text(font: fnt, size: 6.35pt, fill: ink)
    align(left)[*心理社会 R/S 习惯*\ \ ◦ 认知取向：信念、态度、价值、目标、意义、应对\ \ ◦ 社会情绪取向：人—神关系、情感、体认、归属、身份、美德\ \ *行为 R/S 习惯*\ \ ◦ 私人实践（祈祷频率）\ \ ◦ 公共 / 家庭实践（礼拜出席）\ \ ◦ 由 R/S 信念与美德驱动的行为]
  }))
  // 路径竖条
  tbox(8.85, 10.35, 1.0, 6.25, [], fill: gray-l, stroke-c: gray)
  draw.content((8.85,10.35), rotate(-90deg, text(font: fnt, size: 6.7pt, weight: "bold", fill: gray)[心理、社会、行为与生理路径]))
  // 右侧福祉
  tbox(13.55, 11.35, 5.75, 3.9, [], fill: teal-l, stroke-c: teal)
  draw.content((13.55,12.52), text(font: fnt, size: 7.3pt, weight: "bold", fill: teal)[福祉（蓬勃发展）])
  draw.content((13.55,10.55), block(width: 5.0cm, {
    set par(first-line-indent: 0pt, justify: false, leading: 0.58em, spacing: 0.25em)
    set text(font: fnt, size: 6.7pt, fill: ink)
    align(center)[• 身体（生理）\ • 心理（心理）\ • 社会（关系）\ • 品格（美德）\ • R/S（超越性）]
  }))
  // 目标追求
  tbox(8.3, 4.85, 15.6, 1.25, [], fill: blue-l, stroke-c: blue)
  draw.content((8.3,4.85), block(width: 14.7cm, {
    set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
    set text(font: fnt, size: 6.7pt, fill: ink)
    align(center)[*通过关系体验追求目标*\ 微观（家庭、朋友、伴侣、神） · 中观（同伴群体、学校、社区） · 宏观（文化、信仰传统、媒体）]
  }))
  // BEATs
  tbox(8.3, 2.95, 8.6, 1.0, [*心理 / 神经表征的发展（BEATs）*\ 储存的目标相关信念、情绪与行动倾向], fill: amber-l, stroke-c: amber, size: 6.7pt)
  // 基本需要
  tbox(8.3, 0.9, 15.6, 1.25, [], fill: gray-l, size: 6.7pt)
  draw.content((8.3,0.9), block(width: 14.7cm, {
    set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
    set text(font: fnt, size: 6.5pt, fill: ink)
    align(center)[*基本心理需要*：接纳、可预测性、胜任；*复合需要*：信任、控制、自尊 / 地位、自我一致性]
  }))
  // arrows
  arw((4.2,16.35), (4.2,14.78), thick: 0.65pt)
  arw((4.2,12.74), (4.2,12.45), thick: 0.6pt)
  arw((8.3,16.35), (10.65,13.3), thick: 0.65pt)
  arw((9.38,10.35), (10.62,10.35), thick: 0.75pt)
  arw((5.8,12.4), (8.32,12.4), thick: 0.6pt)
  arw((5.8,10.1), (8.32,10.1), thick: 0.6pt)
  arw((6.2,9.0), (9.4,5.65), thick: 0.55pt)
  arw((13.0,5.5), (13.55,9.35), thick: 0.62pt)
  arw((8.3,4.2), (8.3,3.5), thick: 0.7pt)
  arw((8.3,1.55), (8.3,2.43), thick: 0.7pt)
  bidir((4.2,5.6), (4.2,6.0), col: gray)
})

// ---------------- Fig. 20.1 持续 R/S 实践的上升螺旋理论 ----------------
#let fig201() = canvas({
  tbox(2.95, 9.35, 4.4, 2.25, [*已建构资源*\ 生物、心理与社会资源], fill: blue-l, stroke-c: blue, size: 6.9pt)
  tbox(8.05, 9.35, 4.85, 2.25, [*R/S 实践中的积极情绪*\ 祈祷、冥想、礼拜], fill: teal-l, stroke-c: teal, size: 6.9pt)
  tbox(4.55, 4.45, 3.7, 1.75, [*投入 R/S 实践*], fill: amber-l, stroke-c: amber, size: 7.1pt)
  tbox(9.25, 5.35, 3.7, 1.6, [*R/S 实践的无意识动机*], fill: gray-l, size: 6.8pt)
  tbox(12.95, 5.35, 3.0, 1.8, [*积极情绪的圣化*], fill: rose-l, stroke-c: rose, size: 6.8pt)
  // 投入实践 → 已建构资源（沿左侧外缘上升）
  arw((3.0,5.33), (1.0,8.22), col: ink, thick: 1.05pt, scale: 0.55)
  // 资源 → 积极情绪
  arw((5.18,9.35), (5.6,9.35), thick: 0.95pt)
  // 积极情绪 → 无意识动机
  arw((7.35,8.22), (8.55,6.16), col: gray, thick: 0.85pt)
  // 积极情绪 → 积极情绪的圣化
  arw((9.65,8.22), (12.65,6.25), col: gray, thick: 0.85pt)
  // 无意识动机 → 投入实践
  arw((7.38,4.95), (6.42,4.5), thick: 0.85pt)
  // 圣化 → 无意识动机
  arw((11.42,5.05), (11.12,5.05), thick: 0.85pt)
})

// ---------------- Fig. 22.1 宗教 / 灵性通往福祉与心理健康的整合模型 ----------------
#let fig221() = canvas({
  tbox(2.7, 8.35, 4.0, 6.2, [], fill: amber-l, stroke-c: amber)
  draw.content((2.7,10.8), text(font: fnt, size: 7.4pt, weight: "bold", fill: amber)[宗教 / 灵性])
  draw.content((2.7,7.95), block(width: 3.4cm, {
    set par(first-line-indent: 0pt, justify: false, leading: 0.58em, spacing: 0.3em)
    set text(font: fnt, size: 6.55pt, fill: ink)
    align(center)[信仰与意义系统\ 宗教实践与仪式\ 灵性体验与超越情感\ 宗教关系与共同体归属\ 宗教应对与意义建构]
  }))
  tbox(7.75, 8.35, 4.6, 6.2, [], fill: blue-l, stroke-c: blue)
  draw.content((7.75,10.8), text(font: fnt, size: 7.4pt, weight: "bold", fill: blue)[中介机制])
  draw.content((7.75,7.95), block(width: 4.0cm, {
    set par(first-line-indent: 0pt, justify: false, leading: 0.58em, spacing: 0.28em)
    set text(font: fnt, size: 6.55pt, fill: ink)
    align(center)[意义感与目的\ 可控感与自我调节\ 社会支持与归属\ 积极情绪与超越情绪\ 健康行为与生活方式\ 负面 R/S 挣扎]
  }))
  tbox(12.95, 8.35, 4.4, 6.2, [], fill: teal-l, stroke-c: teal)
  draw.content((12.95,10.8), text(font: fnt, size: 7.4pt, weight: "bold", fill: teal)[福祉与心理健康])
  draw.content((12.95,7.95), block(width: 3.8cm, {
    set par(first-line-indent: 0pt, justify: false, leading: 0.58em, spacing: 0.28em)
    set text(font: fnt, size: 6.55pt, fill: ink)
    align(center)[积极情绪与生活满意度\ 心理幸福感与繁荣\ 抑郁 / 焦虑症状减轻\ 韧性、希望与意义\ 社会功能与关系\ 身体健康与寿命]
  }))
  arw((4.7,8.35), (5.45,8.35), thick: 0.95pt)
  arw((10.05,8.35), (10.75,8.35), thick: 0.95pt)
  // 直接路径：从中介机制下方绕行，避免穿过框内文字
  arw((4.7,5.5), (10.75,5.5), curve: ((6.6,3.9),(10.4,3.9)), thick: 0.7pt, dashed: true)
  draw.content((4.2,12.0), text(size: 6.6pt, {text(font: fnt, size: 6.6pt, fill: gray)[路径：直接效应与间接效应]}))
  // 调节变量
  tbox(7.75, 2.45, 14.6, 1.15, [*调节因素*：文化背景 · 发展阶段 · 人格特质 · 宗教传统 · 应对资源 · 社会生态], fill: gray-l, size: 6.8pt)
  arw((7.75,3.05), (7.75,5.15), thick: 0.65pt)
  arw((12.95,5.25), (12.95,3.03), curve: ((14.3,4.3),(12.95,3.9)), thick: 0.55pt, dashed: true)
  // 反馈
  arw((12.9,11.45), (8.0,12.0), curve: ((11.4,12.6),(8.2,12.25)), col: gray, thick: 0.6pt, dashed: true)
})

// ---------------- Fig. 27.1 宗教性 / 灵性与有意义工作的多层模型 ----------------
#let fig271() = canvas({
  // 层次背景
  tbox(2.1, 8.25, 3.2, 7.0, [], fill: gray-l, stroke-c: gray, size: 6.6pt)
  draw.content((2.1,10.95), text(font: fnt, size: 7.1pt, weight: "bold", fill: gray)[多层背景])
  draw.content((2.1,7.65), block(width: 2.75cm, {
    set par(first-line-indent: 0pt, justify: false, leading: 0.6em, spacing: 0.4em)
    set text(font: fnt, size: 6.45pt, fill: ink)
    align(center)[*宏观*：社会、文化\ 与宗教制度\ \ *中观*：职业、组织\ 与工作角色\ \ *微观*：个体信念、\ 灵性与召唤体验]
  }))
  // 宗教/灵性层
  tbox(6.0, 8.4, 4.1, 6.7, [], fill: amber-l, stroke-c: amber)
  draw.content((6.0,10.95), text(font: fnt, size: 7.1pt, weight: "bold", fill: amber)[宗教 / 灵性])
  draw.content((6.0,7.7), block(width: 3.55cm, {
    set par(first-line-indent: 0pt, justify: false, leading: 0.58em, spacing: 0.35em)
    set text(font: fnt, size: 6.45pt, fill: ink)
    align(center)[宗教传统中的工作伦理\ 工作作为召唤 / 使命\ 灵性实践与价值整合\ 宗教共同体与职业网络\ 宗教多样性、冲突与应对]
  }))
  // 意义工作机制
  tbox(10.25, 8.4, 3.8, 6.7, [], fill: blue-l, stroke-c: blue)
  draw.content((10.25,10.95), text(font: fnt, size: 7.1pt, weight: "bold", fill: blue)[有意义工作的机制])
  draw.content((10.25,7.7), block(width: 3.25cm, {
    set par(first-line-indent: 0pt, justify: false, leading: 0.58em, spacing: 0.35em)
    set text(font: fnt, size: 6.45pt, fill: ink)
    align(center)[工作意义与目的感\ 价值一致性\ 自我超越与贡献\ 共同体与关系联结\ 身份认同与叙事整合]
  }))
  // 结果
  tbox(14.15, 8.4, 3.4, 6.7, [], fill: teal-l, stroke-c: teal)
  draw.content((14.15,10.95), text(font: fnt, size: 7.1pt, weight: "bold", fill: teal)[工作与个体结果])
  draw.content((14.15,7.7), block(width: 2.9cm, {
    set par(first-line-indent: 0pt, justify: false, leading: 0.58em, spacing: 0.35em)
    set text(font: fnt, size: 6.45pt, fill: ink)
    align(center)[工作满意度与投入\ 职业倦怠降低\ 意义感与幸福感\ 组织承诺与绩效\ 伦理行为与亲社会性]
  }))
  arw((4.1,8.4), (4.7,8.4), thick: 0.75pt)
  arw((8.05,8.4), (8.35,8.4), thick: 0.85pt)
  arw((12.15,8.4), (12.45,8.4), thick: 0.85pt)
  // 跨层双向箭头
  bidir((6.0,11.7), (10.25,11.7), col: gray)
  bidir((10.25,4.9), (14.15,4.9), col: gray)
  // 底部说明
  tbox(8.6, 2.2, 14.8, 1.55, [*跨层过程*：宏观层面的宗教文化通过中观职业制度与微观召唤体验影响工作意义；个体结果又反向塑造宗教共同体与职业规范。\ （改编自 Lynn 等，2020）], fill: gray-l, size: 6.6pt)
  arw((8.6,3.05), (8.6,4.85), thick: 0.6pt, dashed: true)
})

// ---------------- Fig. 30.1 灾难灵性坚韧与复原力系统模型 ----------------
#let fig301() = canvas({
  // 同心圆
  for (r, dash) in ((7.55, false), (6.55, true), (5.55, true), (4.55, true), (3.55, true), (2.55, false)) {
    draw.circle((8.2, 7.8), radius: r,
      stroke: if dash { (paint: gray, thickness: 0.65pt, dash: "dashed") } else { (paint: line-c, thickness: 0.85pt) },
      fill: if r == 7.55 { white } else { none })
  }
  // 各层文字位于顶部
  draw.content((8.2,15.05), text(font: fnt, size: 7.2pt, weight: "bold", fill: blue)[时间])
  draw.content((8.2,14.3), box(fill: white, inset: (x: 2pt, y: 0.5pt), text(font: fnt, size: 6.3pt, fill: ink)[（如灾后即时、周年纪念）]))
  draw.content((8.2,12.95), text(font: fnt, size: 7.2pt, weight: "bold", fill: blue)[政府与社会])
  draw.content((8.2,12.2), box(fill: white, inset: (x: 2pt, y: 0.5pt), text(font: fnt, size: 6.3pt, fill: ink)[（公共卫生、媒体应对）]))
  draw.content((8.2,10.85), text(font: fnt, size: 7.2pt, weight: "bold", fill: blue)[社区])
  draw.content((8.2,10.1), box(fill: white, inset: (x: 2pt, y: 0.5pt), text(font: fnt, size: 6.3pt, fill: ink)[（R/S 共同体、学校、工作场所）]))
  draw.content((8.2,8.75), text(font: fnt, size: 7.2pt, weight: "bold", fill: blue)[人际])
  draw.content((8.2,8.0), text(font: fnt, size: 6.3pt, fill: ink)[（伴侣、家庭、朋友）])
  draw.content((8.2,6.95), text(font: fnt, size: 7.2pt, weight: "bold", fill: blue)[个体内])
  draw.content((8.2,6.20), box(fill: white, inset: (x: 1pt, y: 0.5pt), text(font: fnt, size: 6.3pt, fill: ink)[（个人优势与脆弱性）]))
  // 中心四象限
  draw.circle((8.2,3.9), radius: 2.05, fill: rgb("#aeb7bf"), stroke: 0.8pt + ink)
  draw.line((8.2,1.85), (8.2,5.95), stroke: 1.3pt + white)
  draw.line((6.15,3.9), (10.25,3.9), stroke: 1.3pt + white)
  draw.content((7.2,4.75), text(font: fnt, size: 6.4pt, weight: "bold", fill: white)[关系])
  draw.content((9.2,4.75), text(font: fnt, size: 6.4pt, weight: "bold", fill: white)[情绪])
  draw.content((7.2,3.05), text(font: fnt, size: 6.4pt, weight: "bold", fill: white)[行为])
  draw.content((9.2,3.05), text(font: fnt, size: 6.4pt, weight: "bold", fill: white)[认知])
  draw.content((8.2,0.95), text(font: fnt, size: 6.8pt, weight: "bold", fill: ink)[灾难灵性坚韧与复原力（DSFR）])
  // 四条向外箭头
  arw((6.7,5.0), (2.9,11.0), col: gray, thick: 1.7pt, scale: 0.7)
  arw((9.7,5.0), (13.5,11.0), col: gray, thick: 1.7pt, scale: 0.7)
  arw((6.7,2.8), (2.9,0.7), col: gray, thick: 1.7pt, scale: 0.7)
  arw((9.7,2.8), (13.5,0.7), col: gray, thick: 1.7pt, scale: 0.7)
})
