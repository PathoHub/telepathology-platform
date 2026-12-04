#!/usr/bin/env python3
"""按当前 .env 的端口，改写后端 application-dev.yml 的连接地址。

傻瓜式部署时，用户可能在 .env 里改了 HOST_MYSQL_PORT / HOST_REDIS_PORT，
后端 jar 里的 application-dev.yml 是固定端口，本脚本把它改成对应端口。
支持 Windows / Linux / macOS，只依赖 Python 3 标准库。
"""
import os
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
ENV_FILE = ROOT / ".env"
YAML_FILE = ROOT / "RuoYi-Vue-Plus" / "ruoyi-admin" / "src" / "main" / "resources" / "application-dev.yml"


def read_env() -> dict:
    data = {}
    if ENV_FILE.exists():
        for line in ENV_FILE.read_text(encoding="utf-8").splitlines():
            line = line.strip()
            if not line or line.startswith("#") or "=" not in line:
                continue
            k, v = line.split("=", 1)
            data[k.strip()] = v.strip()
    return data


def main():
    env = read_env()
    mysql_port = env.get("HOST_MYSQL_PORT", "3307")
    redis_port = env.get("HOST_REDIS_PORT", "6380")

    if not YAML_FILE.exists():
        print(f"[SKIP] 找不到 {YAML_FILE}，跳过配置覆盖")
        return 0

    text = YAML_FILE.read_text(encoding="utf-8")
    original = text

    # MySQL: jdbc:mysql://localhost:<任意端口>/ry-vue ->
    #        jdbc:mysql://localhost:<HOST_MYSQL_PORT>/ry-vue
    text = re.sub(
        r"(jdbc:mysql://localhost:)\d+(/ry-vue\?)",
        rf"\g<1>{mysql_port}\g<2>",
        text,
        count=1,
    )
    # Redis: 紧跟 spring.data.redis 段的 port 字段
    text = re.sub(
        r"(spring\.data:\s*\n\s*redis:.*?\n\s*port:\s*)\d+",
        rf"\g<1>{redis_port}",
        text,
        count=1,
        flags=re.S,
    )

    if text == original:
        print("[OK] 配置文件端口已是目标值，无需修改")
    else:
        YAML_FILE.write_text(text, encoding="utf-8")
        print(f"[OK] 已同步端口: MySQL={mysql_port}, Redis={redis_port} -> {YAML_FILE}")

    # 提示：改了源码配置后，如果 jar 是提前编译好的，需要重新编译
    jar = ROOT / "RuoYi-Vue-Plus" / "ruoyi-admin" / "target" / "ruoyi-admin.jar"
    if jar.exists():
        print("[提示] 检测到已有编译产物 ruoyi-admin.jar：")
        print("       若端口被修改，需重新编译：cd RuoYi-Vue-Plus && ./mvnw -pl ruoyi-admin -am package -DskipTests")
        print("       或直接本机启动源码模式：./mvnw -pl ruoyi-admin -am spring-boot:run")
    return 0


if __name__ == "__main__":
    sys.exit(main())
