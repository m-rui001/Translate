// 原书 24 幅插图的中文 CeTZ 重绘 / 矢量重排（中文标注）
#import "@preview/cetz:0.5.3": canvas, draw

#let f-green-d = rgb("#1e4a36")
#let f-green = rgb("#2e6b4f")
#let f-green-l = rgb("#dcebe0")
#let f-amber = rgb("#b5651d")
#let f-amber-l = rgb("#fbe9d2")
#let f-blue = rgb("#2f6b9a")
#let f-blue-l = rgb("#dce8f2")
#let f-red = rgb("#b03a3a")
#let f-red-l = rgb("#f6dede")
#let f-gray = rgb("#6b6b6b")
#let f-gray-l = rgb("#ececec")
#let f-ink = rgb("#222222")

#let _box(x0, y0, x1, y1, body, fill: white, stroke: 0.7pt + f-ink, radius: 0.1, size: 8.4pt) = {
  draw.rect((x0, y0), (x1, y1), fill: fill, stroke: stroke, radius: radius)
  draw.content(((x0 + x1) / 2, (y0 + y1) / 2), text(size: size, body), anchor: "center")
}

#let _arrow(a, b, color: f-ink, thickness: 0.75pt) = {
  draw.line(a, b, stroke: thickness + color, mark: (end: (symbol: ">", fill: color, scale: 0.62)))
}

#let _txt(pos, body, size: 8pt, anchor: "center", fill: f-ink, weight: "regular") = {
  draw.content(pos, text(size: size, fill: fill, weight: weight, body), anchor: anchor)
}

// ---------------- 图 1：联合国粮食系统峰会的行动轨道 ----------------
#let fig1() = canvas(length: 1cm, {
  import draw: *
  _txt((7.6, 0.25), [联合国粮食系统峰会：五条行动轨道], size: 10pt, weight: "bold", fill: f-green)
  let rows = (
    ("1", [确保所有人获得安全且富有营养的食物], rgb("#2e6b4f")),
    ("2", [转向可持续和健康的消费模式], rgb("#3b7d8c")),
    ("3", [促进平等生计], rgb("#a56a1e")),
    ("4", [增强弱势群体的抵御能力], rgb("#7a4f8a")),
    ("5", [推动实施手段], rgb("#3f6b9e")),
  )
  let y = 0.9
  for (n, t, col) in rows {
    draw.rect((0.4, y), (14.8, y + 1.05), fill: col.lighten(88%), stroke: 0.6pt + col, radius: 0.12)
    draw.circle((1.15, y + 0.525), radius: 0.34, fill: col, stroke: none)
    draw.content((1.15, y + 0.525), text(size: 10pt, fill: white, weight: "bold", n), anchor: "center")
    draw.content((8.4, y + 0.525), text(size: 9.3pt, fill: f-ink, t), anchor: "center")
    y += 1.28
  }
  _txt((7.6, 7.55), [资料来源：联合国，2021 年], size: 7.6pt, fill: f-gray)
})

// ---------------- 图 2：食品系统活动、驱动因素与结果示意 ----------------
#let fig2() = canvas(length: 1cm, {
  import draw: *
  _txt((7.6, 8.95), [食品系统活动、驱动因素与结果及其相互作用（示意）], size: 9.5pt, weight: "bold", fill: f-green)
  // 驱动因素
  let drv = (
    (0.3, [社会经济因素 \ 收入 · 人口 · 城市化 \ 全球化]),
    (5.25, [环境因素 \ 气候 · 土壤 · 水资源 \ 生物多样性]),
    (10.2, [政策与文化 \ 补贴 · 价格 · 法规 \ 宗教与饮食趋势]),
  )
  for (x, t) in drv {
    _box(x, 6.9, x + 4.6, 8.1, text(size: 7.7pt, t), fill: f-amber-l, stroke: 0.6pt + f-amber)
    _arrow((x + 2.3, 6.9), (x + 2.3, 6.32), color: f-amber, thickness: 0.8pt)
  }
  // 食物环境横条
  draw.rect((0.3, 5.62), (14.9, 6.28), fill: f-green-l, stroke: 0.7pt + f-green, radius: 0.08)
  draw.content((7.6, 5.95), text(size: 7.9pt, weight: "bold", fill: f-green-d,
    [食品环境：可得性 · 可及性 · 价格 · 营销 · 标签 · 质量与安全]), anchor: "center")
  // 活动链
  let acts = ([生产], [加工与转化], [储存与运输], [零售], [消费], [废弃物处置])
  let xs = (0.3, 2.75, 5.2, 7.65, 10.1, 12.55)
  for i in range(6) {
    _box(xs.at(i), 4.55, xs.at(i) + 2.15, 5.3, acts.at(i), fill: f-blue-l, stroke: 0.6pt + f-blue, size: 7.6pt)
    if i < 5 { _arrow((xs.at(i) + 2.15, 4.925), (xs.at(i+1), 4.925), color: f-blue) }
  }
  draw.rect((0.3, 3.62), (14.9, 4.28), fill: f-gray-l, stroke: 0.5pt + f-gray, radius: 0.08)
  draw.content((7.6, 3.95), text(size: 7.2pt, fill: f-ink,
    [供应链参与者：农户与渔民 → 农业企业 → 加工商 → 运输与包装 → 零售商 → 消费者 \ 政府、民间社会与研究者通过法规、基础设施与宣传共同塑造食品环境]), anchor: "center")
  // 结果
  let outs = (
    (0.3, [粮食安全与营养 \ 数量 · 质量 · 稳定性]),
    (4.05, [环境可持续性 \ 土地 · 水 · 气候 \ 生物多样性]),
    (7.8, [社会经济福祉 \ 收入 · 就业 · 生计]),
    (11.55, [健康与福祉 \ 膳食质量 · 营养状况]),
  )
  for (x, t) in outs {
    _box(x, 2.2, x + 3.35, 3.32, text(size: 7.5pt, t), fill: f-green-l, stroke: 0.6pt + f-green)
    _arrow((x + 1.675, 3.62), (x + 1.675, 3.32), color: f-green)
  }
  // 反馈
  draw.line((14.95, 2.72), (15.3, 2.72), (15.3, 8.25), (0.05, 8.25), (0.05, 8.15), stroke: (paint: f-amber, thickness: 0.7pt, dash: "dashed"))
  _arrow((0.05, 8.1), (0.05, 7.95), color: f-amber)
  _txt((7.6, 8.45), [反馈：系统结果反过来影响驱动因素、食品环境与消费选择], size: 7.2pt, fill: f-amber)
})

