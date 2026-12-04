#!/bin/bash

# Infraestrutura como Código - Script de criação de estrutura de usuários,
# diretórios e permissões.
# Ao ser executado (como root), apaga a estrutura anterior e recria tudo.

echo "Excluindo diretórios, usuários e grupos anteriores..."

rm -rf /publico /adm /ven /sec

for user in carlos maria joao debora sebastiana roberto josefina amanda rogerio; do
  userdel -r -f "$user" 2>/dev/null
done

for group in GRP_ADM GRP_VEN GRP_SEC; do
  groupdel "$group" 2>/dev/null
done

echo "Criando diretórios..."

mkdir /publico
mkdir /adm
mkdir /ven
mkdir /sec

echo "Criando grupos de usuários..."

groupadd GRP_ADM
groupadd GRP_VEN
groupadd GRP_SEC

echo "Criando usuários..."

SENHA=$(openssl passwd -6 Senha123)

useradd carlos -m -s /bin/bash -p "$SENHA" -G GRP_ADM
useradd maria -m -s /bin/bash -p "$SENHA" -G GRP_ADM
useradd joao -m -s /bin/bash -p "$SENHA" -G GRP_ADM

useradd debora -m -s /bin/bash -p "$SENHA" -G GRP_VEN
useradd sebastiana -m -s /bin/bash -p "$SENHA" -G GRP_VEN
useradd roberto -m -s /bin/bash -p "$SENHA" -G GRP_VEN

useradd josefina -m -s /bin/bash -p "$SENHA" -G GRP_SEC
useradd amanda -m -s /bin/bash -p "$SENHA" -G GRP_SEC
useradd rogerio -m -s /bin/bash -p "$SENHA" -G GRP_SEC

# Força a troca de senha no primeiro login
for user in carlos maria joao debora sebastiana roberto josefina amanda rogerio; do
  passwd "$user" -e
done

echo "Especificando permissões dos diretórios..."

chown root:GRP_ADM /adm
chown root:GRP_VEN /ven
chown root:GRP_SEC /sec

chmod 770 /adm
chmod 770 /ven
chmod 770 /sec
chmod 777 /publico

echo "Fim....."
