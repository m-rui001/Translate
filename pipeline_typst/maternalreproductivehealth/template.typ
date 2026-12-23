// ============================================================
//  《全球孕产妇与生殖健康人类学：从政策空间到实践场所》中文译本
//  Anthropologies of Global Maternal and Reproductive Health:
//  From Policy Spaces to Sites of Practice
//  Lauren J. Wallace, Margaret E. MacDonald, Katerini T. Storeng (eds.)
//  Springer, 2022（CC BY 4.0）
//  中文翻译：坟头草
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let c-main = rgb("#1d5a63")
#let c-main-d = rgb("#123c43")
#let c-accent = rgb("#b0563c")
#let c-accent-l = rgb("#f8ece7")
#let c-amber = rgb("#9a6a1e")
#let c-soft = rgb("#eef5f5")
#let c-line = rgb("#b9d0d2")
#let c-ink = luma(22)
#let c-ink2 = luma(72)

// 统一版式包装器：main.typ 以 `#show: book` 启用
#let book(body) = {
  set page(
    paper: "a4",
    margin: (x: 2.15cm, top: 2.2cm, bottom: 2.0cm),
    numbering: "1",
    number-align: center,
    header: context {
      let p = counter(page).get().first()
      if p > 1 {
        set text(size: 7.8pt, fill: luma(128), font: ("Times New Roman", "Noto Sans SC"))
        align(center)[全球孕产妇与生殖健康人类学　·　坟头草译]
      }
    },
    footer: context {
      let p = counter(page).get().first()
      if p > 1 {
        set text(size: 8.2pt, fill: luma(110), font: ("Times New Roman", "Noto Sans SC"))
        align(center, counter(page).display())
      }
    },
  )
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt,
           lang: "zh", region: "cn", hyphenate: false, fill: c-ink)
  set par(justify: true, leading: 0.85em, spacing: 0.8em,
          first-line-indent: (amount: 2em, all: true))
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")
  show heading: set block(sticky: true)

  // 一级标题：编扉页
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 6.0cm, below: 1.4em, width: 100%)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
      #align(center)[
        #line(length: 28%, stroke: 1.4pt + c-accent)
        #v(0.8em)
        #text(size: 22pt, weight: "bold", fill: c-main-d, it.body)
        #v(0.75em)
        #line(length: 20%, stroke: 0.8pt + c-line)
      ]
    ]
  }
  // 二级标题：章
  show heading.where(level: 2): it => {
    block(above: 1.1em, below: 1.0em, width: 100%)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.58em)
      #line(length: 100%, stroke: 1.5pt + c-main)
      #v(0.72em)
      #text(size: 16.4pt, weight: "bold", fill: c-main-d, it.body)
      #v(0.55em)
      #line(length: 32%, stroke: 0.9pt + c-accent)
    ]
  }
  // 三级标题：节
  show heading.where(level: 3): it => block(above: 1.35em, below: 0.5em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.62em)
    #text(size: 12.8pt, weight: "bold", fill: c-main, it.body)
    #v(0.12em)
    #line(length: 100%, stroke: 0.55pt + c-line)
  ]
  // 四级标题：小节
  show heading.where(level: 4): it => block(above: 1.0em, below: 0.35em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.66em)
    #text(size: 11.2pt, weight: "bold", fill: c-accent, it.body)
  ]

  show link: set text(fill: c-main)
  show strong: set text(fill: c-main-d)
  show list: set par(first-line-indent: 0pt)
  show enum: set par(first-line-indent: 0pt)
  show table: set par(first-line-indent: 0pt, justify: false)
  show figure: set par(first-line-indent: 0pt, justify: false)
  show footnote.entry: set text(size: 8.4pt)
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.68em)
  body
}

// 章首：一行标题（进入目录）＋作者行（不进目录）
#let chaphead(num, title, authors: (), en: none, subtitle: none, note: none) = {
  pagebreak(weak: true)
  heading(level: 2, outlined: true, bookmarked: true)[第 #num 章　#title]
  block(above: 0.1em, below: 1.35em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.7em)
    #text(size: 10.6pt, fill: c-ink2)[#authors.join("　")]
    #if note != none {
      linebreak()
      v(0.22em)
      block(width: 100%)[
        #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
        #text(size: 8.4pt, fill: luma(88))[#note]
      ]
    }
    #if subtitle != none {
      linebreak()
      v(0.16em)
      text(size: 9.4pt, fill: luma(95))[#subtitle]
    }
    #if en != none {
      linebreak()
      v(0.18em)
      text(size: 8.8pt, fill: luma(115), font: "Times New Roman", style: "italic")[#en]
    }
  ]
}

