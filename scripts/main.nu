use build-site.nu
use bump-version.nu
use show-version.nu
use format-justfile.nu
cd ($env.FILE_PWD | path dirname)

def main [] { help main.nu }

# List commands with this action or target.
def matching [word: string] {
    help commands | where name =~ '^main\.nu \S+ \S+$'
        | each {|it| let words = $it.name | split row ' '; {action: $words.1, target: $words.2, description: $it.description} }
        | where {|it| $word in [$it.action $it.target] }
}

def --wrapped "main build" [...rest] { matching build }
def --wrapped "main bump" [...rest] { matching bump }
def --wrapped "main show" [...rest] { matching show }
def --wrapped "main format" [...rest] { matching format }
def --wrapped "main site" [...rest] { matching site }
def --wrapped "main version" [...rest] { matching version }
def --wrapped "main justfile" [...rest] { matching justfile }

# Generate the website input reference from action.yml.
def "main build site" [--apply, --repl] {
    {apply: $apply} | if $repl { build-site repl } else { $in } | build-site
}

# Read and validate the first heading of VERSION.MD.
def "main show version" [--repl] {
    {} | if $repl { show-version repl } else { $in } | show-version
}

# Update the action version in the usage examples.
def "main bump version" [--apply, --repl] {
    {apply: $apply} | if $repl { bump-version repl } else { $in } | bump-version
}

# Check the Justfile format or apply it.
def "main format justfile" [--apply, --repl] {
    {apply: $apply} | if $repl { format-justfile repl } else { $in } | format-justfile
}
