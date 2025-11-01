param vnetName string
param location string
param addressPrefix string
param subnetName string
param subnetPrefix string
param nsgId string
param tags object

// Optional parameter to enable container instance delegation
@allowed([
  'none'
  'aci'
])
param subnetDelegation string = 'none'

var subnetDelegations = subnetDelegation == 'aci' ? [
  {
    name: 'aciDelegation'
    properties: {
      serviceName: 'Microsoft.ContainerInstance/containerGroups'
    }
  }
] : []

resource vnet 'Microsoft.Network/virtualNetworks@2024-07-01' = {
  name: vnetName
  location: location
  tags: tags
  properties: {
    addressSpace: {
      addressPrefixes: [addressPrefix]
    }
    subnets: [
      {
        name: subnetName
        properties: {
          addressPrefix: subnetPrefix
          networkSecurityGroup: {
            id: nsgId
          }
          delegations: subnetDelegations
        }
      }
    ]
  }
}
output subnetId string = vnet.properties.subnets[0].id
output vnetId string = vnet.id
output vnetName string = vnet.name
