export def main []: record<apply: bool> -> record<apply: bool> {
    let opts = $in
    if (input $'apply = ($opts.apply). Keep it? [Y/n] ') =~ '(?i)^n' {
        return {apply: (not $opts.apply)}
    }
    $opts
}
