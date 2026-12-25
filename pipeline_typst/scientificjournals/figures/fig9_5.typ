// 图 9.5：征求审稿报告的标准印刷信函（1883，皇家学会助理秘书 Walter White 签发）。
// 整页扫描件重排：印罗马体正文 + 手写体填入的论文题目与签名（手写体用 Brush Script MT 近似）。
// 页面 15 × 20.54 cm，与原图（1418 × 1942）同比例；坐标按原图像素换算（u = 15/1418 cm/px）。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15.0
#let H = 20.54
#let u = W / 1418
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let dx(x) = x * u * 1cm
#let dy(y) = y * u * 1cm
#let serif = ("Times New Roman", "Noto Serif SC")
#let script = ("Brush Script MT", "Lucida Handwriting", "Times New Roman")

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: serif, fill: rgb("#221f1b"), lang: "en")

// 纸张底色与扫描边缘（右侧/底部暗边）
#place(top + left, rect(width: 100%, height: 100%, fill: rgb("#f5f0e1"), stroke: none))
#place(top + left, dx: 1404 * u * 1cm, dy: 0cm, rect(width: 14 * u * 1cm, height: 100%, fill: rgb("#1c1a17"), stroke: none))
#place(top + left, dx: 0cm, dy: 1928 * u * 1cm, rect(width: 100%, height: 14 * u * 1cm, fill: rgb("#1c1a17"), stroke: none))
// 折痕示意（淡线）
#place(top + left, dx: 145 * u * 1cm, dy: 0cm, rect(width: 0.025cm, height: 100%, fill: rgb("#e2dcc9"), stroke: none))

// ---------- 信头（右上，印刷体） ----------
#place(top + left, dx: dx(735), dy: dy(124), text(size: 9.2pt, weight: "bold")[THE ROYAL SOCIETY,])
#place(top + left, dx: dx(812), dy: dy(164), text(size: 8.2pt)[BURLINGTON HOUSE, LONDON, W.])

// ---------- 手写日期 ----------
#place(top + left, dx: dx(750), dy: dy(206), text(font: script, size: 13pt)[February 16. 1883])

// ---------- 正文开头 ----------
#place(top + left, dx: dx(420), dy: dy(405), text(size: 10.8pt)[SIR,])
#place(top + left, dx: dx(565), dy: dy(446), text(size: 10.4pt)[I am directed to send you the accompanying])
#place(top + left, dx: dx(362), dy: dy(495), text(size: 10.4pt)[Paper,—])

// 手写填入的论文题目与作者
#place(top + left, dx: dx(465), dy: dy(524), text(font: script, size: 13pt)[On the Affinities of Thylacoleo])
#place(top + left, dx: dx(660), dy: dy(565), text(font: script, size: 13pt)[by Professor Owen .])

// ---------- 正文（自然换行，内容与原信一致） ----------
#place(top + left, dx: dx(360), dy: dy(602), block(width: 8.75cm, {
  set text(size: 10.4pt)
  set par(leading: 4.6pt, justify: false, first-line-indent: 0pt)
  [and to request that you will favour the COMMITTEE OF PAPERS with your opinion as regards its eligibility for publication in the Philosophical Transactions.]
  v(10pt)
  [Papers which have already appeared in abstract, and which are deemed worthy of publication in full, but are considered to be of a kind better suited for the Proceedings than the Transactions, are occasionally ordered to be printed #emph[in extenso] in the Proceedings. Should this appear to you the most suitable course to follow in the present instance, it is open to you to recommend its adoption.]
  v(10pt)
  [The Committee hope that you will be able to make a sufficient examination of the Paper within a month from the present date; if, however, your engagements prevent, I should feel obliged by an intimation to that effect.]
}))

// ---------- 结尾 ----------
#place(top + left, dx: dx(636), dy: dy(1455), text(size: 10.4pt)[I remain,])
#place(top + left, dx: dx(723), dy: dy(1508), text(size: 10.4pt)[Sir,])
#place(top + left, dx: dx(778), dy: dy(1552), text(size: 10.4pt)[Your obedient Servant,])

// 手写签名（助理秘书）
#place(top + left, dx: dx(665), dy: dy(1585), text(font: script, size: 15pt)[for])
#place(top + left, dx: dx(775), dy: dy(1578), text(font: script, size: 16pt)[G. G. Stokes])
#place(top + left, dx: dx(778), dy: dy(1640), text(font: script, size: 17pt)[Walter White])
#place(top + left, dx: dx(830), dy: dy(1700), text(size: 8.2pt)[assistant Secretary R. S.])

// 收件人手写体（左下）
#place(top + left, dx: dx(215), dy: dy(1725), text(font: script, size: 17pt)[J. W. Hulke, Esq.])
#place(top + left, dx: dx(430), dy: dy(1795), text(font: script, size: 17pt)[F. R. S.])
