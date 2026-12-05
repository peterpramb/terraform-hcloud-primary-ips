# =======================================
# Manage primary IPs in the Hetzner Cloud
# =======================================


# ------------
# Local Values
# ------------

locals {
  # Build a map of all provided primary IP objects, indexed by primary IP name:
  primary_ips = {
    for primary_ip in var.primary_ips : primary_ip.name => primary_ip
  }

  # Build a map of all provided primary IP rDNS objects, indexed by primary IP
  # name:
  rdns        = {
    for primary_ip in local.primary_ips : primary_ip.name => merge(primary_ip, {
      "primary_ip" = primary_ip.name
      "ip_address" = hcloud_primary_ip.primary_ips[primary_ip.name].ip_address
    }) if(try(primary_ip.dns_ptr, null) != null && primary_ip.dns_ptr != "")
  }
}


# -----------
# Primary IPs
# -----------

resource "hcloud_primary_ip" "primary_ips" {
  for_each          = local.primary_ips

  name              = each.value.name
  assignee_type     = each.value.target
  auto_delete       = false
  datacenter        = each.value.datacenter
  type              = each.value.type
  delete_protection = each.value.protection

  labels            = each.value.labels
}


# ---------------
# Primary IP rDNS
# ---------------

resource "hcloud_rdns" "primary_ip_rdns" {
  for_each      = local.rdns

  dns_ptr       = each.value.dns_ptr
  ip_address    = each.value.ip_address
  primary_ip_id = hcloud_primary_ip.primary_ips[each.value.primary_ip].id
}
