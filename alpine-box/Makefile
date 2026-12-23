BOX_NAME	?=	local/alpine
BOX			:=	build/alpine-virtualbox.box

.PHONY: all init validate build install clean

all: install

init:
	packer init .

validate: init
	packer fmt -check .
	packer validate .
	sh -n http/install.sh
	sh -n scripts/vagrant.sh

build: $(BOX)

$(BOX): alpine.pkr.hcl http/install.sh scripts/vagrant.sh Vagrantfile.box | validate
	packer build -force .

install: build
	vagrant box add --force --provider virtualbox --name "$(BOX_NAME)" "$(BOX)"

clean:
	rm -rf build
