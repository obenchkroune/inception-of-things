packer {
  required_plugins {
    virtualbox = {
      source  = "github.com/hashicorp/virtualbox"
      version = "~> 1.1"
    }
    vagrant = {
      source  = "github.com/hashicorp/vagrant"
      version = "~> 1.1"
    }
  }
}

source "virtualbox-iso" "alpine" {
  iso_url              = "https://dl-cdn.alpinelinux.org/alpine/v3.23/releases/x86_64/alpine-virt-3.23.8-x86_64.iso"
  iso_checksum         = "sha256:5e0879304cfbc433bcafd007f5ef88f6c717020bf739a7636b5d5598fd1b4671"
  guest_os_type        = "Linux_64"
  guest_additions_mode = "disable"
  headless             = true
  memory               = 1024
  disk_size            = 8192
  hard_drive_interface = "sata"
  output_directory     = "build/vm"
  vboxmanage = [
    ["modifyvm", "{{.Name}}", "--boot1", "disk", "--boot2", "dvd"]
  ]

  http_directory = "http"
  boot_wait      = "25s"
  boot_command = [
    "root<enter><wait2>",
    "KEYMAPOPTS='us us' setup-alpine -q && wget -O /tmp/install.sh http://{{ .HTTPIP }}:{{ .HTTPPort }}/install.sh && sh /tmp/install.sh<enter>"
  ]

  ssh_username     = "vagrant"
  ssh_password     = "vagrant"
  ssh_timeout      = "10m"
  shutdown_command = "sudo poweroff"
}

build {
  sources = ["source.virtualbox-iso.alpine"]

  provisioner "shell" {
    script = "scripts/vagrant.sh"
  }

  post-processor "vagrant" {
    output               = "build/alpine-{{ .Provider }}.box"
    vagrantfile_template = "Vagrantfile.box"
  }
}
