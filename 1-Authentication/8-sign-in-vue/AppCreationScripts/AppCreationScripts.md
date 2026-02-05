# AppCreationScripts

## About

This folder contains the scripts used to create and configure the necessary Azure Active Directory application registrations for this sample.

### Scenario

There is one project in this sample:

1. msal-vue-spa - a Vue single-page application

### Prerequisites

Ensure that you have the following installed on your machine:

- PowerShell (Windows only)
- Node.js

### Usage

#### Windows PowerShell

Run the Configure.ps1 script from the command line (after having installed the dependencies):

```PowerShell
.\Configure.ps1
```

This will create the necessary app registrations in your Azure AD tenant.

To cleanup (delete) the app registrations, run:

```PowerShell
.\Cleanup.ps1
```

#### Manual Registration

Alternatively, you can manually register your applications in the Azure portal. Refer to the [sample README](../README.md) for detailed instructions.
