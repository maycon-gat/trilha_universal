import 'package:go_router/go_router.dart';
import 'package:trilha_universal/core/services/user_prefs_service.dart';
import 'package:trilha_universal/features/home/page/home_page.dart';
import 'package:trilha_universal/features/register/page/register_page.dart';
import 'package:trilha_universal/features/steps/arrependimento/page/arrependimento_page.dart';
import 'package:trilha_universal/features/steps/batismo_aguas/page/batismo_aguas_page.dart';
import 'package:trilha_universal/features/steps/batismo_es/page/batismo_es_page.dart';
import 'package:trilha_universal/features/steps/biblia/page/biblia_page.dart';
import 'package:trilha_universal/features/steps/busca_es/page/busca_es_page.dart';
import 'package:trilha_universal/features/steps/ceia/page/ceia_page.dart';
import 'package:trilha_universal/features/steps/confissao/page/confissao_page.dart';
import 'package:trilha_universal/features/steps/discipulado/page/discipulado_page.dart';
import 'package:trilha_universal/features/steps/fidelidade/page/fidelidade_page.dart';
import 'package:trilha_universal/features/steps/frutos_es/page/frutos_es_page.dart';
import 'package:trilha_universal/features/steps/godllywood/page/godllywood_page.dart';
import 'package:trilha_universal/features/steps/igreja/page/igreja_page.dart';
import 'package:trilha_universal/features/steps/intellimen/page/intellimen_page.dart';
import 'package:trilha_universal/features/steps/jejum_daniel/page/jejum_daniel_page.dart';
import 'package:trilha_universal/features/steps/libertacao/page/libertacao_page.dart';
import 'package:trilha_universal/features/steps/novo_nascimento/page/novo_nascimento_page.dart';
import 'package:trilha_universal/features/steps/oracao/page/oracao_page.dart';
import 'package:trilha_universal/features/steps/perseveranca/page/perseveranca_page.dart';
import 'package:trilha_universal/features/steps/reconhecimento/reconhecimento_page.dart';
import 'package:trilha_universal/features/steps/santificacao/page/santificacao_page.dart';
import 'package:trilha_universal/features/steps/servico/page/servico_page.dart';

final _userPrefs = UserPrefsService();

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    // INITIAL REDIRECT
    GoRoute(
      path: '/',
      redirect: (context, state) async {
        final registered = await _userPrefs.isRegistered();
        return registered ? '/home' : '/register';
      },
    ),

    // REGISTER PAGE
    GoRoute(path: '/register', builder: (context, state) => const RegisterPage()),

    // HOME PAGE
    GoRoute(path: '/home', builder: (context, state) => const HomePage()),

    // STEPS PAGES
    GoRoute(path: '/reconhecimento', builder: (context, state) => const ReconhecimentoPage()),
    GoRoute(path: '/arrependimento', builder: (context, state) => const ArrependimentoPage()),
    GoRoute(path: '/confissao', builder: (context, state) => const ConfissaoPage()),
    GoRoute(path: '/libertacao', builder: (context, state) => const LibertacaoPage()),
    GoRoute(path: '/novo-nascimento', builder: (context, state) => const NovoNascimentoPage()),
    GoRoute(path: '/discipulado', builder: (context, state) => const DiscipuladoPage()),
    GoRoute(path: '/batismo-aguas', builder: (context, state) => const BatismoAguasPage()),
    GoRoute(path: '/oracao', builder: (context, state) => const OracaoPage()),
    GoRoute(path: '/biblia', builder: (context, state) => const BibliaPage()),
    GoRoute(path: '/igreja', builder: (context, state) => const IgrejaPage()),
    GoRoute(path: '/santificacao', builder: (context, state) => const SantificacaoPage()),
    GoRoute(path: '/frutos-es', builder: (context, state) => const FrutosEsPage()),
    GoRoute(path: '/perseveranca', builder: (context, state) => const PerseverancaPage()),
    GoRoute(path: '/ceia', builder: (context, state) => const CeiaPage()),
    GoRoute(path: '/fidelidade', builder: (context, state) => const FidelidadePage()),
    GoRoute(path: '/servico', builder: (context, state) => const ServicoPage()),
    GoRoute(path: '/busca-es', builder: (context, state) => const BuscaESPage()),
    GoRoute(path: '/batismo-es', builder: (context, state) => const BatismoEsPage()),
    GoRoute(path: '/jejum-daniel', builder: (context, state) => const JejumDanielPage()),
    GoRoute(path: '/intellimen', builder: (context, state) => const IntellimenPage()),
    GoRoute(path: '/godllywood', builder: (context, state) => const GodllywoodPage()),
  ],
);