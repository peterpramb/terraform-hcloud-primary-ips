[![License](https://img.shields.io/github/license/peterpramb/terraform-hcloud-primary-ips)](https://github.com/peterpramb/terraform-hcloud-primary-ips/blob/master/LICENSE)
[![Latest Release](https://img.shields.io/github/v/release/peterpramb/terraform-hcloud-primary-ips?sort=semver)](https://github.com/peterpramb/terraform-hcloud-primary-ips/releases/latest)
[![Terraform Version](https://img.shields.io/badge/terraform-%E2%89%A5%201.13-623ce4)](https://www.terraform.io)


# terraform-hcloud-primary-ips

[Terraform](https://www.terraform.io) module for managing primary IPs in the [Hetzner Cloud](https://www.hetzner.com/cloud).

It implements the following [provider](#providers) resources:

- [hcloud\_primary\_ip](https://registry.terraform.io/providers/hetznercloud/hcloud/latest/docs/resources/primary_ip)
- [hcloud\_rdns](https://registry.terraform.io/providers/hetznercloud/hcloud/latest/docs/resources/rdns)


## Usage

```terraform
module "primary_ip" {
  source      = "github.com/peterpramb/terraform-hcloud-primary-ips?ref=<release>"

  primary_ips = [
    {
      name       = "server-1:ipv4"
      location   = "nbg1"
      type       = "ipv4"
      dns_ptr    = "server-1.example.net"
      dns_ptr6   = []
      protection = true
      labels     = {
        "managed"    = "true"
        "managed_by" = "Terraform"
      }
    },
    {
      name       = "server-1:ipv6"
      location   = "nbg1"
      type       = "ipv6"
      dns_ptr    = null
      dns_ptr6   = [
        ["server-1.example.net", "1"]
      ]
      protection = true
      labels     = {
        "managed"    = "true"
        "managed_by" = "Terraform"
      }
    }
  ]
}
```


## Requirements

| Name | Version |
|------|---------|
| [terraform](https://www.terraform.io) | &ge; 1.13 |


## Providers

| Name | Version |
|------|---------|
| [hcloud](https://registry.terraform.io/providers/hetznercloud/hcloud) | &ge; 1.62 |


## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|:----:|:-------:|:--------:|
| primary\_ips | List of primary IP objects to be managed. | list(map([*primary\_ip*](#primary_ip))) | See [below](#defaults) | yes |


#### *primary\_ip*

| Name | Description | Type | Required |
|------|-------------|:----:|:--------:|
| [name](https://registry.terraform.io/providers/hetznercloud/hcloud/latest/docs/resources/primary_ip#name) | Unique name of the primary IP. | string | yes |
| [location](https://registry.terraform.io/providers/hetznercloud/hcloud/latest/docs/resources/primary_ip#location) | Name of the location to create the primary IP in. | string | yes |
| [type](https://registry.terraform.io/providers/hetznercloud/hcloud/latest/docs/resources/primary_ip#type) | Address type of the primary IP. | string | yes |
| [dns\_ptr](https://registry.terraform.io/providers/hetznercloud/hcloud/latest/docs/resources/rdns#dns_ptr) | The DNS name the primary IPv4 address should resolve to. | string | no |
| dns\_ptr6 | The DNS name(s) the primary IPv6 address(es) should resolve to. | list(tuple([*dns\_ptr6*](#dns_ptr6)) | no |
| [protection](https://registry.terraform.io/providers/hetznercloud/hcloud/latest/docs/resources/primary_ip#delete_protection) | Protect primary IP from deletion. | bool | no |
| [labels](https://registry.terraform.io/providers/hetznercloud/hcloud/latest/docs/resources/primary_ip#labels) | Map of user-defined labels. | map(string) | no |


#### *dns\_ptr6*

| Index | Description | Type | Required |
|:-----:|-------------|:----:|:--------:|
| \[0] | The DNS name the primary IPv6 address should resolve to. | string | yes |
| \[1] | The *host* part of the primary IPv6 address. | string | yes |


### Defaults

```terraform
primary_ips = [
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
```


## Outputs

| Name | Description |
|------|-------------|
| primary\_ips | List of all primary IP objects. |
| primary\_ip\_ids | Map of all primary IP objects indexed by ID. |
| primary\_ip\_names | Map of all primary IP objects indexed by name. |
| primary\_ip\_rdns | List of all primary IP rDNS objects. |
| primary\_ip\_rdns\_ids | Map of all primary IP rDNS objects indexed by ID. |
| primary\_ip\_rdns\_names | Map of all primary IP rDNS objects indexed by name. |


### Defaults

```terraform
primary_ips = [
  {
    "assignee_id" = 0
    "assignee_type" = "unassigned"
    "auto_delete" = false
    "delete_protection" = false
    "id" = "11011913"
    "ip_address" = "192.0.2.1"
    "labels" = {}
    "location" = "nbg1"
    "name" = "primary_ip-1"
    "rdns" = []
    "type" = "ipv4"
  },
]

primary_ip_ids = {
  "11011913" = {
    "assignee_id" = 0
    "assignee_type" = "unassigned"
    "auto_delete" = false
    "delete_protection" = false
    "id" = "11011913"
    "ip_address" = "192.0.2.1"
    "labels" = {}
    "location" = "nbg1"
    "name" = "primary_ip-1"
    "rdns" = []
    "type" = "ipv4"
  }
}

primary_ip_names = {
  "primary_ip-1" = {
    "assignee_id" = 0
    "assignee_type" = "unassigned"
    "auto_delete" = false
    "delete_protection" = false
    "id" = "11011913"
    "ip_address" = "192.0.2.1"
    "labels" = {}
    "location" = "nbg1"
    "name" = "primary_ip-1"
    "rdns" = []
    "type" = "ipv4"
  }
}

primary_ip_rdns = []

primary_ip_rdns_ids = {}

primary_ip_rdns_names = {}
```


## License

This module is released under the [MIT](https://github.com/peterpramb/terraform-hcloud-primary-ips/blob/master/LICENSE) License.
