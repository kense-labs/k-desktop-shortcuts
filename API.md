# 全局快捷键接口草案

建议导入名为 `desktop_shortcuts`。以下为讨论用伪签名，未承诺 K ABI。

```text
register_key(input, options) -> Result
shortcuts_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 窗口上下文及系统事件，首个夹具使用「为全局快捷键构造最小有效窗口上下文及系统事件，调用 register_key。对照组覆盖打开关闭两次并切换显示器」 |
| 成功 | 返回桌面状态和回执，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。关闭后不能再发出窗口回调 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
