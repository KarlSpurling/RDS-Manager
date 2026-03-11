# DISCLAIMER — RDS Manager

## Use At Your Own Risk

THE SCRIPTS, CODE, DOCUMENTATION, AND ALL OTHER MATERIALS PROVIDED IN THIS
PROJECT ("THE SOFTWARE") ARE PROVIDED FOR INFORMATIONAL AND OPERATIONAL
ASSISTANCE PURPOSES ONLY.

BY USING, COPYING, RUNNING, OR ADAPTING ANY PART OF THIS PROJECT, YOU
ACKNOWLEDGE AND AGREE TO ALL OF THE FOLLOWING:

---

## 1. No Warranty

THE SOFTWARE IS PROVIDED "AS IS" WITHOUT WARRANTY OF ANY KIND, EITHER
EXPRESSED OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF
MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE, ACCURACY, RELIABILITY,
OR NON-INFRINGEMENT.

THE AUTHORS AND CONTRIBUTORS MAKE NO REPRESENTATIONS OR WARRANTIES THAT:
- Any script will work correctly in your specific environment
- Any configuration change will not cause unintended side effects
- The software is free from errors, bugs, or security vulnerabilities
- Results produced by the software will be accurate or complete

---

## 2. Assumption of Risk

YOU ASSUME FULL AND SOLE RESPONSIBILITY for:

- Running any PowerShell script or making any registry modification on your systems
- Any impact to system availability, security posture, or data integrity
- Compliance with your organisation's IT security policies and procedures
- Compliance with any applicable laws, regulations, or licensing agreements
- Any consequences of disabling security features (NLA, TLS enforcement, CredSSP)
- Any unauthorised access that may result from reduced security settings
- Backups and recovery planning before running any script

**IMPORTANT SECURITY NOTE:** Several scripts in this project intentionally
reduce the security posture of your RDS server (e.g. disabling NLA, enabling
TLS 1.0, setting CredSSP to Vulnerable mode). These changes are intended to
support legacy clients and must be carefully evaluated against your organisation's
security requirements before deployment. The authors strongly recommend:

- Restricting network access to port 3389 and 443 at the firewall level
- Operating behind an RD Gateway with appropriate CAP/RAP policies
- Reviewing changes with your security team before applying to production

---

## 3. No Liability

TO THE MAXIMUM EXTENT PERMITTED BY APPLICABLE LAW, IN NO EVENT SHALL THE
AUTHORS, CONTRIBUTORS, OR COPYRIGHT HOLDERS BE LIABLE FOR ANY:

- Direct, indirect, incidental, special, or consequential damages
- Loss of data, revenue, profits, or business opportunities
- System downtime, data breaches, or security incidents
- Costs of procurement of substitute services or software
- Claims by third parties

ARISING OUT OF OR IN CONNECTION WITH THE USE OR INABILITY TO USE THE SOFTWARE,
EVEN IF THE AUTHORS HAVE BEEN ADVISED OF THE POSSIBILITY OF SUCH DAMAGES.

---

## 4. Professional Responsibility

This project does not constitute professional IT, security, or legal advice.
You should consult qualified professionals before making changes to production
systems, particularly those that affect authentication, encryption, or remote
access security.

---

## 5. PowerShell Version & Compatibility

All scripts in this project are written for and tested against:
- **PowerShell 5.1** running on **Windows Server 2025**
- They are NOT designed for or tested with PowerShell 7.x or PowerShell Core

Running scripts in an untested environment is at your own risk.

---

## 6. Third-Party Components

This project uses the Anthropic Claude API. Use of that API is subject to
Anthropic's own Terms of Service and Privacy Policy, which are separate from
this project's license. The authors of this project have no affiliation with
Anthropic, Microsoft, or any other third party referenced herein.

---

## 7. Acceptance

Use of any part of this software constitutes acceptance of this disclaimer
in full. If you do not accept these terms, do not use the software.

---

*This disclaimer was last updated: March 2026*
*This project is released under the MIT License. See LICENSE for full terms.*