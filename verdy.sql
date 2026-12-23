create database verdy_express;
use verdy_express;

create table loja (
id_loja int primary key auto_increment,
razao_social varchar(150) not null,
nome_fantasia varchar(50) not null,
cnpj varchar(14) not null,
email varchar(50) not null,
senha varchar(20) not null,
telefone varchar(11) not null,
fk_endereco int,
foreign key(fk_endereco) references endereco(id_endereco),
data_cadastro datetime DEFAULT CURRENT_TIMESTAMP,
statu boolean);

create table motoboy(
id_motoboy int primary key auto_increment,
nome varchar(100) not null,
cpf varchar(11) not null,
email varchar(50) not null,
senha varchar(20) not null,
telefone varchar(11) not null,
placa varchar(10) not null,
latitude decimal(10,8) not null,
longitude decimal(10,8) not null,
disponibilidade boolean,
avaliacao decimal(2,1),
status_cadastro varchar(20) not null);

create table endereco(
id_endereco int primary key auto_increment,
rua varchar(40) not null,
numero varchar(6) not null,
bairro varchar(50) not null,
cep varchar(8) not null,
complemento varchar(100));