// ---------------- 图 3：未来最优食品系统的特征 ----------------
#let fig3() = canvas(length: 1cm, {
  import draw: *
  // 屋顶
  draw.line((0.55, 4.0), (7.4, 5.75), (14.25, 4.0), close: true, fill: f-green, stroke: 0.8pt + f-green-d)
  draw.content((7.4, 4.62), text(size: 9.2pt, weight: "bold", fill: white, [未来最优食品系统的五大特征]), anchor: "center")
  let pillars = (
    ([效率], [高产与气候 \ 智慧农业 \ 资源高效利用 \ 减少食物浪费]),
    ([健康促进], [人人可获得 \ 健康膳食 \ 保护弱势群体]),
    ([可持续性], [保护土地、水 \ 与生物多样性 \ 降低温室气体 \ 排放]),
    ([包容性], [兼顾小农、 \ 妇女与青年 \ 公平生计与 \ 收入]),
    ([韧性], [抵御气候冲击 \ 价格波动 \ 与供应链中断]),
  )
  let x = 0.5
  for (i, (title, t)) in pillars.enumerate() {
    let col = if calc.even(i) { f-green } else { f-blue }
    draw.rect((x, 1.15), (x + 2.58, 4.0), fill: col.lighten(89%), stroke: 0.7pt + col, radius: 0.05)
    draw.rect((x, 1.15), (x + 2.58, 1.7), fill: col, stroke: none)
    draw.content((x + 1.29, 1.425), text(size: 7.8pt, weight: "bold", fill: white, (str(i+1) + "　" + title)), anchor: "center")
    draw.content((x + 1.29, 2.9), text(size: 7.1pt, t), anchor: "center")
    x += 2.77
  }
  // 基座
  draw.rect((0.3, 0.3), (14.5, 1.0), fill: f-amber-l, stroke: 0.7pt + f-amber, radius: 0.08)
  draw.content((7.4, 0.65), text(size: 8.1pt, weight: "bold", fill: f-amber,
    [人人享有健康、可持续的膳食 —— 健康食品环境与可持续食物系统]), anchor: "center")
  _txt((7.4, 6.08), [改编自国际食物政策研究所（IFPRI），2021 年], size: 7.2pt, fill: f-gray)
})

// ---------------- 图 4：各地区食物损失占食物总产量的百分比 ----------------
#let fig4() = canvas(length: 1cm, {
  import draw: *
  let data = (
    ([撒哈拉以南非洲], 21.4),
    ([东亚与东南亚], 15.1),
    ([西亚与北非], 14.8),
    ([中亚与南亚], 13.6),
    ([澳大利亚与新西兰], 13.6),
    ([大洋洲（不含澳新）], 13.6),
    ([世界平均], 13.3),
    ([拉丁美洲与加勒比], 12.3),
    ([北美与欧洲], 9.9),
  )
  let x0 = 4.55; let ytop = 5.65; let bh = 0.34; let gap = 0.26; let maxw = 8.1; let maxv = 25
  let gridbottom = ytop - data.len() * (bh + gap) + gap - 0.05
  for v in (0, 5, 10, 15, 20, 25) {
    let x = x0 + maxw * v / maxv
    draw.line((x, gridbottom), (x, ytop + 0.05), stroke: (paint: luma(205), thickness: 0.4pt))
    _txt((x, gridbottom - 0.26), [#v], size: 6.8pt, fill: f-gray)
  }
  for (i, (name, v)) in data.enumerate() {
    let y = ytop - i * (bh + gap) - bh
    _txt((x0 - 0.16, y + bh / 2), name, size: 7.4pt, anchor: "east")
    let col = if name == [世界平均] { f-amber } else { f-green }
    draw.rect((x0, y), (x0 + maxw * v / maxv, y + bh), fill: col.lighten(15%), stroke: none)
    _txt((x0 + maxw * v / maxv + 0.1, y + bh / 2), [#v%], size: 7pt, anchor: "west", fill: f-gray)
  }
  _txt((7.6, gridbottom - 0.62), [数据来源：联合国粮农组织食物损失指数（2020 年）], size: 7.2pt, fill: f-gray)
})

// ---------------- 图 5：财政政策对食物系统的影响 ----------------
#let fig5() = canvas(length: 1cm, {
  import draw: *
  // 按固定行距逐行排版，避免 Typst 默认段距把文字撑出框
  let pt-cm = 0.03528
  let stack(x0, y0, x1, y1, lines, size: 6.4pt, fill: f-ink) = {
    let step = size.pt() * 1.32 * pt-cm
    let cx = (x0 + x1) / 2
    let cy = (y0 + y1) / 2
    let top = cy + (lines.len() - 1) * step / 2
    for (i, t) in lines.enumerate() {
      _txt((cx, top - i * step), t, size: size, fill: fill)
    }
  }
  _txt((7.6, 11.45), [财政政策对食物系统的影响], size: 9.6pt, weight: "bold", fill: f-green)

  // 第一层：财政支持
  draw.rect((0.25, 9.50), (14.95, 11.08), fill: f-amber-l, stroke: 0.6pt + f-amber, radius: 0.1)
  _txt((7.6, 10.84), [财政支持], size: 8.2pt, weight: "bold", fill: f-amber)
  for (x0, x1, lines) in (
    (0.4, 4.6, ([价格激励], [边境措施（进口限制、], [出口补贴等）], [市场价格支持])),
    (4.95, 9.1, ([对生产者补贴], [产出补贴 · 投入补贴], [生产要素补贴])),
    (9.45, 14.8, ([对消费者补贴], [食品补贴 · 直接转移支付], [现金转移])),
  ) {
    draw.rect((x0, 9.58), (x1, 10.56), fill: white, stroke: 0.5pt + f-amber, radius: 0.08)
    stack(x0, 9.58, x1, 10.56, lines, size: 6.0pt)
  }

  // 第一层 → 第二层
  for x in (2.5, 7.0, 11.5) { _arrow((x, 9.50), (x, 8.72), color: f-amber) }

  // 第二层：市场、投入与生产
  for (x0, x1, lines, sz) in (
    (0.4, 4.6, ([市场], [农产品价格与贸易]), 7.4pt),
    (4.95, 9.1, ([投入品的类型与使用], [种子 · 肥料 · 农药], [能源]), 6.4pt),
    (9.45, 14.8, ([生产实践], [作物 · 林业], [渔业 · 水产养殖]), 6.4pt),
  ) {
    draw.rect((x0, 7.68), (x1, 8.72), fill: f-blue-l, stroke: 0.6pt + f-blue, radius: 0.08)
    stack(x0, 7.68, x1, 8.72, lines, size: sz)
  }

  // 第二层 → 第三层
  for x in (2.5, 7.0, 11.5) { _arrow((x, 7.68), (x, 6.90), color: f-blue) }

  // 第三层：供应链
  for (x0, x1, lines, col, sz) in (
    (0.4, 3.55, ([食物可得性], [与多样性]), f-green, 7.6pt),
    (4.0, 7.15, ([食品加工], [与制造]), f-green, 7.6pt),
    (7.6, 10.75, ([食品购买], [与消费]), f-green, 7.6pt),
    (11.3, 14.8, ([对不健康食品征税], [减少购买与消费]), f-red, 7.2pt),
  ) {
    draw.rect((x0, 5.80), (x1, 6.90), fill: if col == f-red { f-red-l } else { f-green-l }, stroke: 0.6pt + col, radius: 0.08)
    stack(x0, 5.80, x1, 6.90, lines, size: sz)
  }
  _arrow((4.0, 6.35), (3.55, 6.35), color: f-green)
  _arrow((7.6, 6.35), (7.15, 6.35), color: f-green)
  _arrow((11.3, 6.35), (10.75, 6.35), color: f-red)

  // 第三层 → 膳食质量（两段短箭头，中间放标题）
  for x in (2.7, 7.55, 12.45) { _arrow((x, 5.80), (x, 5.48), color: f-gray) }
  _txt((7.6, 5.20), [膳 食 质 量], size: 8.8pt, weight: "bold", fill: f-ink)
  for x in (2.7, 7.55, 12.45) { _arrow((x, 4.96), (x, 4.62), color: f-gray) }

  // 第四层：膳食质量的决定因素
  for (x0, x1, lines, col) in (
    (0.4, 5.0, ([收入], [可负担性与购买力]), f-amber),
    (5.25, 9.85, ([环境], [土地、水与生物多样性]), f-green),
    (10.1, 14.8, ([健康], [营养状况与疾病风险]), f-blue),
  ) {
    draw.rect((x0, 3.52), (x1, 4.62), fill: if col == f-amber { f-amber-l } else if col == f-green { f-green-l } else { f-blue-l }, stroke: 0.6pt + col, radius: 0.08)
    stack(x0, 3.52, x1, 4.62, lines, size: 8.0pt)
  }

  // 底部反馈与来源
  draw.line((0.4, 2.95), (14.8, 2.95), stroke: (paint: f-green, thickness: 0.9pt))
  _txt((7.6, 2.50), [反馈：膳食质量与健康结果反过来影响消费、生产与政策], size: 7.2pt, fill: f-green)
  _txt((7.6, 2.00), [根据 FAO、UNEP 与 UNDP（2021 年）], size: 7pt, fill: f-gray)
})

