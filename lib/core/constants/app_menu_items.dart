import 'package:trilha_universal/core/widgets/menu_item.dart';

class AppMenuItems {
  // PASSOS COMUNS
  static const MenuItem stepReconhecimento = MenuItem(
    image: 'assets/images/reconhecimento.webp',
    route: '/reconhecimento',
    label: 'Reconhecimento do Pecado',
    stepIndex: 0,
  );

  static const MenuItem stepArrependimento = MenuItem(
    image: 'assets/images/arrependimento.webp',
    route: '/arrependimento',
    label: 'Arrependimento',
    stepIndex: 1,
  );

  static const MenuItem stepConfissao = MenuItem(
    image: 'assets/images/confissao.webp',
    route: '/confissao',
    label: 'Confissão de Fé e Entrega',
    stepIndex: 2,
  );

  static const MenuItem stepLibertacao = MenuItem(
    image: 'assets/images/libertacao.webp',
    route: '/libertacao',
    label: 'Libertação e Renúncia',
    stepIndex: 3,
  );

  static const MenuItem stepNovoNascimento = MenuItem(
    image: 'assets/images/novo-nascimento.webp',
    route: '/novo-nascimento',
    label: 'Novo Nascimento',
    stepIndex: 4,
  );

  static const MenuItem stepDiscipulado = MenuItem(
    image: 'assets/images/discipulado.webp',
    route: '/discipulado',
    label: 'Primeiros Passos na Fé (Discipulado)',
    stepIndex: 5,
  );

  static const MenuItem stepBatismoAguas = MenuItem(
    image: 'assets/images/batismo-aguas.webp',
    route: '/batismo-aguas',
    label: 'Batismo nas Águas',
    stepIndex: 6,
  );

  static const MenuItem stepOracao = MenuItem(
    image: 'assets/images/oracao.webp',
    route: '/oracao',
    label: 'Vida de Oração',
    stepIndex: 7,
  );

  static const MenuItem stepBiblia = MenuItem(
    image: 'assets/images/biblia.webp',
    route: '/biblia',
    label: 'Leitura da Palavra',
    stepIndex: 8,
  );

  static const MenuItem stepIgreja = MenuItem(
    image: 'assets/images/igreja.webp',
    route: '/igreja',
    label: 'Comunhão na Igreja',
    stepIndex: 9,
  );

  static const MenuItem stepSantificacao = MenuItem(
    image: 'assets/images/santificacao.webp',
    route: '/santificacao',
    label: 'Santificação',
    stepIndex: 10,
  );

  static const MenuItem stepFrutosES = MenuItem(
    image: 'assets/images/frutos-es.webp',
    route: '/frutos-es',
    label: 'Frutos do Espírito',
    stepIndex: 11,
  );

  static const MenuItem stepPerseveranca = MenuItem(
    image: 'assets/images/perseveranca.webp',
    route: '/perseveranca',
    label: 'Perseverança na Fé',
    stepIndex: 12,
  );

  static const MenuItem stepCeia = MenuItem(
    image: 'assets/images/ceia.webp',
    route: '/ceia',
    label: 'Ceia do Senhor',
    stepIndex: 13,
  );

  static const MenuItem stepFidelidade = MenuItem(
    image: 'assets/images/fidelidade.webp',
    route: '/fidelidade',
    label: 'Fidelidade (Dízimos e Ofertas)',
    stepIndex: 14,
  );

  static const MenuItem stepServico = MenuItem(
    image: 'assets/images/servico.webp',
    route: '/servico',
    label: 'Serviço a Deus e Evangelização',
    stepIndex: 15,
  );

  static const MenuItem stepBuscaES = MenuItem(
    image: 'assets/images/busca-es.webp',
    route: '/busca-es',
    label: 'Busca pelo Espírito Santo',
    stepIndex: 16,
  );

  static const MenuItem stepBatismoES = MenuItem(
    image: 'assets/images/batismo-es.webp',
    route: '/batismo-es',
    label: 'Batismo com o Espírito Santo',
    stepIndex: 17,
  );

  static const MenuItem stepJejumDaniel = MenuItem(
    image: 'assets/images/jejum-daniel.webp',
    route: '/jejum-daniel',
    label: 'Jejum de Daniel',
    stepIndex: 18,
  );

  // EXCLUSIVOS POR GÊNERO
  static const MenuItem stepIntellimen = MenuItem(
    image: 'assets/images/intellimen.webp',
    route: '/intellimen',
    label: 'Intellimen',
    stepIndex: 19,
  );

  static const MenuItem stepGodllywood = MenuItem(
    image: 'assets/images/godllywood.webp',
    route: '/godllywood',
    label: 'Godllywood',
    stepIndex: 19,
  );

  // BASE
  static const List<MenuItem> _passosComuns = [
    stepReconhecimento,
    stepArrependimento,
    stepConfissao,
    stepLibertacao,
    stepNovoNascimento,
    stepDiscipulado,
    stepBatismoAguas,
    stepOracao,
    stepBiblia,
    stepIgreja,
    stepSantificacao,
    stepFrutosES,
    stepPerseveranca,
    stepCeia,
    stepFidelidade,
    stepServico,
    stepBuscaES,
    stepBatismoES,
    stepJejumDaniel,
  ];

  static const List<MenuItem> masculino = [..._passosComuns, stepIntellimen];
  static const List<MenuItem> feminino = [..._passosComuns, stepGodllywood];

  static List<MenuItem> getByGender(String gender) {
    return (gender == 'Masculino' ? masculino : feminino).toList()
      ..sort((a, b) => a.stepIndex.compareTo(b.stepIndex));
  }

  // TESTES
  // static const List<MenuItem> masculino = [
  //   stepJejumDanielMock,
  //   stepIntellimenMock,
  // ];
  // static const List<MenuItem> feminino = [
  //   stepJejumDanielMock,
  //   stepGodllywoodMock,
  // ];
  // static const MenuItem stepJejumDanielMock = MenuItem(
  //   image: 'assets/images/jejum-daniel.webp',
  //   route: '/jejum-daniel',
  //   label: 'Jejum de Daniel',
  //   stepIndex: 0,
  // );
  // static const MenuItem stepIntellimenMock = MenuItem(
  //   image: 'assets/images/intellimen.webp',
  //   route: '/intellimen',
  //   label: 'Intellimen',
  //   stepIndex: 1,
  // );
  // static const MenuItem stepGodllywoodMock = MenuItem(
  //   image: 'assets/images/godllywood.webp',
  //   route: '/godllywood',
  //   label: 'Godllywood',
  //   stepIndex: 1,
  // );
}
