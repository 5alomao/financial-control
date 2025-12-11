# 💰 Financial Control

Um aplicativo mobile para controlar suas finanças pessoais. Gerencie contas, registre transações e acompanhe seus gastos de forma simples e prática.

![Flutter](https://img.shields.io/badge/Flutter-3.0+-blue.svg)
![Dart](https://img.shields.io/badge/Dart-3.0+-blue.svg)
![License](https://img.shields.io/badge/License-MIT-green.svg)

---

## 📋 Índice

- [O que faz](#o-que-faz)
- [Funcionalidades](#funcionalidades)
- [Como instalar](#como-instalar)
- [Como usar](#como-usar)
- [Estrutura](#estrutura)
- [Tecnologias](#tecnologias)
- [Licença](#licença)

---

## 🎯 O que faz

**Financial Control** ajuda você a:

- ✅ Gerenciar contas (água, luz, telefone, aluguel, etc.)
- ✅ Registrar gastos e receitas
- ✅ Acompanhar despesas por categoria
- ✅ Ver seu saldo em tempo real
- ✅ Visualizar relatórios e gráficos
- ✅ Controlar tudo de forma segura

---

## ✨ Funcionalidades

### 🔐 Autenticação
- Login simples
- Criação de conta
- Sessão persistente

### 💳 Contas
- Criar, editar e deletar contas
- Categorizar (telefone, internet, água, luz, aluguel, etc.)
- Definir status (pendente, pago, atrasado)
- Adicionar datas de vencimento
- Ver detalhes completos

### 💸 Transações
- Registrar entradas e saídas
- Categorizar gastos
- Adicionar notas
- Editar e deletar
- Filtrar por período

### 📊 Relatórios
- Dashboard com resumo
- Gráficos de receitas vs despesas
- Saldo atualizado
- Estatísticas por categoria

---

## 🚀 Como instalar

### Pré-requisitos

- Flutter 3.0+ - [Instalar](https://flutter.dev/docs/get-started/install)
- Git

### Instalação rápida

```bash
# 1. Clonar o projeto
git clone https://github.com/5alomao/financial_control.git
cd financial_control

# 2. Instalar dependências
flutter clean
flutter pub get

# 3. Executar
flutter run
```

### Build para produção

```bash
# Android
flutter build apk --release

# iOS
flutter build ipa --release
```

**Precisa de ajuda?** Veja a [Wiki completa](wiki.md) para mais detalhes.

---

## 📱 Como usar

### 1. Faça Login
Abra o app e crie sua conta ou faça login.

### 2. Gerencie Contas
- Clique em **CONTAS**
- Adicione suas contas (água, luz, telefone, etc.)
- Defina valores e datas

### 3. Registre Transações
- Clique em **TRANSAÇÕES**
- Adicione entradas (receitas) ou saídas (gastos)
- Categorize (alimentação, transporte, etc.)

### 4. Acompanhe Gastos
- Vá em **RELATÓRIOS**
- Veja gráficos e estatísticas
- Analise seus gastos

---

## 📁 Estrutura

```
financial_control/
├── lib/
│   ├── main.dart                    # Entrada da app
│   ├── models/                      # Estrutura de dados
│   ├── screens/                     # Telas da app
│   ├── services/                    # Lógica e banco de dados
│   ├── utils/                       # Funções auxiliares
│   ├── widgets/                     # Componentes reutilizáveis
```

---

## 🛠 Tecnologias

- **Flutter** - Framework mobile
- **Dart** - Linguagem
- **SQLite** - Banco de dados local
- **Material Design 3** - Design

---

## 📚 Documentação

- **[Wiki Completa](wiki.md)** - Guia técnico detalhado
  - Instalação avançada
  - Arquitetura do projeto
  - Guia de desenvolvimento
  - Banco de dados
  - Troubleshooting
  - FAQ

---

## 🔒 Segurança

- ✅ Dados armazenados localmente (sem envio)
- ✅ Validação de entrada em formulários
- ✅ Proteção contra SQL Injection
- ✅ Autenticação segura

---

## 📝 Licença

MIT License - Veja [LICENSE](LICENSE) para detalhes.

Você pode usar, modificar e distribuir este projeto livremente. ✅

---

## 🤝 Contribuindo

Quer ajudar? Faça um Pull Request!

1. Fork o projeto
2. Crie uma branch (`git checkout -b feature/MinhaFeature`)
3. Commit (`git commit -m 'Adiciona feature'`)
4. Push (`git push origin feature/MinhaFeature`)
5. Abra um Pull Request

---

## 📞 Suporte

Encontrou um problema?

- 🐛 [Abra uma issue](https://github.com/5alomao/financial_control/issues)
- 📖 [Veja a Wiki](wiki.md)
- 💬 [Faça uma pergunta](https://github.com/5alomao/financial_control/discussions)

---

## 🎨 Cores principais

```
Azul escuro    → #0B3559
Azul médio     → #1E7A8C
Verde          → #4CAF50 (sucesso)
Vermelho       → #E53935 (erro)
Laranja        → #FFA726 (aviso)
```

---

## 📈 Roadmap

- [x] Autenticação
- [x] Gerenciamento de contas
- [x] Transações
- [x] Relatórios básicos
- [ ] Gráficos avançados
- [ ] Exportar PDF
- [ ] Sincronizar com cloud
- [ ] Notificações

---

<p align="center">
  <strong>Desenvolvido com ❤️ usando Flutter</strong>
</p>

<p align="center">
  <a href="wiki.md">📖 Ver documentação completa</a>
</p>
