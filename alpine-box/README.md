# Alpine for VirtualBox

Requires an x86-64 host with working VirtualBox, Packer, Vagrant 2.4+, Make
and internet access. From the repository root:

```sh
make -C alpine-box
vagrant up --provider=virtualbox
vagrant ssh
```

Make initializes Packer, installs Alpine from the checksum-pinned virt ISO
in a temporary VM, and registers `build/alpine.box` as `local/alpine` for
your user. Registration replaces an existing box with that name. Existing
VMs keep their disks.

Use the installed box from any directory with this `Vagrantfile`:

```ruby
Vagrant.configure("2") do |config|
  config.vm.box = "local/alpine"
end
```

The `vagrant` user logs in with Bash. Scripts using `/bin/sh` still run
under Alpine's BusyBox shell. The box includes OpenSSH and passwordless
sudo. It omits Guest
Additions and disables the default `/vagrant` share. Use it for local
development: Vagrant replaces the public bootstrap key on first startup.

Inside `alpine-box/`, `make validate` checks configuration without starting
a VM, `make build` produces the box without registering it, and `make clean`
removes local build output while keeping the registered box.
