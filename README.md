# 云镜 · 远程病理会诊平台

基于 **RuoYi-Vue-Plus 6.1.0** 底座搭建的远程病理会诊协同平台。当前阶段：底层骨架已跑通，业务模块待开发。

## 一、项目结构

| 目录 / 文件 | 说明 |
|---|---|
| `RuoYi-Vue-Plus/` | 后端（Spring Boot 4.1 + JDK 21 + MyBatis-Plus + Sa-Token + WarmFlow），官方 6.X 分支 |
| `plus-ui/` | 前端（Vue 3.5 + Vite 8 + ElementPlus 2.14 + TypeScript），官方配套 6.X-Vue 分支 |
| `index.html` | 原始交互原型（单文件，14 个视图，纯前端演示数据，零 API） |
| `角色-菜单-接口对照表.md` | 原型视图 → 角色 / 菜单 / 接口 / 数据模型 的落地映射，业务开发蓝图 |
| `底层启动说明.md` | 本地环境端口、隔离策略、重启步骤、踩坑记录 |
| `病理信息化厂商功能流程与接口字段级拆解报告.docx` | 行业调研：厂商功能流程与接口字段级拆解 |
| `病理信息化厂商功能流程与行业标准调研.docx` | 行业调研：标准体系（IHE PaLM / DICOM WSI / HL7 FHIR） |
| `远程病理会诊平台设计方案(2).docx` | 整体设计方案 |

## 二、快速启动

### 前置条件

- JDK 21（`C:/Program Files/Microsoft/jdk-21.0.12.101-hotspot`）
- Node.js 22 + pnpm 10（`corepack` 自动装）
- Docker Desktop（跑 MySQL 与 Redis）

### 步骤

```bash
# 1. 数据库与缓存
docker start tp-mysql tp-redis

# 2. 后端（8080）
cd RuoYi-Vue-Plus
"C:/Program Files/Microsoft/jdk-21.0.12.101-hotspot/bin/java" -jar ruoyi-admin/target/ruoyi-admin.jar &

# 3. 前端（5173）
cd ../plus-ui
pnpm dev --port 5173 &
```

浏览器打开 http://localhost:5173 ，账号 `admin` / `admin123`。

首次部署或换机器时，需先建库导 SQL、编译后端、安装前端依赖，完整步骤见 [`底层启动说明.md`](./底层启动说明.md)。

## 三、端口与隔离

| 服务 | 端口 | 说明 |
|---|---|---|
| 前端 | 5173 | 80 被系统占用，故改 5173 |
| 后端 | 8080 | Spring Boot |
| MySQL | 3307 | Docker 容器 `tp-mysql`，避开本机 3306（其他项目在用） |
| Redis | 6380 | Docker 容器 `tp-redis`，避开本机 6379（ltci 项目在用），并使用 database 3 |

所有连接配置集中在 `RuoYi-Vue-Plus/ruoyi-admin/src/main/resources/application-dev.yml`。

## 四、业务开发路线

按 [`角色-菜单-接口对照表.md`](./角色-菜单-接口对照表.md) 执行：

1. 后端新建 `ruoyi-pathology` 模块，建 12 张核心表（病例 / 切片 / 申请 / 派单 / 会诊 / 报告等）。
2. 前端按角色拆分作业面与管理面页面，替换 `index.html` 原型中的数据为真实接口。
3. 数字切片用 OpenSeadragon + libvips DZI 金字塔，协同视野用中心化状态机 + Redis 主控令牌。
4. 院内 LIS/PIS 通过四接口 adapter 对接（申请 / 切片 / 状态 / 报告）。

## 五、技术选型依据

- 底座选 **RuoYi-Vue-Plus** 而非 Cloud 版：单体够用，多租户 + Sa-Token + WarmFlow 开箱即用。
- 前端选官方配套的 **plus-ui**（Vue3 + ElementPlus），与 `index.html` 原型技术栈一致，迁移成本低。
- 数据库与缓存均用 Docker 独立端口，与本机既有项目完全隔离。
