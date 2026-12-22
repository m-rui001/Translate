#import "../template.typ": *

// 出版说明
#block(width: 100%, breakable: false)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.76em, spacing: 0.55em)
  #set text(size: 9.2pt, fill: luma(55))
  #align(center)[
    #block(width: 66%)[
      #text(size: 10pt, weight: "bold", fill: c-main-d, font: ("Noto Sans SC", "Times New Roman"))[关于本书与开放获取]
    ]
    #v(0.5em)
    #block(width: 66%, text(size: 9.0pt, fill: luma(70))[
      在开始阅读本书之前，请花一点时间考虑向 punctum books 捐款。punctum books 是一家独立非营利出版社，网址为 https://punctumbooks.com/support/ 。若您阅读的是电子版，可点击下方图片直接进入捐款页面。无论数额大小，我们都心存感激，这将帮助我们的“愚人船”继续航行。来自热心读者的贡献，也将帮助我们保持知识公地开放，并培育那些在别处找不到欢迎港湾的新作品。没有您的支持，我们的冒险便无从谈起。\
      Vive la Open Access!（开放获取万岁！）
    ])
    #v(0.7em)
    #align(center, image("../figures/ship_of_fools.png", width: 30%, height: 26%))
    #v(0.45em)
    #block(width: 70%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.7em)
      #text(size: 8.4pt, fill: luma(75))[图 1　希罗尼穆斯·博斯《愚人船》（1490—1500 年）]
    ]
  ]
]

// 致谢
#heading(level: 2, numbering: none, outlined: true, bookmarked: true, [致谢])

本书最初由阿德琳·科（Adeline Koh）策划并组织。在她决定永久离开学界之后，我接手了这部文集。我们怀念她，也怀念她慷慨的共同体建设之功。我要感谢各位作者：他们经历了编者的更替，还要应对 COVID-19 肆虐的这一年——许多人失去了伴侣、母亲、父亲、孩子、兄弟姐妹以及其他家人和挚友。本论文集中的许多作者，在多年种族暴力之后又逢大疫，仍在写作、编辑与修订的过程中承受了难以承受的悲痛。我为你们的付出以及为这部文集所展现的慷慨深感谦卑。感谢埃德蒙·Y. 张（Edmond Y. Chang）帮助我策划并组织本文集的“黑人未来”部分。感谢各位匿名同行评审者，他们对各篇文章提出了极为慷慨的反馈。我还要感谢审读全书的匿名评审者，他帮助我们澄清了这部关于历史清算的文集究竟在做什么，并就如何阐明和提炼目标提出了尖锐的意见。感谢 punctum books 与文森特·W. J. 范赫尔文·奥伊（Vincent W.J. van Gerven Oei）出版本书并给予精心的编辑关照。感谢卡拉·杜波伊斯（Cara DuBois）与尼古拉斯·霍夫曼（Nicholas Hoffman），他们在不同阶段承担了出色的文字编辑工作。

#v(0.4em)
#align(right)[多萝西·金（Dorothy Kim）]
