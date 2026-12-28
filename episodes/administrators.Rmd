---
title: 'Managing Yoda as an admin'
teaching: 10
exercises: 5
editor_options: 
  markdown: 
    wrap: 72
---

::: questions
-   What can administrators do in Yoda?
:::

::: objectives
-   Explain the role of administrators in Yoda
-   Demonstrate how to assign privileges to Yoda users
:::

## Introduction

Each Yoda instance has one or more dedicated admins on the customer
side. They usually work at the library or IT department of the
institute. This episode is dedicated to the (forthcoming) Yoda admins,
so you can skip it if you are a Yoda end user.

## The role of the Yoda admin

Admins serve as the connection between end users of a Yoda instance and
the hosting/development teams at SURF and UU respectively. We expect end
users to contact their local support first with any issues. Many of
these can be resolved with an invitation to the instance or some
information specific to the institute. If there are any technical
issues, these can be raised to the SURF team by opening a ticket on the
[SURF service desk](https://servicedesk.surf.nl/){target="_blank"}.
Please choose 'Yoda Hosting' as the service to ensure that the ticket
goes directly to the Yoda team.

Opening a service desk ticket works more effectively than sending an
email, because it ensures that your message is seen by someone in the
team who is available to help that day. It also gives us a clear
overview of all customer questions and issues.

## Extra privileges of Yoda admins

Yoda admins have special privileges that allow them to troubleshoot,
solve problems, and manage their instance. These are assigned by SURF by
giving the user the 'rodsadmin' role at the iRODS level.

While regular users of the system are restricted to acting on data
collections they have explicit permissions for, an admin can, for
example:

-   Read/write/delete all data objects/collections
-   Read/write/delete metadata on any data objects/collections
-   Create/delete users and groups
-   Manage group membership

### Privileges within the Yoda web portal

Portal privileges are managed separately via group membership.
Independently from the admin role, any Yoda user can also be assigned
one or more system privileges in Yoda.

These are managed via groups in Yoda's Group Manager under *System \>
Privileges*:

![Privileges groups in Yoda's group
manager](fig/privileges-manager.png){width="500"}

-   **Priv-admin** gives members access to the Administration section of
    Yoda, and therefore to:
    -   Add or remove [message
        banners](https://utrechtuniversity.github.io/yoda/administration/setting-maintenance-banner.html){target="_blank"}
        at the top of the portal (for example, to warn users of planned
        maintenance windows)
    -   Apply an alternative theme
    -   Change the publication terms
    -   Change the file format lists
-   **Priv-category-add** gives members the permission to add categories
    and to view all existing categories
-   **Priv-group-add** gives members the permission to add/remove groups
    and to view all existing groups

Members of each group have the associated permissions. Group managers
are able to add and remove other users from the group (and thereby
assign or remove the associated permissions).

## How to assign data managers

Please refer to [this handy
guide](https://www.uu.nl/en/research/yoda/guide-for-data-managers/yoda-data-manager-tasks)
from UU for an overview of data manager tasks. 

Data managers are assigned through membership of a special group type in
Yoda: groups with the prefix 'datamanager-'.

Data manager groups work differently to [research
groups](https://servicedesk.surf.nl/wiki/display/WIKI/How+to+manage+a+research+group):

-   A category may only have one data manager group

-   Members of that group will have read access to everything within
    that category

-   The data manager group name (following the prefix 'datamanager-')
    will always be the same as the category

-   No data should be stored in data manager groups

To create a data manager group:

-   You need to have the permission to create groups (by being a member
    of the *System \> Privileges \> priv-group-add* group)

-   Navigate to the group manager in the drop-down menu from your
    username

-   Select the category (the highest level in the tree) 

-   Select '+ Add group'

-   Choose 'datamanager-' in the drop down list of the group name field

-   The rest of the group name will be auto-filled with the name of the
    category

-   Complete any other desired fields and select 'Add group'

-   You can now add members to the group that need to act as data
    manager

## How to empty and restore files from the trash

Yoda runs on top of [iRODS](https://irods.org/){target="_blank"} software, and
for some administrative tasks you need to work directly in the iRODS layer. 
More information can be found on 
[this page about connecting to Yoda via iCommands](https://servicedesk.surf.nl/wiki/spaces/WIKI/pages/19824798/Data+handling+in+Yoda+iRODS+using+iCommands){target="_blank"} and in the 
[iRODS documentation](https://docs.irods.org/){target="_blank"}.
Emptying and restoring files from the trash is an example of an administrative
task that takes place via iCommands.

#### Cleaning the trash

As an administrator with sufficient rights, you can use iRODS'
**`irmtrash`** command via the command line to clear the trash that
piles up over time. If you want to do this on a collection, it must be
applied recursively (`-r`).

Removing a large volume of files may result in the process getting stuck
without notifying you. Our suggestion is that you tackle this exercise
by removing trash as admin (`-M`), one user at a time (`-u`), and using
maximum verbosity (`-V`):

```         
irmtrash -V -r -M -u <username>
```

#### Restoring from the trash

The trash can be found under **`[zone name]/trash/home`** (note: zone
names can be found on [this overview
page](https://servicedesk.surf.nl/wiki/spaces/WIKI/pages/19824782/Yoda+Hosting){target="_blank"}).

As an administrator with sufficient rights, you can restore files from
the trash by using iRODS' **`imv`** command to change the path to a
research directory.

::: keypoints
-   Admins serve as the connection between end users of a Yoda instance
    and the hosting/development teams at SURF and UU respectively
-   As an admin, you can assign privileges to other users via the group
    manager in the portal
-   The trash can be emptied and restored via the iRODS command line
:::
