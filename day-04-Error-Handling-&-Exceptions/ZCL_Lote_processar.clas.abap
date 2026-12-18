
"Tipos auxiliares do dominio
types: begin of ty_item,
        pedido_id type i,
        item_id type i,
        quantidade type i,
        moeda type c length 3,
  end of ty_item,
  tt_items type standard table of ty_item with empty key.
  
  "excecao de checada (erro de negocio previsivel -> raising obrigatorio)
  class zcx_lote_validacao definition public inheriting from cx_static_check final.
    public section.
    data: mv_pedido_id type i read-only,
          mv_item_id type i read-only,
          mv_texto type string read-only.
       
          methods constructor
          importing
          iv_pedido_id type i
          iv_item_id type i
          iv_texto type string
          io_previous like previous optional.

methods get_text redefinition.
endclass.



class zcl_lote_processar definition public create public.
    public section.
        methods:
            constructor importing iv_lote type i, "o constructor roda uma unica vez qdo o objeto nasce. se n salvar em um atributo, 
                                  iv_item type i,                         "   apos a execucao do constructor o valor desaparece.
            executar_lote
                returning value(rt_result) type i,
            get_lote
                returning value(rv_lote) type i,
            Validate_lote
                returning value(rv_valid) type abap_bool,
                "simplificando o returning, dados que saem do metodo, indo para fora, para quem chamou o metodo.

            log_execucao
                importing iv_mensagem type string,
                "simplificando a ideia do importing, ele nao olha o que acontece dentro do metodo, 
                "importing olha para o methodo em relacao a quem chamou o metodo.
                "importing , dados que entram dentro do metodo, vindo de fora , de quem chamou o metodo.  

    protected section.
         data:
            mv_lote type i,   
            mt_log type internal table of string,         
            mv_execResult type i,
            mt_pedidos type internal table of it.pedido.items
  
endclass.    





class zcl_lote_processar implementation.
    method constructor.
        "Guarda o identificador do lote no atributo do objeto
        mv_lote = iv_lote.

        " 2. Guarda a tabela de pedidos/itens recebida (se houver)
        mt_pedidos = it.pedido.items.


        " 3. Garante que o log consolidado começa vazio
        CLEAR mt_log.

       
       
         it_item
        pedido
       

    endmethod.

    method validate_lote.
        rv_valid = abap.true. "dando um valor 
       
     
        mv_lote = iv_lote

                " O LOOP fica aqui, percorrendo cada pedido/item
                "o loop  percorre a tabela mt_pedidos(linha por linha) 
                " cada volta no loop copia apenas a linha atual para a work areados os dados na work area ls_item
            
        LOOP AT mt_pedidos INTO DATA(ls_item).
            
            rv_valid = abap_false.

            "se o campo quantidade for menor ou igual a 0 , rv_valid que e o returning da validacao volta com falso
            IF ls_item-quantidade <= 0. 
            " Chama o log_execucao passando a mensagem daquele item,
            " SEM sair do LOOP (erro de negócio não para o lote)
            log_execucao( |Pedido { ls_item-pedido_id } item { ls_item-item_id }: quantidade inválida| ).
            ENDIF.
       endloop.
         
        endmethod.


        method log_execucao.

            "adiciona a mensagem de erro na tabela de erro
            append iv_mensagem to mt_log.
        endmethod.
endclass.




codigo corrigido

*&---------------------------------------------------------------------*
*& Dia 04 - Error Handling & Exceptions (ABAP OO - rascunho VS Code)
*&---------------------------------------------------------------------*

* 1. Tipos auxiliares do domínio
TYPES: BEGIN OF ty_item,
         pedido_id  TYPE i,
         item_id    TYPE i,
         quantidade TYPE i,
         moeda      TYPE c LENGTH 3,
       END OF ty_item,
       tt_items TYPE STANDARD TABLE OF ty_item WITH EMPTY KEY.

