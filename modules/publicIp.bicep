@description('Name of the project')
param projectName string

@description('Location of the resource')
param location string

@description('Tags for the resource')
param tags object = {}


resource publicIp 'Microsoft.Network/publicIPAddresses@2023-04-01' = {
  name: '${projectName}-${uniqueString(resourceGroup().id)}-pip'
  location: location
  tags: tags
  sku: {
    name: 'Standard'
  }
  properties: {
    publicIPAllocationMethod: 'Static'
    dnsSettings: {
      domainNameLabel: '${projectName}-dns'
    }
  }
}
output publicIpId string = publicIp.id
output publicIpAddress string = publicIp.properties.ipAddress
