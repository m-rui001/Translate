#import "../template.typ": *
#import "../figures.typ": *

#chead(6)[抽象语法树]

#sec("6.1")[概述]

*抽象语法树*（abstract syntax tree，AST）是一种重要的内部数据结构，它表示程序的主要结构，是程序语义分析的起点。它之所以“抽象”，是因为这种结构省略了解析的特定细节：AST 并不关心一门语言采用的是前缀、后缀还是中缀表达式。（事实上，我们这里描述的 AST 可以用来表示大多数过程式语言。）

对于我们的项目编译器，我们将用五个 C 结构来定义 AST，分别表示声明、语句、表达式、类型和参数。你在学习编程时肯定遇到过这些术语，但在实践中它们并不总是被精确地使用。本章将帮助你把这些概念梳理得非常清楚：

#bullets(
  [*声明*（declaration）陈述一个符号的名称、类型和值，以便它能在程序中使用。符号包括常量、变量和函数等。],
  [*语句*（statement）表示要执行的一个动作，它会改变程序的状态。例子包括循环、条件语句和函数返回。],
  [*表达式*（expression）是值与运算的组合，它按照特定规则求值，并产生一个值，例如整数、浮点数或字符串。在某些编程语言中，表达式还可能产生改变程序状态的副作用。],
)

对于 AST 中的每一种元素，我们都会给出一个代码示例以及它是如何构造的。由于这些结构中的每一个都可能含有指向其他所有类型的指针，因此有必要先预览所有类型，然后再看它们如何协同工作。

一旦你理解了 AST 的所有元素，我们将通过演示如何利用 Bison 解析器生成器自动创建整个结构来结束本章。

#sec("6.2")[声明]

一个完整的 B-Minor 程序是一连串声明。每条声明都陈述一个变量或函数的存在。变量声明可以有选择地给出初始值；如果没有给出，就赋予默认值零。函数声明可以有选择地给出函数的代码体；如果没有给出函数体，那么这条声明就作为在别处定义的函数的原型。

例如，下面都是合法的声明：

#raw("b: boolean;\ns: string = \"hello\";\nf: function integer ( x: integer ) = { return x*x; }", block: true)

声明用 `decl` 结构表示，它给出名称、类型、值（如果是表达式）、代码（如果是函数），以及指向程序中下一条声明的指针：

#raw("struct decl {\n  char *name;\n  struct type *type;\n  struct expr *value;\n  struct stmt *code;\n  struct decl *next;\n};", block: true)

因为我们将创建大量这样的结构，所以需要一个工厂函数来分配结构并初始化其字段，像这样：

#raw("struct decl * decl_create( char *name,\n                          struct type *type,\n                          struct expr *value,\n                          struct stmt *code,\n                          struct decl *next )\n{\n  struct decl *d = malloc(sizeof(*d));\n  d->name = name;\n  d->type = type;\n  d->value = value;\n  d->code = code;\n  d->next = next;\n  return d;\n}", block: true)

（你还需要为语句、表达式等写出类似的代码，但我们在这里不再重复。）

上一页的三条声明可以用图形表示成一个链表，像这样：

#diagram(fig6_decl())

注意，其中一些字段什么也不指向：它们由空指针表示，为了清晰起见我们省略了。此外，我们的图还不完整，必须进一步展开：表示类型、表达式和语句的项本身也都是复杂结构，需要加以描述。

#sec("6.3")[语句]

函数体由一连串语句组成。语句表示程序按指定顺序采取某个特定动作，例如计算一个值、执行一次循环，或在两个分支之间做选择。语句也可以是局部变量的声明。下面是 `stmt` 结构：

#raw("struct stmt {\n  stmt_t kind;\n  struct decl *decl;\n  struct expr *init_expr;\n  struct expr *expr;\n  struct expr *next_expr;\n  struct stmt *body;\n  struct stmt *else_body;\n  struct stmt *next;\n};\n\ntypedef enum {\n  STMT_DECL,\n  STMT_EXPR,\n  STMT_IF_ELSE,\n  STMT_FOR,\n  STMT_PRINT,\n  STMT_RETURN,\n  STMT_BLOCK\n} stmt_t;", block: true)

