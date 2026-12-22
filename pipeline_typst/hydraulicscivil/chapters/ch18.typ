#import "../template.typ": *
#import "../figures.typ": *

#show math.equation.where(block: true): set text(size: 0.70em)

#part_page("IV", "工程实例", " 魏布林根堰 · 莱茨阿赫抽水蓄能电站 · 汉堡截流管 · 乌彭博恩电站")

#heading(level: 1, outlined: true, bookmarked: true)[第 18 章　魏布林根堰上的力与力矩]

对以内卡河魏布林根堰（由滚轴坝组成）为对象，确定结构须抵消的力与力矩。6 号堰孔宽 12.94 m，图 18.1 为横断面示意。

#fig("18.1")[魏布林根堰 6 号堰孔剖面（来源：WSA Heidelberg）。]\\
为标注相关尺寸查阅了设计图（见图 18.2）。计算各面积形心，转绘到平面图上，并量取各分部面积的力臂。

#fig("18.2")[魏布林根滚轴坝的面积与力臂计算。]

由于宽度恒定，水平力 $F_H$ 易于计算：
$ F_H = integral ρ g h dif A = 1/2 ρ g h^2 b = 1/2 ρ g dot 5.614^2 dot 12.94 = 2.00 times 10^6 "N" $ <eq-18-1>

竖向力通过从基点作竖直线及所得分部面积（三维时为体积）确定。宽 12.94 m 的红色面积（三维为红色体积）产生向下力：
$ F_("down") = ρ g dot 12.94 dot (0.024 + 0.353) = 4.786 times 10^4 "N" $ <eq-18-2>

绿色面积求和，乘宽 12.94 m 得相应体积，产生向上力：
$ F_("up") = ρ g dot 12.94 dot (0.308 + 0.077 + 1.001 + 1.142 + 0.337) = 3.637 times 10^5 "N" $ <eq-18-3>

矢量相加得竖向合力 $F_V = 3.158 times 10^5 "N"$（向上）。各分部竖向力作用线过相应面积形心，可由计算竖向力时已用的分部面积（圆弓形、三角形、梯形）方便确定。

绕支点合力矩的确定更复杂，但主要工作已包含在图 18.2 中。顺时针转动，将所有浮力面积（体积）乘其力臂：
$ M_("cw") = (0.308 dot 0.855 + 0.077 dot 1.515 + 1.001 dot 0.969 + 1.142 dot 0.940 + 0.337 dot 1.192) dot b dot ρ g = 2.825 dot 12.94 dot ρ g = 3.59 times 10^5 "Nm" $ <eq-18-4>

逆时针转动，须计入作用在 $2/3 h$、距支点 0.887 m 的合成水平力，以及荷载面积（体积）乘其力臂：
$ M_("ccw") = 2.00 times 10^6 dot 0.887 + (0.024 dot 0.084 + 0.353 dot 0.417) dot b dot ρ g = 1.77 times 10^6 + 1.894 times 10^4 = 1.79 times 10^6 "Nm" $ <eq-18-5>

由此得逆时针合力矩：
$ M_("ccw,resulting") = M_("ccw") - M_("cw") = 1.79 times 10^6 - 3.59 times 10^5 = 1.43 times 10^6 "Nm" $ <eq-18-6>

注意此处只计算了水压引起的力和力矩，未计自重。

#v(0.4em)
#text(size: 8.8pt, fill: luma(70))[本章依据 Creative Commons Attribution 4.0 International License（#link("http://creativecommons.org/licenses/by/4.0/")[creativecommons.org/licenses/by/4.0/]）授权使用。]
