#import "../template.typ": *
#import "../figures.typ": *
#chapter-head(14, "MPI 工具接口", "MPI tools interface")

较新版本的 MPI（从 MPI 3.0 开始，在 MPI 3.1 和 MPI 4.0 中扩展）有标准化的方式读取性能变量：*工具接口*，它改进了第15.8.2节描述的旧接口。

== 初始化工具接口

工具接口需要不同的初始化例程 `MPI_T_init_thread`：

```c
int MPI_T_init_thread( int required,int *provided );
```

类似地有 `MPI_T_finalize`：

```c
int MPI_T_finalize();
```

这些配对调用可以在 MPI 已用 `MPI_Init` 或 `MPI_Init_thread` 初始化后多次调用。

详细程度级别是整数参数：

#block(width: 100%, inset: 8pt, fill: luma(248), stroke: 0.5pt + luma(220), radius: 2pt, align(center)[
  $"MPI_T_VERBOSITY"_("USER, TUNER, MPIDEV")_("BASIC, DETAIL, ALL")$
])

== 控制变量

*控制变量*是依赖实现的变量，可用于检查或控制 MPI 的内部工作。访问控制变量需要初始化工具接口（第14.1节）。

我们用 `MPI_T_cvar_get_num` 查询有多少*控制变量*可用。控制变量的描述可从 `MPI_T_cvar_get_info` 获得。

- 无效索引导致函数结果 `MPI_T_ERR_INVALID_INDEX`。
- 任何输出参数都可以指定为 `NULL`，此时 MPI 不会设置它。
- `bind` 变量是对象类型或 `MPI_T_BIND_NO_OBJECT`。
- 如果变量不是枚举类型，`enumtype` 变量为 `MPI_T_ENUM_NULL`。

```c
// cvar.c
MPI_T_cvar_get_num(&ncvar);
printf("#cvars: %d\n",ncvar);
for (int ivar=0; ivar<ncvar; ivar++) {
  char name[100]; int namelen = 100;
  char desc[256]; int desclen = 256;
  int verbosity,bind,scope;
  MPI_Datatype datatype;
  MPI_T_enum enumtype;
  MPI_T_cvar_get_info
	(ivar,
	 name,&namelen,
	 &verbosity,&datatype,&enumtype,desc,&desclen,&bind,&scope
	 );
  printf("cvar %3d: %s\n  %s\n",ivar,name,desc);
```

#remark-box([
没有常量指示这些变量的最大缓冲区长度。不过可以这样做：
+ 用 `NULL` 缓冲区值调用 info 例程，读出缓冲区长度；
+ 分配足够长度的缓冲区，包括空终止符的额外位置；
+ 再次调用 info 例程，填入字符串缓冲区。
])

反过来，给定变量名，可以用 `MPI_T_cvar_get_index` 获取索引：

```c
int MPI_T_cvar_get_index(const char *name, int *cvar_index)
```

如果名字无法匹配，索引为 `MPI_T_ERR_INVALID_NAME`。

访问控制变量通过控制变量句柄完成：

```c
int MPI_T_cvar_handle_alloc
   (int cvar_index, void *obj_handle,
    MPI_T_cvar_handle *handle, int *count)
```

句柄用 `MPI_T_cvar_handle_free` 释放：

```c
int MPI_T_cvar_handle_free(MPI_T_cvar_handle *handle)
```

*控制变量访问*通过 `MPI_T_cvar_read` 和 `MPI_T_cvar_write` 完成：

```c
int MPI_T_cvar_read(MPI_T_cvar_handle handle, void* buf);
int MPI_T_cvar_write(MPI_T_cvar_handle handle, const void* buf);
```

=== 回调接口

#notebox("MPI-4", [工具回调接口], [
`MPI_T_Source_....`、`MPI_T_Event_....`、`MPI_T_Category_get_num_events_....`、`MPI_T_Category_get_events_....`
])

== 性能变量

工具接口的实现依赖安装环境，首先需要查询提供了多少工具接口。

```c
// mpitpvar.c
MPI_Init_thread(&argc,&argv,MPI_THREAD_SINGLE,&tlevel);
MPI_T_init_thread(MPI_THREAD_SINGLE,&tlevel);
int npvar;
MPI_T_pvar_get_num(&npvar);
```
```c
int name_len=256,desc_len=256,
  verbosity,var_class,binding,isreadonly,iscontiguous,isatomic;
char var_name[256],description[256];
MPI_Datatype datatype; MPI_T_enum enumtype;
for (int pvar=0; pvar<npvar; pvar++) {
  name_len = 256; desc_len=256;
  MPI_T_pvar_get_info(pvar,var_name,&name_len,
                      &verbosity,&var_class,
                      &datatype,&enumtype,
                      description,&desc_len,
                      &binding,&isreadonly,&iscontiguous,&isatomic);
  if (procid==0)
    printf("pvar %d: %d/%s = %s\n",pvar,var_class,var_name,description);
}
```

性能变量分几类：`MPI_T_PVAR_CLASS_STATE`、`MPI_T_PVAR_CLASS_LEVEL`、`MPI_T_PVAR_CLASS_SIZE`、`MPI_T_PVAR_CLASS_PERCENTAGE`、`MPI_T_PVAR_CLASS_HIGHWATERMARK`、`MPI_T_PVAR_CLASS_LOWWATERMARK`、`MPI_T_PVAR_CLASS_COUNTER`、`MPI_T_PVAR_CLASS_AGGREGATE`、`MPI_T_PVAR_CLASS_TIMER`、`MPI_T_PVAR_CLASS_GENERIC`。

用 `MPI_T_pvar_get_num` 查询性能变量数量：

