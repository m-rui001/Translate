#import "../template.typ": *

#let gicon(name) = box(width: 1.25cm, height: 1.25cm, radius: 50%, clip: true, image("/figures/icons/" + name + "-Icon-300x300.png", width: 100%, height: 100%, fit: "cover"))
#let gentry(icon, zh, en) = (
  gicon(icon),
  [#set par(first-line-indent: 0pt, leading: 0.62em)
   #text(size: 9.6pt, weight: "bold")[#zh]\
   #text(size: 8.2pt, fill: luma(95), font: "Times New Roman")[#en]]
)

= 致谢

本书是众人共同努力的成果。谨向以下各位致以谢意：

#glist(
  [Emily Barrell 博士],
  [Erin Burton 博士],
  [Colleen Carter 博士],
  [Julie Churchill 博士],
  [John Fetrow 博士],
  [Kristi Flynn 博士],
  [Sandra Godden 博士],
  [Tim Goldsmith 博士],
  [Gary Goldstein 博士],
  [Ann Goplen 博士],
  [Kerry Kuhle 博士],
  [Alli Linn 博士],
  [Sue Lowum 博士],
  [Scott Madill 博士],
  [Julie Ponder 博士],
  [Rob Porter 博士],
  [Jerry Shurson 博士],
  [Tim Snider 博士],
  [Ulrike Sorge 博士],
  [Montse Torremorrel 博士],
  [Kate Varns，CPDT-KA],
  [Christie Ward 博士],
  [Bob Weedon 博士],
  [Cindy Wolf 博士],
  [Scott Wood，PharmD],
  [Perle Zhitnitskiy 博士],
  [Valkyrie Artworks Graphic Design 的 Cecilia Payne],
  [以及多年来通过撰写笔记、提出建议和补充资源而使这些讲义不断完善的众多学生。],
)

#v(0.6em)
#align(right)[Margaret Root Kustritz]

#pagebreak()
= 视觉术语表

#subhead[动物物种与类群]

#let gitems = (
  gentry("Dog", "犬", "Dogs"), gentry("Fish", "鱼类", "Fish"), gentry("Sheep", "绵羊", "Sheep"),
  gentry("Cat", "猫", "Cats"), gentry("Hedgehog", "刺猬", "Hedgehogs"), gentry("Goat", "山羊", "Goats"),
  gentry("Chinchilla", "龙猫（毛丝鼠）", "Chinchillas"), gentry("Rat", "大鼠", "Rats"), gentry("Horse", "马", "Horses"),
  gentry("Guinea-Pig", "豚鼠（荷兰猪）", "Guinea Pigs"), gentry("Mouse", "小鼠", "Mice"), gentry("Cow", "牛", "Cattle"),
  gentry("Sugar-Glider", "蜜袋鼯", "Sugar Gliders"), gentry("Gerbil", "沙鼠", "Gerbils"), gentry("Beef-Cattle", "肉牛", "Beef Cattle"),
  gentry("Hamster", "仓鼠", "Hamsters"), gentry("Ferret", "雪貂", "Ferrets"), gentry("Dairy-Cattle", "奶牛", "Dairy Cattle"),
  gentry("Amphibians", "两栖动物", "Amphibians"), gentry("Rabbit", "兔", "Rabbits"), gentry("Small-Ruminants", "小型反刍动物", "Small Ruminants"),
  gentry("Reptiles", "爬行动物", "Reptiles"), gentry("Parrot", "笼养鸟", "Caged Birds"), gentry("Small-Animal", "小动物", "Small Animals"),
  gentry("Reptile", "蛇类", "Snakes"), gentry("Chicken", "庭院家禽", "Backyard Poultry"), gentry("Large-Animal", "大家畜", "Large Animals"),
  gentry("Turtle", "龟类", "Turtles"), gentry("Pig", "猪", "Swine"), gentry("Non-Traditional-Pets", "非传统宠物", "Non-Traditional Pets"),
)

#grid(
  columns: (auto, 1fr, auto, 1fr, auto, 1fr),
  column-gutter: (0.35em, 0.8em, 0.35em, 0.8em, 0.35em, 0.4em),
  row-gutter: 0.7em,
  align: (left + horizon, left + horizon, left + horizon, left + horizon, left + horizon, left + horizon),
  ..gitems.flatten()
)

#v(0.4em)
#subhead[杂项图标]

#grid(
  columns: (auto, 1fr),
  column-gutter: 0.7em,
  row-gutter: 0.55em,
  align: (left + top, left + top),
  gicon("Checkpoint"),
  [#set par(first-line-indent: 0pt, leading: 0.75em)
   #text(weight: "bold")[“随堂自测”图标：]用于在各章中检测您对知识的掌握情况，以加深对所学内容的记忆。],
  gicon("Resources"),
  [#set par(first-line-indent: 0pt, leading: 0.75em)
   #text(weight: "bold")[“拓展资源”图标：]用于标示各章中可供查阅的补充文章或网站。],
)
