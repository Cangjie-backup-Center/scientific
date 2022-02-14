# scientific

## 项目介绍

用仓颉语言开发科学计算库，包括画图功能、线性代数、统计学分析等。

## 编译方法

在scientific目录下，首先运行

```make all```

编译所有的C依赖。

在~/.bashrc文件中添加：

```export LD_LIBRARY_PATH={path to scientific}/src/thirdParty/solib:$LD_LIBRARY_PATH```

运行```source ~/.bashrc```更新路径。

然后运行

```./run.sh```编译matplot库相关依赖。

```cpm build```

编译整个模块。如果编译成功，生成的可执行文件在```/bin/main```（运行模块的测试）。

## 文件夹结构说明

### docs/

基于sphinx的文档

### src/numbers

数值层次结构的定义

### src/linear

Tensor的定义和线性代数库，封装LAPACK函数。

### src/stats

统计分析库，包含随机数生成、概率分布的采样、统计摘要等

### src/special

特殊函数的计算，例如Bessel函数等。

### src/matplot

画图库，提供多种数据可视化的功能。

### src/thirdParty

第三方依赖库

### tests/imgs

画图库产生的案例