`kind` 字段指明它是什么类型的语句：

#bullets(
  [`STMT_DECL` 表示一个（局部）声明，`decl` 字段将指向它。],
  [`STMT_EXPR` 表示一个表达式语句，`expr` 字段将指向它。],
  [`STMT_IF_ELSE` 表示一个 if-else 表达式：`expr` 字段指向控制表达式，`body` 字段指向条件为真时执行的语句，`else_body` 字段指向条件为假时执行的语句。],
  [`STMT_FOR` 表示一个 for 循环：`init_expr`、`expr` 和 `next_expr` 是循环头中的三个表达式，`body` 指向循环中的语句。],
  [`STMT_PRINT` 表示一条 print 语句，`expr` 指向要打印的表达式。],
  [`STMT_RETURN` 表示一条 return 语句，`expr` 指向要返回的表达式。],
  [`STMT_BLOCK` 表示花括号中的一个语句块，`body` 指向其中的语句。],
)

和声明一样，我们需要一个函数 `stmt_create` 来创建并返回语句结构：

#raw("struct stmt * stmt_create( stmt_t kind,\n    struct decl *decl, struct expr *init_expr,\n    struct expr *expr, struct expr *next_expr,\n    struct stmt *body, struct stmt *else_body,\n    struct stmt *next );", block: true)

这个结构有很多字段，但每个字段都有其用途，并在需要时用于特定种类的语句。例如，if-else 语句只使用 `expr`、`body` 和 `else_body` 字段，其余字段留空：

#raw("if( x<y ) print x; else print y;", block: true)

#diagram(fig6_stmt_if())

for 循环用三个 `expr` 字段表示循环控制的三个部分，用 `body` 字段表示被执行的代码：

#raw("for(i=0;i<10;i++) print i;", block: true)

#diagram(fig6_stmt_for())

#sec("6.4")[表达式]

表达式的实现方式与第 5 章所示的简单表达式 AST 很相似。区别在于，我们需要多得多的二元类型：语言中的每一种运算符各对应一种，包括算术、逻辑、比较、赋值等运算；我们还需要为每一种叶子值（包括变量名、常量值等）各准备一种类型。对于 `EXPR_NAME` 会设置 `name` 字段，对于 `EXPR_INTEGER_LITERAL` 会设置整数值字段，如此等等。你在扩展编译器时可能需要向这个结构添加值和类型。

#raw("struct expr {\n  expr_t kind;\n  struct expr *left;\n  struct expr *right;\n  const char *name;\n  int integer_value;\n  const char *string_literal;\n};\n\ntypedef enum {\n  EXPR_ADD,\n  EXPR_SUB,\n  EXPR_MUL,\n  EXPR_DIV,\n  ...\n  EXPR_NAME,\n  EXPR_INTEGER_LITERAL,\n  EXPR_STRING_LITERAL\n} expr_t;", block: true)

和以前一样，应当为二元运算符创建一个工厂：

#raw("struct expr * expr_create( expr_t kind,\n                           struct expr *L,\n                           struct expr *R );", block: true)

然后为每一种叶子类型各创建一个工厂：

#raw("struct expr * expr_create_name( const char *name );\nstruct expr * expr_create_integer_literal( int i );\nstruct expr * expr_create_boolean_literal( int b );\nstruct expr * expr_create_char_literal( char c );\nstruct expr * expr_create_string_literal( const char *str );", block: true)

注意，你可以把整数、布尔值和字符字面量的值都存放在 `integer_value` 字段中。

有几种情况值得特别说明。像逻辑非这样的一元运算符，通常把唯一的参数放在左指针中：

#diagram(fig6_expr_not())

函数调用通过创建一个 `EXPR_CALL` 节点来构造：左侧是函数名，右侧是 `EXPR_ARG` 节点构成的一棵不平衡的树。这看起来有点别扭，但它使我们能用一棵树表达一个链表，并将在代码生成时简化栈上函数调用参数的处理。

