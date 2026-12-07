# Modelo físico SQLite

Implementação: [01-schema.sql](../../sql/01-schema.sql). Executar antes a base fornecida, sem modificá-la. Todas as tabelas têm PK, todos os relacionamentos armazenados têm FK; PK textuais recebem NOT NULL explicitamente, evitando a particularidade do SQLite que aceita NULL em algumas PKs.

TEXT guarda datas ISO e identificadores; INTEGER guarda chaves, capacidade, competência e centavos. CHECK valida formas de pagamento, valores positivos inteiros, datas, vigência e ordem dos instantes. UNIQUE cobre códigos de cadastro, matrícula, início de tarifa e competência por contrato. DEFAULT gera horário de entrada se omitido. A base acrescenta unicidade de marca e de modelo por marca.

Índices adicionais atendem histórico por placa, estadias abertas, vigências por veículo, junção com modelo e ocorrências por estadia. PK e UNIQUE já criam índices necessários aos demais acessos básicos; o volume didático não exige indexar todas as FKs.

`v_estadia` calcula RN07; `v_cobranca` implementa RN08/09 sem erro de ponto flutuante no arredondamento de horas. Triggers protegem a validade de recebimentos e o histórico temporal. As restrições RN05/RN14 não são bloqueadas: as auditorias devem detectar violações. Veja limitações de integridade transacional e política de correções em [decisões](../decisoes.md).

Verificação: o script Python cria banco em memória com FKs ligadas, executa os 17 SELECTs e compara seus resultados aos comentários; também verifica integridade, cenários mínimos, cobranças e rejeição de operações inválidas. Não há dependências Python externas.
