// 图 1.21 —— 1997 年《布法罗新闻》报纸广告页（招募人类基因组计划志愿者）
// 原图 812×1200，重绘为矢量报纸版面
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 812
#let H = 1200
#let wcm = 9.5
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 报头
  txt(370, 32, "The Buffalo News/Sunday, March 23, 1997", size: 6.5pt, anchor: "west")
  ln((40, 40), (780, 40), stroke: st(ink, 0.6pt))
  // 文章标题
  txt(0, 72, "ure about government abuse, civil disobedience", size: 6.1pt, anchor: "west", weight: "bold")
  // 三栏正文（小字）
  let cols = (
    (0, "decide who is more important,\nent or their children.\nps believe citizens have many\nn power back from their gov-\ncluding not voting, staging\nrotests, withholding personal\nncome-tax forms and vio-\ncence as jurors, even if it\nadicting a judge's instructions.\n— who describes himself as\npreservationist, an \"under-\ncity housing advocate\nstructor — led the fight to\nar Sturgeon Point wild for\ns.\nLapps, Pariato believes gov-\ngone too far in controlling\nle in government aren't evil,\"\nwho will preside at Tuesday's\nst of them are good and sin-"),
    (262, "cere people. But the very nature of gov-\nernment creates a mind set that inspires\nthem to increase their authority, always at\nthe expense of the people.\n\"Truly, government has forgotten that\nit's a servant of the people,\" Pariato add-\ned. \"It's acting more like it's the master.\"\nLapps and Pariato share an abiding\nfaith in non-violent civil disobedience.\n\"We insist on being respectful in our\nmeans of resistance,\" Barbara Lyn Lapp\nsaid. \"But if we claim to care about our\nneighbors, we must protest government in-\njustice.\"\nNon-violence has to be the watchword,\nPariato said, calling civil disobedience the\nantithesis of the violent militia movement.\nSuch non-violence can serve as an anti-\ndote to government oppression, he added.\n\"If a law is unjust or you're given an\norder without moral or legal authority,"),
    (528, "you should refuse it,\" Pariato said. \"And,\nif needed, you have to be brave enough\nto accept the consequences.\"\nRachel Lapp says she believes govern-\nment can be good, when it controls the\naggressors in society. Instead, it too often\ncomes down on the side of the aggressors,\nwho enforce child-protection laws, com-\npulsory education, disclosure rules on tax\nforms and seat belt laws.\n\"We want people to see the correlation\nbetween what happened to us and what\ncan happen to anyone when government\ngets out of hand,\" Rachel Lapp said.\nThe Lapps and Pariato will be joined\nby Samuel Radford III, a critic of public\neducation who was arrested and pleaded\nguilty to reduced charges following a 1993\ndisturbance at the City Campus of Erie\nCommunity College."),
  )
  for (x, t) in cols {
    txt(x, 118, t, size: 4.1pt, anchor: "north-west")
  }
  // 左栏广告：Easter Egg Hunt
  rect(6, 520, 268, 1085, stroke: st(ink, 0.8pt))
  txt(46, 565, "er Egg Hunt", size: 7.1pt, anchor: "west", weight: "bold")
  txt(20, 620, "UM", size: 8.1pt, anchor: "west", weight: "bold")
  txt(18, 690, "rch 29", size: 6pt, anchor: "west", weight: "bold")
  txt(40, 712, "p.m.", size: 6pt, anchor: "west", weight: "bold")
  txt(6, 745, "derwater", size: 6pt, anchor: "west")
  txt(24, 764, "idden", size: 6pt, anchor: "west")
  txt(6, 786, "'m's", size: 6pt, anchor: "west")
  txt(18, 820, "s To", size: 6pt, anchor: "west")
  // 鱼卡通
  let fish = rgb("#e8e8e8")
  curve(((80, 840), (130, 790), (200, 795), (240, 845), (210, 900), (140, 905), (80, 880)), fill: fish, stroke: st(ink, 1.2pt), close: true)
  circle(160, 840, 10, fill: white, stroke: st(ink, 1pt))
  circle(163, 840, 4, fill: ink)
  pl(((100, 865), (125, 860), (120, 875)), stroke: st(ink, 1pt), close: true, fill: white)
  txt(70, 780, "Hippity\nHoppity", size: 4.5pt)
  // 赞助商文字
  txt(150, 935, "Sponsored by", size: 6pt, anchor: "west", weight: "bold")
  txt(160, 955, "TOPS", size: 6pt, anchor: "west", weight: "bold")
  txt(160, 972, "WALMART", size: 6pt, anchor: "west", weight: "bold")
  txt(160, 990, "NIAGARA", size: 6pt, anchor: "west", weight: "bold")
  txt(160, 1006, "CANDY", size: 6pt, anchor: "west", weight: "bold")
  txt(150, 1022, "George & Co.", size: 6pt, anchor: "west")
  txt(20, 1045, "Niagara Falls, NY 14301", size: 6pt, anchor: "west")
  txt(20, 1068, "285-3575", size: 6pt, anchor: "west", weight: "bold")
  // 右栏广告：WANTED
  rect(300, 555, 790, 1085, stroke: st(ink, 0.8pt))
  txt(545, 600, "WANTED", size: 8.6pt, weight: "bold")
  txt(545, 635, "20 Volunteers", size: 6pt, weight: "bold")
  txt(545, 655, "to participate in the", size: 6.5pt)
  txt(545, 678, "Human Genome Project", size: 6pt, weight: "bold")
  txt(545, 696, "a very large international scientific research effort.", size: 6.5pt)
  let body = "The goal is to decode the human hereditary information (human blueprint) that deter-\nmines all individual traits inherited from parents. The outcome of the project will\nhave tremendous impact on future progress of medical science and lead to improved\ndiagnosis and treatment of hereditary diseases.\nVolunteers will receive information about the project from the Clinical Genetics\nService at Roswell Park, and sign a consent form before participating.\nNo personal information will be maintained or transferred.\nVolunteers will provide a one-time donation of a small blood specimen. A small\nmonetary reimbursement will be provided to the participants for their time and effort.\nIndividuals must be at least 18 years of age.\nPersons who have undergone chemotherapy are not eligible.\nFor more information please contact the\nClinical Genetics Service\n845-5720 (9:00 am - 3:00 pm)\nMarch 24 - 26, 1997"
  txt(335, 730, body, size: 5.4pt, anchor: "north-west")
  txt(545, 1030, "ROSWELL\nPARK", size: 6pt, weight: "bold")
  txt(545, 1062, "CANCER INSTITUTE", size: 5pt)
  // 底部小框
  rect(110, 1110, 495, 1135, fill: white, stroke: st(ink, 1pt))
  txt(125, 1122, "Home Equity Line of Credit", size: 6pt, anchor: "west", weight: "bold")
  txt(180, 1170, "a", size: 8.1pt, anchor: "west", weight: "bold")
})
