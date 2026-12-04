#!/usr/bin/env python3
"""傻瓜式一键部署：clone 后只跑这一个脚本，完成 .env 初始化 + Docker 依赖启动 + 端口同步。

用法：
    python scripts/bootstrap.py

前置：Docker Desktop 已启动；Python 3 可用（仅标准库）。
脚本做三件事：
    1. 若没有 .env，从 .env.example 复制一份；
    2. 运行 docker compose up -d 启动 MySQL + Redis（首次自动导入 82 张表）；
    3. 调用 env-overlay.py 把 .env 端口同步到后端配置源码。
"""
import shutil
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
ENV_FILE = ROOT / ".env"
ENV_EXAMPLE = ROOT / ".env.example"


def run(cmd, cwd=None):
    print("[RUN] " + " ".join(cmd))
    return subprocess.run(cmd, cwd=cwd).returncode


def main():
    print("=" * 60)
    print(" 远程病理会诊平台 - 傻瓜式本地部署")
    print("=" * 60)

    # 1. .env
    if not ENV_FILE.exists():
        if not ENV_EXAMPLE.exists():
            print("[ERROR] 缺少 .env.example")
            return 1
        shutil.copy(ENV_EXAMPLE, ENV_FILE)
        print(f"[OK] 已创建 {ENV_FILE}")
    else:
        print(f"[OK] 已存在 {ENV_FILE}，跳过创建")

    # 2. Docker Compose
    if shutil.which("docker") is None:
        print("[ERROR] 未找到 docker，请先安装并启动 Docker Desktop")
        return 1

    rc = run(["docker", "compose", "up", "-d"], cwd=str(ROOT))
    if rc != 0:
        print("[ERROR] docker compose up 失败，请检查 Docker 是否运行、端口是否被占用")
        return rc
    print("[OK] MySQL + Redis 容器已启动（首次导入 SQL 需要约 30 秒）")

    # 3. 端口同步到后端源码配置
    rc = run([sys.executable, str(ROOT / "scripts" / "env-overlay.py")], cwd=str(ROOT))
    if rc != 0:
        print("[WARN] 端口同步脚本执行异常，但不影响后续手动处理")

    print("=" * 60)
    print(" 依赖服务部署完成。接下来：")
    print("   1) 编译后端:  cd RuoYi-Vue-Plus && ./mvnw -pl ruoyi-admin -am package -DskipTests")
    print("   2) 启动后端:  python scripts/start-backend.py")
    print("   3) 启动前端:  cd plus-ui && corepack enable && pnpm install && pnpm dev --port 5173")
    print("   4) 浏览器打开 http://localhost:5173  账号 admin / admin123")
    print("=" * 60)
    return 0


if __name__ == "__main__":
    sys.exit(main())
