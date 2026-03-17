# policies/custom_policies.rego
package semconv

# All moonkev.github.io attributes must be prefixed with "moonkev.github.io."
deny[msg] {
  attr := input.groups[_].attributes[_]
  not startswith(attr.id, "moonkev.github.io.")
  not startswith(attr.id, "http.")
  msg := sprintf("Attribute '%s' must be prefixed with 'moonkev.github.io.' or 'http.'", [attr.id])
}

# All stable attributes require at least one example
deny[msg] {
  attr := input.groups[_].attributes[_]
  attr.stability == "stable"
  attr.type == "string"
  not attr.examples
  msg := sprintf("Stable string attribute '%s' must have examples", [attr.id])
}