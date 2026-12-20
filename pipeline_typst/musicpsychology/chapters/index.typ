#import "../template.typ": *

= 索引 <index>

#block(above: 0.4em, below: 0.6em)[
  #set par(first-line-indent: 0pt, leading: 0.72em)
  #set text(size: 8.6pt, fill: luma(60))
  注：本索引为译者据原书索引编译的主题索引，按中文主题词拼音归类；括号内数字为原书页码。
]

#let idx-entry(term, pages) = grid(
  columns: (auto, 1fr),
  column-gutter: 0.35em,
  align: (left + top, left + top),
  [#text(weight: "bold")[#term]],
  [#pages],
)

#let idx-group(letter) = block(above: 0.8em, below: 0.35em)[
  #set par(first-line-indent: 0pt)
  #text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, weight: "bold", fill: accent)[#letter]
]

#idx-group("A")
#idx-entry("审美体验", "13, 27–35, 37–43, 45–52, 54–58, 60, 63–68, 70, 74–75, 85, 87, 94, 372, 380–381")
#idx-entry("审美情绪", "13, 73–95, 371–372")
#idx-entry("音乐审美体验的 VACe 模型", "40–43, 372")

#idx-group("B")
#idx-entry("表演线索（PCs）", "211–212, 219, 221–222, 224, 241–245")
#idx-entry("表演焦虑", "16, 323–349, 351, 377")
#idx-entry("表演相关肌肉骨骼疾患（PRMDs）", "351–352, 356, 360–361, 364, 367")
#idx-entry("编码", "169–172, 212–214")

#idx-group("C")
#idx-entry("成年早期", "32, 299–301, 375")
#idx-entry("创造力", "91, 99–100, 104, 114–116, 181–183, 374")

#idx-group("D")
#idx-entry("大五人格模型（FFM/五因素模型）", "256, 260–261, 305–307, 309, 320")
#idx-entry("动机", "255–257, 263, 265–267, 269–270, 272")
#idx-entry("动作研究", "116, 373, 375")
#idx-entry("多元回归", "219–225, 249–251")

#idx-group("F")
#idx-entry("发展视角", "9, 20, 256, 261, 272–274, 376")
#idx-entry("方法论", "16, 50–52, 55–56, 248–250, 379")
#idx-entry("非音乐家", "9, 49, 51, 195, 271, 307, 365")

#idx-group("G")
#idx-entry("个人特征", "30, 33, 35, 42, 293")
#idx-entry("工作记忆", "226, 234, 238")
#idx-entry("归因", "257–258")

#idx-group("H")
#idx-entry("合唱与合奏", "149–151, 180–183")
#idx-entry("即兴", "102–104, 116, 148–150, 181–182, 336")
#idx-entry("记忆", "211–230, 231–252")
#idx-entry("记忆力失误", "246–247")
#idx-entry("记忆策略", "236–239")
#idx-entry("父母支持", "258, 264–266")

#idx-group("J")
#idx-entry("教师", "258–259, 265–266, 335–336, 357–359, 364–365")
#idx-entry("焦虑", "323–329, 334–340, 343, 346")
#idx-entry("结构", "49–51, 212–226")
#idx-entry("解释现象学分析（IPA）", "52, 55–56, 287")
#idx-entry("具身认知", "189–210")
#idx-entry("具身音乐认知", "190–191")

#idx-group("K")
#idx-entry("跨文化研究", "73–95, 123–127, 258–259")
#idx-entry("快速加速", "281–302")

#idx-group("L")
#idx-entry("练习", "215–225, 240–246, 263–265")
#idx-entry("聆听", "30–38, 73–95, 123–140, 143–160")
#idx-entry("流畅体验（心流）", "276–277, 338–343")

#idx-group("M")
#idx-entry("民族音乐", "125–127, 135")
#idx-entry("目标导向", "76–77, 204–205")

#idx-group("N")
#idx-entry("内隐记忆", "211, 232–235")
#idx-entry("内外辩证法", "173–183")

#idx-group("Q")
#idx-entry("器乐组", "305–318")
#idx-entry("青少年", "14, 123–142, 282–290, 373–374")
#idx-entry("情绪调节", "124, 339")
#idx-entry("情境", "73–87, 147–155, 296–298, 378–379")
#idx-entry("音乐偏好", "7, 123–142")

#idx-group("R")
#idx-entry("人格", "256, 260–262, 267, 269–271, 305–311, 314–318")
#idx-entry("认知评价", "28–44, 372")
#idx-entry("任务掌握", "325–327")

#idx-group("S")
#idx-entry("社会身份", "123–124")
#idx-entry("审美感受", "73–95")
#idx-entry("身体在场与想象在场", "165–186")
#idx-entry("实践与表演", "165–186, 240–252")
#idx-entry("熟练度", "212–214, 240–243")

#idx-group("T")
#idx-entry("听觉想象（audiation）", "233–234, 236")
#idx-entry("同伴支持", "258")
#idx-entry("统计方法", "30, 128–132, 219–225, 310–314")

#idx-group("W")
#idx-entry("文化差异", "2, 20, 73–95, 123–127, 379–382")
#idx-entry("五因素模型", "256, 260–261, 305–307, 309, 320")

#idx-group("X")
#idx-entry("西巴尔干", "1–23, 281–302, 323–329")
#idx-entry("心理幸福感", "323, 351–352")
#idx-entry("性别差异", "259, 301–302, 310–313, 323–328")
#idx-entry("学习阶段", "215–225")
#idx-entry("学校音乐教育", "5–11, 99–117, 255–280")

#idx-group("Y")
#idx-entry("演奏者与观众", "143–160")
#idx-entry("音乐表演焦虑（MPA）", "323–349")
#idx-entry("音乐才能发展", "281–302")
#idx-entry("音乐家健康", "351–370")
#idx-entry("音乐偏好与价值观", "123–142")
#idx-entry("音乐心理学", "1–23, 371–386")
#idx-entry("音乐学习", "6–11, 99–117, 255–280")
#idx-entry("音乐认知", "189–210, 211–252")
#idx-entry("音乐教育", "5–11, 99–117, 255–280, 351–370")
#idx-entry("幼年教育", "99–122")
#idx-entry("元认知", "49–51, 226–227, 374")

#idx-group("Z")
#idx-entry("自传体记忆", "231–233")
#idx-entry("自我效能", "257, 299, 301, 324–326")
#idx-entry("自我调节学习", "196–197")
#idx-entry("自我决定理论（SDT）", "258, 266")
#idx-entry("自我概念", "301–302, 325, 339, 343")
#idx-entry("族群与文化", "379–382")
#idx-entry("作曲家", "47–70")