// 部分扉页（一级标题进入目录与书签）
#let partpage(title, en: none, sub: none) = {
  heading(level: 1, outlined: true, bookmarked: true)[#title]
  block(above: 0.2em, below: 0em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.75em)
    #align(center)[
      #if en != none { text(size: 10.5pt, fill: luma(110), font: "Times New Roman", style: "italic")[#en] }
      #if sub != none {
        v(0.55em)
        text(size: 10.2pt, fill: luma(85))[#sub]
      }
    ]
  ]
  pagebreak()
}

// 引文块
#let quote(body) = block(
  width: 100%, above: 0.55em, below: 0.62em,
  inset: (left: 11pt, right: 4pt, top: 1pt, bottom: 1pt),
  stroke: (left: 1.8pt + c-accent),
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
  #set text(size: 9.8pt, fill: luma(48))
  #body
]

// 图注：88% 宽、两端对齐、行距 0.72em
#let figcap(num, cap) = align(center)[
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 9.1pt)[#text(weight: "bold", fill: c-main-d)[图 #num]　#cap]
  ]
]

// 位图插图（紧边界裁剪）
#let figr(num, cap, src, width: 80%, above: 0.95em) = block(width: 100%, breakable: false, above: above, below: 0.9em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, box(width: width, image(src, width: 100%)))
  #v(0.35em)
  #figcap(num, cap)
]

// CeTZ 矢量重绘插图
#let figcetz(num, cap, body, width: 86%, above: 0.95em) = block(width: 100%, breakable: false, above: above, below: 0.9em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, box(width: width, body))
  #v(0.35em)
  #figcap(num, cap)
]

// 表题（置于表格上方，88% 宽）
#let tabcap(num, cap) = block(width: 100%, above: 0.95em, below: 0.38em, breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center)[
    #block(width: 88%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
      #text(size: 9.1pt)[#text(weight: "bold", fill: c-main-d)[表 #num]　#cap]
    ]
  ]
]

#let tabnote(body) = block(width: 96%, above: 0.22em, below: 0.75em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
  #text(size: 8.0pt, fill: luma(70), body)
]

// 表格封装：标题 + 表格 + 表注
#let tab(num, cap, cols, body, note: none, size: 8.8pt, widths: auto) = block(width: 100%, breakable: false, above: 0.95em, below: 0.75em)[
  #tabcap(num, cap)
  #block(width: 100%, breakable: false, above: 0.1em, below: 0.4em)[
    #set par(first-line-indent: 0pt, justify: false)
    #align(center, table(
      columns: if widths == auto { cols } else { widths },
      align: left + horizon,
      stroke: (x, y) => (
        top: if y == 0 { 1pt + c-main } else { 0.35pt + luma(196) },
        bottom: if y == 0 { 0.7pt + c-main } else { 0.35pt + luma(196) },
        left: none, right: none,
      ),
      inset: (x: 4pt, y: 3.2pt),
      ..body
    ))
  ]
  #if note != none { tabnote(note) }
]

