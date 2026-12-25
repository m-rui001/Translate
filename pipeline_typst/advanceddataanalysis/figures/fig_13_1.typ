// 图 13.1：2008 年民主党初选决策树信息图（人物照片以矢量人像示意近似）
#set page(width: 11cm, height: (11 * 1231 / 782) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 782
#let H = 1231
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
// 文本块：按宽度自动换行
#let blk(x, y, w, s, size: 6pt, al: "center", fill: black) = {
  draw.content(P(x, y), box(width: w * u * 1cm, if al == "center" { align(center + top, text(size: size, fill: fill, s)) } else { align(left + top, text(size: size, fill: fill, s)) }), anchor: "north")
}
// 简化矢量人像（clinton: true 为金发女性，否则为短发男性），(cx,cy) 为中心
#let face(cx, cy, w: 52, h: 56, clinton: false) = {
  let x1 = cx - w / 2
  let x2 = cx + w / 2
  let y1 = cy - h / 2
  let y2 = cy + h / 2
  // 背景
  draw.rect(P(x1, y1), P(x2, y2), fill: if clinton { rgb("#a9c6dd") } else { rgb("#8fb3cf") }, stroke: 0.5pt + luma(120))
  // 西装肩部
  draw.rect(P(cx - w * 0.42, y2 - h * 0.28), P(cx + w * 0.42, y2), fill: rgb("#2f3a4a"), stroke: none)
  // 衬衫
  draw.line(P(cx, y2 - h * 0.28), P(cx, y2), stroke: 1.4pt + white)
  // 面部
  draw.circle(P(cx, cy - h * 0.04), radius: w * 0.25 * u, fill: rgb("#e2b596"), stroke: none)
  // 头发
  if clinton {
    draw.circle(P(cx, cy - h * 0.14), radius: w * 0.29 * u, fill: rgb("#d9b45e"), stroke: none)
    draw.circle(P(cx, cy - h * 0.04), radius: w * 0.22 * u, fill: rgb("#e2b596"), stroke: none)
  } else {
    draw.rect(P(cx - w * 0.25, cy - h * 0.27), P(cx + w * 0.25, cy - h * 0.13), fill: rgb("#2b2b2b"), stroke: none)
  }
  // 五官（小点与微笑弧）
  draw.circle(P(cx - w * 0.09, cy - h * 0.04), radius: 1.2 * u, fill: rgb("#2b2b2b"), stroke: none)
  draw.circle(P(cx + w * 0.09, cy - h * 0.04), radius: 1.2 * u, fill: rgb("#2b2b2b"), stroke: none)
  draw.line(P(cx - w * 0.09, cy + h * 0.09), P(cx + w * 0.09, cy + h * 0.09), stroke: 0.8pt + rgb("#8a4b3a"))
  // 红色/蓝色党派小标记
  draw.rect(P(x1, y1), P(x1 + w * 0.18, y1 + 4), fill: if clinton { rgb("#c0392b") } else { rgb("#2e5fa3") }, stroke: none)
}
// 箭头线（带简单三角箭头）
#let arrline(x1, y1, x2, y2) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: 0.9pt + ink, mark: (end: "stealth", scale: 0.35, fill: ink))
}
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  // 标题
  draw.content(P(25, 18), box(width: 720 * u * 1cm, text(size: 12.5pt, fill: ink)[决策树：奥巴马—克林顿之争]), anchor: "north-west")
  // 左侧导语
  blk(25, 65, 190, [在目前的提名竞争中，贝拉克·奥巴马参议员赢得了绝大多数黑人人口众多或受教育程度高的县。希拉里·罗德姆·克林顿参议员在受教育程度较低、以白人为主的县中遥遥领先。沿箭头查看更详细的分裂。], size: 6.4pt)
  // 根问题
  blk(475, 75, 140, [县内黑人比例超过 20% 吗？], size: 6.8pt)
  arrline(475, 108, 475, 128)
  draw.line(P(250, 130), P(700, 130), stroke: 0.9pt + ink)
  arrline(385, 130, 385, 150)
  arrline(565, 130, 565, 150)
  blk(330, 152, 110, [*否* 该县非裔美国人不多。], size: 6pt)
  blk(500, 152, 120, [*是* 该县非裔美国人众多。], size: 6pt)
  // 右侧分支
  arrline(700, 130, 700, 172)
  arrline(700, 172, 700, 305)
  arrline(700, 305, 700, 315)
  face(735, 350)
  blk(610, 395, 160, [*奥巴马在这些县以 383 比 70 获胜。*], size: 7.2pt)
  // 左主干向下
  arrline(250, 130, 250, 172)
  arrline(250, 172, 250, 330)
  blk(285, 335, 165, [高中毕业率高于 78% 吗？], size: 6.4pt)
  arrline(285, 365, 285, 390)
  draw.line(P(130, 392), P(440, 392), stroke: 0.9pt + ink)
  arrline(220, 392, 130, 392)
  arrline(340, 392, 430, 392)
  arrline(130, 392, 130, 415)
  arrline(430, 392, 430, 415)
  blk(190, 418, 120, [*否* 该县选民受教育程度较低。], size: 6pt)
  blk(370, 418, 120, [*是* 该县选民受教育程度较高。], size: 6pt)
  // 左端 Clinton 分支
  arrline(130, 418, 130, 455)
  face(45, 465)
  blk(10, 502, 125, [*克林顿在这些县以 704 比 89 获胜。*], size: 7.2pt)
  // 右支向下
  arrline(430, 418, 430, 455)
  arrline(430, 455, 430, 470)
  blk(480, 475, 165, [高中毕业率高于 87% 吗？], size: 6.4pt)
  arrline(480, 504, 480, 528)
  draw.line(P(380, 530), P(610, 530), stroke: 0.9pt + ink)
  arrline(480, 530, 380, 530)
  arrline(480, 530, 610, 530)
  arrline(380, 530, 380, 552)
  arrline(610, 530, 610, 552)
  blk(425, 555, 120, [*否* 78% 到 87% 拥有文凭。], size: 6pt)
  blk(570, 555, 120, [*是* 该县受教育程度很高。], size: 6pt)
  arrline(610, 552, 610, 590)
  face(660, 598)
  blk(600, 640, 160, [*奥巴马在这些县以 185 比 36 获胜。*], size: 7.2pt)
  // 左支继续：县位于哪里？
  arrline(380, 552, 380, 600)
  arrline(380, 600, 300, 600)
  arrline(300, 600, 300, 640)
  blk(285, 642, 160, [县位于哪里？], size: 6.8pt)
  blk(205, 668, 110, [东北部或南部], size: 6pt)
  blk(365, 668, 110, [西部或中西部], size: 6pt)
  arrline(285, 668, 220, 668)
  arrline(285, 668, 350, 668)
  arrline(220, 668, 130, 675)
  arrline(350, 668, 350, 695)
  // 左侧 Clinton
  arrline(130, 675, 130, 695)
  face(120, 702)
  blk(75, 740, 120, [*克林顿在这些县以 182 比 79 获胜。*], size: 7.2pt)
  // 中间问题 2000 年有许多家庭贫困吗？
  blk(390, 748, 150, [2000 年有许多家庭贫困吗？], size: 6.8pt)
  arrline(350, 775, 350, 795)
  blk(310, 798, 115, [*是* 至少 47% 收入低于 \$30,000。], size: 6pt)
  blk(475, 798, 120, [*否* 至少 53% 收入超过 \$30,000。], size: 6pt)
  arrline(350, 842, 260, 842)
  arrline(260, 842, 260, 860)
  face(205, 818)
  blk(240, 865, 120, [*克林顿在这些县以 52 比 25 获胜。*], size: 7.2pt)
  arrline(475, 842, 475, 860)
  blk(390, 870, 150, [人口密度是多少？], size: 6.8pt)
  arrline(475, 898, 475, 920)
  blk(430, 925, 75, [非常乡村], size: 6pt)
  blk(505, 922, 85, [>61.5 人/平方英里], size: 6pt)
  arrline(475, 922, 445, 922)
  arrline(475, 922, 510, 922)
  arrline(510, 922, 510, 880)
  face(640, 905)
  blk(515, 950, 155, [*奥巴马在这些县以 201 比 83 获胜。*], size: 7.2pt)
  arrline(445, 922, 445, 940)
  blk(300, 968, 220, [2004 年布什大幅击败克里吗？（超过 16.5 个百分点）], size: 6.4pt)
  arrline(300, 1000, 300, 1025)
  blk(360, 1028, 40, [*是*], size: 6.6pt)
  blk(425, 1028, 120, [*否*  非常共和党], size: 6.4pt)
  arrline(360, 1045, 330, 1045)
  arrline(425, 1045, 455, 1045)
  arrline(330, 1045, 330, 1070)
  arrline(455, 1045, 455, 1070)
  face(300, 1085)
  face(480, 1085)
  blk(270, 1122, 105, [*克林顿在这些县以 48 比 13 获胜。*], size: 7pt)
  blk(460, 1122, 105, [*奥巴马在这些县以 56 比 35 获胜。*], size: 7pt)
  // 脚注与来源
  blk(25, 1100, 190, [注：不含佛罗里达、密歇根州；阿拉斯加、夏威夷、堪萨斯、内布拉斯加、新墨西哥、北达科他及缅因州无县级结果；得克萨斯州县计入两次（初选选民与党团会议参与者）。], size: 5.2pt, al: "left")
  draw.content(P(20, 1205), box(width: 580 * u * 1cm, text(size: 5.4pt, style: "italic")[来源：选举结果来自美联社；人口普查局；Dave Leip 美国总统选举地图集]), anchor: "north-west")
  blk(700, 1198, 70, [阿曼达·考克斯/《纽约时报》], size: 4.6pt, al: "right")
})
