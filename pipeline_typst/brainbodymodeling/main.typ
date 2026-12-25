#show "…": it => text(font: "Noto Serif SC", it)
// ============================================================
//  《大脑与人体建模 2020：计算人体模型》中文译本
//  编译：typst compile main.typ
// ============================================================
#import "template.typ": *

#set document(
  title: "大脑与人体建模 2020：计算人体模型",
  author: ("Sergey N. Makarov", "Gregory M. Noetscher", "Aapo Nummenmaa", "坟头草"),
)

#show: book

#cover-page()
#imprint-page()

// ---------------- 前置部分（罗马页码） ----------------
#set page(numbering: "i", header: none)
#counter(page).update(1)
#pagebreak()
#include "chapters/00_front.typ"
#toc-page()

// ---------------- 正文（阿拉伯页码，从 1 开始） ----------------
#set page(numbering: "1")
#counter(page).update(0)

#partpage(part: "第一部分", title: "肿瘤治疗电场", en: "Part I: Tumor-Treating Fields", items: (
  [第 1 章　EMBC 2019 上的肿瘤治疗电场：构建 TTFields 剂量测定与治疗计划框架的路线图],
  [第 2 章　肿瘤治疗电场如何发挥作用？],
  [第 3 章　肿瘤治疗电场的热效应研究：胶质母细胞瘤治疗],
  [第 4 章　利用颅骨重塑手术、手术规划与有限元方法改进肿瘤治疗电场],
))
#include "chapters/ch01.typ"
#include "chapters/ch02.typ"
#include "chapters/ch03.typ"
#include "chapters/ch04.typ"

#partpage(part: "第二部分", title: "无创神经刺激——脑", en: "Part II: Non-invasive Neurostimulation – Brain", items: (
  [第 5 章　用于经颅直流电刺激电场分析的分区计算脑模型],
  [第 6 章　结合纤维束成像分析的脑刺激计算模型],
  [第 7 章　tCS/tES 多电极配置的个体化：方法与优势],
))
#include "chapters/ch05.typ"
#include "chapters/ch06.typ"
#include "chapters/ch07.typ"

#partpage(part: "第三部分", title: "无创神经刺激——脊髓与外周神经系统", en: "Part III: Non-invasive Neurostimulation – Spinal Cord and Peripheral Nervous System", items: (
  [第 8 章　脊髓无创电刺激与磁刺激的建模研究],
  [第 9 章　一种微型超聚焦磁刺激器及其在外周神经系统中的初步应用],
))
#include "chapters/ch08.typ"
#include "chapters/ch09.typ"

#partpage(part: "第四部分", title: "神经生理记录建模", en: "Part IV: Modeling of Neurophysiological Recordings", items: (
  [第 10 章　结合人脑活动的无创电磁与血流动力学测量],
  [第 11 章　紧密排列的锥体新皮质神经元紧凑簇的 EEG/MEG 响应多尺度建模],
))
#include "chapters/ch10.typ"
#include "chapters/ch11.typ"

#partpage(part: "第五部分", title: "神经回路与连接组", en: "Part V: Neural Circuits. Connectome", items: (
  [第 12 章　神经回路中的鲁棒性],
  [第 13 章　计算建模的启示：视网膜神经节细胞的选择性刺激],
  [第 14 章　小尺度与大尺度神经回路连接组模型的功能需求],
))
#include "chapters/ch12.typ"
#include "chapters/ch13.typ"
#include "chapters/ch14.typ"

#partpage(part: "第六部分", title: "高频与射频建模", en: "Part VI: High-Frequency and Radiofrequency Modeling", items: (
  [第 15 章　用 k-means 聚类方法简化数值人体模型],
  [第 16 章　使用解剖学人体模型进行 3T MRI 系统的 FEM SAR 仿真],
  [第 17 章　MRI 中植入式医疗器械的射频诱发非预期刺激],
  [第 18 章　估算射频线圈附近组织中的电场与 SAR],
  [第 19 章　CAD 兼容的 VHP 男性计算体模],
))
#include "chapters/ch15.typ"
#include "chapters/ch16.typ"
#include "chapters/ch17.typ"
#include "chapters/ch18.typ"
#include "chapters/ch19.typ"

#partpage(part: "第七部分", title: "相关建模专题", en: "Part VII: Relevant Modeling Topics", items: (
  [第 20 章　面向脑刺激 BEM-FMM 建模的通用头部模型预处理],
  [第 21 章　利用人体头部拓扑分析通用快速多极子方法（FMM）的性能],
  [第 22 章　导电液体中外加电场下非导电椭球（长球）所产生电场响应的解析解],
  [第 23 章　复杂细胞拓扑稳态电流建模的边界元快速多极子方法示例],
  [更正与说明],
  [索引],
))
#include "chapters/ch20.typ"
#include "chapters/ch21.typ"
#include "chapters/ch22.typ"
#include "chapters/ch23.typ"
#include "chapters/ch24_corr.typ"
#include "chapters/ch25_index.typ"