// ---------------- 图 6：营销的制定与传播及相关利益方 ----------------
#let fig6() = canvas(length: 1cm, {
  import draw: *
  _txt((7.6, 10.3), [营销的制定、传播与影响决定因素], size: 9.6pt, weight: "bold", fill: f-green)
  // 第一层
  _box(0.25, 8.3, 4.75, 9.85, text(size: 6.7pt)[食品生产者与分销商 \ 食品饮料制造商 · 零售商 \ 餐饮服务 · 行业协会], fill: f-amber-l, stroke: 0.6pt + f-amber)
  _box(5.25, 8.3, 9.95, 9.85, text(size: 6.7pt)[营销资源 \ 企业内部营销部门 \ 广告公司 · 设计公司], fill: f-blue-l, stroke: 0.6pt + f-blue)
  _box(10.45, 8.3, 14.95, 9.85, text(size: 6.7pt)[媒体组织与广播机构 \ 电视台 · 电影制作 \ 报纸 · 广播电台 \ 电子游戏], fill: f-green-l, stroke: 0.6pt + f-green)
  _arrow((4.75, 9.05), (5.25, 9.05), color: f-gray)
  _arrow((9.95, 9.05), (10.45, 9.05), color: f-gray)
  // 第二层
  _box(0.25, 6.35, 5.55, 7.85, text(size: 6.7pt)[内容与接入提供商 \ 出版商 · 搜索引擎 \ 互联网服务商 · 广告牌业主 \ 新闻机构 · 学校 · 公共机构], fill: f-green-l, stroke: 0.6pt + f-green)
  _box(6.05, 6.35, 14.95, 7.85, text(size: 7.6pt)[营销力度 \ 创意内容 · 设计 · 执行], fill: f-blue-l, stroke: 0.6pt + f-blue)
  _arrow((2.9, 8.3), (2.9, 7.85), color: f-gray)
  for x in (5.25, 12.7) { _arrow((x, 8.3), (x, 7.85), color: f-gray) }
  // 第三层：暴露
  _box(3.3, 4.55, 11.9, 5.75, text(size: 7.2pt)[暴露 \ 覆盖范围（目标人群接触比例） \ × 频率], fill: f-amber-l, stroke: 0.6pt + f-amber)
  _arrow((2.9, 6.35), (5.0, 5.75), color: f-gray)
  _arrow((9.8, 6.35), (9.8, 5.75), color: f-gray)
  // 第四层：影响
  _box(3.3, 2.95, 11.9, 4.05, text(size: 7.4pt)[营销信息的影响 \ 认知 · 态度 · 行为倾向], fill: f-blue-l, stroke: 0.6pt + f-blue)
  _arrow((7.6, 4.55), (7.6, 4.05), color: f-gray)
  // 第五层：结果
  _box(0.25, 1.0, 14.95, 2.45, text(size: 7.2pt)[食物偏好 · 对食物的态度 \ 购买要求 · 消费模式 \ （儿童与青少年尤其易受影响）], fill: f-green-l, stroke: 0.6pt + f-green)
  _arrow((7.6, 2.95), (7.6, 2.45), color: f-gray)
})

// ---------------- 图 7：按世卫组织区域划分的《守则》法律地位（2020） ----------------
#let fig7() = canvas(length: 1cm, {
  import draw: *
  let data = (
    ([非洲], (49, 17, 17, 17)),
    ([美洲], (60, 30, 10, 0)),
    ([东地中海], (18, 27, 23, 32)),
    ([欧洲], (25, 72, 3, 0)),
    ([东南亚], (30, 52, 0, 18)),
    ([西太平洋], (55, 7, 21, 17)),
    ([全球], (33, 35, 18, 14)),
  )
  let cols = (rgb("#c0392b"), rgb("#f0c419"), rgb("#a9d18e"), rgb("#4f7d3c"))
  let x0 = 1.25; let y0 = 1.5; let bw = 1.05; let gap = 0.38; let bh = 4.9
  // y 轴网格
  for v in (0, 20, 40, 60, 80, 100) {
    let y = y0 + bh * v / 100
    draw.line((x0 - 0.1, y), (x0 + data.len() * (bw + gap) - gap + 0.1, y), stroke: (paint: luma(210), thickness: 0.35pt))
    _txt((x0 - 0.2, y), [#v], size: 6.6pt, anchor: "east", fill: f-gray)
  }
  _txt((0.25, y0 + bh / 2), [国家比例（%）], size: 7.2pt, anchor: "center", fill: f-gray)
  draw.line((x0 - 0.12, y0), (x0 - 0.12, y0 + bh), stroke: 0.6pt + f-gray)
  for (i, (name, vals)) in data.enumerate() {
    let x = x0 + i * (bw + gap)
    let acc = 0
    for (j, v) in vals.enumerate() {
      if v > 0 {
        let y1 = y0 + bh * acc / 100
        let y2 = y0 + bh * (acc + v) / 100
        draw.rect((x, y1), (x + bw, y2), fill: cols.at(j), stroke: none)
      }
      acc += v
    }
    draw.content((x + bw / 2, y0 - 0.38), text(size: 6.0pt, name), anchor: "north")
  }
  // 图例
  let leg = ([无法律措施], [纳入部分条款], [中度一致], [基本一致])
  let ly = 0.2
  let lx = 1.5
  for (j, t) in leg.enumerate() {
    draw.rect((lx, ly - 0.12), (lx + 0.35, ly + 0.16), fill: cols.at(j), stroke: none)
    _txt((lx + 0.45, ly), t, size: 6.9pt, anchor: "west")
    lx += 3.0
  }
})

// 堆叠柱/条形图辅助（通用）
#let _stacked_bars(data, colors: (rgb("#c0392b"), rgb("#f0c419"), rgb("#a9d18e"), rgb("#4f7d3c")), maxv: 100) = {}

