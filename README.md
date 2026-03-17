# Terraform for LXC in Proxmox
Simple terraform setup for managing LXC in Proxmox with a terraform module.  
Adding new LXC containers is a one line addition and a tf apply.
You could fork this repo and modify it to your needs or clone it and keep a local copy.

The LXC template defaults to debain13 (hardcoded) if you dont set one in main.tf via the variable named template.

# Setup
You'll need either terraform or opentofu installed first.  
`cp terraform.tfvars.example terraform.tfvars`  
Edit terraform.tfvars to put in your credentials.  
You will need to setup a proxmox API token.
This file is in the .gitignore if you end up forking this repo for your own usage.

I made it simple as I could with creating a user, then an API token for that user and then, under permissions I have Path=/ , user=@terraform, role=@Administrator.
You may need to follow a guide on how to create a token as I had trouble setting this up the first time. But Administrator role is the easiest to use for this terrform setup.

I have the promox api token id and token set in my bashrc like this (could easily change this to be in the tfvars file):
```
export PM_API_TOKEN_SECRET="secret-value-here"
export PM_API_TOKEN_ID='username@pam!username'
```

# LXC Types
In main.tf you will see "type=" in the containers list.
I have different options setup for "docker" and "normal".
If you set normal then you will get a LXC container with fairly default options.
The docker type will mainly set Unprivileged container to Yes, see the steps below for this setup.

# Manual steps needed after apply
## Docker in LXC
To use this, you will add a line like this in main.tf:
```terraform
{ name = "dockerhost1", size = "10G", type = "docker", onboot = false, mem = 512, cores = 2 },
```
After you apply, do not start the container up, you first need to get the ID (ie 101), from the web ui for example.  
Then you need to add the following to `/etc/pve/lxc/101.conf`
```
lxc.apparmor.profile: unconfined
lxc.cgroup2.devices.allow: a
lxc.cap.drop: 
```
Now you can start the container and install docker.  
At least for me this setup does not quite work for podman and it refuses to run, I have not debugged that further.  

## Slow LXC fix
The Proxmox API does not allow you to do certain things even if you make an API token for the root user.
One such thing is setting nesting=1 on a Unprivileged=No LXC container. Debain is unsuable without this setting enabled.
For the "docker type", it is enabled without further steps as the API lets you set it when Unprivileged=Yes
You will have to go into the Proxmox web UI and go to features and set nesting=1.
[Source](https://forum.proxmox.com/threads/debian-lxc-template-and-slow-logins.139134/post-634974)

## Enable other features
You can't enable NFS or SMB/CIFS via API so you have to enable those as-needed in the web ui.

# Other features
See the lxc folder and the vars.tf there for other settings you can add.
I tried to keep it simple, but main.tf has some examples.

# Credits
Thanks to [justtothepoint.com](https://justtothepoint.com/software/homeserverdocker2/) since thats where I found the original setup for docker in LXC.  
Thanks to Telmate for the [proxmox provider](https://github.com/Telmate/terraform-provider-proxmox) that I'm using, works well for LXC management.

