# =======================================
# Manage primary IPs in the Hetzner Cloud
# =======================================


# ------------
# Local Values
# ------------

locals {
  output_primary_ips = [
    for primary_ip in hcloud_primary_ip.primary_ips : merge(primary_ip, {
      "rdns" = [
        for rdns in hcloud_rdns.primary_ip_rdns : rdns
          if(tostring(rdns.primary_ip_id) == tostring(primary_ip.id))
      ]
    })
  ]

  output_rdns        = [
    for name, rdns in hcloud_rdns.primary_ip_rdns : merge(rdns, {
      "name"            = name
      "primary_ip_name" = try(local.rdns[name].primary_ip, null)
    })
  ]
}


# -------------
# Output Values
# -------------

output "primary_ips" {
  description = "A list of all primary IP objects."
  value       = local.output_primary_ips
}

output "primary_ip_ids" {
  description = "A map of all primary IP objects indexed by ID."
  value       = {
    for primary_ip in local.output_primary_ips : primary_ip.id => primary_ip
  }
}

output "primary_ip_names" {
  description = "A map of all primary IP objects indexed by name."
  value       = {
    for primary_ip in local.output_primary_ips : primary_ip.name => primary_ip
  }
}

output "primary_ip_rdns" {
  description = "A list of all primary IP rDNS objects."
  value       = local.output_rdns
}

output "primary_ip_rdns_ids" {
  description = "A map of all primary IP rDNS objects indexed by ID."
  value       = {
    for rdns in local.output_rdns : rdns.id => rdns
  }
}

output "primary_ip_rdns_names" {
  description = "A map of all primary IP rDNS objects indexed by name."
  value       = {
    for rdns in local.output_rdns : rdns.name => rdns
  }
}