* 2. Exceção CHECADA (erro de negócio previsível -> RAISING obrigatório)
CLASS zcx_lote_validacao DEFINITION PUBLIC INHERITING FROM cx_static_check FINAL.
  PUBLIC SECTION.
    DATA: mv_pedido_id TYPE i READ-ONLY,
          mv_item_id   TYPE i READ-ONLY,
          mv_texto     TYPE string READ-ONLY.

    METHODS constructor
      IMPORTING
        iv_pedido_id TYPE i
        iv_item_id   TYPE i
        iv_texto     TYPE string
        io_previous  LIKE previous OPTIONAL.

    METHODS get_text REDEFINITION.
ENDCLASS.

CLASS zcx_lote_validacao IMPLEMENTATION.
  METHOD constructor.
    super->constructor( previous = io_previous ).
    mv_pedido_id = iv_pedido_id.
    mv_item_id   = iv_item_id.
    mv_texto     = iv_texto.
  ENDMETHOD.

  METHOD get_text.
    result = mv_texto.
  ENDMETHOD.
ENDCLASS.

* 3. Exceção NÃO CHECADA (falha técnica/operacional -> sem RAISING)
CLASS zcx_lote_sistema DEFINITION PUBLIC INHERITING FROM cx_no_check FINAL.
  PUBLIC SECTION.
    DATA mv_texto TYPE string READ-ONLY.

    METHODS constructor
      IMPORTING
        iv_texto    TYPE string
        io_previous LIKE previous OPTIONAL.

    METHODS get_text REDEFINITION.
ENDCLASS.

CLASS zcx_lote_sistema IMPLEMENTATION.
  METHOD constructor.
    super->constructor( previous = io_previous ).
    mv_texto = iv_texto.
  ENDMETHOD.

  METHOD get_text.
    result = mv_texto.
  ENDMETHOD.
ENDCLASS.

* 4. Classe principal de processamento de lote
CLASS zcl_lote_processar DEFINITION PUBLIC CREATE PUBLIC.
  PUBLIC SECTION.
    METHODS:
      constructor
        IMPORTING
          iv_lote    TYPE i
          it_pedidos TYPE tt_items,

      executar_lote
        RETURNING VALUE(rv_status) TYPE string,

      get_lote
        RETURNING VALUE(rv_lote) TYPE i,

      get_log
        RETURNING VALUE(rt_log) TYPE string_table,

      validar_item
        IMPORTING
          is_item TYPE ty_item
        RAISING
          zcx_lote_validacao,

      log_execucao
        IMPORTING
          iv_tipo     TYPE c LENGTH 1 DEFAULT 'E'
          iv_mensagem TYPE string.

  PROTECTED SECTION.
    DATA:
      mv_lote    TYPE i,
      mt_pedidos TYPE tt_items,
      mt_log     TYPE string_table,
      mv_status  TYPE string.

  PRIVATE SECTION.
    METHODS simular_falha_tecnica
      IMPORTING
        iv_forcar TYPE abap_bool.
ENDCLASS.

