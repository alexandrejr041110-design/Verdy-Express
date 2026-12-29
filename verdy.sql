create database verdy_express;
use verdy_express;

create table Loja (
    id_loja int primary key auto_increment,
    razao_social varchar(150) not null,
    nome_fantasia varchar(50) not null,
    cnpj varchar(14) not null,
    email varchar(50) not null,
    senha varchar(20) not null,
    telefone varchar(11) not null,
    fk_endereco int,
    data_cadastro datetime DEFAULT CURRENT_TIMESTAMP,
    statu boolean,
    foreign key(fk_endereco) references endereco(id_endereco)
);

create table Motoboy (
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
    status_cadastro varchar(20) not null
);

create table Endereco (
    id_endereco int primary key auto_increment,
    rua varchar(40) not null,
    numero varchar(6) not null,
    bairro varchar(50) not null,
    cep varchar(8) not null,
    complemento varchar(100)
);

create table Administrador (
    id_admin int primary key auto_increment,
    nome varchar(150) not null,
    email varchar(150) not null unique,
    senha varchar(255) not null
);

create table Entrega (
    id_entrega int primary key auto_increment,
    fk_loja int not null,
    fk_motoboy int,
    fk_endereco_coleta int not null,
    id_endereco_destino int not null,
    nome_destinatario varchar(150),
    telefone_destinatario varchar(20),
    tipo_produto varchar(100),
    data_solicitacao datetime DEFAULT CURRENT_TIMESTAMP,
    data_agendamento datetime,
    valor decimal(10,2),
    distancia decimal(10,2),
    status varchar(30) DEFAULT 'Pendente',
    observacoes text,
    foreign key (fk_loja) references Loja(id_loja),
    foreign key (fk_motoboy) references Motoboy(id_motoboy),
    foreign key (fk_endereco_coleta) references Endereco_loja(id_endereco_loja),
    foreign key (id_endereco_destino) references Endereco(id_endereco)
);

create table Mensagem (
    id_mensagem int primary key auto_increment,
    id_entrega int not null,
    remetente varchar(20) not null,
    conteudo text not null,
    data_envio datetime DEFAULT CURRENT_TIMESTAMP,
    visualizada boolean DEFAULT FALSE,
    foreign key (id_entrega) references Entrega(id_entrega)
);

create table Comprovante (
    id_comprovante int primary key auto_increment,
    id_entrega int not null,
    foto varchar(255),
    latitude decimal(10,8),
    longitude decimal(11,8),
    codigo_verificacao varchar(255),
    confirmacao_destinatario boolean DEFAULT FALSE,
    data_confirmacao datetime,
    foreign key (id_entrega) references Entrega(id_entrega)
);

create table Avaliacao (
    id_avaliacao int primary key auto_increment,
    id_entrega int not null,
    nota int not null,
    comentario text,
    data_avaliacao datetime DEFAULT CURRENT_TIMESTAMP,
    foreign key (id_entrega) references Entrega(id_entrega),
    check (nota BETWEEN 1 AND 5)
);

create table Pagamento (
    id_pagamento int primary key auto_increment,
    id_entrega int not null,
    valor_total decimal(10,2) not null,
    taxa_plataforma decimal(10,2) DEFAULT 0.00,
    forma_pagamento varchar(30),
    status_pagamento varchar(20) DEFAULT 'Pendente',
    data_pagamento datetime,
    foreign key (id_entrega) references Entrega(id_entrega)
);

create table Ocorrencia (
    id_ocorrencia int primary key auto_increment,
    id_entrega int not null,
    descricao text not null,
    tipo_ocorrencia varchar(50),
    status varchar(30) DEFAULT 'Aberta',
    data_abertura datetime DEFAULT CURRENT_TIMESTAMP,
    foreign key (id_entrega) references Entrega(id_entrega)
);

create table Localizacao (
    id_localizacao int primary key auto_increment,
    id_motoboy int not null,
    id_entrega int not null,
    latitude decimal(10,8) not null,
    longitude decimal(11,8) not null,
    data_registro datetime DEFAULT CURRENT_TIMESTAMP,
    foreign key (id_motoboy) references Motoboy(id_motoboy),
    foreign key (id_entrega) references Entrega(id_entrega)
);

create table Endereco_Loja (
    id_endereco_loja int primary key auto_increment,
    id_loja int not null,
    id_endereco int not null,
    descricao varchar(100),
    principal boolean DEFAULT FALSE,
    foreign key (id_loja) references Loja(id_loja),
    foreign key (id_endereco) references Endereco(id_endereco)
);
