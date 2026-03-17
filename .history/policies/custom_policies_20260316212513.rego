# policies/custom_policies.rego
package semconv

# All ACME attributes must be prefixed with "acme."
deny[msg] {
  attr := input.groups[_].attributes[_]
  not startswith(attr.id, "acme.")
  not startswith(attr.id, "http.")
  msg := sprintf("Attribute '%s' must be prefixed with 'acme.'", [attr.id])
}

# All stable attributes require at least one example
deny[msg] {
  attr := input.groups[_].attributes[_]
  attr.stability == "stable"
  attr.type == "string"
  not attr.examples
  msg := sprintf("Stable string attribute '%s' must have examples", [attr.id])
}