CLASS zcl_lote_processar IMPLEMENTATION.
  METHOD constructor.
    mv_lote    = iv_lote.
    mt_pedidos = it_pedidos.
    CLEAR mt_log.
    mv_status  = 'INICIALIZADO'.
  ENDMETHOD.

  METHOD get_lote.
    rv_lote = mv_lote.
  ENDMETHOD.

  METHOD get_log.
    rt_log = mt_log.
  ENDMETHOD.

  METHOD log_execucao.
    APPEND |[{ iv_tipo }] Lote { mv_lote }: { iv_mensagem }| TO mt_log.
  ENDMETHOD.

  METHOD validar_item.
    IF is_item-quantidade <= 0.
      RAISE EXCEPTION TYPE zcx_lote_validacao
        EXPORTING
          iv_pedido_id = is_item-pedido_id
          iv_item_id   = is_item-item_id
          iv_texto     = |Pedido { is_item-pedido_id } item { is_item-item_id }: quantidade inválida|.
    ENDIF.

    IF strlen( condense( val = is_item-moeda del = ` ` ) ) <> 3.
      RAISE EXCEPTION TYPE zcx_lote_validacao
        EXPORTING
          iv_pedido_id = is_item-pedido_id
          iv_item_id   = is_item-item_id
          iv_texto     = |Pedido { is_item-pedido_id } item { is_item-item_id }: moeda inválida ({ is_item-moeda })|.
    ENDIF.
  ENDMETHOD.

  METHOD simular_falha_tecnica.
    IF iv_forcar = abap_true.
      " CX_NO_CHECK propaga pela pilha sem precisar declarar RAISING aqui
      RAISE EXCEPTION TYPE zcx_lote_sistema
        EXPORTING
          iv_texto = 'Falha inesperada ao acessar servico externo de precificacao'.
    ENDIF.
  ENDMETHOD.

  METHOD executar_lote.
    DATA(lv_erros_negocio) = 0.
    DATA(lv_processados)   = 0.

    LOOP AT mt_pedidos INTO DATA(ls_item).
      TRY.
          validar_item( ls_item ).
          simular_falha_tecnica( iv_forcar = abap_false ).
          lv_processados = lv_processados + 1.

        CATCH zcx_lote_validacao INTO DATA(lx_val).
          " Erro de negócio: loga como E e continua o lote
          lv_erros_negocio = lv_erros_negocio + 1.
          log_execucao(
            iv_tipo     = 'E'
            iv_mensagem = lx_val->get_text( ) ).

        CATCH zcx_lote_sistema INTO DATA(lx_sys).
          " Erro técnico (CX_NO_CHECK): loga como A/E e interrompe o lote
          log_execucao(
            iv_tipo     = 'A'
            iv_mensagem = |Falha critica - { lx_sys->get_text( ) }| ).
          mv_status = 'ABORTADO_ERRO_TECNICO'.
          rv_status = mv_status.
          RETURN.

        CATCH cx_root INTO DATA(lx_root).
          " Rede de segurança: sempre por último
          log_execucao(
            iv_tipo     = 'E'
            iv_mensagem = |Erro inesperado - { lx_root->get_text( ) }| ).
          mv_status = 'ERRO_INESPERADO'.
          rv_status = mv_status.
          RETURN.
      ENDTRY.
    ENDLOOP.

    IF lv_erros_negocio > 0.
      mv_status = |CONCLUIDO_COM_ERROS ({ lv_processados } ok / { lv_erros_negocio } erro(s))|.
    ELSE.
      mv_status = |SUCESSO ({ lv_processados } ok)|.
      log_execucao(
        iv_tipo     = 'S'
        iv_mensagem = 'Lote processado sem erros' ).
    ENDIF.

    rv_status = mv_status.
  ENDMETHOD.
ENDCLASS.

* 5. Simulação mental / cenário de teste (sem SAP ativo)
CLASS zcl_demo_lote DEFINITION FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS run.
ENDCLASS.

CLASS zcl_demo_lote IMPLEMENTATION.
  METHOD run.
    DATA(lt_pedidos) = VALUE tt_items(
      ( pedido_id = 100 item_id = 1 quantidade = 2 moeda = 'CAD' )
      ( pedido_id = 101 item_id = 1 quantidade = 0 moeda = 'CAD' ) " Erro negócio (CX_STATIC_CHECK)
      ( pedido_id = 102 item_id = 1 quantidade = 5 moeda = 'BRL' )
    ).

    DATA(lo_proc) = NEW zcl_lote_processar(
      iv_lote    = 4001
      it_pedidos = lt_pedidos ).

    DATA(lv_status) = lo_proc->executar_lote( ).
    " Esperado:
    " - Pedido 100: OK
    " - Pedido 101: CATCH zcx_lote_validacao -> mt_log recebe [E]
    " - Pedido 102: OK
    " - lv_status: CONCLUIDO_COM_ERROS (2 ok / 1 erro(s))
  ENDMETHOD.
ENDCLASS.