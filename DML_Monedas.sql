/* 
   DML COMPLETO: CARGA DE MONEDAS Y CAMBIOS DIARIOS (MARZO - ABRIL 2026)
   Base de Datos: Monedas. ESTUDIANTE: Juan Camilo Botero Ospina. CURSO: TECN. PROGR. Y LAB.
   Configuración de IDs (SERIAL): Yen Japones - JPY (1), Libra Esterlina - GBP (2), Euro - EUR (3), Peso Colombiano - COP (4)
*/

-- =============================================
-- 1. INSERTAR REGISTROS DE MONEDA
-- Al usar este SERIAL, he buscado que Postgres asigne los IDs 1, 2, 3 y 4 en este orden
-- =============================================
INSERT INTO Moneda
    (Moneda, Sigla, Simbolo, Emisor)
VALUES
    ('Yen Japonés', 'JPY', '¥', 'Banco de Japón'),
    ('Libra Esterlina', 'GBP', '£', 'Banco de Inglaterra'),
    ('Euro', 'EUR', '€', 'Banco Central Europeo'),
    ('Peso Colombiano', 'COP', '$', 'Banco de la República')

ON CONFLICT (Moneda)

DO UPDATE SET
    Sigla = EXCLUDED.Sigla,
    Simbolo = EXCLUDED.Simbolo,
    Emisor = EXCLUDED.Emisor;

-- =============================================
-- 2. CARGA DE CAMBIOS DIARIOS (MARZO - ABRIL 2026)
-- =============================================

-- Histórico Yen Japonés (IdMoneda: 1)
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-03-01', 151.24);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-03-02', 150.88);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-03-03', 151.05);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-03-04', 150.45);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-03-05', 151.12);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-03-06', 150.95);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-03-07', 151.30);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-03-08', 150.70);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-03-09', 150.82);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-03-10', 151.15);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-03-11', 150.60);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-03-12', 150.99);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-03-13', 151.08);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-03-14', 150.75);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-03-15', 151.18);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-03-16', 150.55);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-03-17', 150.90);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-03-18', 151.25);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-03-19', 150.68);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-03-20', 151.10);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-03-21', 150.85);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-03-22', 150.92);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-03-23', 151.35);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-03-24', 150.78);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-03-25', 151.02);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-03-26', 150.48);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-03-27', 151.20);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-03-28', 150.88);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-03-29', 150.95);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-03-30', 151.18);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-03-31', 150.62);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-04-01', 150.85);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-04-02', 151.12);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-04-03', 150.75);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-04-04', 150.98);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-04-05', 151.30);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-04-06', 150.65);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-04-07', 150.88);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-04-08', 151.15);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-04-09', 150.58);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-04-10', 150.92);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-04-11', 151.25);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-04-12', 150.68);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-04-13', 151.02);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-04-14', 150.85);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-04-15', 151.18);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-04-16', 150.75);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-04-17', 150.98);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-04-18', 151.22);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-04-19', 150.55);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-04-20', 150.88);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-04-21', 151.10);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-04-22', 150.62);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-04-23', 150.95);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-04-24', 151.28);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-04-25', 150.70)
ON CONFLICT (IdMoneda, Fecha) DO NOTHING;
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-04-26', 151.02)
ON CONFLICT (IdMoneda, Fecha) DO NOTHING;
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-04-27', 150.85)
ON CONFLICT (IdMoneda, Fecha) DO NOTHING;
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-04-28', 151.15)
ON CONFLICT (IdMoneda, Fecha) DO NOTHING;
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-04-29', 150.58)
ON CONFLICT (IdMoneda, Fecha) DO NOTHING;
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (1, '2026-04-30', 150.92)
ON CONFLICT (IdMoneda, Fecha) DO NOTHING;

-- Histórico Libra Esterlina (IdMoneda: 2)
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-03-01', 0.7845);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-03-02', 0.7852);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-03-03', 0.7839);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-03-04', 0.7861);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-03-05', 0.7844);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-03-06', 0.7821);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-03-07', 0.7833);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-03-08', 0.7859);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-03-09', 0.7872);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-03-10', 0.7848);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-03-11', 0.7831);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-03-12', 0.7855);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-03-13', 0.7864);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-03-14', 0.7840);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-03-15', 0.7828);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-03-16', 0.7851);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-03-17', 0.7837);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-03-18', 0.7869);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-03-19', 0.7842);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-03-20', 0.7825);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-03-21', 0.7838);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-03-22', 0.7856);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-03-23', 0.7841);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-03-24', 0.7863);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-03-25', 0.7850);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-03-26', 0.7829);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-03-27', 0.7847);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-03-28', 0.7834);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-03-29', 0.7866);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-03-30', 0.7853);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-03-31', 0.7849);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-04-01', 0.7822);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-04-02', 0.7835);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-04-03', 0.7858);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-04-04', 0.7841);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-04-05', 0.7867);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-04-06', 0.7850);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-04-07', 0.7832);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-04-08', 0.7854);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-04-09', 0.7846);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-04-10', 0.7829);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-04-11', 0.7838);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-04-12', 0.7861);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-04-13', 0.7852);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-04-14', 0.7843);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-04-15', 0.7827);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-04-16', 0.7849);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-04-17', 0.7836);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-04-18', 0.7858);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-04-19', 0.7871);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-04-20', 0.7845);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-04-21', 0.7832);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-04-22', 0.7855);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-04-23', 0.7862);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-04-24', 0.7848);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-04-25', 0.7824)
ON CONFLICT (IdMoneda, Fecha) DO NOTHING;
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-04-26', 0.7837)
ON CONFLICT (IdMoneda, Fecha) DO NOTHING;
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-04-27', 0.7859)
ON CONFLICT (IdMoneda, Fecha) DO NOTHING;
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-04-28', 0.7842)
ON CONFLICT (IdMoneda, Fecha) DO NOTHING;
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-04-29', 0.7865)
ON CONFLICT (IdMoneda, Fecha) DO NOTHING;
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (2, '2026-04-30', 0.7851)
ON CONFLICT (IdMoneda, Fecha) DO NOTHING;

