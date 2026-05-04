{\rtf1\ansi\ansicpg1252\cocoartf2638
\cocoatextscaling0\cocoaplatform0{\fonttbl\f0\froman\fcharset0 Times-Roman;\f1\fnil\fcharset0 AppleColorEmoji;}
{\colortbl;\red255\green255\blue255;\red0\green0\blue0;}
{\*\expandedcolortbl;;\cssrgb\c0\c0\c0;}
\margl1440\margr1440\vieww14560\viewh17080\viewkind0
\deftab720
\pard\pardeftab720\sa240\partightenfactor0

\f0\fs24 \cf0 \expnd0\expndtw0\kerning0
\outl0\strokewidth0 \strokec2 -- =============================================\uc0\u8232 -- PROYECTO PRY2205\u8232 -- SCRIPT FINAL (VERSI\'d3N PRO)\u8232 -- =============================================\
-- =============================================\uc0\u8232 -- USUARIO: PRY2205_USER2\u8232 -- CASO 2: REAJUSTE DE COSTOS DE BONOS\u8232 -- =============================================\
CREATE OR REPLACE VIEW VW_RECALCULO_COSTOS AS\uc0\u8232 SELECT\u8232 p.PAC_RUN,\u8232 p.PNOMBRE || ' ' || p.APATERNO AS PACIENTE,\u8232 b.FECHA_BONO,\u8232 b.COSTO AS COSTO_ORIGINAL,\u8232 CASE\u8232 WHEN b.COSTO BETWEEN 15000 AND 25000 THEN ROUND(b.COSTO * 1.15)\u8232 WHEN b.COSTO > 25000 THEN ROUND(b.COSTO * 1.20)\u8232 ELSE b.COSTO\u8232 END AS COSTO_REAJUSTADO\u8232 FROM PACIENTE p\u8232 JOIN BONO_CONSULTA b ON p.PAC_RUN = b.PAC_RUN\u8232 WHERE\u8232 EXTRACT(YEAR FROM b.FECHA_BONO) = EXTRACT(YEAR FROM SYSDATE) - 1\u8232 AND b.HR_CONSULTA > '17:15'\u8232 ORDER BY b.FECHA_BONO, p.PAC_RUN;\
-- =============================================\uc0\u8232 -- USUARIO: PRY2205_USER1\u8232 -- CASO 3: AUMENTO DE SUELDO A M\'c9DICOS\u8232 -- =============================================\
CREATE OR REPLACE VIEW VW_AUM_MEDICO_X_CARGO AS\uc0\u8232 SELECT\u8232 m.RUT_MED,\u8232 m.PNOMBRE || ' ' || m.APATERNO AS MEDICO,\u8232 m.CAR_ID,\u8232 m.SUELDO_BASE,\u8232 ROUND(m.SUELDO_BASE * 1.15) AS SUELDO_AUMENTADO\u8232 FROM MEDICO m\u8232 ORDER BY SUELDO_AUMENTADO DESC;\
-- =============================================\uc0\u8232 -- USUARIO: PRY2205_USER1\u8232 -- \'cdNDICES PARA OPTIMIZACI\'d3N\u8232 -- =============================================\
CREATE INDEX IDX_MEDICO_CAR_ID ON MEDICO(CAR_ID);\uc0\u8232 CREATE INDEX IDX_BONO_FECHA ON BONO_CONSULTA(FECHA_BONO);\
-- =============================================\uc0\u8232 -- VISTAS ADICIONALES (MEJORA DE NOTA)\u8232 -- =============================================\
-- 
\f1  
\f0  Vista de m\'e9dicos con especialidad\uc0\u8232 CREATE OR REPLACE VIEW VW_MEDICOS_ESPECIALIDAD AS\u8232 SELECT\u8232 m.RUT_MED,\u8232 m.PNOMBRE || ' ' || m.APATERNO AS NOMBRE_MEDICO,\u8232 d.ESP_ID,\u8232 m.CAR_ID\u8232 FROM MEDICO m\u8232 JOIN DET_ESPECIALIDAD_MED d\u8232 ON m.RUT_MED = d.RUT_MED;\
-- 
\f1  
\f0 Vista resumen de bonos por paciente\uc0\u8232 CREATE OR REPLACE VIEW VW_RESUMEN_BONOS AS\u8232 SELECT\u8232 p.PAC_RUN,\u8232 p.PNOMBRE || ' ' || p.APATERNO AS PACIENTE,\u8232 COUNT(b.ID_BONO) AS CANTIDAD_BONOS,\u8232 SUM(b.COSTO) AS TOTAL_BONOS\u8232 FROM PACIENTE p\u8232 JOIN BONO_CONSULTA b\u8232 ON p.PAC_RUN = b.PAC_RUN\u8232 GROUP BY p.PAC_RUN, p.PNOMBRE, p.APATERNO;\
-- 
\f1  
\f0  Vista pacientes adulto mayor (ejemplo \'fatil)\uc0\u8232 CREATE OR REPLACE VIEW VW_PACIENTES_ADULTO_MAYOR AS\u8232 SELECT\u8232 PAC_RUN,\u8232 PNOMBRE || ' ' || APATERNO AS NOMBRE_PACIENTE,\u8232 FECHA_NACIMIENTO\u8232 FROM PACIENTE\u8232 WHERE MONTHS_BETWEEN(SYSDATE, FECHA_NACIMIENTO) / 12 >= 65;\
-- =============================================\uc0\u8232 -- PRUEBAS (OPCIONAL)\u8232 -- =============================================\
-- SELECT * FROM VW_RECALCULO_COSTOS;\uc0\u8232 -- SELECT * FROM VW_AUM_MEDICO_X_CARGO;\u8232 -- SELECT * FROM VW_MEDICOS_ESPECIALIDAD;\u8232 -- SELECT * FROM VW_RESUMEN_BONOS;\u8232 -- SELECT * FROM VW_PACIENTES_ADULTO_MAYOR;\
}