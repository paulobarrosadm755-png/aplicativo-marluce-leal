
import 'package:flutter/material.dart';

void main() {
  runApp(const MeuAplicativo());
}

const verde = Color(0xFF286443);
const dourado = Color(0xFFC49A36);

class MeuAplicativo extends StatelessWidget {
  const MeuAplicativo({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Naturóloga Marluce Leal',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: verde),
        scaffoldBackgroundColor: const Color(0xFFF7F8F5),
        appBarTheme: const AppBarTheme(
          backgroundColor: verde,
          foregroundColor: Colors.white,
        ),
        useMaterial3: true,
      ),
      home: const InicioPage(),
    );
  }
}

class InicioPage extends StatelessWidget {
  const InicioPage({super.key});

  void abrir(BuildContext context, Widget pagina) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => pagina),
    );
  }

  Widget botao(BuildContext context, String texto,
      IconData icone, Widget pagina) {
    return Card(
      elevation: 2,
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () => abrir(context, pagina),
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icone, size: 38, color: verde),
              const SizedBox(height: 10),
              Text(
                texto,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Painel Administrativo'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Icon(Icons.spa, size: 75, color: dourado),
            const SizedBox(height: 8),
            const Text(
              'Naturóloga Marluce Leal',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: verde,
              ),
            ),
            const Text('Vigia - PA'),
            const SizedBox(height: 20),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Gerenciamento do consultório',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 12),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 1.25,
              children: [
                botao(context, 'Pacientes', Icons.people,
                    const PacientesPage()),
                botao(context, 'Agenda', Icons.calendar_month,
                    const AgendaPage()),
                botao(context, 'Terapias', Icons.spa,
                    const TerapiasPage()),
                botao(context, 'Pagamentos', Icons.payments,
                    const PagamentosPage()),
                botao(context, 'Recibos', Icons.receipt_long,
                    const RecibosPage()),
                botao(context, 'Relatórios', Icons.bar_chart,
                    const RelatoriosPage()),
                botao(context, 'E-books', Icons.menu_book,
                    const EbooksPage()),
                botao(context, 'Configurações', Icons.settings,
                    const ConfiguracoesPage()),
              ],
            ),
            const SizedBox(height: 20),
            const Text(
              'Atendimento online e presencial',
              style: TextStyle(color: verde),
            ),
            const Text('WhatsApp: (91) 99339-5347'),
          ],
        ),
      ),
    );
  }
}

class PacientesPage extends StatefulWidget {
  const PacientesPage({super.key});

  @override
  State<PacientesPage> createState() => _PacientesPageState();
}

class _PacientesPageState extends State<PacientesPage> {
  final nomeController = TextEditingController();
  final telefoneController = TextEditingController();
  final List<Map<String, String>> pacientes = [];

  void cadastrar() {
    if (nomeController.text.trim().isEmpty) return;

    setState(() {
      pacientes.add({
        'nome': nomeController.text.trim(),
        'telefone': telefoneController.text.trim(),
      });
    });

    nomeController.clear();
    telefoneController.clear();
    Navigator.pop(context);
  }

  void abrirCadastro() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cadastrar paciente'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nomeController,
              decoration: const InputDecoration(
                labelText: 'Nome completo',
              ),
            ),
            TextField(
              controller: telefoneController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: 'Telefone',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: cadastrar,
            child: const Text('Salvar'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    nomeController.dispose();
    telefoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pacientes')),
      floatingActionButton: FloatingActionButton(
        backgroundColor: verde,
        foregroundColor: Colors.white,
        onPressed: abrirCadastro,
        child: const Icon(Icons.add),
      ),
      body: pacientes.isEmpty
          ? const Center(child: Text('Nenhum paciente cadastrado.'))
          : ListView.builder(
              itemCount: pacientes.length,
              itemBuilder: (context, index) {
                final paciente = pacientes[index];
                return Card(
                  child: ListTile(
                    leading: const CircleAvatar(
                      child: Icon(Icons.person),
                    ),
                    title: Text(paciente['nome']!),
                    subtitle: Text(paciente['telefone']!),
                  ),
                );
              },
            ),
    );
  }
}

class AgendaPage extends StatelessWidget {
  const AgendaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Agenda')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          ListTile(
            leading: Icon(Icons.access_time, color: verde),
            title: Text('Horário de atendimento'),
            subtitle: Text('Segunda a sábado: 08:00 às 20:00'),
          ),
          ListTile(
            leading: Icon(Icons.free_breakfast, color: dourado),
            title: Text('Intervalo'),
            subtitle: Text('12:00 às 14:00'),
          ),
          ListTile(
            leading: Icon(Icons.videocam, color: verde),
            title: Text('Consulta online'),
            subtitle: Text('Duração: 30 minutos'),
          ),
          ListTile(
            leading: Icon(Icons.location_on, color: verde),
            title: Text('Consulta presencial'),
            subtitle: Text('Duração: 60 minutos'),
          ),
          Text(
            'Os horários precisam ser conectados a um sistema de agendamento.',
          ),
        ],
      ),
    );
  }
}

class TerapiasPage extends StatelessWidget {
  const TerapiasPage({super.key});