-- Histórico Euro (IdMoneda: 3)
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-03-01', 0.9214);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-03-02', 0.9228);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-03-03', 0.9205);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-03-04', 0.9231);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-03-05', 0.9219);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-03-06', 0.9198);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-03-07', 0.9202);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-03-08', 0.9245);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-03-09', 0.9258);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-03-10', 0.9211);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-03-11', 0.9189);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-03-12', 0.9224);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-03-13', 0.9237);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-03-14', 0.9201);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-03-15', 0.9192);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-03-16', 0.9215);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-03-17', 0.9208);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-03-18', 0.9241);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-03-19', 0.9216);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-03-20', 0.9185);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-03-21', 0.9199);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-03-22', 0.9232);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-03-23', 0.9217);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-03-24', 0.9254);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-03-25', 0.9229);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-03-26', 0.9203);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-03-27', 0.9218);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-03-28', 0.9194);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-03-29', 0.9248);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-03-30', 0.9235);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-03-31', 0.9222);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-04-01', 0.9187);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-04-02', 0.9209);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-04-03', 0.9234);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-04-04', 0.9212);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-04-05', 0.9257);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-04-06', 0.9226);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-04-07', 0.9195);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-04-08', 0.9238);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-04-09', 0.9214);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-04-10', 0.9181);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-04-11', 0.9203);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-04-12', 0.9249);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-04-13', 0.9221);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-04-14', 0.9205);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-04-15', 0.9178);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-04-16', 0.9213);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-04-17', 0.9201);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-04-18', 0.9239);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-04-19', 0.9262);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-04-20', 0.9215);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-04-21', 0.9192);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-04-22', 0.9224);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-04-23', 0.9247);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-04-24', 0.9219);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-04-25', 0.9184)
ON CONFLICT (IdMoneda, Fecha) DO NOTHING;
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-04-26', 0.9207)
ON CONFLICT (IdMoneda, Fecha) DO NOTHING;
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-04-27', 0.9242)
ON CONFLICT (IdMoneda, Fecha) DO NOTHING;
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-04-28', 0.9213)
ON CONFLICT (IdMoneda, Fecha) DO NOTHING;
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-04-29', 0.9255)
ON CONFLICT (IdMoneda, Fecha) DO NOTHING;
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (3, '2026-04-30', 0.9228)
ON CONFLICT (IdMoneda, Fecha) DO NOTHING;

-- Histórico Peso Colombiano (IdMoneda: 4)
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-03-01', 3956.38);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-03-02', 3945.88);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-03-03', 3940.78);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-03-04', 3951.24);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-03-05', 3949.62);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-03-06', 3960.57);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-03-07', 3944.11);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-03-08', 3944.59);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-03-09', 3937.29);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-03-10', 3953.60);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-03-11', 3936.47);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-03-12', 3942.27);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-03-13', 3963.53);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-03-14', 3935.70);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-03-15', 3958.50);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-03-16', 3953.59);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-03-17', 3945.58);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-03-18', 3949.60);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-03-19', 3944.24);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-03-20', 3949.44);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-03-21', 3944.12);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-03-22', 3958.39);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-03-23', 3932.56);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-03-24', 3968.37);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-03-25', 3963.03);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-03-26', 3952.31);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-03-27', 3931.64);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-03-28', 3943.55);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-03-29', 3967.88);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-03-30', 3957.99);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-03-31', 3963.83);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-04-01', 3963.57);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-04-02', 3952.52);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-04-03', 3952.84);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-04-04', 3931.44);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-04-05', 3963.72);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-04-06', 3938.32);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-04-07', 3955.88);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-04-08', 3967.13);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-04-09', 3958.20);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-04-10', 3951.60);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-04-11', 3948.86);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-04-12', 3969.40);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-04-13', 3931.08);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-04-14', 3954.06);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-04-15', 3969.04);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-04-16', 3938.89);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-04-17', 3941.75);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-04-18', 3953.78);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-04-19', 3942.83);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-04-20', 3952.97);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-04-21', 3965.55);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-04-22', 3940.30);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-04-23', 3957.65);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-04-24', 3964.12);
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-04-25', 3969.84)
ON CONFLICT (IdMoneda, Fecha) DO NOTHING;
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-04-26', 3954.15)
ON CONFLICT (IdMoneda, Fecha) DO NOTHING;
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-04-27', 3943.59)
ON CONFLICT (IdMoneda, Fecha) DO NOTHING;
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-04-28', 3932.72)
ON CONFLICT (IdMoneda, Fecha) DO NOTHING;
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-04-29', 3945.85)
ON CONFLICT (IdMoneda, Fecha) DO NOTHING;
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) VALUES (4, '2026-04-30', 3953.08)
ON CONFLICT (IdMoneda, Fecha) DO NOTHING;