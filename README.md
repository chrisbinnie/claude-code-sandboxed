# Effective guardrails for Claude AI agents

Worried about an agent taking data off a laptop or server that it was not welcome to? You probably should be.  

By using a Squid proxy to protect the networking and some hardened Docker configuration wrapped around the Claude Code CLI to protect file access, you can maintain much more control. 

My simple design uses two containers, one for Squid and one for the Claude Code app. Reuse the same approach for other Linux CLI-based apps.  

Five minutes is all it takes to set up. An Ubuntu 26.04 version is provided, a handful of minor tweaks should be all you need for other distributions.  

Just install one of the latest Docker CE versions and run a few, very short scripts to get started. 

## Networking 

Squid ACLs stop errant agent network access.

## System

User namespaces in Docker limit any container escapes to non-root on the host machine. Multiple kernel-level security options also boost runtime protection. 

Disk access is limited to just one workspace directory (adjust the full "sandbox-tests/" path in three places in this repository to suit your home directory path. The two scripts to tweak are: once in claude-cli/start-claude-cli.sh and twice in create-docker-env.sh).  

Second volume saves Claude login token away from workspace directory. Claude can still see this volume but it offers better separation. 

## Prerequisites

Install Docker Engine v28+ before proceeding with the instructions.

Docker v28 or newer is needed for the isolated network functionality. This is an important security feature to stop Claude accessing network services on the host.  

The fix is to use the Community Edition version of Docker or build it from source etc (not the older docker.io version in some package managers), e.g. for Debian installs use: https://docs.docker.com/engine/install/debian.  

If you really must, you can disable that feature when creating the Docker network. It's not recommended though. 

Separately, if Claude can't write to the "/workspace" directory, run "grep dockremap /etc/subuid". If the first number isn't 100000, see the comment in create-docker-env.sh.

## Maintenance and mitigating risk

Keep your machine patched to avoid kernel bugs causing container escapes.

Keep workspace directory content in git as agents may mess it up.

Clear the second, token volume occasionally and monitor it.  

Use a new workspace and a new second token volume per project.

Risk averse? Be sure to check and delete any hooks or malicious scripts before starting the Claude app container each time, from the workspace directory and the second volume. 

And, keep secrets out of the workspace directory to stop a nefarious Anthropic key uploading data to another Claude account.

Also, the auto-update for Claude is off and Docker caches the build. Run this command occasionally, from the top directory of this repository, then start the Claude container again to use the new version:  

$ docker build --no-cache -t claude-cli claude-cli/  

Update Squid occasionally too: run "docker pull ubuntu/squid", then "docker rm -f proxy", then start-squid.sh again from the top directory (ignore any "network already exists" errors).  

Finally, if you have customised your Docker "daemon.json" file, the simple script tries to make a backup, but make one yourself before running it too and merge changes. 

## How to use

- Clone this repository first.
- Create a workspace directory outside of root's home directory, mine is /home/chris/claude-projects/sandbox-tests, as your non-root user. Edit the path in the two files mentioned to reflect this. 
- Chmod Bash scripts with +x where needed. 
- Run create-docker-env.sh. Pull again or rebuild Docker images present prior to running this, old images will now be invisible. You have been warned!
- Run start-squid.sh.
- Type "cd claude-cli/" and run start-claude-cli.sh to build the custom image and start the Claude app container. The Dockerfile needs to be in the current directory. 
- Log in to Anthropic by copying the login code etc in the usual way.
- Answer "Yes, trust this folder" for the "/workspace" directory and choose dark mode etc.
- Prove network access is limited to ACLs by running test-squid.sh, read the comments. 
- Try writing outside host's mounted workspace directory. It shouldn't work at all. New files in the workspace directory will have 101000 ownership or similar (anything non-root is fine). Claude will know it's in an isolated container which is normal, point it at "/workspace" to save your files not "/home/agent" if needed, which will appear in the host user's home directory path that you configured, e.g.  
$ ls -al /home/chris/claude-projects/sandbox-tests  
-rw-rw-r--+ 1 101000 101000    0 Dec 13 14:41 emptyfile.txt
- Finally, enjoy a truly portable way of keeping control of your AI agents.

## Post-initial set up usage

- Start the Squid container (if it's not already running - it's set to run until stopped).
- Run the network connect command again if you need to:  
  $ docker network connect claude-int proxy  
- Start the claude-cli container.
- The three steps above are easy to script.

## Author

Designed and created by Chris Binnie: www.chrisbinnie.com  

AI Security game by Chris Binnie: www.getjailbroken.com

## Attribution

Copyright (C) 2026 Chris Binnie. Licensed under the GNU GPL v3.  

Additional term under section 7(b): copies and modified versions must preserve this author attribution:
"Concept by Chris Binnie - chrisbinnie.com"  

This repository is not endorsed or affiliated with Anthropic in any way. 
