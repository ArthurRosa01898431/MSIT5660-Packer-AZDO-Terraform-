source azure-arm vm {
    client_id = var.packer_client_id
    client_secret = var.packer_client_secret
    subscription_id = var.lab_subscription_id
    tenant_id = var.lab_tenant_id

    shared_image_gallery_destination {
        subscription = var.lab_subscription_id
        resource_group = var.gallery_resource_group
        gallery_name = var.gallery_name
        image_name = var.image_name
        image_version = var.image_version
}

    communicator = "winrm"
    winrm_insecure = "true"
    winrm_use_ssl = "true"
    winrm_username = "packer"

    os_type = "Windows"
    image_offer = var.image_offer
    image_publisher = var.image_publisher
    image_sku = var.image_sku

    vm_size = "Standard_B2ms"

    location = "eastus"
}