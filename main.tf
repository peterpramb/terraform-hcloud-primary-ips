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
  # name (for IPv4), or primary IP name and hostnum (for IPv6). With IPv6, append
  # each provided hostnum to the provisioned IPv6 network to form the final IPv6
  # address:
  rdns        = merge(
    {
      for primary_ip in local.primary_ips : primary_ip.name => merge(primary_ip, {
        "primary_ip" = primary_ip.name
        "ip_address" = hcloud_primary_ip.primary_ips[primary_ip.name].ip_address
      }) if(primary_ip.type == "ipv4" &&
           try(primary_ip.dns_ptr, null) != null && primary_ip.dns_ptr != "")
    },
    {
      for primary_ip in flatten([
        for primary_ip in local.primary_ips : [
          for rdns in primary_ip.dns_ptr6 : merge(primary_ip, {
            "dns_ptr"    = rdns[0]
            "primary_ip" = primary_ip.name
            "host_num6"  = rdns[1]
            "ip_address" = format("%s%s",
              hcloud_primary_ip.primary_ips[primary_ip.name].ip_address, rdns[1])
          }) if(try(primary_ip.dns_ptr6, null) != null && rdns[0] != "" &&
               rdns[1] != "")
        ] if(primary_ip.type == "ipv6")
      ]) : "${primary_ip.name}:${primary_ip.host_num6}" => primary_ip
    }
  )
}


# -----------
# Primary IPs
# -----------

resource "hcloud_primary_ip" "primary_ips" {
  for_each          = local.primary_ips

  name              = each.value.name
  auto_delete       = false
  location          = each.value.location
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
