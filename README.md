# Example registry for storing otel semantic convention schema structured for [Weaver](https://github.com/open-telemetry/weaver)

### Key Weaver CLI Commands

##### Validate your registry
weaver registry check -r registry/

##### Check with custom policies
weaver registry check -r registry/ --policy policies/custom_policies.rego

##### Generate Markdown docs (updates markers in existing .md files)
weaver registry update-markdown -r registry/ --target=markdown

##### Generate HTML docs to output/
weaver registry generate -r registry/ -t templates/ html

##### Generate Go constants
weaver registry generate -r registry/ -t templates/ go

##### Show diff between two versions
weaver registry diff -r registry/ --baseline-registry path/to/old-registry