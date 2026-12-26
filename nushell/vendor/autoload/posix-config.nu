# Linux/macOS 配置
do --env {
    let kernel_name = uname | get kernel-name
    if $kernel_name != Windows_NT {
        load-env {LANG: zh_CN.UTF-8}
    }

    if ($kernel_name == Linux and $env has XDG_RUNTIME_DIR) {
        load-env {SSH_AUTH_SOCK: $"($env.XDG_RUNTIME_DIR)/ssh-agent.socket"}
    }

    # WSL + Windows Terminal 下启用 truecolor
    if ($kernel_name == Linux and $env has WT_SESSION) {
        load-env {COLORTERM: truecolor}
    }
}
