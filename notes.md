# 项目一 · 黑盒业务测绘记录（RuoYi-Vue）

> 证据标注：【抓包】DevTools Network；【前端源码】RuoYi-Vue3/src；【后端源码】RuoYi-Vue；【数据库】MySQL/Redis 实测。

## 一、业务测绘表

| 业务域 | 页面(菜单) | 后端接口前缀 | 核心操作 | 涉及状态/字段 | 异常表现 |
|--------|-----------|-------------|---------|--------------|---------|
| 认证 | 登录页 | /login, /getInfo, /getRouters, /logout | 登录/退出/改密 | 未登录→已登录→已退出 | 密码错误抛 UserPasswordNotMatchException；401 弹重登框跳登录页 |
| 用户管理 | 系统管理-用户管理 | /system/user | 增删改查、分配角色、重置密码、导入导出 | status(0正常1停用) del_flag(0存在2删除) | 登录名唯一校验；删除二次确认；停用后不可登录；逻辑删除记录仍在库 |
| 角色管理 | 系统管理-角色管理 | /system/role | 新增角色、勾菜单权限、数据权限 | role_key data_scope del_flag | 角色名/权限标识重复拦截；超管 admin 不可改不可删；被用户引用时拦截 |
| 菜单管理 | 系统管理-菜单管理 | /system/menu | 目录/菜单/按钮三类节点 | menu_type(M目录 C菜单 F按钮) parent_id perms | 存在子菜单不允许删；被角色引用不允许删；物理删除 |
| 部门管理 | 系统管理-部门管理 | /system/dept | 树形增删改 | parent_id ancestors del_flag | 存在子部门/部门下有用户时不允许删；逻辑删除 |
| 岗位管理 | 系统管理-岗位管理 | /system/post | 增删改 | post_code status（无 del_flag） | 物理删除；被用户引用时拦截 |
| 字典管理 | 系统管理-字典管理 | /system/dict/type, /system/dict/data | 字典类型+字典项 | dict_type dict_label dict_value status | 字典类型被字典项引用时不可删；库存 value、显示 label |
| 参数设置 | 系统管理-参数设置 | /system/config | 增删改查参数 | config_key config_value | 内置参数不可删 |
| 在线用户 | 系统监控-在线用户 | /monitor/online | 查看/强退 | 会话存 Redis 不落库 | 强退即删 Redis 会话，用户被踢下线 |
| 登录日志 | 系统监控-登录日志 | /monitor/logininfor | 查询登录记录 | status msg login_time ipaddr | 只读，异步落库 |
| 操作日志 | 系统监控-操作日志 | /monitor/operlog | 查询业务操作记录 | business_type oper_url status oper_name | 只读；后端 @Log 注解 + AOP 切面落库 |

## 二、状态机

### 1. 登录态流转

```
未认证 ──POST /login（校验账号密码+验证码，BCrypt 比对）──▶ 已认证
  ▲                                                        │
  │                                                        ├─ 退出 /logout（删 Redis 会话）
  │                                                        ├─ token 过期 / 401
  └──────────────────────────────────────────────────────┘
```

- 登录成功：签发 JWT（HS512，payload 仅 `sub` + `login_user_key`），整个 LoginUser 存 Redis；【抓包】【后端源码】
- 后续请求：请求头 `Authorization: Bearer <JWT>`；【抓包】
- 滑动续期：临近过期（阈值 20 分钟）自动刷新 Redis 过期时间；【后端源码】TokenService
- 401：HTTP 状态行 200，业务体 `code:401`，前端按 body.code 判定跳登录；【抓包】【前端源码】request.js

### 2. 用户记录流转

```
新增 ──POST /system/user──▶ 已保存(sys_user, del_flag=0, status=0)
                              │
                  ┌───────────┼────────────┐
                  ▼           ▼            ▼
                编辑        停用status=1   逻辑删除 del_flag=2
```

- 逻辑删除：记录仍在库，`del_flag=2`；岗位表 `sys_post`、菜单表 `sys_menu` 无 del_flag，物理删除；【数据库】【后端源码】
- `status`（0 正常/1 停用）与 `del_flag`（0 存在/2 删除）是两个独立标记。

## 三、接口清单

### 3.1 全局约定

