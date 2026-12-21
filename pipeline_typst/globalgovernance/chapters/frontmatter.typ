#import "../template.typ": *
// 前置页：图表目录、作者简介、致谢

#page(numbering: "i")[
  #set par(first-line-indent: 0pt)
  #align(center)[
    #text(font: ("Times New Roman", "Noto Sans SC"), size: 18pt, weight: "bold", fill: accent)[插图目录]
  ]
  #v(0.4em)
  #line(length: 22%, stroke: 0.8pt + accent2)
  #v(1.1em)
  #set text(size: 9.8pt)
  #let flist = (
    (<fig-i1>, [图 I.1　新组织类型的创建，1945—2005 年]),
    (<fig-6-1>, [图 6.1　作为外交枢纽的政府间论坛型组织（FIGOs）]),
    (<fig-6-2>, [图 6.2　作为国内枢纽的外交部]),
    (<fig-6-3>, [图 6.3　层级加网络（HpN）模型：国际政府间组织治理跨国治理网络（TGN）]),
    (<fig-10-1>, [图 10.1　清洁能源治理模式的演进]),
    (<fig-11-1>, [图 11.1　对联合国的信心，1994—2019 年]),
    (<fig-11-2>, [图 11.2　对欧盟的信任，2003—2019 年]),
    (<fig-11-3>, [图 11.3　精英对国际组织与新型治理形式的信心]),
    (<fig-11-4>, [图 11.4　按国家分列的精英信心：国际组织对新型治理形式]),
    (<fig-11-5>, [图 11.5　按部门分列的精英信心：国际组织对新型治理形式]),
  )
  #for (lab, txt) in flist {
    block(above: 0.45em, below: 0.45em)[
      #grid(columns: (1fr, auto), column-gutter: 1em,
        txt,
        context text(fill: luma(60))[#counter(page).at(lab).first()],
      )
    ]
  }
]

#page(numbering: "i")[
  #set par(first-line-indent: 0pt)
  #align(center)[
    #text(font: ("Times New Roman", "Noto Sans SC"), size: 18pt, weight: "bold", fill: accent)[表格目录]
  ]
  #v(0.4em)
  #line(length: 22%, stroke: 0.8pt + accent2)
  #v(1.1em)
  #set text(size: 9.8pt)
  #let tlist = (
    (<tab-1-1>, [表 1.1　治理过程差异的实用主义概念框架]),
    (<tab-7-1>, [表 7.1　从建设和平到权利保护与反恐行动的演变]),
    (<tab-8-1>, [表 8.1　全球治理中的权力类型及卫生领域示例]),
    (<tab-C-1>, [表 C.1　总体性的四种意象]),
  )
  #for (lab, txt) in tlist {
    block(above: 0.45em, below: 0.45em)[
      #grid(columns: (1fr, auto), column-gutter: 1em,
        txt,
        context text(fill: luma(60))[#counter(page).at(lab).first()],
      )
    ]
  }
]

#page(numbering: "i")[
  #set par(first-line-indent: 0pt)
  #align(center)[
    #text(font: ("Times New Roman", "Noto Sans SC"), size: 18pt, weight: "bold", fill: accent)[作者简介]
  ]
  #v(0.4em)
  #line(length: 22%, stroke: 0.8pt + accent2)
  #v(1.0em)
  #set text(size: 9.6pt)
  #set par(justify: true, leading: 0.78em, spacing: 0.55em)
  #let contrib(name, aff) = block(above: 0.5em, below: 0.5em)[
    #set par(first-line-indent: (amount: 1.2em, all: true), justify: true, leading: 0.78em, spacing: 0.45em)
    #text(weight: "bold", fill: accent)[#name]　#aff
  ]
  #contrib("莉莉安娜·B·安东诺娃（Liliana B. Andonova）", "日内瓦国际关系及发展高等学院国际关系与政治学教授，国际环境研究中心联合主任。")
  #contrib("黛博拉·阿万特（Deborah Avant）", "丹佛大学希埃·舍乌—康国际安全与外交中心主任兼讲席教授。")
  #contrib("迈克尔·N·巴尼特（Michael N. Barnett）", "乔治·华盛顿大学国际事务与政治学大学讲席教授。")
  #contrib("樊尚·贝尔纳（Vincent Bernard）", "日内瓦安全政策中心驻院高管，曾任《红十字国际评论》主编。")
  #contrib("奥尔费奥·菲奥雷托斯（Orfeo Fioretos）", "天普大学政治学副教授。")
  #contrib("杰西卡·F·格林（Jessica F. Green）", "多伦多大学政治学副教授。")
  #contrib("迈尔斯·卡勒（Miles Kahler）", "美利坚大学国际服务学院杰出教授，外交关系委员会全球治理高级研究员。")
  #contrib("迈克尔·W·马努拉克（Michael W. Manulak）", "卡尔顿大学国际事务助理教授。")
  #contrib("苏埃丽·穆恩（Suerie Moon）", "日内瓦国际关系及发展高等学院全球卫生中心联合主任、国际关系与政治学实践教授。")
  #contrib("苏珊娜·穆勒（Susanne Mueller）", "霍利奥克山学院政治学访问讲师。")
  #contrib("乔恩·C·W·皮夫豪斯（Jon C.W. Pevehouse）", "威斯康星大学麦迪逊分校政治学维拉斯杰出教授。")
  #contrib("安妮·坎坦（Anne Quintin）", "红十字国际委员会国际人道法咨询处主任。")
  #contrib("卡尔·劳斯蒂亚拉（Kal Raustiala）", "加州大学洛杉矶分校比较法与国际法“承诺”讲席教授，罗纳德·W·伯克利国际关系中心主任。")
  #contrib("伦纳德·西布鲁克（Leonard Seabrooke）", "哥本哈根商学院国际政治经济学与经济社会学教授。")
  #contrib("奥勒·雅各布·森丁（Ole Jacob Sending）", "挪威国际事务研究所研究主任。")
  #contrib("邓肯·斯奈德尔（Duncan Snidal）", "牛津大学国际关系教授、纳菲尔德学院研究员。")
  #contrib("约纳斯·塔尔伯格（Jonas Tallberg）", "斯德哥尔摩大学政治学教授。")
]

