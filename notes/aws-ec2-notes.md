# AWS EC2 lab notes: my first cloud server

Flow: write code -> push to GitHub -> clone onto the server -> run it.

## 1. Launching the server (AWS console)

| Step | What I did | Why |
|---|---|---|
| 1 | Opened EC2, region Asia Pacific (Sydney) | A server lives in one region only |
| 2 | Launch instance, name `my-first-server` | A label (tag) |
| 3 | AMI: Ubuntu Server LTS, 64-bit (x86), Free tier eligible | OS template. LTS = Long Term Support |
| 4 | Instance type t3.micro (2 vCPU, 1 GiB memory) | Size of the server |
| 5 | Created key pair `akash-key` (RSA, .pem) | The key to log in, downloaded once |
| 6 | Security group: SSH from Custom (my IPv4/32) | Only my address may connect |
| 7 | Unticked HTTP and HTTPS | No website, so no extra open ports |
| 8 | Storage 8 GiB gp3, file systems None | Enough for learning |
| 9 | Launched, waited for Running and all status checks passed | Server is ready |

Fixing an SSH timeout after my IP changed: Instances -> tick server -> Security tab -> click the sg- group -> Edit inbound rules -> SSH row -> Source Custom -> new IP/32 -> Save rules.

## 2. Commands on my laptop (PowerShell)

| Command | Meaning |
|---|---|
| `cd $HOME\Downloads` | Go to the folder with my key file |
| `dir akash-key.*` | Check the exact key file name |
| `icacls akash-key.pem /inheritance:r` | Remove inherited permissions from the key |
| `icacls akash-key.pem /grant:r "$($env:USERNAME):R"` | Give only me read permission |
| `Test-NetConnection <host> -Port 22` | Test whether port 22 is reachable (TcpTestSucceeded: True is good) |
| `ssh -i akash-key.pem ubuntu@<server-ip>` | Log in to the server |

Two different addresses: MY address + /32 goes in the firewall rule. The SERVER's public IPv4 goes in the ssh command.

## 3. Commands inside the server

| Command | Meaning |
|---|---|
| `whoami` | Which user am I? |
| `pwd` | Where am I? |
| `free -h` | Memory use |
| `df -h /` | Disk space |
| `uptime` | How long the server has been on, and its load |
| `cat /etc/os-release` | Which operating system |
| `sudo apt update && sudo apt install -y git` | Refresh packages, install git (sudo = run as administrator) |
| `git clone <repo-url>` | Download my repository onto the server |
| `bash devops-project/linux-practice/health.sh` | Run my health script |
| `exit` | Leave the server |

## 4. Troubleshooting

| Problem | Meaning | Fix |
|---|---|---|
| Connection timed out | Traffic is not reaching the server | Check instance running, my IP matches the rule (+/32), right security group attached, my network allows port 22 |
| Permission denied (publickey) | Server answered, so key or user is wrong | User `ubuntu`, key `akash-key.pem` |
| UNPROTECTED PRIVATE KEY FILE | Other users can read my key | Run the icacls lines again |
| Unexpected token '-Port' | Command word missing | Start with `Test-NetConnection` |

## 5. Security and cost rules

- SSH (22) only from my IP, never 0.0.0.0/0.
- The .pem key never goes to GitHub.
- Open only the ports I need.
- Use only Free tier eligible choices, and only one server.
- t3.micro costs about $0.013 per hour. Stop keeps the disk (still costs money). Terminate deletes the server.
- Before and after every lab, check the EC2 dashboard: 0 running instances, 0 volumes, 0 Elastic IPs. 