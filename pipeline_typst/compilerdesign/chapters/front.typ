#import "../template.typ": *
// ===== 版权页 =====
#set par(first-line-indent: 0pt, justify: true, leading: 0.8em, spacing: 0.7em)
#v(1.2cm)
#text(font: ("Noto Sans SC", "Times New Roman"), size: 14pt, weight: "bold")[编译器与语言设计导论（第二版）]
#v(0.4em)
#text(size: 10pt, fill: muted)[*Introduction to Compilers and Language Design*, Second Edition]
#v(1.4em)
#text(size: 9.8pt)[
  著者：Douglas Thain（道格拉斯·塞恩），圣母大学（University of Notre Dame）\
  原书版权 © 2026 Douglas Thain。\
  平装版 ISBN：979-8-655-18026-0。\
  第二版。\
  任何人都可以免费下载并打印本书的 PDF 版供个人使用。未经作者同意，明确禁止商业性分发、印刷或复制。保留其他一切权利。\
  最新版 PDF 以及价格低廉的精装本可在 http://compilerbook.org 获取。\
  修订日期：2026 年 7 月 28 日。\
  中文翻译：坟头草。
]
#v(1.5em)
#text(size: 9.4pt, fill: muted)[
  本书中文译本依据作者公开发布的电子版译出，仅供学习与研究使用。
]
#pagebreak()

// ===== 献词 =====
#v(4.2cm)
#align(center)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.8em)
  #text(font: ("Times New Roman", "Noto Serif SC"), size: 12pt)[献给 Lisa、William、Zachary、Emily 和 Alia。]
]
#pagebreak()

// ===== 鸣谢 =====
#set par(first-line-indent: 0pt, justify: true, leading: 0.82em, spacing: 0.6em)
#heading(level: 2, outlined: false, bookmarked: false)[贡献者]
#text(size: 10pt)[
  感谢以下人士对本书的贡献：\
  Andrew Litteken 起草了 ARM 汇编一章；Kevin Latimer 绘制了“正则表达式到 NFA”以及 LR 示例的插图；Benjamin Gunning 修正了 LL(1) 分析表构造中的一个错误；Tim Shaffer 完成了详细的 LR(1) 示例。
]
#v(0.6em)
#text(size: 10pt)[
  以下人士指出了书中的排印错误：\
  Sakib Haque (27), John Westhoff (26), Emily Strout (26), Gonzalo Martinez (25), Daniel Kerrigan (24), Brian DuSell (23), Livia Johan (22), Ryan Mackey (20), TJ Dasso (18), Nedim Mininovic (15), Noah Yoshida (14), Joseph Kimlinger (12), Nolan McShea (11), Jongsuh Lee (11), Kyle Weingartner (10), Anthony Schmidt (10), Andrew Litteken (9), Thomas Cane (9), Samuel Battalio (9), Stéphane Massou (8), Luis Prieb (7), William Diederich (7), Jonathan Xu (6), Gavin Inglis (6), Kathleen Capella (6), Edward Atkinson (6), Kristin Friday (5), Tanner Juedeman (5), Thanh Son Phung (4), John Johnson (4), Luke Siela (4), Francis Schickel (4), Eamon Marmion (3), Molly Zachlin (3), David Chiang (3), Jacob Mazur (3), Samuel Huang (3), Spencer King (2), Yaoxian Qu (2), Maria Aranguren (2), Patrick Lacher (2), Connor Higgins (2), Tango Gu (2), Andrew Syrmakesis (2), Horst von Brand (2), John Fox (2), Jamie Zhang (2), John Sullivan (2), Benjamin Gunning (1), Charles Osborne (1), William Theisen (1), Jessica Cioffi (1), Ben Tovar (1), Ryan Michalec (1), Patrick Flynn (1), Clint Jeffery (1), Ralph Siemsen (1), John Quinn (1), Paul Brunts (1), Luke Wurl (1), Bruce Mardle (1), Dane Williams (1), Thomas Fisher (1), Alan Johnson (1), Jacob Harris (1), Jeff Clinton (1), Reto Habluetzel (1), Chris Fietkiewicz (1), Miguel Pach (1), Ryan Srail (1), Sophie Lama (1), Quinn Hynes (1), Derek Shi (1), Matt Daly (1), Stewart Milberger (1)。
]
#v(0.6em)
#text(size: 10pt)[
  请将任何意见或勘误通过电子邮件发送给 Douglas Thain 教授（dthain\@nd.edu）。
]
