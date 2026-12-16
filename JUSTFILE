set shell := ["nu", "-c"]

[private]
default:
    @just --list

[private]
_run *words:
    @nu -n scripts/main.nu {{ words }}

# Generate the site reference.
build *args: (_run "build" args)

# Update usage examples.
bump *args: (_run "bump" args)

# Read the current version.
show *args: (_run "show" args)

# Format the Justfile.
format *args: (_run "format" args)

[private]
site *args: (_run "site" args)

[private]
version *args: (_run "version" args)

[private]
justfile *args: (_run "justfile" args)

[private]
v: (show "version")

[private]
fmt *args: (_run "format" "justfile" args)
