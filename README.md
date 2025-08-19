# springboot-gradle-starter

一个“空”的 Spring Boot 项目骨架（Gradle 管理依赖），已预置常用的 Spring Boot starters 和 JSON 库。

## 结构
```
.
├── build.gradle
├── settings.gradle
├── gradle.properties
└── src
    ├── main
    │   ├── java/com/example/demo/DemoApplication.java
    │   └── resources/application.yml
    └── test
        └── java/com/example/demo/DemoApplicationTests.java
```

## 本地运行
1. 安装 JDK 17+。
2. 在项目根目录执行：
   ```bash
   # 使用本地 gradle
   gradle bootRun

   # or 先生成 wrapper（如果你希望使用 ./gradlew）
   gradle wrapper
   ./gradlew bootRun
   ```
3. 访问 `http://localhost:8080`（当前项目未暴露接口，仅启动空应用）。

## 依赖说明
- `spring-boot-starter-web` / `validation` / `actuator`
- JSON：Jackson（含 `jackson-databind`、`jackson-datatype-jsr310`）、Gson、org.json、JsonPath
- 测试：`spring-boot-starter-test`
- 可选：Lombok（仅编译期）

## 集成 Gradle Wrapper（推荐）
本项目已内置生成 Wrapper 的脚本：

- macOS/Linux:
  ```bash
  ./scripts/setup-wrapper.sh
  ./gradlew bootRun
  ```

- Windows:
  ```bat
  scripts\setup-wrapper.bat
  gradlew.bat bootRun
  ```

该脚本会生成 `gradlew`/`gradlew.bat` 和 `gradle/wrapper/*` 文件，并将版本固定为 Gradle 8.8。
