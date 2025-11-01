param nsgName string
param location string
param rules array
param tags object

resource nsg 'Microsoft.Network/networkSecurityGroups@2024-07-01' = {
  name: nsgName
  location: location
  tags: tags
  properties: {
    securityRules: rules
  }
}

output nsgId string = nsg.id
