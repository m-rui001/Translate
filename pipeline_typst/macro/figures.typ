// 全书插图。关键示意图用 CeTZ 重绘，其余使用原书插图（裁切）并配中文图题。
#import "@preview/cetz:0.3.4": canvas, draw
#import "cetz_figures.typ": *

// 图题的编号由 template.typ 的 fig() 自动加上，这里只放图本身。
#let fig-body(num) = {
  if num == "2.1" { image("/figures/fig2_1.svg", width: 92%) }
  else if num == "2.2" { image("/figures/fig2_2.svg", width: 92%) }
  else if num == "2.3" { image("/figures/fig2_3.svg", width: 92%) }
  else if num == "2.4" { fig-2-4() }
  else if num == "2.5" { image("/figures/fig2_5.svg", width: 80%) }
  else if num == "2.6" { fig-2-6() }
  else if num == "2.7" { image("/figures/fig2_7.svg", width: 86%) }
  else if num == "3.1" { fig-3-1() }
  else if num == "3.2" { fig-3-2() }
  else if num == "3.3" { fig-3-3() }
  else if num == "3.4" { image("/figures/fig3_4.png", width: 94%) }
  else if num == "3.5" { fig-3-5() }
  else if num == "3.6" { image("/figures/fig3_6.svg", width: 82%) }
  else if num == "3.7" { fig-3-7() }
  else if num == "3.8" { image("/figures/fig3_8.svg", width: 82%) }
  else if num == "5.1" { image("/figures/fig5_1.svg", width: 82%) }
  else if num == "5.2" { image("/figures/fig5_2.svg", width: 82%) }
  else if num == "5.3" { image("/figures/fig5_3.svg", width: 82%) }
  else if num == "5.4" { image("/figures/fig5_4.svg", width: 92%) }
  else if num == "5.5" { image("/figures/fig5_5.svg", width: 82%) }
  else if num == "6.1" { image("/figures/fig6_1.svg", width: 90%) }
  else if num == "7.1" { image("/figures/fig7_1.svg", width: 84%) }
  else if num == "7.2" { image("/figures/fig7_2.svg", width: 86%) }
  else if num == "7.3" { image("/figures/fig7_3.svg", width: 86%) }
  else if num == "7.4" { image("/figures/fig7_4.svg", width: 86%) }
  else if num == "7.5" { image("/figures/fig7_5.svg", width: 86%) }
  else if num == "7.6" { image("/figures/fig7_6.svg", width: 86%) }
  else if num == "7.7" { image("/figures/fig7_7.svg", width: 86%) }
  else if num == "8.1" { fig-8-1() }
  else if num == "8.2" { image("/figures/fig8_2.svg", width: 82%) }
  else if num == "8.3" { image("/figures/fig8_3.svg", width: 82%) }
  else if num == "8.4" { image("/figures/fig8_4.svg", width: 82%) }
  else if num == "8.5" { image("/figures/fig8_5.svg", width: 86%) }
  else if num == "8.6" { image("/figures/fig8_6.svg", width: 86%) }
  else if num == "8.7" { image("/figures/fig8_7.svg", width: 86%) }
  else if num == "9.1" { image("/figures/fig9_1.svg", width: 82%) }
  else if num == "10.1" { image("/figures/fig10_1.svg", width: 90%) }
  else if num == "10.2" { image("/figures/fig10_2.svg", width: 90%) }
  else if num == "10.3" { image("/figures/fig10_3.svg", width: 96%) }
  else if num == "10.4" { image("/figures/fig10_4.svg", width: 90%) }
  else if num == "10.5" { image("/figures/fig10_5.svg", width: 88%) }
  else if num == "11.1" { image("/figures/fig11_1.svg", width: 82%) }
  else if num == "11.2" { image("/figures/fig11_2.svg", width: 82%) }
  else if num == "11.3" { image("/figures/fig11_3.svg", width: 82%) }
  else if num == "12.1" { image("/figures/fig12_1.svg", width: 82%) }
  else if num == "12.2" { image("/figures/fig12_2.svg", width: 90%) }
  else if num == "13.1" { image("/figures/fig13_1.svg", width: 82%) }
  else if num == "13.2" { image("/figures/fig13_2.svg", width: 82%) }
  else if num == "13.3" { image("/figures/fig13_3.svg", width: 82%) }
  else if num == "13.4" { image("/figures/fig13_4.svg", width: 82%) }
  else if num == "14.1" { image("/figures/fig14_1.svg", width: 82%) }
  else if num == "14.2" { image("/figures/fig14_2.svg", width: 90%) }
  else if num == "14.3" { image("/figures/fig14_3.svg", width: 90%) }
  else if num == "14.4" { image("/figures/fig14_4.svg", width: 90%) }
  else if num == "14.5" { image("/figures/fig14_5.svg", width: 92%) }
  else if num == "15.1" { image("/figures/fig15_1.svg", width: 80%) }
  else if num == "15.2" { fig-15-2() }
  else if num == "15.3" { image("/figures/fig15_3.svg", width: 80%) }
  else if num == "15.4" { fig-15-4() }
  else if num == "15.5" { image("/figures/fig15_5.svg", width: 84%) }
  else if num == "15.6" { image("/figures/fig15_6.svg", width: 80%) }
  else if num == "15.7" { image("/figures/fig15_7.svg", width: 80%) }
  else if num == "15.8" { image("/figures/fig15_8.svg", width: 80%) }
  else if num == "16.1" { image("/figures/fig16_1.svg", width: 82%) }
  else if num == "16.2" { fig-16-2() }
  else if num == "16.3" { image("/figures/fig16_3.svg", width: 82%) }
  else if num == "16.4" { image("/figures/fig16_4.svg", width: 82%) }
  else if num == "17.1" { image("/figures/fig17_1.svg", width: 82%) }
  else if num == "17.2" { image("/figures/fig17_2.svg", width: 82%) }
  else if num == "17.3" { image("/figures/fig17_3.svg", width: 88%) }
  else if num == "18.1" { image("/figures/fig18_1.svg", width: 86%) }
  else if num == "19.1" { fig-19-1() }
  else if num == "19.2" { image("/figures/fig19_2.svg", width: 82%) }
  else if num == "19.3" { image("/figures/fig19_3.svg", width: 82%) }
  else if num == "19.4" { image("/figures/fig19_4.svg", width: 82%) }
  else if num == "19.5" { image("/figures/fig19_5.svg", width: 82%) }
  else if num == "19.6" { image("/figures/fig19_6.svg", width: 92%) }
  else if num == "19.7" { image("/figures/fig19_7.svg", width: 92%) }
  else if num == "20.1" { image("/figures/fig20_1.svg", width: 92%) }
  else if num == "21.1" { fig-21-1() }
  else if num == "21.2" { image("/figures/fig21_2.svg", width: 90%) }
  else if num == "21.3" { image("/figures/fig21_3.svg", width: 90%) }
  else if num == "21.4" { image("/figures/fig21_4.svg", width: 84%) }
  else if num == "21.5" { image("/figures/fig21_5.svg", width: 84%) }
  else if num == "21.6" { image("/figures/fig21_6.svg", width: 84%) }
  else if num == "21.7" { image("/figures/fig21_7.svg", width: 84%) }
  else if num == "21.8" { image("/figures/fig21_8.svg", width: 84%) }
  else if num == "22.1" { image("/figures/fig22_1.svg", width: 84%) }
  else if num == "22.2" { image("/figures/fig22_2.svg", width: 82%) }
  else if num == "22.3" { image("/figures/fig22_3.svg", width: 88%) }
  else if num == "22.4" { fig-22-4() }
  else { rect(width: 6cm, height: 3cm, stroke: 0.5pt)[图 #num] }
}
