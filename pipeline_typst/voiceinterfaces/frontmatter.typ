#import "template.typ": *

// 封面与前置部分
#page(header: none, footer: none, numbering: none)[
  #v(4.2cm)
  #align(center)[
    #text(font: ("Noto Serif SC", "Times New Roman"), size: 28pt, weight: "bold", fill: rgb("#1a3c6e"))[界面的声音]
    #v(0.5cm)
    #text(font: ("Noto Sans SC", "Times New Roman"), size: 14pt, fill: rgb("#233d5c"))[希伯来语动词的句法、语义与形态学]
    #v(1.6cm)
    #line(length: 55%, stroke: 0.6pt + rgb("#9fb0c4"))
    #v(1.4cm)
    #text(font: ("Times New Roman", "Noto Serif SC"), size: 15pt)[Itamar Kastner]
    #v(0.25cm)
    #text(size: 10.5pt)[University of Edinburgh]
    #v(1.2cm)
    #text(size: 12pt)[坟头草　译]
    #v(2.2cm)
    #set par(first-line-indent: 0pt)
    #text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, style: "italic")[Voice at the Interfaces:\ The Syntax, Semantics, and Morphology of the Hebrew Verb]
    #v(0.3cm)
    #text(font: ("Times New Roman", "Noto Serif SC"), size: 9.5pt)[Language Science Press · Open Generative Syntax 8 · 2020]
    #v(1.5cm)
    #text(size: 8.8pt, fill: rgb("#555555"))[据原书 CC BY 4.0 许可协议译出，供学习交流。]
  ]
]

#pagebreak()
#set page(numbering: "i")
#counter(page).update(1)

#align(center)[
  #v(2.2cm)
  #text(size: 20pt, weight: "bold", fill: rgb("#1a3c6e"))[界面的声音]
  #v(0.4cm)
  #text(size: 12.5pt)[希伯来语动词的句法、语义与形态学]
  #v(1.5cm)
  #set par(first-line-indent: 0pt)
  #text(size: 12pt)[Itamar Kastner　著]
  #v(0.2cm)
  #text(size: 11pt)[坟头草　译]
  #v(2cm)
  #block(width: 78%)[
    #set par(first-line-indent: 0pt, leading: 0.8em, justify: true)
    #text(size: 9.8pt)[
      本书原题 *Voice at the Interfaces: The Syntax, Semantics, and Morphology of the Hebrew Verb*，作者 Itamar Kastner，由 Language Science Press 于 2020 年出版（Open Generative Syntax 第 8 卷，DOI: 10.5281/zenodo.3865067），以 Creative Commons Attribution 4.0 国际（CC BY 4.0）许可协议发布。中译本保留原书全部章节、示例、注释、图表、句法树与参考文献，并依照原书体例重新排印。
    ]
  ]
  #v(1.5cm)
  #text(size: 10pt)[
    #emph[纪念 Asi、Edit、Greg、Irit 与 Maskit，\\
    他们曾以善意待人。]
  ]
]

#pagebreak()
#outline(title: [目录], depth: 3, indent: auto)

#pagebreak()
#heading(level: 1, outlined: true, bookmarked: true)[致谢]
In a recent post on his lab's website, my former advisor Alec Marantz wrote:
#quotebox[
  However, one shouldn't forget that I wrote a very long dissertation turned book in the early 1980's that concerned the relationship between word formation and syntax. The work is titled, “On the Nature of Grammatical Relations,” because it is, in a sense, a paean to Relational Grammar.
]
The dissertation-turned-book you are now reading is, in a sense, a paean to Edit Doron and Maya Arad. It is the culmination of a project which first properly started with my 2016 dissertation at NYU, so I have my dissertation committee to thank for their guidance first and foremost: Alec, Maria Gouskova, Stephanie Harves, Michael Becker and the late Edit. Edit's work in particular influenced the way I have approached the intricacies of the Hebrew verbal system, and I was looking forward to many more years of discussing it with her.

