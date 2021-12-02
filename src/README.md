# cpm build 模块化编译

## 文档说明

`scientific/src/thirdParty`：第三方代码文件目录

`scientific/src/thirdParty/solib`：第三方代码编译成动态库后的目录



## 配置说明

要求cangjie版本：Cangjie Compiler: 0.23.3 



module.json:

```json
{
    "cjc_version": "0.14",
    "organization": "cangJie",
    "name": "demo",
    "description": "nothing here",
    "version": "1.0.0",
    "requires": {},
    "PackageRequires": {},
    "foreign_requires": {
        
    },
    "library_type": "",
    "command_option": "-ld-options=\"-L./src/stats/continuous/thirdParty/solib -lpdf -lran -lrng\""
}
```

>"-ld-options=\"-L./src/stats/continuous/thirdParty/solib -lpdf -lran -lrng\""：
>
>-L指定第三方代码编译成动态库后的目录，-l指定动态库名称



环境变量配置：在export LD_LIBRARY_PATH=后面加上solib库的路径

1. vim ~/.bashrc

2. 在export LD_LIBRARY_PATH=后面加上.so的路径：

   ```bash
   export LD_LIBRARY_PATH=/home/xiongjing/cangjie_0.23.3/cangjie/lib/linux_x86_64_llvm:$LIBRARY_PATH:home/xiongjing/my_scientific/scientific/src/stats/continuous/thirdParty/solib
   ```

3. source ~/.bashrc



## C代码编译成动态库demo

ranlib依赖rnglib，pdflib依赖rnglib

**在scientific/src/thirdParty路径下**

1. rnglib动态库：

   ```bash
   gcc rnglib/* -shared -fPIC -o soLib/librng.so
   ```

2. ranlib动态库：

   ```bash
   gcc ranlib/* -shared -fPIC -Irnglib -lrng -L./soLib -o soLib/libran.so
   ```
   
3. pdflib动态库

   ```bash
   gcc pdflib/* -shared -fPIC -Irnglib -lrng -L./soLib -o soLib/libpdf.so
   ```

4. 如果cpm build报引用找不到错误：

   修改环境变量：

   1. vim ~/.bashrc

   2. 在export LD_LIBRARY_PATH=后面加上.so的路径：

      ```bash
      export LD_LIBRARY_PATH=/home/xiongjing/cangjie_0.23.3/cangjie/lib/linux_x86_64_llvm:$LIBRARY_PATH:home/xiongjing/my_scientific/scientific/src/stats/continuous/thirdParty/solib
      ```

   3. source ~/.bashrc

   4. 再次cpm build,运行可执行文件可以得到预期效果。



## 执行build命令

在scientific路径下执行`cpm build`

编译成功生成的文件在scientific/bin目录下



## TODO

暂时src目录下还有部分c代码没编译成动态库

cpm build命令会卡死，无法完成编译

