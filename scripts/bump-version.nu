use confirm.nu
use show-version.nu
use build-site.nu

export def main []: record<apply: bool> -> nothing {
    let opts = $in
    let version = {} | show-version
    let readme = open --raw README.md
    let ref = 'kindkitchen/genv@v[0-9]+\.[0-9]+\.[0-9]+(?:-[0-9A-Za-z.-]+)?'
    if $readme !~ $ref { error make {msg: 'Missing action reference in README.md.'} }
    let next = $readme | str replace -ar $ref $'kindkitchen/genv@v($version)'
    $opts | build-site
    print $'README.md: use kindkitchen/genv@v($version)'
    if $opts.apply and $next != $readme { $next | save --force README.md }
}

export def repl [] { confirm }
