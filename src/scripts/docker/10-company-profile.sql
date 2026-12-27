-- 10-company-profile.sql
-- Company profile (1:1 with tbl_company): the organization behind the academy, shown on the home page.
-- Data for the demo company (code 0000000001) comes from the official site https://gtsi.pe (Grupo TSI).
-- RUC and founding year are not published there, so they stay NULL until confirmed.
-- Idempotent: safe to run again.

CREATE TABLE IF NOT EXISTS tbl_company_profile (
    id_company        bigint       NOT NULL PRIMARY KEY REFERENCES tbl_company (id_company),
    trade_name        varchar(120) NOT NULL,
    legal_name        varchar(200),
    ruc               varchar(11),
    tagline           varchar(200),
    description       varchar(1000),
    mission           varchar(1000),
    vision            varchar(1000),
    years_in_market   integer,
    modules_count     integer,
    clients_label     varchar(30),
    sectors           varchar(250),
    address           varchar(250),
    city              varchar(120),
    phones            varchar(120),
    whatsapp          varchar(30),
    email             varchar(150),
    website           varchar(250),
    status_page_url   varchar(250),
    support_url       varchar(250),
    facebook_url      varchar(250),
    youtube_url       varchar(250),
    tiktok_url        varchar(250),
    linkedin_url      varchar(250),
    instagram_url     varchar(250),
    url_logo          varchar(250),
    status            varchar(255) DEFAULT 'Y',
    create_by         bigint,
    update_by         bigint,
    create_at         timestamp(6) DEFAULT now(),
    update_at         timestamp(6) DEFAULT now()
);

UPDATE tbl_company SET name = 'GRUPO TSI S.A.C.', url_logo = '/assets/images/company/grupo-tsi-logo.png'
WHERE id_company = 0;

INSERT INTO tbl_company_profile (
    id_company, trade_name, legal_name, ruc, tagline, description, mission, vision,
    years_in_market, modules_count, clients_label, sectors, address, city, phones, whatsapp, email,
    website, status_page_url, support_url, facebook_url, youtube_url, tiktok_url, linkedin_url, instagram_url, url_logo)
VALUES (
    0, 'Grupo TSI', 'Grupo TSI S.A.C.', NULL,
    'Software ERP, Ecommerce y Suite 100% Web para tu empresa',
    'Nos dedicamos al desarrollo de tecnología con más de 20 años en el mercado peruano. Hemos desarrollado e implementado soluciones a diferentes sectores como industrias, comercio, laboratorios, educación, entre otros.',
    'Brindar soluciones tecnológicas confiables y en constante evolución (ERP, ecommerce, suite móvil e Inteligencia Artificial) que simplifiquen la gestión de nuestros clientes y potencien su crecimiento.',
    'Utilizar y brindar la mejor tecnología, por lo cual, apostamos por la capacitación constante de nuestros colaboradores.',
    20, 28, '35+', 'Industria, comercio, laboratorios y educación',
    'Calle Punta Sal 460 - Surco', 'Lima, Perú', '999 297 090 / 941 324 436', '51941324436', 'jvegas@grupotsiperu.com.pe',
    'https://gtsi.pe', 'https://status.gtsi.pe', 'https://support.erp.gtsi.pe/login',
    'https://www.facebook.com/tsi.suite/', 'https://www.youtube.com/channel/UCBdm5nWd29Q7kzTFa7JlU9g',
    'https://www.tiktok.com/@tsisuite', 'https://www.linkedin.com/showcase/tsi-suite', 'https://www.instagram.com/tsi.suite/',
    '/assets/images/company/grupo-tsi-logo.png')
ON CONFLICT (id_company) DO UPDATE SET
    trade_name = EXCLUDED.trade_name, legal_name = EXCLUDED.legal_name, tagline = EXCLUDED.tagline,
    description = EXCLUDED.description, mission = EXCLUDED.mission, vision = EXCLUDED.vision,
    years_in_market = EXCLUDED.years_in_market, modules_count = EXCLUDED.modules_count,
    clients_label = EXCLUDED.clients_label, sectors = EXCLUDED.sectors, address = EXCLUDED.address,
    city = EXCLUDED.city, phones = EXCLUDED.phones, whatsapp = EXCLUDED.whatsapp, email = EXCLUDED.email,
    website = EXCLUDED.website, status_page_url = EXCLUDED.status_page_url, support_url = EXCLUDED.support_url,
    facebook_url = EXCLUDED.facebook_url, youtube_url = EXCLUDED.youtube_url, tiktok_url = EXCLUDED.tiktok_url,
    linkedin_url = EXCLUDED.linkedin_url, instagram_url = EXCLUDED.instagram_url, url_logo = EXCLUDED.url_logo,
    update_at = now();
