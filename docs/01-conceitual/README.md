# Modelo conceitual

![DER](modelo.svg)

Fonte editável: [modelo.dot](modelo.dot), projeto textual Graphviz. Abra o DOT em uma ferramenta compatível com Graphviz; exportação: `dot -Tsvg modelo.dot -o modelo.svg`.

Os retângulos representam entidades e seus atributos de negócio; losangos representam relacionamentos. A cardinalidade (mínima, máxima) junto à entidade indica quantas vezes uma instância participa desse relacionamento. N significa muitos. Por exemplo, um veículo realiza zero ou muitas estadias e cada estadia envolve exatamente um veículo. Cada estadia admite zero ou um pagamento; cada pagamento pertence a exatamente uma estadia. Para rotativa encerrada, o pagamento é obrigatório ao concluir a operação.

Estacionamento guarda os dados da única unidade. Tarifa guarda os preços históricos. Essas entidades não têm relacionamentos armazenados: a capacidade é global e a tarifa é selecionada temporalmente. Mensalista é uma classificação derivada da existência de contrato vigente na entrada, e não uma entidade separada. Marca e modelo também fazem parte do minimundo, embora venham prontos.
