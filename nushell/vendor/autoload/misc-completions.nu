module completions {
    def "carapace complete" [place: record] {
        with-env {
            CARAPACE_COLOR: 0,
            CARAPACE_SHELL: "nushell"
        } {
            ^carapace $place.command.0 nushell ...$place.command | from json
        }
    }

    export extern cargo [
        ...args: string@"carapace complete"
    ]

    export extern fd [
        ...args: string@"carapace complete"
    ]

    export extern git [
        ...args: string@"carapace complete"
    ]

    export extern pacman [
        ...args: string@"carapace complete"
    ]

    export extern typst [
        ...args: string@"carapace complete"
    ]

    export extern yay [
        ...args: string@"carapace complete"
    ]

    export extern zellij [
        ...args: string@"carapace complete"
    ]
}

export use completions *
