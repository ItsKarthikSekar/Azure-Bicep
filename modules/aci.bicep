param containerName string
param location string
param subnetId string
param tags object

resource containerGroup 'Microsoft.ContainerInstance/containerGroups@2023-05-01' = {
  name: containerName
  location: location
  tags: tags
  properties: {
    containers: [
      {
        name: containerName
        properties: {
          image: 'dockurr/dnsmasq:latest'
          resources: {
            requests: {
              cpu: 1
              memoryInGB: 1
            }
          }
        }
      }
    ]
    osType: 'Linux'
    subnetIds: [
      {
        id: subnetId
      }
    ]
  }
}

output containerGroupId string = containerGroup.id
