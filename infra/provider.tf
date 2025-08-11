terraform {
  required_providers {
    azuread = {
      source  = "hashicorp/azuread"
      version = "3.5.0"
    }
  }
  backend "azurerm" {
    resource_group_name  = "custom-rg_role"
    storage_account_name = "pipelinestaccount"
    container_name       = "pipelinecontainer"
    key                  = "pipeline.tfstate"
  }
}


provider "azurerm" {
  subscription_id = "40029f3d-c5fb-4971-b5ed-6087eade8cd5"
  features{}
 }