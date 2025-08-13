<!--  Info: -->
Create wazuh_indexer_ssl_certs dir.
<!-- The dir is in .gitignore - if the cert expire will need to create new, so it's not in the repo and etc... -->
mkdir -p config/wazuh_indexer_ssl_certs

If .env will be encrypted with ansible-vault - install this and Decypt the file.
<!-- Ansible vault -->
On MacOs install ansible:
brew install ansible
ansible-vault decrypt .env

<!-- For ssl gen: -->
docker compose -f generate-indexer-certs.yml run --rm generator

<!-- Generate the ssh key: -->
ssh-keygen -t ed25519 -f ~/.ssh/wazuh_demo -C "From_test@LAB"  <!-- If use windows host change the .ssh dir!!! -->

<!-- To run the containers, go to single-node dir and run -->
<!-- when need to rebuild image/s use "docker compose build --no-cache" --when buld use cache for the changes you made or for singke service -  "docker compose build "the name of the service" " -->
docker compose build
docker compose up -d

<!-- If run it manualy use vault to encrypt .env again Befor add changes in GIT !!! -->
ansible-vault encrypt .env
Will create new password for the ".env" file!

----
Aditional Info After Run The Containers:
----
<!-- WHEN Duplicate Agent in the ubuntu container & the agent is unactive, and need activation: -->
<!-- If agent name exist, rename it or just remove it and reboot the ubuntu agent container: -->
docker compose exec -it wazuh.manager /var/ossec/bin/manage_agents
<!-- and then reboot -->
docker compose restart ubuntu-agent

<!-- test atack with non existing user-->
docker compose exec hydra hydra     -l testing     -P /data/users.txt     -t 4     -f     ssh://ubuntu-agent:22

<!-- test atack with the our user-->
docker compose exec hydra hydra     -l demouser     -P /data/users.txt     -t 4     -f     ssh://ubuntu-agent:22

<!-- Ping Test from the hydra container to the agent-->
docker compose exec hydra ping -c 4 ubuntu-agent

<!-- one more check, see that ip is blocked and later enabled (after 600 second = 10 min :D) -->
docker compose exec ubuntu-agent iptables -L INPUT -v -n