// 列表（grid 两列，避免悬挂错位）
#let glist(..items, marker: "•") = table(
  columns: (1.2em, 1fr), column-gutter: 0.35em,
  stroke: none, inset: (x: 0pt, y: 2pt),
  align: (left + top, left + top),
  ..items.pos().map(it => (text(fill: c-accent)[#marker], it)).flatten()
)
#let glistx(items, markers: none) = table(
  columns: (1.6em, 1fr), column-gutter: 0.35em,
  stroke: none, inset: (x: 0pt, y: 2pt),
  align: (left + top, left + top),
  ..items.enumerate().map(((i, it)) => (
    text(fill: c-main-d)[#if markers == none { (i+1) } else { markers.at(i) }],
    it)).flatten()
)

// 参考文献条目（grid 悬挂缩进，9.3pt，西文优先 Times New Roman）
#let reflist(items, title: [参考文献]) = {
  block(above: 1.15em, below: 0.45em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false)
    #text(size: 12.6pt, weight: "bold", fill: c-main)[#title]
    #v(0.22em)
    #line(length: 100%, stroke: 0.6pt + c-line)
  ]
  block(width: 100%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.74em, spacing: 0.42em)
    #set text(size: 9.2pt)
    #table(
      columns: (1.0em, 1fr), column-gutter: 0.32em,
      stroke: none, inset: (x: 0pt, y: 2.1pt),
      align: (left + top, left + top),
      ..items.map(it => ([], if type(it) == str { [#it] } else { it })).flatten()
    )
  ]
}

// 开放获取声明
#let oa-note(body) = block(width: 96%, above: 0.7em, below: 0.7em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
  #set text(size: 8.0pt, fill: luma(88))
  #body
]

// 封面
#let cover-page() = page(margin: 0cm, numbering: none, header: none, footer: none)[
  #set text(font: ("Times New Roman", "Noto Serif SC"))
  #place(top + left, rect(width: 100%, height: 14.6cm, fill: c-main-d, stroke: none))
  #place(top + left, dx: 0cm, dy: 0cm, rect(width: 100%, height: 0.5cm, fill: c-accent, stroke: none))
  #place(top + left, dx: 0cm, dy: 14.6cm, rect(width: 100%, height: 0.16cm, fill: rgb("#8fbfc2"), stroke: none))
  #place(top + left, dx: 1.9cm, dy: 2.0cm, box(width: 15cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.3em)
    #text(size: 8.6pt, fill: rgb("#c6dfe1"), font: "Times New Roman")[SPRINGER　·　开放获取（CC BY 4.0）]
  ])
  #place(top + left, dx: 1.9cm, dy: 4.0cm, box(width: 15.8cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.42em)
    #text(size: 26pt, weight: "bold", fill: white, font: ("Noto Serif SC", "Times New Roman"))[全球孕产妇与生殖健康\ 人类学]
    #v(0.55em)
    #text(size: 13pt, weight: "bold", fill: rgb("#e7c9bd"))[从政策空间到实践场所]
    #v(0.75em)
    #text(size: 10.6pt, fill: rgb("#d3e8ea"), font: "Times New Roman", style: "italic")[Anthropologies of Global Maternal and Reproductive Health: From Policy Spaces to Sites of Practice]
    #v(0.8em)
    #line(length: 26%, stroke: 1.2pt + rgb("#cf8b72"))
    #v(0.65em)
    #text(size: 9.8pt, fill: rgb("#cfe4e6"))[
      劳伦·J·华莱士　玛格丽特·E·麦克唐纳　卡特里尼·T·斯托伦　编
    ]
  ])
  #place(top + left, dx: 1.9cm, dy: 15.8cm, box(width: 15.2cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.58em)
    #text(size: 12.4pt, weight: "bold", fill: c-main-d)[劳伦·J·华莱士　玛格丽特·E·麦克唐纳　卡特里尼·T·斯托伦　编]
    #v(0.45em)
    #text(size: 9.2pt, fill: luma(82), font: "Times New Roman")[
      Lauren J. Wallace · Margaret E. MacDonald · Katerini T. Storeng (Eds.)
    ]
    #v(1.25em)
    #text(size: 12.4pt, fill: c-accent, weight: "bold")[坟头草　译]
  ])
  #place(bottom + left, dx: 1.9cm, dy: -1.75cm, box(width: 15.6cm)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.48em)
    #text(size: 8.4pt, fill: luma(108))[
      原书 Springer 2022 年版（CC BY 4.0）中文全译本\
      本译本供学习研究使用，署名原作者与译者
    ]
  ])
]

