----
Aditional Info After Run The Containers:
----
<!-- test atack with non existing user-->
docker compose exec hydra hydra     -l testing     -P /data/users.txt     -t 4     -f     ssh://ubuntu-agent:22

<!-- test atack with the our user-->
docker compose exec hydra hydra     -l demouser     -P /data/users.txt     -t 4     -f     ssh://ubuntu-agent:22

<!-- Ping Test from the hydra container to the agent-->
docker compose exec hydra ping -c 4 ubuntu-agent

<!-- one more check, see that ip is blocked and later enabled (after 600 second = 10 min :D) -->
docker compose exec ubuntu-agent iptables -L INPUT -v -n



---------------------------------------------------------------------------------------------------

----
When Develop and need to remove the agent info from the Manager:
----
<!-- WHEN Duplicate Agent in the ubuntu container & the agent is unactive, and need activation: -->
<!-- If agent name exist, rename it or just remove it and reboot the ubuntu agent container: -->
docker compose exec -it wazuh.manager /var/ossec/bin/manage_agents
<!-- and then reboot -->
docker compose restart ubuntu-agent