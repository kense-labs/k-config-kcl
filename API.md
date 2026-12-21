# 配置语言适配接口草案

建议导入名为 `config_kcl`。以下为讨论用伪签名，未承诺 K ABI。

```text
reset(cfg)
count(cfg) -> i64
find_key(cfg, name) -> i64
has(cfg, name) -> bool
get(cfg, name) -> const u8[:]
get_or(cfg, name, fallback) -> const u8[:]
get_i64(cfg, name, fallback) -> i64
parse_kcl(cfg, text, layer, err) -> bool
kcl_diagnostic(err) -> u8[>..]
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 配置层与字段声明，首个夹具使用「为配置语言适配构造最小有效配置层与字段声明，调用 parse_kcl。对照组覆盖默认值、空文件和显式覆盖」 |
| 成功 | 返回配置结果及来源，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。同层冲突返回键路径 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
