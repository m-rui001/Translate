// 图 9.1：皇家学会乔治·加布里埃尔·斯托克斯当选证书（1851）。
// 整页扫描件重排：印刷表格 + 手写填入内容与推荐人签名（手写体用 Brush Script MT 近似）。
// 页面 15 × 23.46 cm，与原图（1328 × 2077）同比例；坐标按原图像素换算。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15.0
#let H = W * 2077 / 1328
#let u = W / 1328
#let dx(x) = x * u * 1cm
#let dy(y) = y * u * 1cm
#let serif = ("Times New Roman", "Noto Serif SC")
#let script = ("Brush Script MT", "Lucida Handwriting", "Times New Roman")

// 印刷小字
#let pt(y, x, s, size: 10.4pt, weight: "regular") = place(top + left, dx: dx(x), dy: dy(y), text(font: serif, size: size * 0.82, weight: weight)[#s])
// 手写体
#let hw(y, x, s, size: 17pt) = place(top + left, dx: dx(x), dy: dy(y), text(font: script, size: size * 0.85)[#s])
// 横线
#let rule(x0, x1, y, th: 0.6pt) = place(top + left, dx: dx(x0), dy: dy(y), rect(width: (x1 - x0) * u * 1cm, height: 0pt, stroke: (paint: rgb("#3a352c"), thickness: th)))

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: serif, fill: rgb("#23201b"), lang: "en")

// 扫描黑边 + 泛黄证书纸
#place(top + left, rect(width: 100%, height: 100%, fill: rgb("#0e0d0b"), stroke: none))
#place(top + left, dx: dx(22), dy: dy(14), rect(width: 1288 * u * 1cm, height: 2046 * u * 1cm, fill: rgb("#f1ebd8"), stroke: none))
// 纸张折痕（淡）
#place(top + left, dx: dx(640), dy: dy(14), rect(width: 0.02cm, height: 2046 * u * 1cm, fill: rgb("#e6dfc9"), stroke: none))
#place(top + left, dx: dx(22), dy: dy(990), rect(width: 1288 * u * 1cm, height: 0.02cm, fill: rgb("#e6dfc9"), stroke: none))

// 页角手写编号
#hw(40, 110, [279], size: 22pt)
#hw(34, 1150, [1851/13], size: 12pt)

// 标题
#place(top + left, dx: dx(400), dy: dy(80), text(size: 13pt, weight: "bold")[Certificate of a Candidate for Election.]))
#place(top + left, dx: dx(340), dy: dy(126), text(size: 7.6pt)[(N.B. Directions for filling up Certificates are given on the other side of this leaf.)])

// ---------- 候选人信息 ----------
#pt(215, 190, [(Name)], size: 8.6pt)
#rule(255, 1150, 236)
#hw(190, 365, [George Gabriel Stokes Esq#super[re] M.A.], size: 19pt)

#pt(288, 180, [(Title or Designation)], size: 8.6pt)
#rule(260, 1150, 313)
#hw(258, 455, [Fellow of Pembroke College Cambridge, and], size: 15pt)
#hw(288, 420, [Lucasian Professor of Mathematics in the University of Cambridge], size: 14pt)

#pt(358, 185, [(Profession or Trade \*)], size: 8.6pt)
#rule(375, 1140, 385)
#hw(348, 430, [None], size: 19pt)

#pt(432, 175, [(Usual place of Residence)], size: 8.6pt)
#rule(405, 1135, 462)
#hw(424, 460, [Pembroke College Cambridge], size: 19pt)

// ---------- 资格说明 ----------
// 左侧竖排“Qualifications as being”
#place(top + left, dx: dx(133), dy: dy(490), rotate(-90deg, reflow: true, text(font: serif, size: 10.6pt)[Qualifications as being]))
// 大括号（示意）
#place(top + left, dx: dx(172), dy: dy(475), rect(width: 0pt, height: 300 * u * 1cm, stroke: (paint: rgb("#3a352c"), thickness: 1.0pt)))
#place(top + left, dx: dx(182), dy: dy(475), rect(width: 0pt, height: 300 * u * 1cm, stroke: (paint: rgb("#3a352c"), thickness: 1.0pt)))

