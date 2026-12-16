use confirm.nu
use show-version.nu

# Input metadata is plain text, not markup.
def escape [value: string] {
    $value | str replace -a '&' '&amp;' | str replace -a '<' '&lt;' | str replace -a '>' '&gt;'
}

export def main []: record<apply: bool> -> nothing {
    let opts = $in
    let version = {} | show-version
    let inputs = open action.yml | get inputs | transpose name spec
    let rows = $inputs | each {|input|
        let value = $input.spec.default? | default '' | into string
        let cell = if $value == '' { '<em>—</em>' } else { $'<code>(escape $value)</code>' }
        let description = escape ($input.spec.description? | default '')
        $'                <tr><td><code>(escape $input.name)</code></td><td>($description)</td><td>($cell)</td></tr>'
    }
    let table = [
        '<table class="spec">'
        '              <thead><tr><th>Input</th><th>Description</th><th>Default</th></tr></thead>'
        '              <tbody>'
        ...$rows
        '              </tbody>'
        '            </table>'
    ] | str join (char nl)

    let html = open --raw site/index.html
    let start = '<!-- GENERATED:action-inputs:start -->'
    let end = '<!-- GENERATED:action-inputs:end -->'
    let parts = $html | split row $start
    if ($parts | length) != 2 or ($parts.1 | split row $end | length) != 2 {
        error make {msg: 'Expected one pair of action-inputs markers in site/index.html.'}
    }
    let tail = $parts.1 | split row $end | last
    let page = $"($parts.0)($start)\n            ($table)\n            ($end)($tail)"
        | str replace -r '<span id="version">[^<]+</span>' $'<span id="version">v($version)</span>'
    if not ('site/sunset.png' | path exists) or $'<span id="version">v($version)</span>' not-in $page {
        error make {msg: 'Missing site artwork or version label.'}
    }
    print $'site/index.html: ($rows | length) inputs, genv v($version)'
    if $opts.apply and $page != $html { $page | save --force site/index.html }
}

export def repl [] { confirm }
