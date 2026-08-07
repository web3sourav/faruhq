# Licensing System

## Version

0.1

## Status

Planning

---

# Goal

Provide a secure, flexible, and scalable licensing system that protects FaruHQ from unauthorized use while offering customers a simple and reliable activation experience.

The licensing system should support personal users, professionals, businesses, and future enterprise customers.

---

# Philosophy

The licensing system exists to protect the product, not to inconvenience legitimate customers.

Activation should be simple.

License management should be transparent.

The customer should always remain in control of their purchased licenses.

---

# Core Principles

- One Customer
- One Account
- One License Key
- Multiple Device Seats

Customers should never manage multiple license keys for the same purchase.

Instead, a single license controls all purchased device seats.

---

# License Types

Supported license types

- Monthly
- Yearly
- Lifetime
- Trial (Future)
- Enterprise (Future)

---

# Seat-Based Licensing

Each license includes a configurable number of device seats.

Examples

Monthly

- 1 Device
- 2 Devices
- 5 Devices

Lifetime

- 1 Device
- 3 Devices
- 5 Devices
- 10 Devices

The number of seats depends on the purchased plan.

---

# License Structure

Each license contains

- License ID
- License Key
- Account ID
- Plan
- Device Seats
- Activated Devices
- Purchase Date
- Expiration Date
- Status

Example

License ID

LIC_000124

Plan

Lifetime

Seats

3

Activated

2 / 3

Status

Active

---

# License Key

Each customer receives a single unique license key.

Example

FHQ-ABCD-EFGH-IJKL

The same key is used for every activation under that license.

Multiple license keys should not be generated for multiple devices.

---

# Account System

Each customer owns an account.

The account stores

- Purchased licenses
- Device history
- Activation history
- Subscription history
- Payment history
- Purchased upgrades
- Future marketplace purchases

The account becomes the permanent identity of the customer.

---

# Activation Flow

Customer installs FaruHQ.

↓

Launches the application.

↓

Enters the license key.

↓

License is verified online.

↓

If valid,

the device is registered.

↓

A secure local activation file is generated.

↓

The application becomes fully activated.

---

# Offline Usage

Once activated,

FaruHQ should continue operating without a permanent internet connection.

The application should periodically verify license validity.

Future configurable intervals

- 30 Days
- 60 Days
- 90 Days

---

# Subscription Expiration

For subscription licenses

When the subscription expires

- Application opens
- Local data remains available
- Premium functionality becomes locked
- Customer is prompted to renew

Renewing the subscription restores full functionality.

---

# Lifetime License

Lifetime licenses never expire.

Only the purchased seat limit applies.

---

# Device Registration

Each activated device stores

- Device ID
- Machine Fingerprint
- Operating System
- Activation Date
- Last Verification

---

# Device Limit

If all purchased seats are already activated,

new activations should be rejected.

Example

Purchased Seats

3

Activated

3

New Activation

Rejected

Reason

No available device seats.

---

# Device Deactivation

Customers may deactivate a registered device.

After deactivation

- The seat becomes available.
- Another computer may be activated.

---

# Future Device Transfer

Customers should eventually be able to transfer licenses between computers through the FaruHQ website.

Typical workflow

Deactivate old computer

↓

Seat becomes available

↓

Activate new computer

---

# Seat Upgrades

Customers may purchase additional seats.

Example

Current

1 Device

Upgrade

+2 Devices

Result

3 Total Device Seats

The existing license key remains unchanged.

---

# Activation Security

The local activation file should be encrypted.

The license should never be stored in plain text.

Tampering should invalidate activation.

---

# Online Verification

The licensing server verifies

- License Key
- Account
- Subscription Status
- Device Limit
- Activation History

before approving activation.

---

# Local Activation

After successful activation,

an encrypted local activation file should be created.

This file allows offline operation while preventing simple copying between devices.

---

# Anti-Piracy

The licensing system should discourage piracy through

- Device Fingerprinting
- Encrypted Activation
- Secure Verification
- License Validation
- Tamper Detection

Absolute piracy prevention is impossible.

The goal is to make unauthorized distribution difficult while maintaining a smooth experience for legitimate customers.

---

# Privacy

The licensing system should collect only the information required for activation.

Personal files and user data should never be accessed for licensing purposes.

---

# Business Plans

Initial plans may include

Personal

- 1 Device

Professional

- 3 Devices

Studio

- 10 Devices

Enterprise plans may support custom licensing in the future.

---

# Future Features

- Free Trial
- Educational Licenses
- Beta Tester Licenses
- Team Licenses
- Floating Licenses
- Offline Activation Codes
- Organization Management
- License Analytics
- Regional Pricing
- Reseller Portal

---

# Design Principles

- Simple
- Secure
- Customer Friendly
- Offline First
- Account Based
- Seat Based
- Scalable
- Privacy Respecting

---

# Future Vision

The FaruHQ Licensing System should provide enterprise-grade license management while remaining simple enough for individual customers.

Every customer should manage their entire ownership through a single account, a single license key, and flexible device seats, allowing FaruHQ to scale from personal users to enterprise organizations without requiring major architectural changes.