// Azure subscription ID for the  tenant used for authentication
variable subscription_id {
  type = string
}

// Azure tenant ID used for authentication
variable tenant_id {
  type = string
}

// Azure client ID for the service principal
variable packer_client_id {
  type = string
}

// Azure client secret for the service principal
variable packer_client_secret {
  type = string
}

// Name of the image to be built and published
variable image_name {
  type = string
}

// Version of the image to be published
variable image_version {
  type = string
}

// Publisher of the Azure Base Image
variable image_publisher {
  type = string
}

// Offer of the Azure Base Image
variable image_offer {
  type = string
}

// Sku of the Azure Base Image
variable image_sku {
  type = string
}

// Resource group name for the shared image gallery
variable gallery_resource_group {
  type = string
}

// Name of the shared image gallery
variable gallery_name {
  type = string
}
