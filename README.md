# SysMaintain-Toolbox

一个集成的系统维护工具箱，提供日常系统管理任务的自动化脚本。包含磁盘管理、用户管理、网络监控和备份操作四大模块。

## ✨ 特性

- **模块化设计**：按功能分类，易于维护和扩展
- **统一接口**：通过主脚本 `toolbox.sh` 统一调用
- **配置驱动**：支持自定义配置，适应不同环境
- **彩色输出**：友好的命令行界面，带颜色标识
- **安全优先**：关键操作需要 root 权限，包含基本验证

## 📁 项目结构

```
SysMaintain-Toolbox/
├── toolbox.sh                    # 主入口脚本
├── config/
│   └── toolbox.conf             # 配置文件
├── docs/                        # 文档目录
└── bin/
    ├── disk/                    # 磁盘管理工具
    │   ├── disk_usage_report.sh
    │   ├── find_large_files.sh
    │   ├── disk_alert.sh
    │   └── fsck_wrapper.sh
    ├── user/                    # 用户管理工具
    │   ├── batch_create_users.sh
    │   ├── batch_delete_users.sh
    │   ├── audit_permissions.sh
    │   ├── login_history.sh
    │   └── check_password_policy.sh
    ├── network/                 # 网络监控工具
    │   ├── netstat_monitor.sh
    │   ├── port_scan.sh
    │   ├── speedtest.sh
    │   └── firewall_manager.sh
    └── backup/                  # 备份工具
        ├── incremental_backup.sh
        ├── mysql_backup.sh
        ├── pg_backup.sh
        ├── backup_policy.sh
        └── restore_test.sh
```

## 🚀 快速开始

### 安装

```bash
# 克隆或下载项目
cd /root/SysMaintain-Toolbox

# 确保脚本有执行权限（已设置）
chmod +x toolbox.sh bin/*/*.sh
```

### 基本使用

```bash
# 查看帮助
./toolbox.sh help

# 查看版本和可用工具
./toolbox.sh version

# 查看配置
./toolbox.sh config
```

## 📖 使用指南

### 1. 磁盘管理 (disk)

#### 磁盘使用报告
```bash
./toolbox.sh disk report [threshold]
# 示例：超过85%标红
./toolbox.sh disk report 85
```

#### 查找大文件
```bash
./toolbox.sh disk find-large [directory] [size_in_MB]
# 示例：查找/home下大于500MB的文件
./toolbox.sh disk find-large /home 500
```

#### 磁盘空间告警
```bash
./toolbox.sh disk alert [threshold] [email]
# 示例：超过90%发送邮件
./toolbox.sh disk alert 90 admin@example.com
```

#### 文件系统检查
```bash
./toolbox.sh disk fsck [device]
# 示例：检查/dev/sda1
./toolbox.sh disk fsck /dev/sda1
```

### 2. 用户管理 (user)

#### 批量创建用户
```bash
./toolbox.sh user create [user_file]
# 文件格式：username:password:group
./toolbox.sh user create users.txt
```

#### 批量删除用户
```bash
./toolbox.sh user delete [user_file]
# 文件格式：username (每行一个)
./toolbox.sh user delete users.txt
```

#### 权限审计
```bash
./toolbox.sh user audit [directory]
# 示例：审计/etc目录
./toolbox.sh user audit /etc
```

#### 登录历史
```bash
./toolbox.sh user login [username]
# 查看所有用户或指定用户的登录历史
./toolbox.sh user login
./toolbox.sh user login root
```

#### 密码策略检查
```bash
./toolbox.sh user policy
# 检查密码策略合规性
```

### 3. 网络监控 (network)

#### 网络连接监控
```bash
./toolbox.sh network monitor [interval] [count]
# 示例：每5秒监控，共10次
./toolbox.sh network monitor 5 10
```

#### 端口扫描
```bash
./toolbox.sh network scan [host] [ports]
# 示例：扫描localhost的常用端口
./toolbox.sh network scan localhost 22,80,443,3306
```

#### 网络速度测试
```bash
./toolbox.sh network speed
# 测试网络连接和速度
```

#### 防火墙管理
```bash
./toolbox.sh network firewall [action] [port]
# 示例：
./toolbox.sh network firewall status
./toolbox.sh network firewall allow 8080
./toolbox.sh network firewall deny 3306
./toolbox.sh network firewall reset
```

### 4. 备份操作 (backup)

#### 增量备份
```bash
./toolbox.sh backup incremental [source] [dest]
# 示例：
./toolbox.sh backup incremental /home /backup
```

#### MySQL备份
```bash
./toolbox.sh backup mysql [user] [password] [database] [backup_dir]
# 示例：
./toolbox.sh backup mysql root password all
./toolbox.sh backup mysql root password mydb /backup/mysql
```

#### PostgreSQL备份
```bash
./toolbox.sh backup postgres [user] [database] [backup_dir]
# 示例：
./toolbox.sh backup postgres postgres all
./toolbox.sh backup postgres postgres mydb /backup/postgres
```

