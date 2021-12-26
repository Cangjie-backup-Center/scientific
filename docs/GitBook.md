# GitBook

## 安装

推荐linux安装，windows安装可能会有卡顿在 `Installing GitBook 3.2.3` 的问题

### nodejs版本

```
[root@master node]# node -v
v10.16.0
[root@master node]# npm -v
6.9.0
```

### 安装nodejs

参考链接：https://www.cnblogs.com/huangenai/p/10815426.html

安装包地址：https://nodejs.org/download/release/v10.16.0/



### 安装 GitBook

输入命令安装 GitBook。

```coffeescript
npm install gitbook-cli -g
```

检验是否安装成功

```undefined
gitbook -V
```



### 初始化GitBook

进入要写书的目录，输入命令

```
gitbook init
```


初始化完毕后将生成README.md 和SUMMARY.md 文件

```
README.md 文件相当于一本Gitbook的简介
SUMMARY.md 相当于一本书的目录入口
```


### 启动

```
gitbook serve	//生成静态网页并运行服务器
```

在浏览器地址栏中输入 http://localhost:4000进入项目进行浏览

**serve 命令指定端口：**

```
gitbook serve --port 2333
```



### **gitbook build**

运行该命令后会在文件夹中生成一个 _book 文件夹, 里面的内容即为生成的 html 文件，可以使用下面命令来生成网页而不开启服务器。

