# Terraform Docker WordPress

Este projeto utiliza Terraform para provisionar um ambiente WordPress completo usando Docker. Ele cria e gerencia os seguintes recursos:

*   Uma rede Docker para conectar os contêineres.
*   Volumes Docker para persistir os dados do MySQL e do WordPress.
*   Um contêiner Docker para o banco de dados MySQL.
*   Um contêiner Docker para a aplicação WordPress.

## Pré-requisitos

*   [Terraform](https://www.terraform.io/downloads.html)
*   [Docker](https://docs.docker.com/get-docker/)

## Como usar

1.  **Clone o repositório:**

    ```bash
    git clone <URL_DO_REPOSITORIO>
    cd terraform-docker-wordpress
    ```

2.  **Inicialize o Terraform:**

    Este comando inicializa o diretório de trabalho, baixando o provedor Docker necessário.

    ```bash
    terraform init
    ```

3.  **Planeje a infraestrutura:**

    Opcionalmente, você pode criar um arquivo `terraform.tfvars` para personalizar as variáveis, como as senhas do banco de dados. Se não, você será solicitado a inseri-las no próximo passo.

    ```bash
    terraform plan
    ```

4.  **Aplique a configuração:**

    Este comando criará os recursos Docker. Você precisará fornecer as senhas para o banco de dados se não as especificou no passo anterior.

    ```bash
    terraform apply
    ```

    Após a conclusão, o Terraform exibirá a URL de acesso ao WordPress.

5.  **Acesse o WordPress:**

    Abra seu navegador e acesse a URL fornecida na saída do `terraform apply` (normalmente `http://localhost:8080`).

6.  **Destrua a infraestrutura:**

    Para remover todos os recursos criados, execute:

    ```bash
    terraform destroy
    ```

## Variáveis de Entrada

| Nome               | Descrição                                                    | Tipo   | Padrão           | Obrigatório |
| ------------------ | ------------------------------------------------------------ | ------ | ---------------- | ----------- |
| `db_root_password` | Senha de root para o banco de dados MySQL.                   | `string` | n/a              | sim         |
| `db_password`      | Senha para o usuário do banco de dados do WordPress.         | `string` | n/a              | sim         |
| `db_name`          | Nome do banco de dados do WordPress.                         | `string` | `"wordpress_db"` | não         |
| `db_user`          | Nome de usuário para o banco de dados do WordPress.          | `string` | `"wordpress_user"` | não         |
| `wp_external_port` | Porta externa para mapear para a porta 80 do contêiner WordPress. | `number` | `8080`           | não         |

## Saídas

| Nome            | Descrição                                |
| --------------- | ---------------------------------------- |
| `wordpress_url` | A URL para acessar sua instalação WordPress. |
