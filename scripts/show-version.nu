export def main []: record -> string {
    let heading = open --raw VERSION.MD | lines | first
    let version = $heading | str trim | str replace -r '^#*\s*v?' '' | split row ' ' | first
    if $version !~ '^[0-9]+\.[0-9]+\.[0-9]+(-[0-9A-Za-z.-]+)?$' {
        error make {msg: 'Expected a semantic version on the first line of VERSION.MD.'}
    }
    $version
}

export def repl [] { $in }
