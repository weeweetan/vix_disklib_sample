# vix_disklib_sample

VMware VDDK `vixDiskLib` 示例程序。仓库不包含 VDDK 的头文件或二进制库，
需要先从 VMware 获取并解压 VDDK 分发包。

## 环境要求

- CMake 3.9 或更高版本，或 GNU Make；
- 支持 C++11 的编译器；
- VDDK 目录包含 `include/vixDiskLib.h`，并在 `lib64/` 或 `lib/` 下提供
  `vixDiskLib` 动态/导入库。

## 使用 CMake 构建

把 `VIX_DISKLIB_ROOT` 指向 VDDK 分发包根目录。路径不再写死为某台电脑的
Windows/Cygwin 路径：

```sh
cmake -S . -B build \
  -DVIX_DISKLIB_ROOT=/opt/vmware-vix-disklib-distrib
cmake --build build
```

Windows 示例：

```powershell
cmake -S . -B build -DVIX_DISKLIB_ROOT=C:/VMware/vmware-vix-disklib-distrib
cmake --build build --config Release
```

配置时如果找不到头文件或库，CMake 会直接报告缺失位置，而不是在编译阶段
输出难以定位的头文件/链接错误。Unix 构建会写入本地 VDDK 库目录的 build
RPATH；其他运行环境可按系统要求设置动态库搜索路径。

## 使用 Make 构建

```sh
make VIX_DISKLIB_ROOT=/opt/vmware-vix-disklib-distrib
```

Makefile 会在编译前检查 SDK 根目录、头文件和库目录。`vixMntApiSample.cpp`
还需要 VDDK 的 Mount API 头文件和库，当前 Makefile/CMake 目标只构建
`vixDiskLibSample.cpp`。
