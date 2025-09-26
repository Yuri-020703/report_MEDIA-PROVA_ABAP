REPORT  YREPORT_MEDIA_PROVA.

Data: lt_alunos TYPE TABLE OF ZTABELAALUNOS,
      resultado type ZTABELAALUNOS-STATUS,
      media type ZTABELAALUNOS-MEDIA,
      ls_aluno type ZTABELAALUNOS.

SELECTION-SCREEN BEGIN OF BLOCK b1 WITH FRAME TITLE text-001.

PARAMETERS: p_nome  type ZTABELAALUNOS-NOME,
            p_id    type ZTABELAALUNOS-ID,
            p_idade type ZTABELAALUNOS-IDADE,
            p_port  type N LENGTH 2,
            p_mat   type N LENGTH 2,
            p_fis   type N LENGTH 2,
            p_bio   type N LENGTH 2.

  SELECTION-SCREEN END OF BLOCK b1.

  SELECTION-SCREEN BEGIN OF BLOCK b2 WITH FRAME TITLE text-002.

PARAMETERS: p_media RADIOBUTTON GROUP gp1,
            p_result RADIOBUTTON GROUP gp1,
            p_read RADIOBUTTON GROUP gp1.

  SELECTION-SCREEN END OF BLOCK b2.

  START-OF-SELECTION.

  if p_media = 'X'.
    PERFORM WMEDIA.

  ELSEIF p_result = 'X'.
    PERFORM WRESULT.

    ELSEIF p_read = 'X'.
      PERFORM select.

    EndIf.

form WRESULT .

  media = ( p_port + p_mat + p_fis + p_bio ) / 4.
  if media < 5.
    resultado = 'Reprovado'.
    PERFORM status.
    PERFORM instance_obj.
    ELSEIF resultado >= 5.
      resultado = 'Aprovado'.
      PERFORM status.
      PERFORM instance_obj.
endif.

endform.

form WMEDIA .

media = ( p_port + p_mat + p_fis + p_bio ) / 4.
Write: / 'Sua média é de: ', media.
if media < 5.
  resultado = 'Reprovado'.
  elseif media >= 5.
    resultado = 'Aprovado'.
    endif.
PERFORM instance_obj.
PERFORM status.
endform.

form instance_obj.

ls_aluno-Nome   = p_nome.
ls_aluno-ID     = p_id.
ls_aluno-IDADE  = p_idade.
ls_aluno-MEDIA  = media.
ls_aluno-STATUS = resultado.

INSERT ZTABELAALUNOS FROM ls_aluno.

endform.

form status.

if resultado = 'Aprovado'.
  Write: / 'Aluno aprovado!'.
  elseif resultado = 'Reprovado'.
    Write: / 'Aluno reprovado!'.
endif.

endform.

form select.

  SELECT * FROM ztabelaalunos INTO TABLE lt_alunos.

    LOOP AT lt_alunos into ls_aluno.

      Write: / ls_aluno-ID,
               ls_aluno-NOME,
               ls_aluno-IDADE,
               ls_aluno-MEDIA,
               ls_aluno-STATUS.

      ENDLOOP.
  endform.
