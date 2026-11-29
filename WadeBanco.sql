-- Utilizado o postgreSQL

BEGIN;

CREATE TABLE IF NOT EXISTS public.admins
(
    id_admin serial NOT NULL,
    nome character varying(100) COLLATE pg_catalog."default" NOT NULL,
    email character varying(100) COLLATE pg_catalog."default" NOT NULL,
    senha character varying(255) COLLATE pg_catalog."default" NOT NULL,
    CONSTRAINT admins_pkey PRIMARY KEY (id_admin),
    CONSTRAINT admins_email_key UNIQUE (email)
);

CREATE TABLE IF NOT EXISTS public.empresas
(
    id serial NOT NULL,
    nome character varying(50) COLLATE pg_catalog."default" NOT NULL,
    CONSTRAINT empresas_pkey PRIMARY KEY (id),
    CONSTRAINT empresas_nome_key UNIQUE (nome)
);

CREATE TABLE IF NOT EXISTS public.paginas_carrossel
(
    id serial NOT NULL,
    nome_pagina character varying(100) COLLATE pg_catalog."default" NOT NULL,
    CONSTRAINT paginas_carrossel_pkey PRIMARY KEY (id),
    CONSTRAINT paginas_carrossel_nome_pagina_key UNIQUE (nome_pagina)
);

CREATE TABLE IF NOT EXISTS public.produtos
(
    id serial NOT NULL,
    titulo character varying(150) COLLATE pg_catalog."default" NOT NULL,
    descricao character varying(255) COLLATE pg_catalog."default",
    nome_arquivo character varying(255) COLLATE pg_catalog."default" NOT NULL,
    drive_file_id character varying(255) COLLATE pg_catalog."default" NOT NULL,
    link_visualizacao character varying(255) COLLATE pg_catalog."default" NOT NULL,
    empresa_id integer NOT NULL,
    exibir_no_carrossel boolean DEFAULT false,
    pagina_carrossel_id integer,
    data_upload timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT produtos_pkey PRIMARY KEY (id),
    CONSTRAINT produtos_drive_file_id_key UNIQUE (drive_file_id)
);

ALTER TABLE IF EXISTS public.produtos
    ADD CONSTRAINT produtos_empresa_id_fkey FOREIGN KEY (empresa_id)
    REFERENCES public.empresas (id) MATCH SIMPLE
    ON UPDATE NO ACTION
    ON DELETE NO ACTION;


ALTER TABLE IF EXISTS public.produtos
    ADD CONSTRAINT produtos_pagina_carrossel_id_fkey FOREIGN KEY (pagina_carrossel_id)
    REFERENCES public.paginas_carrossel (id) MATCH SIMPLE
    ON UPDATE NO ACTION
    ON DELETE NO ACTION;

END;

INSERT INTO paginas_carrossel (nome_pagina) VALUES
('BeFarm'),
('BlueSafe');

INSERT INTO empresas (nome) VALUES
('BeFarm'),
('BlueSafe');

INSERT INTO admins (nome, email, senha) VALUES
('Wade Brasil'),
('admin@gmail.com'),
('$2b$10$rkmvjm4sRmv98vCysG36juvAoA1VG/TuM4f.1COVyU94Ansrz0hXS');
