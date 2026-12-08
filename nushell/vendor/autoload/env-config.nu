if (which ^rustup | is-not-empty) {
    load-env {
        RUSTUP_DIST_SERVER: "https://mirrors.cernet.edu.cn/rustup",
        RUSTUP_UPDATE_ROOT: "https://mirrors.cernet.edu.cn/rustup/rustup"
    }
}

if (which ^mix | is-not-empty) {
    let parallel_deps: int = [1 ((sys cpu | length) // 2)] | math max
    load-env {
        MIX_OS_DEPS_COMPILE_PARTITION_COUNT: $parallel_deps
    }
}

$env.config.show_banner = false
$env.config.completions.algorithm = "fuzzy"
$env.config.highlight_resolved_externals = true
$env.config.color_config = {shape_external: red_bold,
                            shape_external_resolved: green_bold,
                            shape_internalcall: green_bold,
                            shape_externalarg: white}
$env.config.cursor_shape = {emacs: line}

if (which ^carapace | is-not-empty) {
    $env.config.completions.external.completer = {|place|
        with-env {
            CARAPACE_COLOR: 0,
            CARAPACE_SHELL: "nushell"
        } {
            carapace $place.command.0 nushell ...$place.command | from json
        }
    }
} else {
    use std/log
    log warning "Can NOT find carapace. Completions for cargo or git will be NOT available."
}
