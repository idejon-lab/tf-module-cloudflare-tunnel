variable "name" {
  type        = string
  description = "Caller-selected resource name; never silently truncated."
  validation {
    condition     = length(var.name) >= 2 && length(var.name) <= 64 && can(regex("^[a-zA-Z0-9][a-zA-Z0-9-]+$", var.name))
    error_message = "Use 2–64 letters, numbers, or hyphens, starting with a letter or number."
  }
}
variable "account_id" {
  type        = string
  description = "Existing Cloudflare account ID."

}