| 观察点 | 结论 | 证据 |
|--------|------|------|
| 响应包装 | AjaxResult：`code/msg/data`；列表 TableDataInfo：`total/rows/code/msg` | 【后端源码】 |
| 业务码 | 200 成功 / 401 未认证 / 500 业务异常 / 601 警告 | 【抓包】【前端源码】errorCode.js |
| 鉴权 | 请求头 `Authorization: Bearer <JWT>` | 【抓包】 |
| 分页 | 入参 `pageNum/pageSize`，出参 `total/rows` | 【抓包】 |
| 导出 | 返回 xlsx blob 流，Content-Type spreadsheetml | 【抓包】 |
| 长连接 | `ws://localhost/?token=...` 是 Vite HMR（101 Switching Protocols），非业务 WebSocket | 【抓包】 |

### 3.2 认证域

| 接口 | 方法 | 用途 | 权限 | 响应结构 |
|------|------|------|------|---------|
| /login | POST | 登录，返回 token | 无 | AjaxResult(token) |
| /getInfo | GET | 用户信息 / roles / permissions | 登录 | AjaxResult(user, roles, permissions) |
| /getRouters | GET | 动态路由菜单树 | 登录 | AjaxResult(路由树) |
| /logout | POST | 退出，清 Redis 会话 | 登录 | AjaxResult |

### 3.3 用户域 `/system/user`

| 前端方法 | 接口 | 方法 | 权限标识 | 响应 |
|---------|------|------|---------|------|
| listUser | /system/user/list | GET | system:user:list | TableDataInfo |
| getUser | /system/user/{userId} | GET | system:user:query | AjaxResult |
| addUser | /system/user | POST | system:user:add | AjaxResult |
| updateUser | /system/user | PUT | system:user:edit | AjaxResult |
| delUser | /system/user/{userIds} | DELETE | system:user:remove | AjaxResult |
| resetUserPwd | /system/user/resetPwd | PUT | system:user:resetPwd | AjaxResult |
| changeUserStatus | /system/user/changeStatus | PUT | system:user:edit | AjaxResult |
| getAuthRole | /system/user/authRole/{userId} | GET | system:user:query | AjaxResult |
| updateAuthRole | /system/user/authRole | PUT | system:user:edit | AjaxResult |
| deptTreeSelect | /system/user/deptTree | GET | system:user:list | AjaxResult |

### 3.4 角色域 `/system/role`

| 前端方法 | 接口 | 方法 | 权限标识 | 响应 |
|---------|------|------|---------|------|
| listRole | /system/role/list | GET | system:role:list | TableDataInfo |
| getRole | /system/role/{roleId} | GET | system:role:query | AjaxResult |
| addRole | /system/role | POST | system:role:add | AjaxResult |
| updateRole | /system/role | PUT | system:role:edit | AjaxResult |
| dataScope | /system/role/dataScope | PUT | system:role:edit | AjaxResult |
| changeRoleStatus | /system/role/changeStatus | PUT | system:role:edit | AjaxResult |
| delRole | /system/role/{roleIds} | DELETE | system:role:remove | AjaxResult |
| allocatedUserList | /system/role/authUser/allocatedList | GET | system:role:list | TableDataInfo |
| unallocatedUserList | /system/role/authUser/unallocatedList | GET | system:role:list | TableDataInfo |
| authUserCancel | /system/role/authUser/cancel | PUT | system:role:edit | AjaxResult |
| authUserCancelAll | /system/role/authUser/cancelAll | PUT | system:role:edit | AjaxResult |
| authUserSelectAll | /system/role/authUser/selectAll | PUT | system:role:edit | AjaxResult |
| deptTreeSelect | /system/role/deptTree/{roleId} | GET | system:role:query | AjaxResult |

### 3.5 菜单域 `/system/menu`

| 前端方法 | 接口 | 方法 | 权限标识 | 响应 |
|---------|------|------|---------|------|
| listMenu | /system/menu/list | GET | system:menu:list | AjaxResult（树） |
| getMenu | /system/menu/{menuId} | GET | system:menu:query | AjaxResult |
| treeselect | /system/menu/treeselect | GET | 无（登录即可） | AjaxResult |
| roleMenuTreeselect | /system/menu/roleMenuTreeselect/{roleId} | GET | 无（登录即可） | AjaxResult |
| addMenu | /system/menu | POST | system:menu:add | AjaxResult |
| updateMenu | /system/menu | PUT | system:menu:edit | AjaxResult |
| updateMenuSort | /system/menu/updateSort | PUT | system:menu:edit | AjaxResult |
| delMenu | /system/menu/{menuId} | DELETE | system:menu:remove | AjaxResult |