// ---------------- 图 9：东地中海区域正在使用或计划使用的 FOPL 系统 ----------------
#let fig9() = canvas(length: 1cm, {
  import draw: *
  let panel(x, y, w, h, title, body) = {
    draw.rect((x, y), (x + w, y + h), fill: white, stroke: 0.5pt + luma(190), radius: 0.08)
    draw.rect((x, y + h - 0.42), (x + w, y + h), fill: f-green-l, stroke: none)
    draw.content((x + w / 2, y + h - 0.21), text(size: 6.6pt, weight: "bold", fill: f-green-d, title), anchor: "center")
    body((x + w / 2, y + (h - 0.42) / 2))
  }
  let tl(pos) = {
    let (cx, cy) = pos
    draw.rect((cx - 1.55, cy - 1.05), (cx + 1.55, cy + 1.05), fill: rgb("#fffdf5"), stroke: 0.5pt + f-gray, radius: 0.08)
    let cols = (rgb("#2e7d32"), rgb("#f2c200"), rgb("#c62828"))
    for i in range(3) {
      draw.circle((cx - 1.1, cy + 0.6 - i * 0.6), radius: 0.2, fill: cols.at(i), stroke: none)
      draw.line((cx - 0.75, cy + 0.6 - i * 0.6), (cx + 1.25, cy + 0.6 - i * 0.6), stroke: 0.35pt + luma(160))
    }
    _txt((cx - 0.6, cy - 0.86), [能量 · 糖 · 脂肪 · 盐], size: 5.4pt, fill: f-gray)
  }
  // 第一行：伊朗、沙特
  panel(0.2, 4.4, 4.6, 3.6, [伊朗：交通灯（2014 年自愿，2016 年强制）], tl)
  panel(5.0, 4.4, 4.6, 3.6, [沙特阿拉伯：交通灯（2018 年自愿）], tl)
  // 第三格：威卡亚健康标志
  panel(9.8, 4.4, 4.6, 3.6, [阿布扎比：Weqaya“预防”标志（2015）], ((cx, cy)) => {
    draw.circle((cx, cy + 0.15), radius: 0.85, fill: rgb("#2e7d32"), stroke: 0.6pt + rgb("#1b5e20"))
    _txt((cx, cy + 0.15), [预防], size: 8pt, fill: white, weight: "bold")
    _txt((cx, cy - 0.95), [Weqaya（阿拉伯语“预防”）], size: 5.6pt, fill: f-gray)
  })
  // 第二行：突尼斯健康勾号、摩洛哥 Nutri-Score
  panel(0.2, 0.3, 4.6, 3.6, [突尼斯：健康勾号（国家肥胖防控战略）], ((cx, cy)) => {
    draw.circle((cx, cy + 0.2), radius: 0.82, fill: rgb("#e8f5e9"), stroke: 1.3pt + rgb("#2e7d32"))
    draw.line((cx - 0.38, cy + 0.18), (cx - 0.08, cy - 0.18), (cx + 0.45, cy + 0.55), stroke: 2.0pt + rgb("#2e7d32"))
    _txt((cx, cy - 0.9), [盐 · 糖 · 脂肪符合标准方可使用], size: 5.4pt, fill: f-gray)
  })
  panel(5.0, 0.3, 9.4, 3.6, [摩洛哥：Nutri-Score（已测试并计划采用）], ((cx, cy)) => {
    let cols = (rgb("#1b7f3a"), rgb("#7fb800"), rgb("#f2c200"), rgb("#f08a24"), rgb("#d64531"))
    let letters = ("A", "B", "C", "D", "E")
    let bw = 1.55
    let startx = cx - 2.5 * bw / 2
    for i in range(5) {
      let x = startx + i * bw
      draw.rect((x, cy - 0.35), (x + bw, cy + 0.55), fill: cols.at(i), stroke: white)
      draw.content((x + bw / 2, cy + 0.1), text(size: 11pt, weight: "bold", fill: white, letters.at(i)), anchor: "center")
    }
    _txt((cx, cy - 0.78), [从 A（较健康）到 E（较不健康）的五级评分], size: 5.8pt, fill: f-gray)
    _txt((cx, cy - 1.18), [基于英国 FSA 营养素分析模型], size: 5.4pt, fill: f-gray)
  })
})

// ---------------- 图 10：参与食品配方改良的主要行动者及驱动因素 ----------------
#let fig10() = canvas(length: 1cm, {
  import draw: *
  _txt((7.6, 11.55), [食品配方改良的主要行动者与驱动因素], size: 9.4pt, weight: "bold", fill: f-green)
  _box(0.3, 9.9, 4.8, 11.15, text(size: 6.9pt)[非政府组织与其他利益团体], fill: f-green-l, stroke: 0.6pt + f-green)
  _box(5.3, 9.9, 9.9, 11.15, text(size: 7.2pt)[政府], fill: f-amber-l, stroke: 0.65pt + f-amber)
  _box(10.4, 9.9, 14.9, 11.15, text(size: 6.9pt)[学术界], fill: f-blue-l, stroke: 0.6pt + f-blue)
  draw.line((4.8, 10.5), (5.3, 10.5), stroke: 0.75pt + f-gray, mark: (end: (symbol: ">", fill: f-gray, scale: 0.6)))
  draw.line((5.3, 10.72), (4.8, 10.72), stroke: 0.75pt + f-gray, mark: (end: (symbol: ">", fill: f-gray, scale: 0.6)))
  _arrow((9.9, 10.5), (10.4, 10.5), color: f-gray)
  // 目标、标签与制造商
  _box(0.3, 7.9, 4.6, 9.2, text(size: 6.9pt)[食品营养成分目标], fill: f-amber-l, stroke: 0.6pt + f-amber)
  _box(5.1, 7.9, 9.4, 9.2, text(size: 6.9pt)[食品标签], fill: f-green-l, stroke: 0.6pt + f-green)
  _box(9.9, 7.9, 14.9, 9.2, text(size: 7.2pt)[食品制造商], fill: f-blue-l, stroke: 0.6pt + f-blue)
  _arrow((7.6, 9.9), (7.6, 9.2), color: f-amber)
  _arrow((2.5, 9.9), (2.5, 9.2), color: f-amber)
  _arrow((4.6, 8.55), (5.1, 8.55), color: f-gray)
  _arrow((9.4, 8.55), (9.9, 8.55), color: f-gray)
  // 营销与信息宣传
  _box(0.3, 5.9, 4.6, 7.1, text(size: 6.9pt)[信息宣传与教育], fill: f-amber-l, stroke: 0.6pt + f-amber)
  _box(9.9, 5.9, 14.9, 7.1, text(size: 6.9pt)[营销与广告], fill: f-blue-l, stroke: 0.6pt + f-blue)
  _arrow((2.5, 7.9), (2.5, 7.1), color: f-amber)
  _arrow((12.4, 7.9), (12.4, 7.1), color: f-blue)
  // 配方改良与更健康产品
  _box(9.9, 3.9, 14.9, 5.1, text(size: 7.2pt)[配方改良], fill: f-green-l, stroke: 0.6pt + f-green)
  _arrow((12.4, 5.9), (12.4, 5.1), color: f-green)
  _box(5.1, 3.9, 9.4, 5.1, text(size: 6.9pt)[更健康的产品], fill: f-green-l, stroke: 0.6pt + f-green)
  _arrow((9.9, 4.5), (9.4, 4.5), color: f-green)
  _box(0.3, 3.9, 4.6, 5.1, text(size: 7.2pt)[消费者], fill: f-amber-l, stroke: 0.65pt + f-amber)
  _arrow((5.1, 4.5), (4.6, 4.5), color: f-green)
  _arrow((2.5, 5.9), (2.5, 5.1), color: f-amber)
  _arrow((10.4, 5.9), (3.5, 5.1), color: f-blue)
  // 需求反馈与健康收益
  _box(0.3, 1.85, 4.6, 3.15, text(size: 6.9pt)[对更健康产品的需求], fill: f-amber-l, stroke: 0.6pt + f-amber)
  _arrow((2.5, 3.9), (2.5, 3.15), color: f-amber)
  draw.line((4.6, 2.5), (15.15, 2.5), (15.15, 7.4), (14.9, 7.4), stroke: (paint: f-amber, thickness: 0.75pt, dash: "dashed"), mark: (end: (symbol: ">", fill: f-amber, scale: 0.6)))
  _box(5.1, 1.85, 14.9, 3.15, text(size: 6.9pt)[健康收益：钠、糖、反式脂肪摄入减少#linebreak()非传染性疾病减少], fill: f-green-l, stroke: 0.6pt + f-green)
  _arrow((3.2, 3.9), (5.1, 2.75), color: f-green)
})