  final List<Map<String, String>> terapias = const [
    {
      'nome': 'Massoterapia',
      'preco': 'R\$ 100,00',
      'indicacao': 'Relaxamento e alívio de tensões musculares.'
    },
    {
      'nome': 'Acupuntura',
      'preco': 'R\$ 120,00',
      'indicacao': 'Prática integrativa com aplicação de agulhas.'
    },
    {
      'nome': 'Auriculoterapia',
      'preco': 'R\$ 80,00',
      'indicacao': 'Estimulação de pontos específicos da orelha.'
    },
    {
      'nome': 'Ventosaterapia',
      'preco': 'R\$ 100,00',
      'indicacao': 'Técnica tradicional com uso de ventosas.'
    },
    {
      'nome': 'Reiki',
      'preco': 'R\$ 80,00',
      'indicacao': 'Prática integrativa de relaxamento e bem-estar.'
    },
    {
      'nome': 'Consulta integrativa',
      'preco': 'R\$ 100,00',
      'indicacao': 'Acolhimento e avaliação individual.'
    },
    {
      'nome': 'Drenagem linfática',
      'preco': 'A definir',
      'indicacao': 'Técnica manual específica.'
    },
    {
      'nome': 'Reflexologia podal',
      'preco': 'A definir',
      'indicacao': 'Estimulação de pontos dos pés.'
    },
    {
      'nome': 'Aromaterapia',
      'preco': 'A definir',
      'indicacao': 'Uso de aromas em práticas de bem-estar.'
    },
    {
      'nome': 'Massagem relaxante',
      'preco': 'A definir',
      'indicacao': 'Relaxamento e conforto.'
    },
    {
      'nome': 'Cromoterapia',
      'preco': 'A definir',
      'indicacao': 'Prática integrativa com uso de cores.'
    },
    {
      'nome': 'Florais de Bach',
      'preco': 'A definir',
      'indicacao': 'Uso de essências florais.'
    },
    {
      'nome': 'Fitoterapia',
      'preco': 'A definir',
      'indicacao': 'Uso orientado de plantas medicinais.'
    },
    {
      'nome': 'Massagem terapêutica',
      'preco': 'A definir',
      'indicacao': 'Técnica manual individualizada.'
    },
    {
      'nome': 'Bambuterapia',
      'preco': 'A definir',
      'indicacao': 'Massagem com instrumentos de bambu.'
    },
    {
      'nome': 'Pedras quentes',
      'preco': 'A definir',
      'indicacao': 'Massagem com pedras aquecidas.'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Terapias e serviços')),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: terapias.length,
        itemBuilder: (context, index) {
          final terapia = terapias[index];
          return Card(
            child: ListTile(
              leading: const Icon(Icons.spa, color: verde),
              title: Text(
                terapia['nome']!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(terapia['indicacao']!),
              trailing: Text(
                terapia['preco']!,
                style: const TextStyle(
                  color: verde,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class PagamentosPage extends StatelessWidget {
  const PagamentosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pagamentos')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          ListTile(
            leading: Icon(Icons.pix, color: verde),
            title: Text('Pagamento por PIX'),
            subtitle: SelectableText('Chave PIX: 91993395347'),
          ),
          ListTile(
            leading: Icon(Icons.attach_money, color: dourado),
            title: Text('Valores dos serviços'),
            subtitle: Text('Consulte a tabela de terapias.'),
          ),
          ListTile(
            leading: Icon(Icons.info_outline),
            title: Text('Controle financeiro'),
            subtitle: Text('Integração financeira ainda necessária.'),
          ),
        ],
      ),
    );
  }
}

class RecibosPage extends StatelessWidget {
  const RecibosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Recibos')),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Área de recibos dos pacientes.\n\n'
            'A emissão e confirmação dos recibos serão integradas '
            'na próxima etapa.',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}

class RelatoriosPage extends StatelessWidget {
  const RelatoriosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Relatórios')),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Painel de relatórios do consultório.\n\n'
            'Os dados serão apresentados após a integração '
            'dos cadastros, agenda e pagamentos.',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}

class EbooksPage extends StatelessWidget {
  const EbooksPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('E-books')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Card(
            child: ListTile(
              leading: Icon(Icons.menu_book, color: verde, size: 35),
              title: Text('Shantala para Bebês'),
              subtitle: Text('E-book da Naturóloga Marluce Leal'),
              trailing: Text('Em breve'),
            ),
          ),
          Text(
            'Espaço para cadastrar e vender e-books.',
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class ConfiguracoesPage extends StatelessWidget {
  const ConfiguracoesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Configurações')),
      body: ListView(
        children: const [
          ListTile(
            leading: Icon(Icons.person, color: verde),
            title: Text('Profissional'),
            subtitle: Text('Naturóloga Marluce Leal'),
          ),
          ListTile(
            leading: Icon(Icons.location_on, color: verde),
            title: Text('Cidade'),
            subtitle: Text('Vigia - PA'),
          ),
          ListTile(
            leading: Icon(Icons.phone, color: verde),
            title: Text('WhatsApp'),
            subtitle: Text('(91) 99339-5347'),
          ),
          ListTile(
            leading: Icon(Icons.email, color: verde),
            title: Text('E-mail'),
            subtitle: Text('luceleall29@gmail.com'),
          ),
          ListTile(
            leading: Icon(Icons.schedule, color: verde),
            title: Text('Funcionamento'),
            subtitle: Text('Segunda a sábado, 08:00 às 20:00'),
          ),
        ],
      ),
    );
  }
}