Most of this book was written while I was a post-doc at Artemis Alexiadou's *Research Unit on (Experimental) Syntax and Heritage Languages* at the Humboldt-Universität zu Berlin (funded by her well deserved Gottfried Wilhelm Leibniz-Preis AL 554/8-1 from the DFG). I am indebted to Artemis for establishing the ideal working environment where these ideas could be developed, and for providing a place where I could engage her and my colleagues Odelia Ahdout, Fabienne Martin, Florian Schäfer and Giorgos Spathas in many informal conversations. Odelia in particular helped sharpen many specific aspects of the analysis and corrected some of the empirical claims. I also thank the local PhD students, post-docs and research assistants for the friendly atmosphere.

Quite a few people helped get the book itself over the finish line. At Language Science Press, I am grateful to Susi Wurmbrand for her support of the project, Elena Anagnostopoulou for her work as handling editor, and an anonymous reviewer for highly constructive comments. On the production side, the proofreaders deserve a special word of thanks for volunteering their time, Felix Kopecky fixed more problems than I realized I'd caused, and Sebastian Nordhoff made sure the whole operation ran remarkably smoothly. My thanks also to Yifei Hu at the University of Edinburgh for editorial assistance preparing the manuscript for production.

The research in this book led to a number of individual papers, some co-authored, and all owing a debt to feedback from different people at different stages. Thanks to Odelia Ahdout, Matthew Tucker and Vera Zu for joint work which has ended up in this book in one way or another. Earlier parts of this work have appeared in *Glossa*, *Morphology*, *Natural Language & Linguistic Theory* and *The Linguistic Review*; I thank the reviewers and editors there for their work. Thanks especially to participants at the *Parameters Workshop in Honour of Lisa Travis* for providing the impetus to get this thing done.

I was very lucky to benefit from written comments on previous versions of the manuscript. Thanks to Yining Nie for insightful comments on a previous draft; and to Jim Wood and the students in his 2019 Yale seminar on Argument Structure and Morphology for their comments, including important discussion of alternative analyses.

For some suggestions that didn't make it in, thanks to Daniel Harbour for suggesting the titles “The Valence of Voice” and “Hebrew D-Voicing” and to Dylan Bumford for suggesting the title “Modern Morphophonemics of Hebrew”. Thanks also to Tricia Irwin, Neil Myler, James Whang and Vera Zu (just because).

This book also symbolizes for me the end of three and a half wonderful years in Berlin. Apart from everyone above who made our time there so enjoyable, my warmest thanks to our adoptive families: Olia & Luca, and Florian & Fabienne.

Finally, thanks to A. and T. for struggling with Hebrew morphology in their own way.

#v(0.8em)
#align(right)[Edinburgh, February 2020]

#pagebreak()
#heading(level: 1, outlined: true, bookmarked: true)[缩略语与符号]
#set par(first-line-indent: 0pt)
#table(columns: (auto, 1fr), column-gutter: 1.2em, row-gutter: 0.55em, stroke: none,
  [#smallcaps[CAUS]], [“使役”模板 #emph[heXYiZ]],
  [#smallcaps[INTNS]], [“强化”模板 #emph[XiY̯eZ] 与 #emph[hitXaY̯eZ]],
  [#smallcaps[MID]], [“中动”模板 #emph[niXYaZ] 与 #emph[hitXaY̯eZ]],
  [#smallcaps[SMPL]], [“简单”模板 #emph[XaYaZ]],
  [#smallcaps[SG] / #smallcaps[PL]], [单数 / 复数],
  [#smallcaps[M] / #smallcaps[F]], [阳性 / 阴性],
  [#smallcaps[ACC]], [直接宾语标记 *et*],
  [#smallcaps[EA] / #smallcaps[IA]], [外部论元 / 内部论元],
  [#smallcaps[EPP]], [扩展投射原则特征],
  [#smallcaps[LF] / #smallcaps[PF]], [逻辑形式 / 音系形式],
  [#smallcaps[DM]], [分布式形态学],
  [√], [词根记号，如 √ktb],
  [Y̯], [非音节化附加符号，表示擦音化受阻],
)