#diagram(fig6_expr_call())

数组下标被当作二元运算符处理：数组名放在 `EXPR_SUBSCRIPT` 运算符的左侧，右侧是一个整数表达式：

#diagram(fig6_expr_subscript())

#sec("6.5")[类型]

`type` 结构编码声明中提到的每个变量和函数的类型。像 `integer` 和 `boolean` 这样的基本类型，只需适当地设置 `kind` 字段并把其余字段留空即可表示。像数组和函数这样的复合类型，则通过把多个 `type` 结构连接起来构成。

#raw("typedef enum {\n  TYPE_VOID,\n  TYPE_BOOLEAN,\n  TYPE_CHARACTER,\n  TYPE_INTEGER,\n  TYPE_STRING,\n  TYPE_ARRAY,\n  TYPE_FUNCTION\n} type_t;\n\nstruct type {\n  type_t kind;\n  struct type *subtype;\n  struct param_list *params;\n};\n\nstruct param_list {\n  char *name;\n  struct type *type;\n  struct param_list *next;\n};", block: true)

例如，要表示 `boolean` 或 `integer` 这样的基本类型，只需创建一个独立的 `type` 结构，适当地设置 `kind`，其余字段为空：

#diagram(fig6_types())

要表示像整数数组这样的复合类型，我们把 `kind` 设为 `TYPE_ARRAY`，并让 `subtype` 指向一个 `TYPE_INTEGER`：

#diagram(fig6_array2())

这些结构可以任意深度地链接，因此要表示“整数数组的数组”：

#raw("array [] array [] integer", block: true)

（如上图所示，由两层 `TYPE_ARRAY` 指向一个 `TYPE_INTEGER` 即可。）

要表示函数的类型，我们用 `subtype` 表示函数的返回类型，再连接一个 `param_list` 节点的链表，描述函数每个参数的名称和类型。例如，下面是一个接受两个参数并返回整数的函数的类型：

#raw("function integer (s:string, c:char)", block: true)

#diagram(fig6_functype())

注意，这里的 `type` 结构让我们能够表达一些复杂而强大的高阶编程概念。只要代入复杂的类型，你就可以描述一个包含十个函数的数组，每个函数都返回整数：

#raw("a: array [10] function integer ( x: integer );", block: true)

那么返回一个函数的函数呢？

#raw("f: function function integer (x:integer) (y:integer);", block: true)

甚至返回一个函数数组的函数！

#raw("g: function array [10] function integer (x:integer) (y:integer);", block: true)

虽然 B-Minor 的类型系统能够表达这些想法，但这些组合稍后会在类型检查中被拒绝，因为它们需要比我们打算创建的实现更加动态的机制。如果你觉得这些想法有趣，不妨去读一读 Scheme 和 Haskell 这类函数式语言。

#sec("6.6")[综合起来]

现在你已经看到了每一个单独的组件，让我们来看一个完整的 B-Minor 函数如何表示为 AST：

#raw("compute: function integer ( x:integer ) = {\n  i: integer;\n  total: integer = 0;\n  for(i=0;i<10;i++) {\n    total = total + i;\n  }\n  return total;\n}", block: true)

#fig("图 6.1", [完整 B-Minor 函数的 AST 结构。], fig6_full())

#sec("6.7")[构建 AST]

利用本章到目前为止创建的函数，原则上我们可以用某种嵌套的方式手工构造 AST。例如，下面的代码表示一个名为 `square` 的函数，它接受整数参数 `x`，并返回 `x*x` 的值：

#raw("d = decl_create(\n  \"square\",\n  type_create(TYPE_FUNCTION,\n    type_create(TYPE_INTEGER,0,0),\n    param_list_create(\n      \"x\",\n      type_create(TYPE_INTEGER,0,0),\n      0)),\n  0,\n  stmt_create(STMT_RETURN,0,0,\n    expr_create(EXPR_MUL,\n      expr_create_name(\"x\"),\n      expr_create_name(\"x\")),\n    0,0,0,0),\n  0);", block: true)

