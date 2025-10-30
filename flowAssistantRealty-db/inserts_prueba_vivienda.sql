INSERT INTO vivienda (
      precio,
      ubicacion,
      estacionamiento,
      comentarios_Estacionamiento,
      recamaras,
      banios,
      medios_banios,
      tipo_vivienda,
      privada,
      coordenadas_google_maps,
      comentarios_casa
  )
  VALUES (
      1090000.00, -- MXN
      'Los Héroes Ecatepec III, Ecatepec, Edo. de México. Cerca de Méx-Pachuca, CEM y México-Texcoco.',
      1,
      'Lugar propio al frente.',
      3,      -- Actualmente 3; opción de dividir 3er nivel para 4 recámaras.
      1,      -- Baño completo
      1,      -- Medio baño en PB
      'Condominio'::Tipo_Vivienda,
      TRUE,   -- Condominio privado con doble filtro
      NULL,   -- Coordenadas GMaps (si las consigues luego, actualízalas)
      'Condominio privado; doble filtro; 3 recámaras (3er nivel ampliado, posible 4a); patio lavado; gas estacionario; créditos: INFONAVIT/FOVISSSTE/ISSFAM/Banjercito/bancos.'
  )
  RETURNING id_casa;
-- ============================================
-- Inserción: Casa en venta - El Reloj, Tultitlán
-- ============================================

INSERT INTO vivienda (
    precio,
    ubicacion,
    estacionamiento,
    comentarios_Estacionamiento,
    recamaras,
    banios,
    medios_banios,
    tipo_vivienda,
    privada,
    coordenadas_google_maps,
    comentarios_casa
)
VALUES (
    1080000.00,  -- MXN
    'El Reloj, Tultitlán, Edo. de México. Cerca del Suburbano; acceso ágil a Periférico, Insurgentes y Circuito Interior.',
    1,
    'Lugar propio al frente.',
    3,
    1,           -- 1 baño completo
    0,           -- sin medio baño indicado
    'Condominio'::Tipo_Vivienda,
    TRUE,        -- condominio privado, acceso controlado
    NULL,        -- agrega coordenadas más tarde si las tienes
    'Cocina equipada; mantenimiento/pintura recientes; muebles de baño nuevos; mezcladoras/acabados mejorados; lista para habitar. Créditos: INFONAVIT/COFINAVIT/FOVISSSTE/ISSFAM/Banjercito/bancos.'
)
RETURNING id_casa;