#### 备份策略管理
```bash
./toolbox.sh backup policy [action] [days] [backup_dir]
# 示例：
./toolbox.sh backup policy status
./toolbox.sh backup policy cleanup 30
./toolbox.sh backup policy verify
```

#### 恢复测试
```bash
./toolbox.sh backup restore [backup_file] [restore_dir]
# 示例：
./toolbox.sh backup restore /backup/mysql_backup.sql.gz /tmp/restore
```

## ⚙️ 配置

编辑 `config/toolbox.conf` 来自定义设置：

```bash
# 磁盘告警阈值
DISK_THRESHOLD=80

# 备份保留天数
BACKUP_RETENTION_DAYS=30

# 管理员邮箱
ADMIN_EMAIL="admin@localhost"

# 日志目录
LOG_DIR="/var/log/sysmaintain"

# 备份基础目录
BACKUP_BASE_DIR="/backup"
```

## 🔧 高级用法

### 定时任务集成

添加到 crontab 实现自动化：

```bash
# 每天凌晨2点检查磁盘空间
0 2 * * * /root/SysMaintain-Toolbox/toolbox.sh disk alert 85 admin@example.com

# 每周日凌晨3点审计权限
0 3 * * 0 /root/SysMaintain-Toolbox/toolbox.sh user audit

# 每天凌晨1点增量备份
0 1 * * * /root/SysMaintain-Toolbox/toolbox.sh backup incremental /home /backup
```

### Bash 别名

在 `~/.bashrc` 中添加快捷命令：

```bash
alias tb-disk='/root/SysMaintain-Toolbox/toolbox.sh disk report'
alias tb-audit='/root/SysMaintain-Toolbox/toolbox.sh user audit'
alias tb-backup='/root/SysMaintain-Toolbox/toolbox.sh backup incremental /home /backup'
```

### 日志记录

所有脚本都支持日志输出，您可以通过重定向保存日志：

```bash
./toolbox.sh disk report > /var/log/disk_report_$(date +%Y%m%d).log
./toolbox.sh user audit 2>&1 | tee /var/log/user_audit.log
```

## 🔍 脚本详解

### 磁盘管理脚本

- **disk_usage_report.sh**: 使用 `df` 命令显示磁盘使用情况，超过阈值标红
- **find_large_files.sh**: 使用 `find` 命令查找大文件，按大小排序
- **disk_alert.sh**: 检查磁盘使用率，超过阈值发送邮件告警
- **fsck_wrapper.sh**: 安全的文件系统检查包装器

### 用户管理脚本

- **batch_create_users.sh**: 从文件批量创建用户，支持密码和组设置
- **batch_delete_users.sh**: 从文件批量删除用户，自动清理主目录
- **audit_permissions.sh**: 检查世界可写文件、SUID/SGID文件等
- **login_history.sh**: 显示用户登录历史和当前登录状态
- **check_password_policy.sh**: 验证密码策略合规性

### 网络监控脚本

- **netstat_monitor.sh**: 实时监控网络连接和监听端口
- **port_scan.sh**: 快速端口扫描工具
- **speedtest.sh**: 网络速度和连通性测试
- **firewall_manager.sh**: iptables 规则管理

### 备份脚本

- **incremental_backup.sh**: 使用 rsync 实现增量备份
- **mysql_backup.sh**: MySQL 数据库备份和压缩
- **pg_backup.sh**: PostgreSQL 数据库备份
- **backup_policy.sh**: 备份策略和清理管理
- **restore_test.sh**: 备份恢复测试工具

## ⚠️ 注意事项

1. **权限要求**: 大部分脚本需要 root 权限运行
2. **备份安全**: 重要数据备份前请确认目标目录权限
3. **生产环境**: 建议先在测试环境验证脚本功能
4. **依赖检查**: 确保系统安装了必要的工具（rsync, mysql, postgres等）
5. **数据安全**: 删除操作前请仔细确认参数

## 🛠️ 故障排除

### 常见问题

**问题**: 脚本没有执行权限
```bash
chmod +x toolbox.sh bin/*/*.sh
```

**问题**: 配置文件未找到
```bash
# 检查配置文件是否存在
ls -la config/toolbox.conf
```

**问题**: 权限不足
```bash
# 使用 sudo 运行
sudo ./toolbox.sh disk report
```

**问题**: 工具命令未找到
```bash
# 安装必要工具
apt-get install rsync mysql-client postgresql-client mailutils
```

## 🤝 贡献

欢迎提交改进和新功能：
1. 在相应模块添加新脚本
2. 更新配置文件
3. 改进文档

## 📄 许可证

本项目采用 MIT 许可证，可自由使用和修改。

## 📞 支持

如有问题或建议，请通过以下方式联系：
- 查看脚本内注释了解详细用法
- 检查系统日志获取错误信息
- 阅读各脚本的帮助信息

---

**版本**: 1.0.0
**最后更新**: 2025-12-24
**作者**: SysMaintain-Toolbox