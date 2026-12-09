#!/bin/bash
# 由 Packages.sh 在 OpenWrt 源码树根调用

# 旧版 ucode 的 CMakeLists 强制 -Werror，GitHub runner 的新版 GCC 会因
# discarded-qualifiers 警告直接失败；去掉全局 -Werror。
if [ -f package/utils/ucode/Makefile ] && [ ! -f package/utils/ucode/patches/999-no-werror.patch ]; then
	mkdir -p package/utils/ucode/patches
	cat > package/utils/ucode/patches/999-no-werror.patch <<'PATCH'
--- a/CMakeLists.txt
+++ b/CMakeLists.txt
@@ -23,6 +23,5 @@
 add_compile_definitions( _GNU_SOURCE )
 add_compile_options(
   -Wall
-  -Werror
   -Wmissing-declarations
 )
PATCH
fi

# feeds 已在 2026-10 把 libffi 移入 core，固定旧源码里没有，python3/glib2 会缺 ffi.h
if [ ! -d package/libs/libffi ]; then
	mkdir -p package/libs
	cp -a "$GITHUB_WORKSPACE/overlay/package/libs/libffi" package/libs/
fi
