---
name: pydantic-validator
description: Pydantic 模型校验规范 — D-Dev/D-Senior 编写 API 接口时遵循的 Pydantic BaseModel 模式
---

# Pydantic 校验规范

> 适用角色: D-Dev / D-Senior
> 触发时机: 编写或修改 API 端点、数据模型、配置类时

## 核心原则

所有对外接口（API endpoint、WebSocket、配置加载）的输入/输出必须使用 Pydantic BaseModel 校验。

## 标准模式

### 1. 请求/响应模型

```python
from pydantic import BaseModel, Field, validator

class FeeRequest(BaseModel):
    """费率查询请求"""
    exchange: str = Field(..., min_length=1, description="交易所名称")
    symbol: str = Field(..., pattern=r"^[A-Z]+/[A-Z]+$", description="交易对")
    amount: float = Field(..., gt=0, description="交易金额")

class FeeResponse(BaseModel):
    """费率查询响应"""
    maker_fee: float = Field(..., ge=0, le=1)
    taker_fee: float = Field(..., ge=0, le=1)
    timestamp: int
```

### 2. 配置类（Settings）

```python
from pydantic_settings import BaseSettings

class AppSettings(BaseSettings):
    """应用配置 — 必须有默认值和校验"""
    scan_interval: int = Field(default=30, ge=5, le=300)
    max_retry: int = Field(default=3, ge=1, le=10)
    api_token: str = Field(..., min_length=8)

    class Config:
        env_prefix = "ARBIFLOW_"
```

### 3. 必须校验的场景

| 场景 | 必须做 | 禁止做 |
|------|--------|--------|
| API 端点参数 | `Pydantic BaseModel` | 裸 `dict` 接收 |
| 数据库读出对象 | `.model_validate()` | 直接用 dict |
| 配置文件加载 | `BaseSettings` + `.env` | 手动 `os.getenv` |
| 外部 API 响应 | `BaseModel` + `try/except ValidationError` | 不校验直接用 |

### 4. 错误处理

```python
from pydantic import ValidationError

try:
    req = FeeRequest(**raw_data)
except ValidationError as e:
    logger.warning(f"参数校验失败: {e.error_count()} 个错误")
    raise HTTPException(status_code=422, detail=e.errors())
```

## 自检清单（D-Dev 完成任务卡前检查）

- [ ] 所有 API 端点的请求/响应都有 Pydantic 模型
- [ ] 所有 Field 都有 description
- [ ] 数值型字段都有 ge/le/gt/lt 约束
- [ ] 字符串型字段有 min_length 或 pattern
- [ ] 配置类继承 BaseSettings 且有环境变量前缀