显然，这不是写代码的好办法！我们希望解析器在每次归约时调用各种创建函数，然后把它们连接成一棵完整的树。使用像 Bison 这样的 LR 解析器生成器，这个过程很直接。（这里我会给你思路，至于完成解析器所需的许多细节，需要你自己去弄清楚。）

在最顶层，一个 B-Minor 程序是一连串声明：

#raw("program : decl_list\n          { parser_result = $1; }\n        ;", block: true)

然后，我们为 B-Minor 程序中各种声明写出规则：

#raw("decl : name TOKEN_COLON type TOKEN_SEMI\n         { $$ = decl_create($1,$3,0,0,0); }\n     | name TOKEN_COLON type TOKEN_ASSIGN expr TOKEN_SEMI\n         { $$ = decl_create($1,$3,$5,0,0); }\n     | /* 以及更多情况 */\n     ...\n     ;", block: true)

由于每个 `decl` 结构都是单独创建的，我们必须把它们连接成由 `decl_list` 构成的链表。最容易的做法是把规则写成右递归的，这样左边的 `decl` 表示一条声明，右边的 `decl_list` 表示链表的其余部分；当 `decl_list` 产生 $epsilon$ 时，链表末尾就是空值。

#raw("decl_list : decl decl_list\n            { $$ = $1; $1->next = $2; }\n          | /* epsilon */\n            { $$ = 0; }\n          ;", block: true)

对于每一种语句，我们创建一个 `stmt` 结构，从文法中取出必要的元素：

#raw("stmt : TOKEN_IF TOKEN_LPAREN expr TOKEN_RPAREN stmt\n       { $$ = stmt_create(STMT_IF_ELSE,0,0,$3,0,$5,0,0); }\n     | TOKEN_LBRACE stmt_list TOKEN_RBRACE\n       { $$ = stmt_create(STMT_BLOCK,0,0,0,0,$2,0,0); }\n     | /* 以及更多情况 */\n     ...\n     ;", block: true)

按照这种方式，逐一处理 B-Minor 程序的每个语法元素：声明、语句、表达式、类型、参数，直到字面值符号这样的叶子元素，它们按第 5 章相同的方式处理。

还有最后一个复杂问题：每条规则归约时返回的语义值究竟该用什么类型？它不是单一的类型，因为每类规则返回不同的数据结构：声明规则返回 `struct decl *`，而标识符规则返回 `char *`。为了让这能够工作，我们告诉 Bison 语义值是 AST 中所有类型的联合：

#raw("%union {\n  struct decl *decl;\n  struct stmt *stmt;\n  ...\n  char *name;\n};", block: true)

然后指明每条规则所用的联合体的具体子字段：

#raw("%type <decl> program decl_list decl ...\n%type <stmt> stmt_list stmt ...\n...\n%type <name> name", block: true)

#sec("6.8")[习题]

#numbers(
  [为 B-Minor 写出完整的 LR 文法，并用 Bison 进行测试。你的第一次尝试肯定会有许多移进-归约和归约-归约冲突，所以运用第 4 章中学到的文法知识改写文法，消除这些冲突。],
  [按本章所述写出 AST 结构和生成函数，并用上面所示的嵌套函数调用手工构造一些简单的 AST。],
  [添加新的函数 `decl_print()`、`stmt_print()` 等，把 AST 打印出来，这样就能验证程序是否被正确生成。利用缩进和一致的间距，使输出格式美观，便于阅读。],
  [把 AST 生成函数作为动作规则加入你的 Bison 文法，这样你就能解析完整的程序并把它们再次打印出来。],
  [添加新的函数 `decl_translate()`、`stmt_translate()` 等，用你自己选择的另一种语言（如 Python、Java 或 Rust）输出 B-Minor AST。],
  [添加新的函数，以图形形式输出 AST，这样你就能“看见”程序的结构。一种做法是使用 Graphviz DOT 格式：让每条声明、语句等作为图中的一个节点，然后让结构之间的每个指针作为图中的一条边。],
)
