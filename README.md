# Infraestrutura como Código – Usuários, Diretórios e Permissões

Projeto da Formação Linux Fundamentals (DIO).

O script `iac1.sh` cria automaticamente toda a estrutura de usuários, grupos, diretórios e permissões de um servidor Linux. Antes de criar, ele apaga a estrutura anterior, então pode ser executado várias vezes.

## O que o script faz

| Diretório | Dono | Grupo | Permissão |
|-----------|------|-------|-----------|
| /publico | root | root | 777 (todos) |
| /adm | root | GRP_ADM | 770 |
| /ven | root | GRP_VEN | 770 |
| /sec | root | GRP_SEC | 770 |

| Grupo | Usuários |
|-------|----------|
| GRP_ADM | carlos, maria, joao |
| GRP_VEN | debora, sebastiana, roberto |
| GRP_SEC | josefina, amanda, rogerio |

Todos os usuários são criados com a senha inicial `Senha123` e precisam trocá-la no primeiro login.

## Como executar

```bash
chmod +x iac1.sh
sudo ./iac1.sh
```

## Como conferir o resultado

```bash
ls -ld /publico /adm /ven /sec   # donos, grupos e permissões dos diretórios
id carlos                        # grupos de um usuário
chage -l maria                   # mostra que a senha deve ser trocada no primeiro login
```

## Tecnologias

- Linux (testado no Ubuntu)
- Shell Script (Bash)
- Git e GitHub
