# Building a Windows domain inside Hyper-V

**INF1084 · Windows Server 2022 · November 2026**

I used Hyper-V to build an internal virtual network with a NAT gateway, a domain controller and a client. The controller ran in a generation 2 VM with 4 GB of startup memory and a 60 GB dynamic virtual disk. I pointed the client’s DNS settings at the controller so it could locate the domain.

I found a duplicate virtual switch during setup. I removed the extra switch and checked which one the VMs used. Later, the original NetBIOS name conflicted with an existing name, so I selected a distinct one and verified it with `Get-ADDomain`.

| Checkpoint | Evidence from my lab |
| --- | --- |
| Network | The domain controller reached its gateway. |
| Directory | I verified the domain and its organizational units. |
| Client | I joined a second VM to the domain and signed in with the student account I had created. |

The domain sign-in was the most useful final test. It exercised client networking, name resolution and authentication together after I had checked those pieces individually.

## Directory and client evidence

![A user object in Active Directory Users and Computers](evidence/directory-user.png)

The directory console lists the account as a User. On the client, I ran `whoami` to see which identity Windows had used for the session.

![PowerShell showing the signed-in domain identity](evidence/domain-sign-in.png)