#pt(496, 195, [The Discoverer of], size: 10pt)
#rule(345, 1130, 512)
#pt(556, 195, [The Author of], size: 10pt)
#rule(340, 1130, 585)
#hw(535, 330, [a Paper on the Theory of certain Bands seen in the Spectrum, published], size: 15pt)
#hw(568, 350, [in the Transaction of the Royal Society], size: 15pt)
#pt(633, 195, [The Inventor or Improver of], size: 10pt)
#rule(435, 1130, 633)
#pt(698, 195, [Distinguished for his acquaintance with the science of], size: 10pt)
#rule(620, 1130, 712)

#pt(772, 190, [Eminent as a], size: 10pt)
#hw(782, 300, [Mathematician, having communicated to the Cambridge Philosophical Transactions, and], size: 10pt)
#hw(806, 285, [to the Cambridge & Dublin Mathematical Journal various papers, too numerous to specify], size: 10pt)
#hw(830, 295, [in detail, on questions in Hydrodynamics, Physical optics, Physical Astronomy, Mechanics,], size: 10pt)
#hw(851, 300, [and Pure Mathematics, \* being the author of a Report on Hydrodynamics and of], size: 16pt)
#hw(878, 295, [other communications published in the Reports of the British Association.], size: 10pt)

// 印刷推荐语 + 手写日期
#pt(918, 215, [being desirous of admission into the ROYAL SOCIETY OF LONDON, we, the undersigned], size: 10pt)
#pt(958, 205, [propose and recommend him as deserving that honour, and as likely to become a useful and], size: 10pt)
#pt(998, 205, [valuable Member.   Dated this], size: 10pt)
#hw(1000, 512, [24th], size: 14pt)
#pt(998, 560, [day of], size: 10pt)
#hw(990, 665, [December], size: 19pt)
#pt(996, 875, [1850], size: 10pt)

// ---------- 推荐人栏 ----------
#pt(1068, 265, [From General Knowledge.], size: 9.6pt, weight: "bold")
#pt(1068, 790, [From Personal Knowledge.], size: 9.6pt, weight: "bold")
#place(top + left, dx: dx(645), dy: dy(1060), rect(width: 0pt, height: 620 * u * 1cm, stroke: (paint: rgb("#3a352c"), thickness: 0.8pt)))

// 右栏签名（按原图自上而下；个别潦草签名按可见字形转写）
#hw(1112, 670, [Robert Willis. M.A. F.R.S. Jacksonian], size: 16pt)
#hw(1148, 830, [Professor, Cambridge], size: 15pt)
#hw(1188, 680, [W. H. Hopkins.  F.R.S. & M.A.], size: 15pt)
#hw(1238, 700, [W. Whewell], size: 16pt)
#hw(1225, 1020, [Baden Powell], size: 16pt)
#hw(1292, 710, [G. Peacock], size: 15pt)
#hw(1328, 690, [Wm Clark], size: 15pt)
#hw(1368, 710, [J. Hymers], size: 15pt)
#hw(1408, 705, [A. Sedgwick], size: 16pt)
#hw(1448, 705, [J. B. Adams], size: 15pt)
#hw(1548, 715, [John Bishop], size: 16pt)
#hw(1588, 700, [W. H.], size: 18pt)
#hw(1636, 700, [Fred Braoke], size: 17pt)
#hw(1680, 705, [C. Wheatstone.], size: 15pt)
// 左栏“当选”批注
#hw(1432, 360, [Elected], size: 17pt)
#hw(1478, 480, [C. R. W.], size: 17pt)
// 右下角负责人签名
#hw(1772, 880, [S. H. L.], size: 19pt)

// ---------- 底部记录 ----------
#pt(1824, 145, [Read to the Society on the], size: 10pt)
#hw(1812, 430, [16th], size: 15pt)
#pt(1824, 490, [day of], size: 10pt)
#hw(1812, 560, [January], size: 17pt)
#pt(1824, 720, [1851], size: 10pt)
#pt(1866, 145, [To be Balloted for on the], size: 10pt)
#hw(1854, 380, [5th], size: 15pt)
#pt(1866, 440, [day of], size: 10pt)
#hw(1854, 500, [June], size: 17pt)
#pt(1866, 610, [1851], size: 10pt)

// 脚注
#pt(1942, 315, [\* If of no Profession or Trade, this should be stated by filling up the Blank with the word #emph[None].], size: 8.4pt)
// 页码
#place(top + left, dx: dx(1245), dy: dy(2022), text(size: 8.6pt)[279])
