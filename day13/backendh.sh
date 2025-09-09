#!/bin/bash

RESOURCE_GROUP_NAME=testlab10
STORAGE_ACCOUNT_NAME=storagetfstate1982
CONTAINER_NAME=tfstatestage
CONTAINER_NAME_dev=tfstatedev

az group create --name $RESOURCE_GROUP_NAME --location eastus
az storage account create --resource-group $RESOURCE_GROUP_NAME --name $STORAGE_ACCOUNT_NAME --sku Standard_LRS --encryption-services blob
az storage container create --name $CONTAINER_NAME --account-name $STORAGE_ACCOUNT_NAME
az storage container create --name $CONTAINER_NAME_dev --account-name $STORAGE_ACCOUNT_NAME
