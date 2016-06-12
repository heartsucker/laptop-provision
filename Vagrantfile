# -*- mode: ruby -*-
# vi: set ft=ruby :

Vagrant.configure("2") do |config|

  [ 'vagrant-cachier',
    'vagrant-vbguest'
  ].each do |plugin|
    unless Vagrant.has_plugin?(plugin)
      abort("Missing plugin. Please run `vagrant plugin install #{plugin}`")
    end
  end

  # vagrant-cachier
  config.cache.auto_detect = true
  config.cache.scope = :box

  config.vm.define :laptop do |box|
    box.vm.host_name = 'laptop'
    box.vm.box = 'debian/jessie64'
    box.vm.network :private_network, ip: '192.168.151.2'

    config.vm.provision 'shell' do |shell|
      shell.path = 'bootstrap.sh'
    end

    config.vm.provision 'ansible' do |ansible|
      ansible.inventory_path = './ansible/vagrant-inventory'
      ansible.playbook = './ansible/laptop.yml'
      ansible.limit = 'laptop'
      ansible.sudo = true
      ansible.extra_vars = {
        env: 'vagrant'
      }
    end
  end
end
