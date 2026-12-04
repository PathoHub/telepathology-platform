# Docker 部署说明（MySQL + Redis）

本仓库自带 `docker-compose.yml`，把底座依赖的两个服务（MySQL 8、Redis 7）打包成一键启动的容器。**别人拉下仓库后，不需要自己装 MySQL、装 Redis、导 SQL**，照本文做即可。

## 一、前提交给

- Docker Desktop 或 Docker Engine 24+（含 `docker compose` 子命令）
- 空闲宿主端口：MySQL 默认 **3307**、Redis 默认 **6380**（本机若有其他项目占用，可改，见第四节）
- 硬件：至少 2 GB 可用内存

## 二、一键启动（首次）

在仓库根目录执行：

```bash
# 1. 拉镜像并后台启动（首次会下载 mysql:8.0 / redis:7）
docker compose up -d

# 2. 等健康检查通过（约 30~60 秒）
docker compose ps
```

`mysql` 服务状态变成 `healthy` 即完成。首次启动时，Docker 会自动把 `sql/init/` 下的 4 个 SQL 脚本导入 `ry-vue` 库（共 82 张表）：

| 脚本 | 内容 |
|---|---|
| `01_ry_vue.sql` | RuoYi 核心表（用户、角色、菜单、部门、字典、代码生成等） |
| `02_ry_job.sql` | SnailJob 定时任务表 |
| `03_ry_workflow.sql` | WarmFlow 工作流表 |
| `04_ry_ai.sql` | Snail AI 表 |

## 三、连接信息

| 项 | 值 |
|---|---|
| MySQL 地址 | `localhost:3307`（容器内 `mysql:3306`） |
| 库名 | `ry-vue` |
| 账号 | `root` |
| 密码 | `root` |
| Redis 地址 | `localhost:6380`（容器内 `redis:6379`） |
| Redis 密码 | `ruoyi123` |
| Redis database | `3` |

后端配置在 `RuoYi-Vue-Plus/ruoyi-admin/src/main/resources/application-dev.yml`：

- 第 105 行：`url: jdbc:mysql://localhost:3307/ry-vue?...`
- 第 156 行：`port: 6380`
- 第 158 行：`database: 3`

**如果 teammates 的机器 3307/6380 被占用**，改环境变量后重启：

```bash
HOST_MYSQL_PORT=13307 HOST_REDIS_PORT=16380 docker compose up -d
```

然后对应修改 `application-dev.yml` 的 `3307` → `13307`、`6380` → `16380`。

## 四、常用操作

```bash
# 查看状态
docker compose ps

# 重启
docker compose restart

# 停止（数据保留在 volume 里）
docker compose down

# 停止并删除数据卷（危险：会清空数据库）
docker compose down -v

# 查看日志
docker compose logs -f mysql
docker compose logs -f redis

# 进入 MySQL 命令行
docker compose exec mysql mysql -uroot -proot ry-vue
```

## 五、数据持久化与版本

- MySQL 数据在名为 `<仓库目录>_mysql-data` 的 Docker 卷中，Redis 数据在 `<仓库目录>_redis-data` 卷中，`docker compose down` 不会删除。
- `sql/init/` 里的脚本**只在数据卷为空时执行**。如果改了 SQL 又想重新导入，先 `docker compose down -v` 清空卷再 `up -d`。
- 镜像版本：MySQL `8.0`、Redis `7`，与开发环境一致。

## 六、启动后端与前端

依赖容器起来后，再启动应用（JDK 21 + Node 22）：

```bash
# 后端（8080）
cd RuoYi-Vue-Plus
java -jar ruoyi-admin/target/ruoyi-admin.jar

# 前端（5173）
cd ../plus-ui
pnpm dev --port 5173
```

浏览器打开 `http://localhost:5173`，账号 `admin` / `admin123`。

更详细的本地环境准备、编译步骤、踩坑记录见 [`底层启动说明.md`](./底层启动说明.md) 和 [`README.md`](./README.md)。

## 七、为什么不用上游自带的 compose

上游 `RuoYi-Vue-Plus/script/docker/docker-compose.yml` 是给整套 RuoYi 官方应用栈设计的：

- 用 `network_mode: host`（Linux only，Windows/Mac 的 Docker Desktop 不生效）
- 挂载 `/docker/...` 绝对路径（需要手动建目录）
- 用了 3306 / 6379 等默认端口，会与本机已有服务冲突
- 包含 nginx、minio、多个后端实例、AI 服务，对当前阶段过重

所以本仓库提供了一个**自包含、跨平台、只含底座依赖**的 compose，团队任何人 clone 后 `docker compose up -d` 就能拿到干净可用的数据库和缓存。
