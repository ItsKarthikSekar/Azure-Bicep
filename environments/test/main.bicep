param location string = resourceGroup().location ?? 'westeurope'
param projectName string
param addressPrefix string
param subnetPrefix string
param tags object

// Deploy NSGs
module nsg '../../modules/nsg.bicep' = {
  name: 'NetworkSecurityGroup'
  params: {
    nsgName: '${projectName}-nsg'
    location: location
    rules: []
    tags: tags
  }
}

// Deploy VNets
module vnet '../../modules/vnet.bicep' = {
  name: 'VirtualNetwork'
  params: {
    vnetName: projectName
    location: location
    addressPrefix: addressPrefix
    subnetName: 'aci-subnet'
    subnetPrefix: subnetPrefix
    nsgId: nsg.outputs.nsgId
    subnetDelegation: 'aci'
    tags: tags
  }
}


// Deploy Container Instance
module aci '../../modules/aci.bicep' = {
  name: 'AzureContainerInstance'
  params: {
    containerName: '${projectName}-aci'
    location: location
    subnetId: vnet.outputs.subnetId
    tags: tags
  }
}

// Outputs
output vnetId string = vnet.outputs.vnetId
output vnetName string = vnet.outputs.vnetName
