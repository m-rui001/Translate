// Redrawn figures for Public Administration in Germany (Chinese labels)
#import "../template.typ": *

#let boxed(body, w: 100%, size: 7pt, fill: white) = box(
  width: w, inset: (x: 3pt, y: 2.5pt), stroke: 0.5pt + luma(80), fill: fill,
  align(center + horizon, text(size: size, body)),
)

// Fig. 3.1 Functional division of labour in the federal hierarchy
#let fig-fig31() = fig-block(3.1, [联邦层级中的职能分工], {
  set text(size: 7.2pt)
  set par(first-line-indent: 0pt, justify: false)
  let row(lvl, leg, own, trans) = grid(
    columns: (2.1cm, 4.0cm, 3.4cm, 3.4cm), column-gutter: 0.2cm, row-gutter: 0.2cm,
    align(right + horizon, text(weight: "bold", lvl)),
    align(left + horizon, leg),
    align(center + horizon, own),
    align(center + horizon, trans),
  )
  stack(dir: ttb, spacing: 0.25cm,
    align(center, text(weight: "bold", size: 7pt)[立法权]),
    line(length: 12.8cm, stroke: 0.5pt),
    row([联邦层级], [联邦与竞合立法], [], [自身任务（自行执行）]),
    line(length: 12.8cm, stroke: 0.4pt),
    row([州层级], [州立法], [自身任务（自行执行）], [委托任务]),
    line(length: 12.8cm, stroke: 0.4pt),
    row([市镇层级], [市镇章程], [自身任务（自行执行）], [委托任务]),
    line(length: 12.8cm, stroke: 0.5pt),
    align(right, text(size: 7pt)[执行权]),
  )
})

// Fig. 5.1 Organisational chart of the federal chancellery (April 2018)
#let fig-fig51() = fig-block(5.1, [截至 2018 年 4 月的联邦总理府组织结构图], {
  set text(size: 6.4pt)
  set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
  let dg(n, t) = boxed([*司 #n*\ #t], size: 6.1pt)
  stack(dir: ttb, spacing: 0.28cm,
    grid(columns: (1fr, 1.25fr, 1.35fr), column-gutter: 0.25cm,
      boxed([联邦总理府办公厅], size: 6.2pt),
      boxed([*联邦总理*\ 安格拉·默克尔博士], size: 6.8pt),
      boxed([国务部长；联邦政府数字事务专员；联邦政府文化与媒体专员；联邦政府移民、难民与融合专员], size: 6.1pt),
    ),
    grid(columns: (1fr, 1.25fr, 1.35fr), column-gutter: 0.25cm,
      boxed([联邦总理府主任办公厅], size: 6.2pt),
      boxed([*联邦总理府主任*\ 联邦部长\ 赫尔格·布劳恩博士], size: 6.6pt),
      [],
    ),
    align(center, line(length: 15.2cm, stroke: 0.5pt)),
    align(center, line(length: 14.4cm, stroke: 0.5pt)),
    grid(columns: (1fr, 1fr, 1fr, 1.1fr, 1fr, 1fr, 1fr), column-gutter: 0.14cm,
      dg(1, [中央服务；内政与司法]),
      dg(2, [外交、安全与发展政策]),
      dg(3, [社会、卫生、劳动力市场、基础设施与社会政策]),
      dg(4, [经济、财政与能源政策；联邦总理 G7/G20 峰会个人代表]),
      dg(5, [欧洲政策]),
      dg(6, [政治规划、创新与数字政策、战略 IT 管理]),
      dg(7, [联邦情报服务；联邦情报服务协调]),
    ),
    v(0.1cm),
    align(right, boxed([联邦情报服务专员], size: 6.1pt)),
  )
})