// 书名页（附内容简介）
#let title-page() = page(numbering: none, header: none, footer: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(1.5cm)
  #align(center)[
    #text(size: 21pt, weight: "bold", fill: c-main-d)[全球孕产妇与生殖健康人类学]
    #v(0.4em)
    #text(size: 13.4pt, weight: "bold", fill: c-accent)[从政策空间到实践场所]
    #v(0.85em)
    #text(size: 10.4pt, font: "Times New Roman", style: "italic")[
      Anthropologies of Global Maternal and Reproductive Health:\
      From Policy Spaces to Sites of Practice
    ]
    #v(1.45em)
    #text(size: 11.2pt)[劳伦·J·华莱士（Lauren J. Wallace）\
      玛格丽特·E·麦克唐纳（Margaret E. MacDonald）\
      卡特里尼·T·斯托伦（Katerini T. Storeng）　编]
    #v(0.5em)
    #text(size: 11pt)[坟头草　译]
  ]
  #v(1.3cm)
  #align(center)[
    #block(width: 84%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
      #text(size: 8.9pt, fill: luma(68))[
        本书将政策本身视为民族志的研究对象，考察全球改善孕产妇与生殖健康的各项政策：追踪其制定过程与政治角力、它们在不同情境中的实施机制，以及人们与政策后果的切身相遇。全书由一篇导论和十章民族志研究构成，跨越全球、国家与地方多个尺度，涵盖塞尔维亚、乌干达、布基纳法索、坦桑尼亚、印度、印度尼西亚、巴西与美国等地，围绕实施脱节与政策修辞、政策矛盾心理、权威知识与实践的争夺、证据的兴起及其用途四条主线展开，展示医学人类学如何为理解与改进全球卫生政策作出独特贡献。
      ]
    ]
  ]
  #v(1.1cm)
  #align(center)[
    #block(width: 82%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
      #text(size: 8.8pt, fill: luma(75))[
        原书：Lauren J. Wallace, Margaret E. MacDonald, and Katerini T. Storeng (eds.), *Anthropologies of Global Maternal and Reproductive Health: From Policy Spaces to Sites of Practice*, Cham: Springer, 2022, xv + 225 pp., https://doi.org/10.1007/978-3-030-84514-8。\
        原书依 Creative Commons Attribution 4.0 International（CC BY 4.0）许可开放获取；本中文译本署名原作者与译者，依同一许可共享。
      ]
    ]
  ]
]

// 版权页
#let copyright-page() = page(numbering: none, header: none, footer: none)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.8em)
  #v(9.8cm)
  #block(width: 82%)[
    #text(size: 8.8pt, fill: luma(72))[
      原书 *Anthropologies of Global Maternal and Reproductive Health: From Policy Spaces to Sites of Practice* 由 Lauren J. Wallace、Margaret E. MacDonald 与 Katerini T. Storeng 编辑，Springer Nature Switzerland AG 出版，2022 年第一版。国际标准书号：ISBN 978-3-030-84513-1（精装）、ISBN 978-3-030-84514-8（电子书）；ISSN 2522-8382（印刷版）、ISSN 2522-8390（电子版）；DOI: 10.1007/978-3-030-84514-8。\
      丛书：Global Maternal and Child Health: Medical, Anthropological, and Public Health Perspectives（主编：David A. Schwartz）。\
      原书选编与编辑内容 © 2022 The Editor(s) (if applicable) and The Author(s)，以 CC BY 4.0 许可开放获取。各章内容 © 各章作者。封面及插图权利归原书版权方所有，详见原书致谢与图注。\
      中文译本：坟头草译，2026 年，仅供学习研究之用。
    ]
  ]
]

// 前置章节标题（序言、致谢等，二级标题样式，进入目录与书签）
#let frontsec(title) = {
  pagebreak(weak: true)
  heading(level: 2, outlined: true, bookmarked: true)[#title]
}

// 卷首照片页
#let frontis-page() = page(numbering: none, header: none, footer: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(5.2cm)
  #align(center)[
    #box(width: 84%, image("figures/frontis_senegal.png", width: 100%))
    #v(0.5em)
    #block(width: 84%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.74em)
      #text(size: 9pt, fill: luma(60))[塞内加尔农村某卫生站（Poste de Santé）的产房。（摄影：M. MacDonald）]
    ]
  ]
]

