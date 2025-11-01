param location string = resourceGroup().location
param projectName string
param adminUsername string
@secure()
param adminPassword string
param allowedIpsForSSH array
param addressPrefix string
param subnetPrefix string
param tags object

// NSG rules for VM subnet
var vmNsgRules = [
  for (ip, i) in allowedIpsForSSH: {
    name: 'AllowFromIp${i}'
    properties: {
      priority: 100 + (i * 100)
      access: 'Allow'
      direction: 'Inbound'
      protocol: 'Tcp'
      sourceAddressPrefix: ip
      sourcePortRange: '*'
      destinationAddressPrefix: '*'
      destinationPortRange: '22'
    }
  }
]


module nsg '../../modules/nsg.bicep' = {
  name: 'NetworkSecurityGroup'
  params: {
    nsgName: '${projectName}-nsg'
    location: location
    rules: vmNsgRules
    tags: tags
  }
}

module vnet '../../modules/vnet.bicep' = {
  name: 'VirtualNetwork'
  params: {
    vnetName: projectName
    location: location
    addressPrefix: addressPrefix
    subnetName: '${projectName}-subnet'
    subnetPrefix: subnetPrefix
    nsgId: nsg.outputs.nsgId
    tags: tags
  }
}

// Deploy Public IP
module publicIp '../../modules/publicIp.bicep' = {
  name: 'PublicIP'
  params: {
    projectName: projectName
    location: location
    tags: tags
  }
}

// Deploy NIC
module nic '../../modules/nic.bicep' = {
  name: 'NetworkInterface'
  params: {
    nicName: '${projectName}-nic'
    location: location
    subnetId: vnet.outputs.subnetId
    publicIpId: publicIp.outputs.publicIpId
    tags: tags
  }
}

// Deploy VM
module vm '../../modules/vm-linux.bicep' = {
  name: 'VirtualMachine'
  params: {
    vmName: '${projectName}-vm'
    location: location
    nicId: nic.outputs.nicId
    adminUsername: adminUsername
    adminPassword: adminPassword
    tags: tags
  }
}

// Outputs
output vnetId string = vnet.outputs.vnetId
output vnetName string = vnet.outputs.vnetName
output publicIpAddress string = publicIp.outputs.publicIpAddress
output sshUsername string = adminUsername
