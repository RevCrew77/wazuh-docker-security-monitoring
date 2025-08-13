<!--  Info: -->
Create wazuh_indexer_ssl_certs dir. - if add in .gitignor 
<!-- The dir is in .gitignore - if the cert expire will need to create new, so it's not in the repo and etc... -->
mkdir -p config/wazuh_indexer_ssl_certs

<!-- For ssl gen: --> When the cert file is in .gitignor
docker compose -f generate-indexer-certs.yml run --rm generator

<!-- Generate the ssh key: -->
ssh-keygen -t ed25519 -f ~/.ssh/wazuh_demo -C "From_test@LAB"  <!-- If use windows host change the .ssh dir!!! -->

<!-- To run the containers, go to single-node dir and run -->
<!-- when need to rebuild image/s use "docker compose build --no-cache" --when buld use cache for the changes you made or for singke service -  "docker compose build "the name of the service" " -->
docker compose build
docker compose up -d