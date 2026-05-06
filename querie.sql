SELECT DISTINCT 
 --sgs.ds_grupo_solucao,
 cat.ds_categoria AS [Categoria do Chamado],
 cat.cd_categoria ,
 ch.da_chamado AS [Data de Abertura],
 ch.ha_chamado AS [Hora de Abertura],
 su.nm_usuario,
 sd.ds_departamento,
 --ch.cd_chamado,
 ch.id_chamado,
 --ch.tt_chamado,
 --ch.st_chamado,
 --cc.cd_campo_customizavel,
 cc.ds_campo_customizavel,
 --op.cd_campo_customizavel_opcao,
 op.ds_campo_customizavel_opcao,
 ccc.ds_campo_customizavel_opcao AS valor_informado,
 sc2.ds_causa
    FROM STAGE.SOFTDESK.SdChamado ch
INNER JOIN STAGE.SOFTDESK.sd_campo_customizavel_chamado ccc ON ccc.cd_chamado = ch.cd_chamado
INNER JOIN STAGE.SOFTDESK.sd_campo_customizavel cc ON cc.cd_campo_customizavel = ccc.cd_campo_customizavel
LEFT JOIN STAGE.SOFTDESK.sd_campo_customizavel_opcao op ON op.cd_campo_customizavel_opcao = ccc.cd_campo_customizavel_opcao
LEFT JOIN stage.SOFTDESK.sd_usuario su on ch.cd_usuario  = su.cd_usuario 
LEFT JOIN stage.SOFTDESK.SdDepartamento sd on su.cd_departamento = sd.cd_departamento
LEFT JOIN STAGE.SOFTDESK.sd_causa sc2 on sc2.cd_causa = ch.cd_causa
LEFT JOIN STAGE.SOFTDESK.sd_categoria cat  ON cat.cd_categoria = ch.cd_categoria
LEFT JOIN STAGE.SOFTDESK.sd_grupo_solucao sgs on sgs.cd_area = ch.cd_area
WHERE ch.cd_area = 13
AND cat.cd_categoria = 3388
--AND ch.id_chamado = 431849;
