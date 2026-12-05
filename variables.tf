# =======================================
# Manage primary IPs in the Hetzner Cloud
# =======================================


# ---------------
# Input Variables
# ---------------

variable "primary_ips" {
  description = "The list of primary IP objects to be managed. Each primary IP object supports the following parameters: 'name' (string, required), 'location' (string, required), 'type' (string, required), 'dns_ptr' (string, IPv4 only, optional), 'dns_ptr6' (list of name/hostnum tuples, IPv6 only, optional), 'protection' (bool, optional), 'labels' (map of KV pairs, optional)."

  type        = list(
    object({
      name       = string
      location   = string
      type       = string
      dns_ptr    = string
      dns_ptr6   = list(tuple([string, string]))
      protection = bool
      labels     = map(string)
    })
  )

  default     = [
    {
      name       = "primary_ip-1"
      location   = "nbg1"
      type       = "ipv4"
      dns_ptr    = null
      dns_ptr6   = []
      protection = false
      labels     = {}
    }
  ]

  validation {
    condition     = can([
      for primary_ip in var.primary_ips : regex("\\w+", primary_ip.name)
    ])
    error_message = "All primary IPs must have a valid 'name' attribute specified."
  }

  validation {
    condition     = can([
      for primary_ip in var.primary_ips : regex("\\w+", primary_ip.location)
    ])
    error_message = "All primary IPs must have a valid 'location' attribute specified."
  }

  validation {
    condition     = can([
      for primary_ip in var.primary_ips : regex("\\w+", primary_ip.type)
    ])
    error_message = "All primary IPs must have a valid 'type' attribute specified."
  }
}