// ---------------- 图 11：归因于收缩压 ≥140 mmHg 的年龄标化死亡率（2015） ----------------
#let fig11() = canvas(length: 1cm, {
  import draw: *
  let data = (
    ([中东欧与中亚], 225),
    ([大洋洲], 190),
    ([东南亚], 170),
    ([撒哈拉以南非洲], 140),
    ([北非—中东], 130),
    ([南亚], 125),
    ([东亚], 125),
    ([全球], 120),
    ([拉丁美洲与加勒比], 110),
    ([西北欧], 75),
    ([北美], 60),
    ([澳大拉西亚], 55),
    ([高收入亚太], 45),
  )
  let x0 = 4.15; let ytop = 6.75; let bh = 0.3; let gap = 0.17; let maxw = 8.8; let maxv = 250
  let bottom = ytop - data.len() * (bh + gap) + gap - 0.05
  for v in (0, 50, 100, 150, 200, 250) {
    let x = x0 + maxw * v / maxv
    draw.line((x, bottom), (x, ytop + 0.05), stroke: (paint: luma(205), thickness: 0.35pt))
    _txt((x, bottom - 0.25), [#v], size: 6.4pt, fill: f-gray)
  }
  for (i, (name, v)) in data.enumerate() {
    let y = ytop - i * (bh + gap) - bh
    _txt((x0 - 0.15, y + bh / 2), name, size: 6.9pt, anchor: "east")
    let col = if name == [全球] { f-amber } else { f-green }
    draw.rect((x0, y), (x0 + maxw * v / maxv, y + bh), fill: col.lighten(15%), stroke: none)
    _txt((x0 + maxw * v / maxv + 0.1, y + bh / 2), [#v], size: 6.5pt, anchor: "west", fill: f-gray)
  }
  _txt((7.6, bottom - 0.62), [每 10 万人的年龄标化死亡率（据原文图重绘）], size: 6.9pt, fill: f-gray)
})

// ---------------- 图 13：常见反式脂肪酸与顺式油酸的化学结构 ----------------
#let fig13() = canvas(length: 1cm, {
  import draw: *
  let chain(x0, y0, n: 8, amp: 0.32, step: 0.62) = {
    let pts = ()
    for i in range(n + 1) {
      let x = x0 + i * step
      let y = if calc.even(i) { y0 + amp } else { y0 - amp }
      pts.push((x, y))
    }
    pts
  }
  // 反式异油酸（TVA）
  _txt((0.4, 7.2), [反式异油酸（反式-11-十八碳烯酸，反式异油酸）], size: 7.4pt, anchor: "west", weight: "bold", fill: f-green-d)
  let p1 = chain(0.8, 6.35, n: 8)
  draw.line(..p1, stroke: 0.8pt + f-ink)
  _txt((0.45, 6.35), [COOH], size: 6.6pt, anchor: "east")
  _txt((p1.last().at(0) + 0.15, 6.35), [反式双键], size: 6.2pt, anchor: "west", fill: f-red)
  // 反式油酸（反式-9-十八碳烯酸）
  _txt((0.4, 4.7), [反式油酸（反式-9-十八碳烯酸，反式油酸）], size: 7.4pt, anchor: "west", weight: "bold", fill: f-green-d)
  let p2 = chain(0.8, 3.85, n: 8)
  draw.line(..p2, stroke: 0.8pt + f-ink)
  _txt((0.45, 3.85), [COOH], size: 6.6pt, anchor: "east")
  // 顺式油酸
  _txt((0.4, 2.2), [顺式油酸（顺式-9-十八碳烯酸，橄榄油主要脂肪酸）], size: 7.4pt, anchor: "west", weight: "bold", fill: f-green-d)
  let p3 = chain(0.8, 1.35, n: 8, amp: 0.32)
  // 在中间制造顺式弯折
  let k = 4
  p3.at(k) = (p3.at(k).at(0), p3.at(k).at(1) - 0.35)
  p3.at(k + 1) = (p3.at(k + 1).at(0), p3.at(k + 1).at(1) - 0.35)
  draw.line(..p3, stroke: 0.8pt + f-ink)
  _txt((0.45, 1.35), [COOH], size: 6.6pt, anchor: "east")
  _txt((7.6, 0.35), [示意图：反式双键使碳链保持较直，顺式双键在分子中形成弯折], size: 6.4pt, fill: f-gray)
})

// ---------------- 图 15：按世卫组织区域划分的强制反式脂肪政策国家数（2021） ----------------
#let fig15() = canvas(length: 1cm, {
  import draw: *
  let data = (
    ([非洲], (0, 0, 0, 1, 2, 14)),
    ([美洲], (0, 0, 0, 2, 1, 24)),
    ([东地中海], (1, 0, 0, 3, 3, 7)),
    ([欧洲], (17, 0, 0, 6, 4, 21)),
    ([东南亚], (0, 0, 0, 2, 1, 5)),
    ([西太平洋], (0, 0, 1, 2, 2, 10)),
  )
  let cols = (rgb("#4f7d3c"), rgb("#8fbf9f"), rgb("#8fbf9f"), rgb("#c7e3b5"), rgb("#f0c419"), rgb("#e67e22"))
  let x0 = 1.15; let y0 = 1.75; let bw = 1.1; let gap = 0.42; let bh = 5.0; let maxv = 50
  for v in (0, 10, 20, 30, 40, 50) {
    let y = y0 + bh * v / maxv
    draw.line((x0 - 0.1, y), (x0 + data.len() * (bw + gap) - gap + 0.1, y), stroke: (paint: luma(210), thickness: 0.35pt))
    _txt((x0 - 0.2, y), [#v], size: 6.2pt, anchor: "east", fill: f-gray)
  }
  for (i, (name, vals)) in data.enumerate() {
    let x = x0 + i * (bw + gap)
    let acc = 0
    for (j, v) in vals.enumerate() {
      if v > 0 {
        let y1 = y0 + bh * acc / maxv
        let y2 = y0 + bh * (acc + v) / maxv
        draw.rect((x, y1), (x + bw, y2), fill: cols.at(j), stroke: if j == 1 or j == 2 { 0.4pt + f-green } else { none })
      }
      acc += v
    }
    draw.content((x + bw / 2, y0 - 0.35), text(size: 6.0pt, name), anchor: "north")
  }
  // 图例
  let leg = ([最佳实践], [最佳实践已通过], [最佳实践计划中], [较宽松限量], [其他补充措施], [国家政策承诺])
  let lx = 0.5; let ly = 0.85
  for (j, t) in leg.enumerate() {
    draw.rect((lx, ly - 0.1), (lx + 0.3, ly + 0.14), fill: cols.at(j), stroke: none)
    _txt((lx + 0.38, ly), t, size: 5.7pt, anchor: "west")
    lx += 2.45
  }
  _txt((0.2, y0 + bh + 0.35), [国家数（据原文图重绘）], size: 6.6pt, anchor: "west", fill: f-gray)
})

