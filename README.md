    git clone https://github.com/z5ishere/SCA_ENV_DOCKER.git
    cd SCA_ENV_DOCKER
    sudo docker build -t my-dev-tools .
    sudo docker run -it -v /tmp/:/tmp/ my-dev-tools --name scago
    sudo docker exec -it scago /bin/bash