#page(numbering: "i")[
  #set par(first-line-indent: 0pt)
  #align(center)[
    #text(font: ("Times New Roman", "Noto Sans SC"), size: 18pt, weight: "bold", fill: accent)[致谢]
  ]
  #v(0.4em)
  #line(length: 22%, stroke: 0.8pt + accent2)
  #v(1.0em)
  #set text(size: 10pt)
  #set par(justify: true, leading: 0.82em, spacing: 0.75em, first-line-indent: (amount: 2em, all: true))
  最近，项目的一位参与者提醒我们，这本论文集从酝酿到面世经历了漫长的岁月。尽管我们认为这句话原本另有所指，我们还是愿意往好处想，把它当作一种提醒：有许多人值得我们感谢，感谢他们的洞见、参与和耐心。首先也是最要紧的，是那些坚持到最后的“幸存者”——他们可以把这一成果视为一种回报。它或许不算丰厚，但就像全球治理本身一样，大概总比别的选项要好一些。

  本文集的许多作者从项目一开始就参与其中，另一些人则是后来加入。无论参与时间长短，他们都是极好的伙伴和批评者，让这段旅程既更愉快，也更富有智识上的启发。我们确实要感谢所有参与者的坚持与韧性。从许多方面看，这个项目本可以成为一项关于治理模式的“自我研究”，不过那也许是对编者领导力过于慷慨的评价。

  所有项目都有资助者，我们有三位资助者帮助举办了三次研讨会。第一次研讨会在乔治·华盛顿大学举行，由教务长办公室通过迈克尔·巴尼特的研究经费资助。第二次研讨会由社会趋势研究所（STI）资助，在巴塞罗那举行。我们对 STI 感激不尽，也感谢我们亲爱的朋友卡洛斯·卡瓦列博士（Dr. Carlos Cavallé）和特蕾西·奥唐奈（Tracey O'Donnell）慷慨的资助与友谊。他们是了不起的东道主，也是任何项目都梦寐以求的最佳资助者。他们还帮助资助了第三次研讨会，研讨会于日内瓦国际关系及发展高等学院举行。我们要感谢莉莉安娜·B·安东诺娃促成这一可能，并组织了一个联盟使研讨会得以召开。我们愿与莉莉安娜一道，感谢国际环境研究中心（CIES）和贸易与经济一体化中心（CTEI）对日内瓦会议的支持。CIES 的若埃尔·诺瓦伊博士（Dr. Joelle Noailly）和 CTEI 的特蕾莎·卡彭特（Theresa Carpenter）协助组织了那次会议。

  多年来，在研讨会和应邀讲座中，我们收到了许多同事的评论，其中一些人还为我们的早期会议撰写了备忘录和论文。我们试着列出所有名字，但无疑会遗漏几位，在此先行致歉：阿耶莱特·伯曼、约斯特·保韦林、汤姆·黑尔、奥利弗·韦斯特温特、埃丝特·布里默、塔纳·约翰逊、蒂姆·毛雷尔、阿什林·斯韦恩、比尔·伯克—怀特、汤姆·韦斯、阿贝·纽曼、玛莎·芬尼莫尔、肯·阿博特、埃里克·福滕、凯特·麦克纳马拉、苏珊·塞尔、斯图尔特·帕特里克、阿米塔夫·阿查里亚、亨利·法雷尔、戴维·博斯科、贾妮丝·斯坦、伊洛娜·基克布施和杰奎琳·贝斯特。我们每个人还分别在普林斯顿大学、日内瓦国际关系及发展高等学院和天普大学就导论做过报告，并收到了有益反馈。

  我们得到了加州大学洛杉矶分校、威斯康星大学麦迪逊分校和乔治·华盛顿大学研究生的出色研究协助，其中包括玛拉·皮林格、丹尼·吉尔伯特、迈尔斯·埃弗斯、戴维·西尔弗利德、安妮·贾米森、瑞安·鲍尔斯和尼尚特·萨布尼斯。CIES 的达里奥·皮塞利担任了日内瓦会议的记录员。

  我们很幸运，已经习惯于感谢约翰·哈斯拉姆的支持与直言。
]
