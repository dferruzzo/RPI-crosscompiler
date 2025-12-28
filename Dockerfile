FROM dferruzzo/rpi4-cross:v1.0

# Argumentos para criar usuário com mesmo UID/GID do host
ARG USER_ID=1000
ARG GROUP_ID=1000
ARG USERNAME=developer

# Criar grupo e usuário com mesmo UID/GID do host
RUN groupadd -g ${GROUP_ID} ${USERNAME} && \
    useradd -l -u ${USER_ID} -g ${USERNAME} -m -s /bin/bash ${USERNAME} && \
    echo "${USERNAME} ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

# Mudar para o usuário não-root
USER ${USERNAME}

WORKDIR /workspace


