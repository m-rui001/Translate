#show "…": it => text(font: "Noto Serif SC", it)
// 机器人操作 —— 中文 Typst 书稿主文件
// Russ Tedrake, Robotic Manipulation: Perception, Planning, and Control
// 译：坟头草译
#import "template.typ": *

#show: book-style

#set document(title: "机器人操作：感知、规划与控制", author: "Russ Tedrake")

#include "frontmatter.typ"

#include "ch01.typ"
#include "ch02.typ"
#include "ch03.typ"
#include "ch04.typ"
#include "ch05.typ"
#include "ch06.typ"
#include "ch07.typ"
#include "ch08.typ"
#include "ch09.typ"
#include "ch10.typ"
#include "ch11.typ"
#include "ch12.typ"
#include "appA.typ"
#include "appB.typ"
#include "appC.typ"
#include "appD.typ"
#include "appE.typ"

#include "refs.typ"
