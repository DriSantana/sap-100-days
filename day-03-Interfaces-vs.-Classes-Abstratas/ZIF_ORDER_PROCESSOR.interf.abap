"interface e um contrato puro, somente   (só assinaturas de métodos, eventos, constantes, sem implementação própria)
"Como boas praticas da SAP, ate mesmo para Clean core, abap cloud, etc, interfaces sao recomendadas para definir contratos
"de comportamento, enquanto classe abstrata pode dificultar a manutencao e utilizacao em testes por conta da arvore de heranca.
interface ZIF_ORDER_PROCESSOR PUBLIC. 

   methods:
    execute_order
        importing
            iv_entrada type string
        returning value(rv_status) type string.    

"Função: declarar apenas a assinatura do que todo processador de pedidos é obrigado a ter — sem atributos e sem código.
"O que entra aqui:
"Método execute_order (com IMPORTING iv_entrada ... e RETURNING VALUE(rv_status) ...).