// 丛书简介与编委会
#let series-page() = page(numbering: none, header: none, footer: none)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.86em)
  #v(1.4cm)
  #align(center)[
    #text(size: 13pt, weight: "bold", fill: c-main-d)[全球孕产妇与儿童健康：医学、人类学与公共卫生视角]
    #v(0.35em)
    #text(size: 9pt, fill: luma(90), font: "Times New Roman", style: "italic")[
      Global Maternal and Child Health: Medical, Anthropological, and Public Health Perspectives
    ]
    #v(0.3em)
    #text(size: 8.4pt, fill: luma(100))[丛书主编：David A. Schwartz]
  ]
  #v(0.9em)
  #line(length: 100%, stroke: 0.6pt + c-line)
  #v(0.7em)
  #block(width: 92%)[
    #set par(first-line-indent: 2em, justify: true, leading: 0.86em)
    #set text(size: 9.4pt)
    “全球孕产妇与儿童健康：医学、人类学与公共卫生视角”丛书旨在汇聚国际专家，就全球孕产妇与儿童健康领域的广泛议题，提供最全面、最前沿的知识。

    当今世界，孕妇及其子女的健康是最重大的公共卫生、医学与人道主义问题之一。发展中国家许多人深陷贫困，而年轻女性又是穷人中最贫困的群体；持续的贫困加剧了孕产妇与儿童的患病率和死亡率，也使教育、获得医疗照护与生殖选择等基本人权面临基于性别的挑战。妇女和儿童始终是我们社会中最脆弱的成员，因而也最深切地承受着世界各地普遍存在、某些情况下还在不断加剧的种种威胁：新发与再现传染病、自然与人为灾害、武装冲突、宗教与政治动荡、难民重新安置、营养不良，乃至饥荒。在许多地区，由于族裔、文化与语言差异，原住民妇女和儿童的处境尤为岌岌可危，遭受污名化、不良的产科与新生儿结局、生殖权利受限，以及计划生育与教育机会匮乏，进而限制了她们对自身未来的选择。由于妇女难以获得避孕药具和自愿终止妊娠服务，不安全流产持续造成孕产妇死亡、患病和生殖并发症。不幸的是，大多数发展中国家以及部分发达国家的孕产妇死亡率仍居高不下；死产和早产每年导致数百万例死亡。女性生殖器切割、产科暴力、人口贩运以及其他针对女性的性歧视形式，表明性别不平等依然在全球持续存在。许多儿童经常遭受身体、性和心理暴力；在许多发展中国家，童婚和青少年婚姻的比例仍高得令人担忧。

    本丛书的独特之处在于，汇集公共卫生专家、医师、人类学家与社会科学研究者、流行病学家、护士、助产士以及政府和非政府机构代表的观点与专长，全面探讨全球孕产妇与儿童健康日益增加的挑战及其潜在解决方案。
  ]
  #v(0.4em)
  #text(size: 8.2pt, fill: luma(100))[有关本丛书的更多信息，请访问 http://www.springer.com/series/15852]
  #v(0.9em)
  #block(width: 92%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.76em)
    #text(size: 10.4pt, weight: "bold", fill: c-main)[丛书编辑顾问委员会]
    #v(0.3em)
    #set text(size: 8.6pt)
    #glist(
      [Severine Caluwaerts，医学博士，无国界医生布鲁塞尔行动中心；比利时安特卫普热带医学研究所妇产科医师],
      [Sheila Cosminsky，博士，美国新泽西州卡姆登罗格斯大学人类学系荣休副教授],
      [Kim Gutschow，博士，美国马萨诸塞州威廉斯敦威廉姆斯学院人类学系与宗教学系讲师],
      [Morgan Hoke，博士，美国宾夕法尼亚州费城宾夕法尼亚大学人类学系助理教授],
      [Regan Marsh，医学博士、公共卫生硕士，美国波士顿布莱根妇女医院主治医师，哈佛医学院急诊医学系讲师，《健康公平》全球部兼职教师，“健康伙伴”组织成员],
      [Joia Stapleton Mukherjee，医学博士，哈佛大学医学院全球卫生与社会医学系医学副教授、全球卫生与社会医学副教授，“健康伙伴”组织成员],
      [Adrienne E. Strong，博士，美国佛罗里达州盖恩斯维尔佛罗里达大学人类学系人类学助理教授],
      [Deborah A. Thomas，博士，美国宾夕法尼亚大学人类学系 R. Jean Brownlee 讲席教授、性别、性与女性研究临时主任，《美国人类学家》主编],
      [Claudia Valeggia，博士，美国康涅狄格州纽黑文耶鲁大学人类学系（生物人类学）教授],
      [Nynke van der Broek，博士，英国皇家妇产科学院院士、热带医学与卫生学文凭，英国利物浦热带医学院母婴健康中心主任、母婴健康教授、荣誉妇产科顾问医师],
    )
  ]
]

// 目录页
#let toc-page() = {
  block(above: 0.4em, below: 1.0em)[
    #set par(first-line-indent: 0pt, justify: false)
    #align(center)[
      #text(size: 20pt, weight: "bold", fill: c-main-d)[目　　录]
    ]
  ]
  outline(title: none, depth: 2, indent: 1.1em)
}