// ---------------- 图 16：作为可持续健康食物系统一部分的公共食品采购 ----------------
#let fig16() = canvas(length: 1cm, {
  import draw: *
  let cx = 7.6; let cy = 4.5
  draw.circle((cx, cy), radius: 0.95, fill: f-green, stroke: 0.8pt + f-green-d)
  draw.content((cx, cy), text(size: 8.4pt, weight: "bold", fill: white)[公共食品采购], anchor: "center")
  draw.circle((cx, cy), radius: 2.85, fill: none, stroke: (paint: f-green, thickness: 0.8pt, dash: "dashed"))
  let nodes = (
    (90deg, [健康食品供应#linebreak()与可得性]),
    (30deg, [可持续农业生产#linebreak()与本地采购]),
    (-30deg, [小农与中小企业#linebreak()增收和就业]),
    (-90deg, [学校与公共机构#linebreak()健康餐食]),
    (-150deg, [减少食物损失#linebreak()与浪费]),
    (150deg, [公共健康与营养#linebreak()状况改善]),
  )
  for (ang, t) in nodes {
    let x = cx + 4.35 * calc.cos(ang)
    let y = cy + 2.85 * calc.sin(ang)
    _box(x - 1.75, y - 0.48, x + 1.75, y + 0.48, text(size: 7.0pt, t), fill: f-green-l, stroke: 0.6pt + f-green)
    draw.line((cx + 0.95 * calc.cos(ang), cy + 0.95 * calc.sin(ang)), (cx + 2.6 * calc.cos(ang), cy + 2.35 * calc.sin(ang)), stroke: 0.65pt + f-gray, mark: (end: (symbol: ">", fill: f-gray, scale: 0.55)))
  }
  _txt((7.6, 8.55), [公共食品采购：连接全食物价值链的政策工具], size: 8.8pt, weight: "bold", fill: f-green)
})

// ---------------- 图 17：学校供餐的长期收益 ----------------
#let fig17() = canvas(length: 1cm, {
  import draw: *
  let cx = 7.6; let cy = 4.35
  draw.circle((cx, cy), radius: 0.9, fill: f-amber, stroke: 0.8pt + f-amber)
  draw.content((cx, cy), text(size: 8.4pt, weight: "bold", fill: white)[长期收益], anchor: "center")
  let nodes = (
    (90deg, [学校供餐#linebreak()营养餐与教育]),
    (30deg, [出勤率与学习#linebreak()表现提高]),
    (-30deg, [教育成就#linebreak()与技能发展]),
    (-90deg, [就业、收入#linebreak()与生产力]),
    (-150deg, [健康与福祉#linebreak()改善]),
    (150deg, [社区与社会#linebreak()经济发展]),
  )
  for (ang, t) in nodes {
    let x = cx + 4.3 * calc.cos(ang)
    let y = cy + 2.8 * calc.sin(ang)
    _box(x - 1.7, y - 0.48, x + 1.7, y + 0.48, text(size: 7.0pt, t), fill: f-amber-l, stroke: 0.6pt + f-amber)
  }
  // 顺时针箭头
  for i in range(6) {
    let a1 = 90deg - i * 60deg - 15deg
    let a2 = 90deg - (i + 1) * 60deg + 15deg
    let p1 = (cx + 3.3 * calc.cos(a1), cy + 2.35 * calc.sin(a1))
    let p2 = (cx + 3.3 * calc.cos(a2), cy + 2.35 * calc.sin(a2))
    draw.line(p1, p2, stroke: 0.8pt + f-gray, mark: (end: (symbol: ">", fill: f-gray, scale: 0.55)))
  }
  _txt((7.6, 8.5), [学校供餐的长期收益循环：每投入 1 美元可产生高达 9 美元的多部门价值], size: 8.2pt, weight: "bold", fill: f-amber)
})

// ---------------- 图 18：食品强化的监测与评估 ----------------
#let fig18() = canvas(length: 1cm, {
  import draw: *
  _txt((7.6, 11.5), [食品强化及其公共卫生效应的监测与评估], size: 9.4pt, weight: "bold", fill: f-green)
  let steps = (
    (9.7, [微量营养素预混料 ＋ 食品（国产或进口）]),
    (7.7, [生产或包装场所]),
    (5.7, [零售店、市场]),
    (3.7, [家庭 / 个人]),
  )
  for (y, t) in steps {
    _box(0.9, y - 0.5, 7.5, y + 0.5, text(size: 7.2pt, t), fill: f-green-l, stroke: 0.6pt + f-green)
  }
  for i in range(3) {
    let y1 = steps.at(i).at(0) - 0.5
    let y2 = steps.at(i+1).at(0) + 0.5
    _arrow((4.2, y1), (4.2, y2), color: f-green)
  }
  let mon = (
    (9.7, [内部监测 \ 质量控制与质量保证]),
    (7.7, [外部监测 \ 现场检查 · 技术审计 \ 食品控制]),
    (5.7, [商业监测 \ 核实法律合规与贸易]),
    (3.7, [家庭/个人监测 \ 供给 · 利用 · 覆盖率]),
  )
  for (y, t) in mon {
    _box(8.4, y - 0.52, 14.8, y + 0.52, text(size: 6.8pt, t), fill: f-blue-l, stroke: 0.55pt + f-blue)
    draw.line((7.5, y), (8.4, y), stroke: (paint: f-blue, thickness: 0.6pt, dash: "dashed"))
  }
  _box(1.9, 1.35, 6.5, 2.25, text(size: 6.8pt)[影响评估 \ 评估对消费、生化指标、临床与功能结果的影响], fill: f-amber-l, stroke: 0.6pt + f-amber)
  draw.line((4.2, 3.2), (4.2, 2.25), stroke: (paint: f-amber, thickness: 0.65pt, dash: "dashed"))
  _arrow((4.2, 1.95), (4.2, 2.25), color: f-amber)
  _txt((7.6, 0.7), [不同层级监测共同保障强化食品的质量、覆盖率与公共卫生效果], size: 6.8pt, fill: f-gray)
})

// ---------------- 图 19：按立法状态划分的世卫组织区域食盐加碘（国家百分比） ----------------
#let fig19() = canvas(length: 1cm, {
  import draw: *
  let data = (
    ([东地中海], 91, 9),
    ([非洲], 82, 2),
    ([东南亚], 64, 0),
    ([美洲], 64, 2),
    ([西太平洋], 60, 0),
    ([欧洲], 49, 29),
  )
  let x0 = 2.55; let ytop = 5.1; let bh = 0.36; let gap = 0.28; let maxw = 8.2; let maxv = 100
  let bottom = ytop - data.len() * (bh + gap) + gap - 0.05
  for v in (0, 20, 40, 60, 80, 100) {
    let x = x0 + maxw * v / maxv
    draw.line((x, bottom), (x, ytop + 0.05), stroke: (paint: luma(205), thickness: 0.35pt))
    _txt((x, bottom - 0.25), [#v], size: 6.3pt, fill: f-gray)
  }
  for (i, (name, m, v)) in data.enumerate() {
    let y = ytop - i * (bh + gap) - bh
    _txt((x0 - 0.15, y + bh / 2), name, size: 7.0pt, anchor: "east")
    let wm = maxw * m / maxv
    draw.rect((x0, y), (x0 + wm, y + bh), fill: rgb("#4f7d3c"), stroke: none)
    _txt((x0 + wm + 0.08, y + bh / 2), [#m%], size: 6.3pt, anchor: "west", fill: f-gray)
    if v > 0 {
      let wv = maxw * v / maxv
      draw.rect((x0 + wm, y), (x0 + wm + wv, y + bh), fill: rgb("#e6a23c"), stroke: none)
      _txt((x0 + wm + wv + 0.08, y + bh / 2), [#v%], size: 6.3pt, anchor: "west", fill: f-gray)
    }
  }
  // legend
  draw.rect((2.6, 0.1), (2.95, 0.34), fill: rgb("#4f7d3c"), stroke: none)
  _txt((3.05, 0.22), [强制立法], size: 6.8pt, anchor: "west")
  draw.rect((5.2, 0.1), (5.55, 0.34), fill: rgb("#e6a23c"), stroke: none)
  _txt((5.65, 0.22), [自愿立法], size: 6.8pt, anchor: "west")
  _txt((7.8, 0.22), [国家百分比（%）], size: 6.5pt, fill: f-gray, anchor: "west")
})

// ---------------- 图 20：按世卫组织区域和立法状态划分的小麦粉强化国家百分比 ----------------
#let fig20() = canvas(length: 1cm, {
  import draw: *
  let data = (
    ([美洲], 100, 0),
    ([东地中海], 55, 18),
    ([非洲], 58, 8),
    ([东南亚], 18, 27),
    ([西太平洋], 40, 4),
    ([欧洲], 0, 15),
  )
  let x0 = 2.55; let ytop = 5.1; let bh = 0.36; let gap = 0.28; let maxw = 8.2; let maxv = 100
  let bottom = ytop - data.len() * (bh + gap) + gap - 0.05
  for v in (0, 20, 40, 60, 80, 100) {
    let x = x0 + maxw * v / maxv
    draw.line((x, bottom), (x, ytop + 0.05), stroke: (paint: luma(205), thickness: 0.35pt))
    _txt((x, bottom - 0.25), [#v], size: 6.3pt, fill: f-gray)
  }
  for (i, (name, m, v)) in data.enumerate() {
    let y = ytop - i * (bh + gap) - bh
    _txt((x0 - 0.15, y + bh / 2), name, size: 7.0pt, anchor: "east")
    let wm = maxw * m / maxv
    draw.rect((x0, y), (x0 + wm, y + bh), fill: rgb("#4f7d3c"), stroke: none)
    if m > 0 { _txt((x0 + wm + 0.08, y + bh / 2), [#m%], size: 6.3pt, anchor: "west", fill: f-gray) }
    if v > 0 {
      let wv = maxw * v / maxv
      draw.rect((x0 + wm, y), (x0 + wm + wv, y + bh), fill: rgb("#e6a23c"), stroke: none)
      _txt((x0 + wm + wv + 0.08, y + bh / 2), [#v%], size: 6.3pt, anchor: "west", fill: f-gray)
    }
  }
  draw.rect((2.6, 0.1), (2.95, 0.34), fill: rgb("#4f7d3c"), stroke: none)
  _txt((3.05, 0.22), [强制强化], size: 6.8pt, anchor: "west")
  draw.rect((5.2, 0.1), (5.55, 0.34), fill: rgb("#e6a23c"), stroke: none)
  _txt((5.65, 0.22), [自愿强化], size: 6.8pt, anchor: "west")
  _txt((7.8, 0.22), [国家百分比（%）], size: 6.5pt, fill: f-gray, anchor: "west")
})

// 通用砖块地图（用于图 21 与图 24）
#let _tilemap(items, cols: 5, tilew: 2.55, tileh: 1.15, gap: 0.14, colorfn: (x) => f-gray-l, labelfn: (x) => x.at(1)) = {
  import draw: *
  for (i, it) in items.enumerate() {
    let r = calc.floor(i / cols)
    let c = calc.rem(i, cols)
    let x = 0.4 + c * (tilew + gap)
    let y = 5.4 - r * (tileh + gap)
    draw.rect((x, y), (x + tilew, y + tileh), fill: colorfn(it), stroke: 0.5pt + f-gray, radius: 0.06)
    draw.content((x + tilew / 2, y + tileh / 2), text(size: 6.6pt, labelfn(it)), anchor: "center")
  }
}

// ---------------- 图 21：世卫组织东地中海区域小麦粉强化状况（示意砖块地图） ----------------
#let fig21() = canvas(length: 1cm, {
  import draw: *
  _txt((7.6, 6.95), [东地中海区域小麦粉强化状况（示意砖块地图）], size: 9.2pt, weight: "bold", fill: f-green)
  let items = (
    ([摩洛哥], [强制]), ([突尼斯], [无]), ([利比亚], [无]), ([埃及], [无]), ([巴勒斯坦], [强制]),
    ([约旦], [强制]), ([黎巴嫩], [无]), ([叙利亚], [自愿]), ([伊拉克], [强制]), ([伊朗], [强制]),
    ([阿富汗], [强制]), ([巴基斯坦], [计划]), ([科威特], [强制]), ([巴林], [强制]), ([卡塔尔], [自愿]),
    ([沙特阿拉伯], [强制]), ([阿联酋], [自愿]), ([阿曼], [强制]), ([也门], [强制]), ([苏丹], [自愿]),
    ([索马里], [无]), ([吉布提], [强制]),
  )
  let cols = 6
  for (i, it) in items.enumerate() {
    let r = calc.floor(i / cols); let c = calc.rem(i, cols)
    let x = 0.25 + c * 2.48; let y = 5.35 - r * 1.28
    let st = it.at(1)
    let col = if st == [强制] { rgb("#a9d18e") } else if st == [自愿] { rgb("#f7d28a") } else if st == [计划] { rgb("#b9d5ea") } else { rgb("#eeeeee") }
    draw.rect((x, y), (x + 2.3, y + 1.05), fill: col, stroke: 0.5pt + f-gray, radius: 0.05)
    draw.content((x + 1.15, y + 0.67), text(size: 6.4pt, weight: "bold", it.at(0)), anchor: "center")
    draw.content((x + 1.15, y + 0.3), text(size: 5.8pt, fill: f-gray, st), anchor: "center")
  }
  let leg = (([强制强化], rgb("#a9d18e")), ([自愿强化], rgb("#f7d28a")), ([计划/试点], rgb("#b9d5ea")), ([无强化项目], rgb("#eeeeee")))
  let lx = 0.4
  for (t, col) in leg {
    draw.rect((lx, 0.15), (lx + 0.32, 0.4), fill: col, stroke: 0.4pt + f-gray)
    _txt((lx + 0.4, 0.275), t, size: 6.3pt, anchor: "west")
    lx += 1.9
  }
})

// ---------------- 图 22：东地中海区域小麦粉中添加微量营养素的频率 ----------------
#let fig22() = canvas(length: 1cm, {
  import draw: *
  let data = (
    ([铁], 100), ([叶酸], 100), ([维生素 B1], 40), ([维生素 B2], 40), ([烟酸], 40),
    ([锌], 35), ([维生素 B12], 30), ([维生素 A], 25), ([维生素 D], 20), ([维生素 B6], 15),
  )
  let x0 = 3.0; let ytop = 5.25; let bh = 0.28; let gap = 0.2; let maxw = 8.6; let maxv = 100
  let bottom = ytop - data.len() * (bh + gap) + gap - 0.05
  for v in (0, 20, 40, 60, 80, 100) {
    let x = x0 + maxw * v / maxv
    draw.line((x, bottom), (x, ytop + 0.05), stroke: (paint: luma(205), thickness: 0.35pt))
    _txt((x, bottom - 0.24), [#v], size: 6.2pt, fill: f-gray)
  }
  for (i, (name, v)) in data.enumerate() {
    let y = ytop - i * (bh + gap) - bh
    _txt((x0 - 0.15, y + bh / 2), name, size: 7.0pt, anchor: "east")
    draw.rect((x0, y), (x0 + maxw * v / maxv, y + bh), fill: f-green.lighten(15%), stroke: none)
    _txt((x0 + maxw * v / maxv + 0.1, y + bh / 2), [#v%], size: 6.2pt, anchor: "west", fill: f-gray)
  }
  _txt((7.6, bottom - 0.58), [国家百分比（%）；数据来源：全球强化数据交换平台], size: 6.7pt, fill: f-gray)
})

// ---------------- 图 23：生物强化的机制 ----------------
#let fig23() = canvas(length: 1cm, {
  import draw: *
  _txt((7.6, 8.0), [生物强化的三条技术途径], size: 9.4pt, weight: "bold", fill: f-green)
  let top = (
    (0.35, [农艺强化#linebreak()施用富集肥料或有益微生物]),
    (5.0, [传统植物育种#linebreak()筛选与杂交高微量营养素品种]),
    (9.65, [基因工程#linebreak()导入或增强目标性状]),
  )
  for (x, t) in top {
    _box(x, 6.0, x + 4.3, 7.35, text(size: 7.4pt, t), fill: f-green-l, stroke: 0.6pt + f-green)
    _arrow((x + 2.15, 6.0), (7.6, 4.85), color: f-green)
  }
  _box(2.2, 3.9, 13.0, 4.85, text(size: 7.8pt)[生物合成与微量营养素在植物体内的吸收、转运和分布], fill: f-blue-l, stroke: 0.6pt + f-blue)
  _arrow((7.6, 3.9), (7.6, 3.05), color: f-blue)
  _box(2.2, 2.0, 13.0, 3.05, text(size: 7.8pt)[作物可食部分（籽粒、块根、叶片等）微量营养素含量提高], fill: f-amber-l, stroke: 0.6pt + f-amber)
  _txt((7.6, 1.35), [目标：在不改变消费者行为的情况下提高膳食微量营养素供给], size: 7.0pt, fill: f-gray)
})

// ---------------- 图 24：东地中海区域已释放或正在试验生物强化作物的国家 ----------------
#let fig24() = canvas(length: 1cm, {
  import draw: *
  _txt((7.6, 6.95), [已释放或正在试验生物强化作物的国家（示意砖块地图）], size: 9.2pt, weight: "bold", fill: f-green)
  // 每格第三项统一为「文字行数组」，逐行按固定行距排版（避免默认段距把文字挤出格）
  let items = (
    ([摩洛哥], ([VA Sp（T）],), rgb("#d9ead3")), ([突尼斯], ([—],), rgb("#f2f2f2")), ([利比亚], ([—],), rgb("#f2f2f2")),
    ([埃及], ([Fe PM（R）],), rgb("#d9ead3")), ([巴勒斯坦], ([—],), rgb("#f2f2f2")), ([约旦], ([—],), rgb("#f2f2f2")),
    ([黎巴嫩], ([—],), rgb("#f2f2f2")), ([叙利亚], ([—],), rgb("#f2f2f2")), ([伊拉克], ([—],), rgb("#f2f2f2")), ([伊朗], ([Zn W（R）],), rgb("#d9ead3")),
    ([阿富汗], ([—],), rgb("#f2f2f2")), ([巴基斯坦], ([Zn W（R/T）], [VA M（R）], [VA SP（T）]), rgb("#d9ead3")),
    ([科威特], ([—],), rgb("#f2f2f2")), ([巴林], ([—],), rgb("#f2f2f2")), ([卡塔尔], ([—],), rgb("#f2f2f2")),
    ([沙特阿拉伯], ([Zn W（T）], [VA M（T）]), rgb("#d9ead3")), ([阿联酋], ([—],), rgb("#f2f2f2")), ([阿曼], ([—],), rgb("#f2f2f2")),
    ([也门], ([—],), rgb("#f2f2f2")), ([苏丹], ([—],), rgb("#f2f2f2")), ([索马里], ([—],), rgb("#f2f2f2")), ([吉布提], ([—],), rgb("#f2f2f2")),
  )
  let cols = 6
  let step = 5.7 * 1.32 * 0.03528 // 每行 5.7pt、1.32 倍行距换算为 cm
  for (i, it) in items.enumerate() {
    let r = calc.floor(i / cols); let c = calc.rem(i, cols)
    let x = 0.25 + c * 2.48; let y = 5.35 - r * 1.32
    draw.rect((x, y), (x + 2.3, y + 1.15), fill: it.at(2), stroke: 0.5pt + f-gray, radius: 0.05)
    // 国名固定在格子顶部
    draw.content((x + 1.15, y + 0.95), text(size: 6.0pt, weight: "bold", it.at(0)), anchor: "center")
    // 缩写行从国名下方依次排开，三行时也不会压到国名或底边
    let lines = it.at(1)
    let top = y + 0.68
    for (j, ln) in lines.enumerate() {
      draw.content((x + 1.15, top - j * step), text(size: 5.5pt, fill: f-green-d, ln), anchor: "center")
    }
  }
  // 图例
  _txt((0.4, 1.0), [缩写：Zn W = 锌强化小麦；Zn Fe L = 锌铁强化扁豆；Fe PM = 铁强化珍珠粟；VA M = 维生素 A 原强化玉米；], size: 5.9pt, anchor: "west", fill: f-gray)
  _txt((0.4, 0.52), [VA SP = 维生素 A 原强化橙肉甘薯；（R）= 已释放；（T）= 试验中。来源：HarvestPlus。], size: 5.9pt, anchor: "west", fill: f-gray)
})
