# FemFit Shop — Guia para o Claude

## Sobre o projeto
Spring Boot 3.2.5, Java 21, PostgreSQL, Flyway, JWT (jjwt), Spring Security, Swagger/OpenAPI.
Projeto de aprendizado prático. Repositório local, sem CI/CD ainda.

## Sobre o aluno
- Iniciante em Java/Spring Boot — já trabalhou em projetos no estágio mas sem entender os conceitos por baixo
- Não tem familiaridade com: injeção de dependência, anotações JPA, REST, Spring Security, JWT
- Quer aprender de verdade, não só copiar código

## Como ensinar
1. Claude explica o conceito brevemente
2. Claude mostra um exemplo funcionando
3. Aluno tenta implementar sozinho
4. Claude revisa, corrige e explica o que estava errado (sem julgamento)

Ritmo: um conceito por vez. Não avançar sem o aluno ter tentado.
Linguagem: português, simples e direto.

## O que já foi ensinado

### 2026-05-13
- **Entidades JPA** — o que é `@Entity`, `@Table`, `@Id`, `@GeneratedValue`, `@Column`
  - Exemplo dado: `Product` com id, name, price
  - Exercício: criou `Product` com id, name, description, price, stockQuantity ✅
  - Aprendeu: `@Column(nullable = true)` é redundante, pode omitir

- **Migrations Flyway** — versionamento do banco com arquivos `.sql` em `db/migration/`
  - Convenção de nome: `V1__descricao.sql`, `V2__descricao.sql`...
  - Mapeamento Java → SQL: `Long`→`BIGSERIAL`, `String`→`VARCHAR`, `BigDecimal`→`NUMERIC(10,2)`, `Integer`→`INTEGER`, enum→`VARCHAR`
  - `nullable = false` → `NOT NULL`, `unique = true` → `UNIQUE`
  - `camelCase` no Java vira `snake_case` no SQL
  - Exercício: criou V1 (users), V2 (categories), V3 (products) ✅

- **Repository** — interface que estende `JpaRepository<Entidade, TipoDoId>`
  - Spring gera a implementação automaticamente
  - Já vem com save, findById, findAll, deleteById de graça
  - Exercício: criou ProductRepository, UserRepository, CategoryRepository ✅

- **Service** — classe com `@Service`, recebe o Repository via construtor (injeção de dependência)
  - Métodos: findAll, findById (com orElseThrow), save, delete
  - Exercício: criou ProductService, UserService, CategoryService ✅

## Próximos tópicos (ordem sugerida)
1. ~~Migrations Flyway~~ ✅
2. ~~Repository~~ ✅
3. ~~Service~~ ✅
4. Controller REST (endpoints HTTP)
5. DTOs (separar o que entra/sai da API da entidade do banco)
6. Spring Security + JWT (autenticação)
7. Testes com Testcontainers