### 3.6 部门域 `/system/dept`

| 前端方法 | 接口 | 方法 | 权限标识 | 响应 |
|---------|------|------|---------|------|
| listDept | /system/dept/list | GET | system:dept:list | AjaxResult（树） |
| listDeptExcludeChild | /system/dept/list/exclude/{deptId} | GET | system:dept:list | AjaxResult |
| getDept | /system/dept/{deptId} | GET | system:dept:query | AjaxResult |
| addDept | /system/dept | POST | system:dept:add | AjaxResult |
| updateDept | /system/dept | PUT | system:dept:edit | AjaxResult |
| updateDeptSort | /system/dept/updateSort | PUT | system:dept:edit | AjaxResult |
| delDept | /system/dept/{deptId} | DELETE | system:dept:remove | AjaxResult |

## 四、前端模块结构笔记

| 模块 | 文件 | 职责 |
|------|------|------|
| 请求层 | src/utils/request.js | axios 实例 baseURL=/dev-api，timeout 10000；请求拦截从 Cookie 取 token 注入 Bearer；GET 拼 params，POST/PUT 1 秒内同 URL 同数据防重复提交；响应拦截按 body.code 分支，401 弹重登→logOut→跳 /index，blob/arraybuffer 直返；download() 用 file-saver 落盘并校验 |
| 接口层 | src/api/system/*.js | RESTful 封装；GET 走 params，POST/PUT 走 data |
| 用户状态 | src/store/modules/user.js | state: token/roles/permissions/id/name/nickName/avatar；actions: login / getInfo / logOut；token 持久化 Cookie，roles/permissions 内存态；getInfo 时 roles 空给 ROLE_DEFAULT，处理初始密码/过期提示 |
| 路由状态 | src/store/modules/permission.js | generateRoutes 调 getRouters；filterAsyncRouter 把后端 component 字符串转组件（Layout/ParentView/InnerLink 特殊处理，其余 loadView 经 import.meta.glob 匹配 views/**/*.vue）；最终 = constantRoutes 静态路由 + 后端动态路由 |
| 权限指令 | src/directive/permission/hasPermi.js、hasRole.js | 读 store.permissions/roles；`*:*:*` / admin 放行；否则 includes 匹配，无权限 removeChild 移除 DOM（仅体验层） |
| 全局守卫 | src/permission.js | 白名单 /login、/register；有 token 且 roles 空（刷新后内存丢失）→ getInfo + generateRoutes + addRoute 重新导航；无 token 跳 /login?redirect= |

## 五、后端源码核对记录

### 5.1 分层架构

```
浏览器(Vue3)
  │ HTTP /dev-api 代理 → 8080
  ▼
JwtAuthenticationTokenFilter  解析 Bearer JWT → Redis 取 LoginUser 放入安全上下文
  ▼
Controller（system / monitor / tool 分域）
  │ @PreAuthorize("@ss.hasPermi('...')") 接口级权限校验
  │ @Log 注解 → AOP 切面写 sys_oper_log
  ▼
Service（ISysXxxService / impl）
  ▼
Mapper（MyBatis XML）→ MySQL(ry-vue)；Redis 存令牌 / 字典 / 参数
```

### 5.2 鉴权链路

- 登录：SysLoginController.login → SysLoginService 校验账号密码 + 验证码 → TokenService.createToken：生成 UUID `login_user_key`，LoginUser 存 Redis（带过期），JWT claims 放 username + UUID。【后端源码】
- 请求：JwtAuthenticationTokenFilter → getLoginUser：解析 JWT 取 UUID → Redis 取 LoginUser → 放入上下文；临期自动 refreshToken 续期。【后端源码】
- 权限判断：PermissionService（`@ss`）：`permissions.contains("*:*:*") || contains(权限串)`；角色同理，admin 放行。【后端源码】
- 密码：BCryptPasswordEncoder 哈希入库，matches(rawPassword, 库内哈希) 比对；后端链路无 RSA 解密步骤。【后端源码】
- 前端 jsencrypt 用途：仅用于「记住密码」——勾选 rememberMe 时把 `encrypt(password)` 存入 Cookie，下次打开 `decrypt` 回填表单；登录提交 `userStore.login(loginForm.value)` 传的是明文 password，**登录请求明文传输**。公私钥硬编码在前端 jsencrypt.js，仅作 Cookie 混淆，非传输加密。【前端源码】views/login.vue、utils/jsencrypt.js

