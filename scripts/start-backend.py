#!/usr/bin/env python3
"""傻瓜式启动后端：读取 .env 端口，用 JVM -D 参数覆盖 jar 内配置，启动 ruoyi-admin。

不需要改源码、不需要重新编译。Spring Boot 的系统属性优先级高于 application-dev.yml。
支持 Windows / Linux / macOS，仅依赖 Python 3 标准库。
"""
import os
import shutil
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
ENV_FILE = ROOT / ".env"
JAR = ROOT / "RuoYi-Vue-Plus" / "ruoyi-admin" / "target" / "ruoyi-admin.jar"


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


def find_java() -> str:
    # 优先用 JAVA_HOME，其次 PATH
    jhome = os.environ.get("JAVA_HOME")
    if jhome:
        for sub in ("bin/java.exe", "bin/java"):
            p = Path(jhome) / sub
            if p.exists():
                return str(p)
    return shutil.which("java") or "java"


def main():
    env = read_env()
    mysql_port = env.get("HOST_MYSQL_PORT", "3307")
    redis_port = env.get("HOST_REDIS_PORT", "6380")

    if not JAR.exists():
        print(f"[ERROR] 找不到后端 jar: {JAR}")
        print("        请先编译: cd RuoYi-Vue-Plus && ./mvnw -pl ruoyi-admin -am package -DskipTests")
        return 1

    # JDBC URL 与 jar 内保持一致，只替换端口
    jdbc = (
        f"jdbc:mysql://localhost:{mysql_port}/ry-vue?useUnicode=true&characterEncoding=utf8"
        "&zeroDateTimeBehavior=convertToNull&useSSL=true&serverTimezone=GMT%2B8"
        "&autoReconnect=true&rewriteBatchedStatements=true&allowPublicKeyRetrieval=true"
        "&nullCatalogMeansCurrent=true"
    )

    java = find_java()
    cmd = [
        java,
        f"-Dspring.datasource.dynamic.datasource.master.url={jdbc}",
        f"-Dspring.data.redis.port={redis_port}",
        "-Dserver.port=8080",
        "-Dcaptcha.enable=false",
        "-jar",
        str(JAR),
    ]

    print("[INFO] 启动后端，端口覆盖: MySQL=%s, Redis=%s" % (mysql_port, redis_port))
    print("[INFO] 命令: " + " ".join(cmd[:4]) + " ... -jar ruoyi-admin.jar")
    print("[INFO] 后端地址: http://localhost:8080")
    try:
        subprocess.run(cmd, cwd=str(ROOT))
    except KeyboardInterrupt:
        print("\n[INFO] 后端已停止")
    return 0


if __name__ == "__main__":
    sys.exit(main())