// Fig. 7.1 Social budget by branches of social security
#let fig-fig71() = fig-block(7.1, [按社会保障分支划分的社会预算], {
  set text(size: 7pt)
  set par(first-line-indent: 0pt, justify: false, leading: 0.65em)
  let rows = (
    ([法定养老保险（含矿工等特殊制度）], 30.1),
    ([法定医疗保险（含护理保险）], 18.6),
    ([雇主制度（续付工资、企业养老金等）], 13.7),
    ([法定工伤保险], 3.3),
    ([失业保险], 5.9),
    ([公共行政制度（养老金、家庭津贴、社会救助等）], 11.2),
    ([儿童与青少年救助], 4.5),
    ([基本收入支持（求职者）], 4.4),
    ([儿童津贴与家庭津贴制度], 4.5),
    ([其他制度（含私人长期护理保险、特殊制度等）], 3.8),
  )
  stack(dir: ttb, spacing: 0.28cm,
    grid(columns: (1.35fr, 1.1cm, 5.6cm), column-gutter: 0.3cm,
      [*分支/制度*], [*占比*], []),
    ..rows.map(((lbl, pct)) => grid(columns: (1.35fr, 1.1cm, 5.6cm), column-gutter: 0.3cm,
      align(left + horizon, lbl),
      align(right + horizon, [#(pct)%]),
      align(left + horizon, rect(width: (pct / 30.1) * 5.6cm, height: 0.4cm, fill: rgb("#2f6b8a"), stroke: none)),
    ))
  )
})

// Fig. 14.1 The German tax system (horizontal bars)
#let fig-fig141() = fig-block(14.1, [德国税制（2018 年税收收入及占比）], {
  set text(size: 7pt)
  set par(first-line-indent: 0pt, justify: false, leading: 0.65em)
  let row(l, amt, pct, _dummy: none) = grid(
    columns: (4.9cm, 1.05cm, 0.9cm, 4.2cm), column-gutter: 0.15cm,
    align(left + horizon, l), align(right + horizon, amt), align(right + horizon, [#(pct)%]),
    align(left + horizon, rect(width: (pct / 30.2) * 4.2cm, height: 0.36cm, fill: rgb("#2f6b8a"), stroke: none)),
  )
  stack(dir: ttb, spacing: 0.2cm,
    grid(columns: (4.9cm, 1.05cm, 0.9cm, 4.2cm), column-gutter: 0.15cm,
      [*税种*], [*十亿欧元*], [*占比*], []),
    row([工资税], [208.2], 26.8),
    row([个人所得税], [60.4], 7.8),
    row([资本利得税], [23.2], 3.0),
    row([利息所得税], [6.9], 0.9),
    row([企业所得税], [33.4], 4.3),
    row([增值税], [234.8], 30.2),
    row([保险税], [40.9], 5.3),
    row([烟草税], [14.3], 1.8),
    row([能源税], [13.8], 1.8),
    row([电力税], [11.0], 1.4),
    row([机动车税], [9.4], 1.2),
    row([其他税种], [96.7], 12.4),
  )
})

// Fig. 14.2 Volume of loans and securities at the different levels of government 1970-2018
#let fig-fig142() = fig-block(14.2, [1970–2018 年各级政府贷款与证券余额], {
  set text(size: 6.8pt)
  set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
  let data = (
    (1970, 18, 20, 4, 0.18), (1975, 40, 32, 8, 0.23), (1980, 70, 52, 14, 0.30),
    (1985, 100, 70, 20, 0.38), (1990, 120, 85, 25, 0.41), (1995, 190, 130, 40, 0.56),
    (2000, 230, 160, 50, 0.58), (2005, 260, 190, 65, 0.66), (2010, 320, 230, 80, 0.80),
    (2015, 335, 218, 80, 0.72), (2018, 330, 205, 78, 0.68),
  )
  let H = 4.2cm
  let W = 13.4
  let bw = 0.55cm
  let bars = data.enumerate().map(((i, d)) => {
    let (yr, fed, land, loc, gdp) = d
    let col = i * (W / data.len()) * 1cm
    let ymax = 800.0
    let h1 = fed / 800 * H
    let h2 = land / 800 * H
    let h3 = loc / 800 * H
    place(top + left, dx: col, dy: H - h1, rect(width: bw * 0.9, height: h1, fill: rgb("#4f81bd"), stroke: none))
    place(top + left, dx: col, dy: H - h1 - h2, rect(width: bw * 0.9, height: h2, fill: rgb("#e07b39"), stroke: none))
    place(top + left, dx: col, dy: H - h1 - h2 - h3, rect(width: bw * 0.9, height: h3, fill: rgb("#a5a5a5"), stroke: none))
    place(top + left, dx: col, dy: H + 0.15cm, align(center, rotate(-55deg, text(size: 5.6pt, str(yr)))))
    let yline = H - gdp * H
    let pts = data.enumerate().map(((j, e)) => (j * (W / data.len()), H - e.at(4) * 10.0 / 2.5 * H))
    if i > 0 {
      place(top + left, dx: (i - 1) * (W / data.len()) * 1cm, dy: H - data.at(i - 1).at(4) * H,
        line(start: (0pt, 0pt), end: ((W / data.len()) * 1cm, (data.at(i - 1).at(4) - gdp) * H), stroke: 1.6pt + rgb("#f1c232")))
    }
  })
  block(width: 14.5cm, height: 6.0cm)[
    #place(top + left, line(start: (0pt, 0pt), end: (0pt, H), stroke: 0.4pt))
    #place(top + left, line(start: (0pt, H), end: (W * 1cm + 0.3cm, H), stroke: 0.4pt))
    #for b in bars { b }
    #place(top + left, dx: 0.1cm, dy: H + 1.05cm, grid(columns: (auto, auto, auto, auto, auto, auto, auto, auto, auto), column-gutter: 0.45cm,
      box(fill: rgb("#4f81bd"), inset: 3pt)[], [联邦], box(fill: rgb("#e07b39"), inset: 3pt)[], [州], box(fill: rgb("#a5a5a5"), inset: 3pt)[], [地方政府], line(length: 0.8cm, stroke: 1.6pt + rgb("#f1c232")), [占 GDP 比重],
    ))
    #place(top + left, dx: W * 1cm + 0.45cm, dy: 0pt, text(size: 6pt, fill: luma(60))[右轴：占 GDP 比重])
  ]
})

