# k-config-kcl

K 语言的配置语言适配库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

KCL 单层命名块及属性，支持行注释，不求值表达式。最多 128 项，保留行号和层号，整层提交，不解码反斜线转义。

## 使用

```k
import config_kcl from "kense-labs/k-config-kcl@main";
```

[实际接口](config_kcl.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为8 个键的所有二元组合，同层重复诊断及跨层回滚。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
