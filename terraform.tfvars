rg = {
    rg1 = {
   rg_name = "frountend_rg"
   location = "central india"
    }
}
vnet = {
    vnet1 = {
        vnet_name = "frountend_vent"
        location = "central india"
        rg_name = "frountend_rg"

    }
}
subnet = {
    subnet1 = {
        sub_namne = "frounteng_subnet"
        rg_name = "frountend_rg"
        vnet_name = "frountend_vent"
    }
}
nic = {
    nic1 = {
        nic_name = "frountend_nic"
        location = "central india"
        rg_name = "frountend_rg"

    }
}
pip = {
    pip1 = {
        pip_name = "frountend_pip"
        rg_name = "frountend_rg"
        location = "central india"
    }
}
vm = {
   vm1 = {
    vm_name = "frountend_vm"
    location = "central india"
        rg_name = "frountend_rg"
      admin_username = "Admin123456"
      admin_password = "Admin123456"
   }
}