// Fig. 14.3 Tax revenue, social contributions and public expenditure in relation to GDP 1970-2018
#let fig-fig143() = fig-block(14.3, [1970–2018 年税收收入、社会保险缴款与公共支出占 GDP 比重], {
  set text(size: 6.8pt)
  set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
  let data = (
    (1970, 22, 12, 39), (1975, 23, 13, 44), (1980, 24, 14, 47), (1985, 22, 15, 47),
    (1990, 21, 14, 44), (1995, 21, 16, 49), (2000, 22, 17, 48), (2005, 21, 15, 46),
    (2010, 20, 14, 47), (2015, 22, 16, 44), (2018, 23, 17, 44),
  )
  let H = 4.0cm
  let W = 13.2
  let n = data.len()
  let step = W / n
  block(width: 14.4cm, height: 6.2cm)[
    #place(top + left, line(start: (0pt, 0pt), end: (0pt, H), stroke: 0.4pt))
    #place(top + left, line(start: (0pt, H), end: (W * 1cm + 0.2cm, H), stroke: 0.4pt))
    #place(top + left, line(start: (0pt, 0pt), end: (W * 1cm + 0.2cm, 0pt), stroke: 0.3pt + luma(200)))
    #for (i, d) in data.enumerate() {
      let (yr, tax, soc, exp) = d
      let x = i * step
      let h1 = tax / 50 * H
      let h2 = soc / 50 * H
      place(top + left, dx: x * 1cm, dy: H - h1, rect(width: 0.4cm, height: h1, fill: rgb("#4f81bd"), stroke: none))
      place(top + left, dx: x * 1cm, dy: H - h1 - h2, rect(width: 0.4cm, height: h2, fill: rgb("#e07b39"), stroke: none))
      if i > 0 {
        let prev = data.at(i - 1).at(3)
        place(top + left, dx: (i - 1) * step * 1cm, dy: H - prev / 50 * H,
          line(start: (0pt, 0pt), end: (step * 1cm, (prev - exp) / 50 * H), stroke: 1.5pt + luma(120)))
      }
      place(top + left, dx: x * 1cm - 0.2cm, dy: H + 0.15cm, align(center, rotate(-60deg, text(size: 5.6pt, str(yr)))))
    }
    #place(top + left, dx: 0pt, dy: H + 0.9cm, grid(columns: (auto, auto, auto, auto, auto, auto), column-gutter: 0.35cm,
      box(fill: rgb("#4f81bd"), inset: 3pt)[], [税收收入], box(fill: rgb("#e07b39"), inset: 3pt)[], [社会保险缴款],
      line(length: 0.8cm, stroke: 1.5pt + luma(120)), [公共支出],
    ))
  ]
})
