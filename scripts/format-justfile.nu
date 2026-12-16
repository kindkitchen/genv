use confirm.nu

export def main []: record<apply: bool> -> nothing {
    if $in.apply { ^just --fmt --unstable } else { ^just --fmt --unstable --check }
}

export def repl [] { confirm }