### 5.3 RBAC 与表结构核对

| 实体 | 表 | 核心字段 | 关联表 |
|------|----|---------|--------|
| 用户 | sys_user | user_id, user_name, nick_name, dept_id, status, del_flag | sys_user_post, sys_user_role |
| 角色 | sys_role | role_id, role_name, role_key, status, data_scope, del_flag | sys_user_role, sys_role_menu, sys_role_dept |
| 菜单 | sys_menu | menu_id, menu_name, parent_id, path, component, perms, menu_type | sys_role_menu |
| 部门 | sys_dept | dept_id, parent_id, ancestors | sys_role_dept |
| 岗位 | sys_post | post_id, post_code, post_name, post_sort, status（无 del_flag） | sys_user_post |
| 字典 | sys_dict_type / sys_dict_data | dict_type, dict_label, dict_value | — |

- 按用户查菜单 SQL join 链：`sys_menu m → sys_role_menu rm → sys_user_role ur → sys_role ro`，where ur.user_id。【后端源码】SysMenuMapper.xml
- 超管 admin 不在 sys_role_menu 存关联，代码层直接放行，permissions=`*:*:*`。【后端源码】
- 菜单三级：M 目录 / C 菜单 / F 按钮；动态路由只取 M、C（selectMenuTreeAll: menu_type in ('M','C') and status=0）。【后端源码】
- 树组装：SQL 查平铺列表，Service 层 buildMenuTree / buildDeptTree 按 parent_id 内存递归挂 children；部门 ancestors 存祖先链（如 0,100,101）。【后端源码】
- 数据范围：角色/部门列表 SQL 注入 `${params.dataScope}`，由 @DataScope 注解 + AOP 根据角色 data_scope 生成；1 全部 / 2 自定义 / 3 本部门 / 4 本部门及以下 / 5 仅本人。【后端源码】

### 5.4 三域核对差异

| 维度 | 角色 | 菜单 | 部门 |
|------|------|------|------|
| 列表包装 | TableDataInfo 分页 | AjaxResult 树 | AjaxResult 树 |
| 逻辑删除 | del_flag='0' | 无（物理删除） | del_flag='0' |
| 数据范围注入 | ${params.dataScope} | 无 | ${params.dataScope} |
| 主表 join | 用户/部门（数据范围） | 单表 | 单表 |
| 删除前校验 | 超管保护 / 数据范围 | 子菜单存在、被角色引用 | 子部门存在、部门下有用户 |

## 六、猜对 / 猜错清单

| 条目 | 黑盒推测 | 源码核对结论 | 备注 |
|------|---------|-------------|------|
| 鉴权模型 | JWT + Redis 会话 | 一致：JWT 存 UUID，详情在 Redis，滑动续期 | — |
| 权限双层 | 前端隐藏按钮 + 后端拦截 | 一致：前端指令仅体验层，后端 @PreAuthorize 强制拦截 | — |
| 响应包装 | code/msg/data + total/rows | 一致：AjaxResult / TableDataInfo | — |
| 菜单删除 | 曾推测逻辑删除 | 实为物理删除 `delete from sys_menu`，删前校验子节点与角色引用 | 已修正 |
| 岗位删除 | 骨架误记 del_flag | 实为物理删除，sys_post 无 del_flag 字段 | 已修正 |
| 密码存储 | 前端有 jsencrypt.js，疑 RSA 传输 | 登录请求明文传输；jsencrypt 仅用于记住密码 Cookie 的 encrypt/decrypt 混淆；后端 BCrypt 哈希入库、matches 明文比对，无 RSA 解密 | 已定论 |

## 七、待办

- [x] 前端登录页 jsencrypt 用途核实：仅记住密码 Cookie 加解密，登录请求明文传输（见 5.2、第六节）。
- [x] 架构图（产出物 2）：四层分层 + 每条边证据标注，已交付 HTML 画布。
- [ ] （可选）mitmproxy 批量导出接口清单，落 requests.jsonl。

> （注：部分内容由豆包 AI 生成）