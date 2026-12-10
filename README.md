# AX6600-CI

基于 [VIKINGYFY/OpenWRT-CI](https://github.com/VIKINGYFY/OpenWRT-CI) 模板定制的京东云 AX6600（`jdcloud_re-cs-02`）固件构建仓库。

# 本地编译器

https://github.com/VIKINGYFY/OWRT-Tools.git

# 自用修改版插件

https://github.com/VIKINGYFY/packages.git

# OpenWRT-CI

官方版：

https://github.com/immortalwrt/immortalwrt.git

自用版：

https://github.com/VIKINGYFY/immortalwrt.git

# U-BOOT

高通版-沉心：

https://github.com/chenxin527/uboot-qsdk12.5-build.git

高通版-小猪：

https://github.com/1980490718/u-boot-2016.git

联发科-全新版：

https://github.com/VIKINGYFY/UBOOT-CI/releases

联发科-官方版：

https://drive.wrt.moe/uboot/mediatek

# 固件简要说明

本仓库只构建 AX6600（京东云无线宝，`jdcloud_re-cs-02`）。

在 Actions 页面手动触发 `AX6600` 工作流即可编译，默认源码为 `VIKINGYFY/immortalwrt` 的 `main` 分支，产物发布到 Releases。固件信息里的时间为编译开始的时间，方便核对上游源码提交时间。

上游模板 `VIKINGYFY/OpenWRT-CI` 的 main 每天自动同步到本仓库的 `upstream` 分支，`main` 已并入上游历史，可直接在页面 compare 查看差异。其余型号的构建工作流仅保留手动触发；`Auto-Clean` 每天运行并保留最近 5 个 release，`Cache-Clean` 仅手动执行。

# 目录简要说明

workflows——自定义 CI 配置（`AX6600.yml` 单设备构建，`Sync-Upstream.yml` 每日同步上游）

Scripts——自定义脚本（`PRIVATE.sh` 在构建前注入私有修复与补包逻辑）

Config——自定义配置（`AX6600.txt` 设备配置，`PRIVATE.txt` 私人插件增减，追加在默认配置之后生效）

overlay——本地覆盖的包（如 `libffi`）