```c
int MPI_T_pvar_get_num(int *num_pvar);
```

用 `MPI_T_pvar_get_info` 按索引获取每个变量的信息：

```c
int MPI_T_pvar_get_info
   (int pvar_index, char *name, int *name_len,
    int *verbosity, int *var_class, MPI_Datatype *datatype,
    MPI_T_enum *enumtype, char *desc, int *desc_len, int *bind,
    int *readonly, int *continuous, int *atomic)
```

这些的一般说明见第14.2节。

- `readonly` 变量表示该变量不可写。
- `continuous` 变量需要使用 `MPI_T_pvar_start` 和 `MPI_T_pvar_stop`。

给定名字，可以用 `MPI_T_pvar_get_index` 获取索引：

```c
int MPI_T_pvar_get_index(const char *name, int var_class, int *pvar_index)
```

同样见第14.2节。

=== 性能实验会话

为了防止测量混在一起，需要在性能实验会话中进行；本章中称为“会话”。但见第8.3节。

用 `MPI_T_pvar_session_create` 创建会话：

```c
int MPI_T_pvar_session_create(MPI_T_pvar_session *session)
```

用 `MPI_T_pvar_session_free` 释放：

```c
int MPI_T_pvar_session_free(MPI_T_pvar_session *session)
```

这会把会话变量设为 `MPI_T_PVAR_SESSION_NULL`。

我们通过句柄访问变量，句柄关联到某个会话。句柄用 `MPI_T_pvar_handle_alloc` 创建：

```c
int MPI_T_pvar_handle_alloc
   (MPI_T_pvar_session session, int pvar_index,
    void *obj_handle, MPI_T_pvar_handle *handle, int *count)
```

（如果例程同时接受会话和句柄参数，而两者不关联，则返回错误 `MPI_T_ERR_INVALID_HANDLE`。）

用 `MPI_T_pvar_handle_free` 释放句柄：

```c
int MPI_T_pvar_handle_free
   (MPI_T_pvar_session session,
    MPI_T_pvar_handle *handle)
```

这会把变量设为 `MPI_T_PVAR_HANDLE_NULL`。

连续变量（见上面输出此值的 `MPI_T_pvar_get_info`）可以用 `MPI_T_pvar_start` 和 `MPI_T_pvar_stop` 启动和停止：

```c
int MPI_T_pvar_start(MPI_T_pvar_session session, MPI_T_pvar_handle handle);
int MPI_T_pvar_stop(MPI_T_pvar_session session, MPI_T_pvar_handle handle)
```

向 stop 调用传 `MPI_T_PVAR_ALL_HANDLES` 会尝试停止会话内所有变量。停止变量失败返回 `MPI_T_ERR_PVAR_NO_STARTSTOP`。

变量可以用 `MPI_T_pvar_read` 和 `MPI_T_pvar_write` 读写：

```c
int MPI_T_pvar_read
   (MPI_T_pvar_session session, MPI_T_pvar_handle handle,
    void* buf)
int MPI_T_pvar_write
   (MPI_T_pvar_session session, MPI_T_pvar_handle handle,
    const void* buf)
```

如果变量不可写（见 `MPI_T_pvar_get_info` 的 `readonly` 参数），返回 `MPI_T_ERR_PVAR_NO_WRITE`。

写变量的一个特例是重置它：

```c
int MPI_T_pvar_reset(MPI_T_pvar_session session, MPI_T_pvar_handle handle)
```

允许句柄值为 `MPI_T_PVAR_ALL_HANDLES`。

调用 `MPI_T_pvar_readreset` 是读和重置调用的原子组合：

```c
int MPI_T_pvar_readreset
   (MPI_T_pvar_session session,MPI_T_pvar_handle handle,
    void* buf)
```

== 变量类别

控制变量和性能变量都可以由 MPI 实现分组为类别。

用 `MPI_T_category_get_num` 查询类别数量：

```c
int MPI_T_category_get_num(int *num_cat)
```

对每个类别用 `MPI_T_category_get_info` 获取信息：

```c
int MPI_T_category_get_info
   (int cat_index,
    char *name, int *name_len, char *desc, int *desc_len,
    int *num_cvars, int *num_pvars, int *num_categories)
```

给定类别名，可以用 `MPI_T_category_get_index` 找索引：

```c
int MPI_T_category_get_index(const char *name, int *cat_index)
```

类别内容用 `MPI_T_category_get_cvars`、`MPI_T_category_get_pvars`、`MPI_T_category_get_categories` 获取：

```c
int MPI_T_category_get_cvars(int cat_index, int len, int indices[])
int MPI_T_category_get_pvars(int cat_index, int len, int indices[])
int MPI_T_category_get_categories(int cat_index, int len, int indices[])
```

这些索引随后可用于 `MPI_T_cvar_get_info`、`MPI_T_pvar_get_info`、`MPI_T_category_get_info` 调用。

如果类别动态变化，可以用 `MPI_T_category_changed` 检测：

```c
int MPI_T_category_changed(int *stamp)
```

== 事件

```c
// mpitevent.c
int nsource;
MPI_T_source_get_num(&nsource);
```
```c
int name_len=256,desc_len=256;
char var_name[256],description[256];
MPI_T_source_order ordering;
MPI_Count ticks_per_second,max_ticks;
MPI_Info info;
MPI_Datatype datatype; MPI_T_enum enumtype;
for (int source=0; source<nsource; source++) {
  name_len = 256; desc_len=256;
  MPI_T_source_get_info(source,var_name,&name_len,
			    description,&desc_len,
			    &ordering,&ticks_per_second,&max_ticks,&info);
```
