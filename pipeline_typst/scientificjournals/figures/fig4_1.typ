// 图 4.1：威廉·内特尔顿关于接种的信（1723 年 11 月 11 日致詹姆斯·朱林）。
// 整页手写档案扫描件重排：手写体用 Brush Script MT 近似，纸张泛黄与书脊装订边示意。
// 页面 15 × 16.43 cm，与原图（1418 × 1553）同比例；坐标按原图像素换算。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15.0
#let H = W * 1553 / 1418
#let u = W / 1418
#let dx(x) = x * u * 1cm
#let dy(y) = y * u * 1cm
#let script = ("Brush Script MT", "Lucida Handwriting", "Times New Roman")

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: script, fill: rgb("#3b2c18"), lang: "en")

// 纸张底色
#place(top + left, rect(width: 100%, height: 100%, fill: rgb("#f0ead7"), stroke: none))
// 右侧书脊装订边（层叠纸页 + 红线）
#place(top + left, dx: dx(1368), dy: 0cm, rect(width: 50 * u * 1cm, height: 100%, fill: rgb("#d9ccb0"), stroke: none))
#place(top + left, dx: dx(1390), dy: 0cm, rect(width: 6 * u * 1cm, height: 100%, fill: rgb("#b5a488"), stroke: none))
#place(top + left, dx: dx(1412), dy: 0cm, rect(width: 3 * u * 1cm, height: 100%, fill: rgb("#9e2f2a"), stroke: none))

// ---------- 页首（被裁切的前页文字） ----------
#place(top + left, dx: dx(15), dy: dy(-2), text(size: 11.5pt)[there who had been inoculated: but he staying in Town longer than he thought of, had lost it])
#place(top + left, dx: dx(35), dy: dy(34), text(size: 11.5pt)[You may please to give D#super[r] Jurin the other half sheet where in is an account of all that])
#place(top + left, dx: dx(22), dy: dy(72), text(size: 13pt, fill: rgb("#2b1d0e"))[The following is a letter from D#super[r] Nettleton to D#super[r] Jurin..])

// 左上手写编号
#place(top + left, dx: dx(35), dy: dy(155), text(size: 19pt)[10])
#place(top + left, dx: dx(100), dy: dy(195), text(size: 14pt)[p r])

// ---------- 日期（右） ----------
#place(top + left, dx: dx(855), dy: dy(207), text(size: 17pt)[Halifax Nov: 14#super[th] 1723])

// ---------- 正文 ----------
#place(top + left, dx: dx(25), dy: dy(405), block(width: 13.85cm, {
  set text(size: 12.6pt)
  set par(leading: 5.2pt, justify: false, first-line-indent: 0pt)
  [There have been some Occurrences here, in the Method of Inoculation, which have been misrepresent’d, of which it is necessary the Publick should have a true & imparciall account. It was altogether a mistake to affirm, that one who had been inoculated a Year ago was lately dead of the Naturall Small Pox: But it is very true that one who had the Small Pox by Inoculation did dye; & also that two others whom we attempted to inoculate, but without Effect, had the Distemper afterwards in the naturall way. The Facts are contained in the following Certificate, which will be attested upon oath by the Party concern’d, whenever it shall be required.]
  v(4pt)
  [We have reason to believe that the Death of the Child here after mentioned, was owing to some other Cause besides the Small Pox; but if to avoid Dispute we yield that Point, it must then be acknowledged, that out of seventy four who had the Small Pox by Inoculation hereabouts, one has dyed; All the rest are at this time alive & in good Health.]
  v(4pt)
  [We have been told by all those who have writt upon the Subject of Inoculation, that it may sometimes fail, & produce nothing at all; in which case, it can be no security against the Distemper than if nothing has been done. Most of those who have been inoculated (who have taken the Infection since) have been as much exposed as these two Children, but we have not yet found, that any who had the Small Pox by this Method, tho’ in the lowest degree, ever has it again in the naturall way. If any such thing should happen I shall not fail to acqhaint you of it. There has nothing occurr’d here (so far as I know) that can possibly be reproach’d to the Disadvantage of the Practice, besides what is contained in the inclosed Papers. I am,]
}))

// ---------- 落款 ----------
#place(top + left, dx: dx(1040), dy: dy(1240), text(size: 14pt)[I am,])
#place(top + left, dx: dx(1120), dy: dy(1305), text(size: 15pt)[S#super[r]])
#place(top + left, dx: dx(850), dy: dy(1375), text(size: 14.5pt)[Your most Obedient])
#place(top + left, dx: dx(955), dy: dy(1440), text(size: 14.5pt)[Humble Serv#super[t]])
#place(top + left, dx: dx(985), dy: dy(1495), text(size: 16pt)[Tho. Nettleton])
// 左下写信地点与日期
#place(top + left, dx: dx(570), dy: dy(1460), text(size: 17pt)[Ealand Nov: 8#super[th] 1723])
