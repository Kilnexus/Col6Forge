# Compiler Project Contracts

This document is generated from the single Project Contract registry in `devtools/constraints/contracts/catalog.zig`.
Contract metadata, static policies, behavior gates, CI activation, and documentation are defined together in that registry.
The registry currently contains **44 contracts** and **204 executable policies**. The checker builds one project snapshot, reads every selected Zig file once, parses every selected Zig file once, and runs typed passes over the resulting facts and import graph.

## Public Contracts

### DC-A-001: Single code files must not exceed the hard line budget.

- Class: A: Static Forbidden Pattern
- Enforcement: blocking
- Primary Gates: project-contract check
- Secondary Gates: review checklist
- Direct Static Policies: 0
- Child Enforcement Policies: 17
- Rationale: Large files stop being reviewable and invite unrelated work to accumulate in the same hotspot. The limit must fail mechanically instead of relying on grandfather lists or reviewer memory.

### DC-A-002: New duplicate function-body clusters must not enter the mainline.

- Class: A: Static Forbidden Pattern
- Enforcement: blocking
- Primary Gates: project-contract check
- Secondary Gates: review checklist, path-based CI
- Direct Static Policies: 0
- Child Enforcement Policies: 1
- Rationale: Known legacy duplication may temporarily exist behind a code-native blocking baseline, but new clusters or cluster growth must fail mechanically and AST duplicate scans must stay visible so convergence does not rely on reviewer memory.

### DC-B-001: Do not reuse assignment, actual-argument, and ABI rules across semantic layers.

- Class: B: Unified Model Entry
- Enforcement: blocking
- Primary Gates: semantic tests
- Secondary Gates: project-contract check, review checklist
- Direct Static Policies: 0
- Child Enforcement Policies: 7
- Rationale: These checks may all look like compatibility decisions, but they protect different invariants. Reusing a neighboring rule across layers silently weakens the compiler model and creates broad regressions.

### DC-F-001: Convergence work must remove old paths instead of preserving dual-track behavior.

- Class: F: Review Constraint
- Enforcement: non-automatic
- Primary Gates: review checklist
- Secondary Gates: project-contract check
- Direct Static Policies: 0
- Child Enforcement Policies: 112
- Rationale: A new shared path is not enough if the old path remains writable or decision-making. True convergence requires reducing the number of behavior sources in the tree.

### DC-E-001: External baseline failures must be fed back into first-class compiler constraints and regressions.

- Class: E: Process Constraint
- Enforcement: blocking
- Primary Gates: path-based CI
- Secondary Gates: PR checklist, verify
- Direct Static Policies: 0
- Child Enforcement Policies: 22
- Rationale: BLAS, LAPACK, mixed-language projects, and similar baselines must expose missing invariants in the main compiler model. They must not stay as runner folklore or case-local exceptions.

### DC-B-002: New pipeline behavior must enter the PipelineOptions / PipelineResult mainline.

- Class: B: Unified Model Entry
- Enforcement: blocking
- Primary Gates: integration tests
- Secondary Gates: project-contract check, review checklist
- Direct Static Policies: 0
- Child Enforcement Policies: 2
- Rationale: Pipeline-wide behavior belongs in the shared pipeline contract. Hidden local toggles create undocumented forks between parser, semantic, codegen, and driver entry points.

### DC-B-003: TypeSpec is the single source of truth for type semantics.

- Class: B: Unified Model Entry
- Enforcement: blocking
- Primary Gates: unit tests, integration tests
- Secondary Gates: project-contract check
- Direct Static Policies: 0
- Child Enforcement Policies: 1
- Rationale: Type semantics must not be rebuilt from ad hoc symbol fields or compatibility views once TypeSpec already carries the structured information.

### DC-B-004: Descriptor-bearing actual arguments must flow through ArrayActualPlan first.

- Class: B: Unified Model Entry
- Enforcement: blocking
- Primary Gates: codegen tests
- Secondary Gates: golden, project-contract check
- Direct Static Policies: 0
- Child Enforcement Policies: 4
- Rationale: Shape, rank, extent, and multiplier logic must be centralized before lowering. Recomputing them inside local codegen branches recreates drift and duplication.

### DC-B-010: Cross-unit known procedure metadata must flow through KnownFunctionType and KnownProcedureSig.

- Class: B: Unified Model Entry
- Enforcement: blocking
- Primary Gates: semantic tests, codegen tests
- Secondary Gates: verify, project-contract check
- Direct Static Policies: 0
- Child Enforcement Policies: 7
- Rationale: Known function return types and known procedure signatures must stay in one shared cross-unit model so semantic and codegen lanes do not drift on purity, elemental state, and result metadata.

### DC-B-005: Character-valued paths must flow through CharacterValuePlan.

- Class: B: Unified Model Entry
- Enforcement: blocking
- Primary Gates: codegen tests
- Secondary Gates: golden, project-contract check
- Direct Static Policies: 0
- Child Enforcement Policies: 3
- Rationale: Character data, logical length, storage length, and hidden ABI length handling must stay aligned through one shared value plan.

### DC-B-006: Formatted I/O execution must flow through PreparedExecutionFormatPlan.

- Class: B: Unified Model Entry
- Enforcement: blocking
- Primary Gates: codegen tests
- Secondary Gates: golden, project-contract check
- Direct Static Policies: 0
- Child Enforcement Policies: 2
- Rationale: Formatted I/O lowering must not rebuild dynamic-label, runtime-character, and static-op execution state in scattered local branches once the shared execution plan exists.

### DC-B-007: COMMON and EQUIVALENCE layout decisions must flow through storage_model.

- Class: B: Unified Model Entry
- Enforcement: blocking
- Primary Gates: semantic tests
- Secondary Gates: verify, project-contract check
- Direct Static Policies: 0
- Child Enforcement Policies: 8
- Rationale: Storage overlays, common blocks, and equivalence groups must be derived from one shared storage model instead of being recomputed ad hoc in semantic and codegen paths.

### DC-C-001: Diagnostic Bag is the single source of truth for diagnostics.

- Class: C: Structured Diagnostic
- Enforcement: blocking
- Primary Gates: diagnostic golden
- Secondary Gates: semantic tests, integration tests
- Direct Static Policies: 0
- Child Enforcement Policies: 3
- Rationale: Structured notes, helps, spans, and stage-owned diagnostics must travel through one model instead of being reconstructed by runners or fallback caches.

### DC-C-002: The error catalog is the source of truth for stable error identifiers.

- Class: C: Structured Diagnostic
- Enforcement: blocking
- Primary Gates: project-contract check
- Secondary Gates: integration tests
- Direct Static Policies: 0
- Child Enforcement Policies: 1
- Rationale: Generated public references must be derived from the catalog. Hand-maintained mirrors drift and eventually stop matching emitted diagnostics.

### DC-C-003: Compat diagnostic storage must not re-enter parser, driver, or tools paths.

- Class: C: Structured Diagnostic
- Enforcement: blocking
- Primary Gates: project-contract check
- Secondary Gates: diagnostic golden, review checklist
- Direct Static Policies: 0
- Child Enforcement Policies: 9
- Rationale: Once diagnostics are carried through explicit Bag and Diagnostic models, parser, driver, and tooling paths must not regain hidden compat-storage dependencies or publish-side shims.

### DC-D-001: ABI and object-construction decisions must be target-driven, not host-driven.

- Class: D: Behavior Boundary
- Enforcement: blocking
- Primary Gates: ABI regression
- Secondary Gates: verify, project-contract check
- Direct Static Policies: 0
- Rationale: Cross-compilation behavior must not depend on the developer machine. ABI and path decisions must follow explicit target data.

### DC-D-002: Codegen prelude metadata must be collected through the shared unit_prep path.

- Class: D: Behavior Boundary
- Enforcement: blocking
- Primary Gates: codegen tests
- Secondary Gates: golden, project-contract check
- Direct Static Policies: 0
- Child Enforcement Policies: 5
- Rationale: Procedure prelude metadata such as purity, elemental state, and explicit-interface signatures must be seeded through one codegen prelude lane instead of ad hoc local reconstruction in later lowering stages.

## Internal Enforcement Contracts

Internal contracts bind mechanical policies to their public parent without creating a second registry.

### PC-SOURCE-ARCHITECTURE: Source dependencies, legacy entries, and compatibility reads must stay on their owned architecture paths.

- Class: Internal Architecture
- Enforcement: blocking
- Parent: DC-F-001
- Primary Gates: project-contract check
- Secondary Gates: review checklist
- Direct Static Policies: 27
- Rationale: AST-backed dependency, member-access, call, and exact text ownership facts prevent old paths from regaining decision power without exempting entire files.

Policies:

- `AR-TXT-001` (`owned_text`): source doc dependency
- `AR-TXT-010` (`forbidden_member_access`): compat mirror read
- `AR-TXT-011` (`forbidden_member_access`): compat mirror read
- `AR-TXT-012` (`forbidden_member_access`): compat mirror read
- `AR-TXT-013` (`forbidden_member_access`): compat mirror read
- `AR-TXT-014` (`forbidden_member_access`): legacy symbol field read
- `AR-TXT-015` (`forbidden_member_access`): legacy symbol field read
- `AR-TXT-016` (`forbidden_member_access`): legacy symbol field read
- `AR-TXT-017` (`forbidden_member_access`): legacy symbol field read
- `AR-TXT-018` (`forbidden_member_access`): legacy symbol field read
- `AR-TXT-019` (`forbidden_member_access`): legacy symbol field read
- `AR-TXT-020` (`owned_text`): direct Symbol literal
- `AR-TXT-021` (`owned_text`): direct Symbol literal
- `AR-TXT-026` (`forbidden_member_access`): codegen const resolver must not scan AST declarations
- `AR-TXT-027` (`forbidden_text`): codegen const resolver must not reintroduce mirrored prelude fallback helper
- `AR-TXT-002` (`forbidden_call`): legacy formatted entry call
- `AR-TXT-003` (`forbidden_call`): legacy formatted entry call
- `AR-TXT-004` (`forbidden_call`): legacy formatted entry call
- `AR-TXT-005` (`forbidden_call`): legacy formatted entry call
- `AR-TXT-006` (`forbidden_call`): legacy formatted entry call
- `AR-TXT-007` (`forbidden_call`): legacy formatted entry call
- `AR-TXT-008` (`forbidden_call`): legacy formatted entry call
- `AR-TXT-009` (`forbidden_call`): legacy formatted entry call
- `AR-IMP-001` (`forbidden_dependency`): semantic layer must not import driver code
- `AR-IMP-002` (`forbidden_dependency`): codegen layer must not import driver code
- `AR-IMP-005` (`forbidden_dependency`): compiler mainline must not import tooling code
- `AR-SEM-ENTRY-008` (`owned_text`): allow_argument_mismatch must stay on the explicit pipeline option chain

### PC-EXTERNAL-CASE-COUPLING: Production compiler behavior must not key on external test-case paths or names.

- Class: Internal Architecture
- Enforcement: blocking
- Parent: DC-E-001
- Primary Gates: project-contract check
- Secondary Gates: path-based CI, review checklist
- Direct Static Policies: 22
- Rationale: External suites expose missing invariants; their filenames are not a semantic API and must never become one.

Policies:

- `AR-GCC-FE-001` (`forbidden_text`): frontend production code must not key behavior on GCC case paths
- `AR-GCC-FE-002` (`forbidden_text`): frontend production code must not key behavior on GCC case paths
- `AR-GCC-FE-003` (`forbidden_text`): frontend production code must not key behavior on GCC case paths
- `AR-GCC-FE-004` (`forbidden_text`): frontend production code must not key behavior on GCC case paths
- `AR-GCC-FE-005` (`forbidden_text`): frontend production code must not key behavior on GCC case paths
- `AR-GCC-FE-006` (`forbidden_text`): frontend production code must not key behavior on GCC case paths
- `AR-GCC-SE-001` (`forbidden_text`): semantic production code must not key behavior on GCC case paths
- `AR-GCC-SE-002` (`forbidden_text`): semantic production code must not key behavior on GCC case paths
- `AR-GCC-SE-003` (`forbidden_text`): semantic production code must not key behavior on GCC case paths
- `AR-GCC-SE-004` (`forbidden_text`): semantic production code must not key behavior on GCC case paths
- `AR-GCC-SE-005` (`forbidden_text`): semantic production code must not key behavior on GCC case paths
- `AR-GCC-SE-006` (`forbidden_text`): semantic production code must not key behavior on GCC case paths
- `AR-GCC-CG-001` (`forbidden_text`): codegen production code must not key behavior on GCC case paths
- `AR-GCC-CG-002` (`forbidden_text`): codegen production code must not key behavior on GCC case paths
- `AR-GCC-CG-003` (`forbidden_text`): codegen production code must not key behavior on GCC case paths
- `AR-GCC-CG-004` (`forbidden_text`): codegen production code must not key behavior on GCC case paths
- `AR-GCC-CG-005` (`forbidden_text`): codegen production code must not key behavior on GCC case paths
- `AR-GCC-CG-006` (`forbidden_text`): codegen production code must not key behavior on GCC case paths
- `AR-GCC-TL-001` (`forbidden_text`): tool production code must not key behavior on individual GCC case names
- `AR-GCC-TL-002` (`forbidden_text`): tool production code must not key behavior on individual GCC case names
- `AR-GCC-TL-003` (`forbidden_text`): tool production code must not key behavior on individual GCC case names
- `AR-GCC-TL-004` (`forbidden_text`): tool production code must not key behavior on individual GCC case names

### PC-DIAGNOSTIC-BOUNDARY: Diagnostic compatibility storage and literal error identifiers must not regain authority.

- Class: Internal Architecture
- Enforcement: blocking
- Parent: DC-C-003
- Primary Gates: project-contract check
- Secondary Gates: diagnostic golden
- Direct Static Policies: 9
- Rationale: The explicit Diagnostic Bag and source catalog remain authoritative only when hidden storage, publish shims, and unowned literals are structurally rejected.

Policies:

- `AR-TXT-022` (`bare_error_code`): bare error code literal
- `AR-IMP-003` (`forbidden_import_fragment`): semantic analysis must not import compat diagnostic storage
- `AR-IMP-004` (`forbidden_import_fragment`): codegen must not import compat diagnostic storage
- `AR-IMP-006` (`forbidden_import_fragment`): driver must not import compat diagnostic storage
- `AR-IMP-007` (`forbidden_import_fragment`): tools must not import compat diagnostic storage
- `AR-IMP-008` (`forbidden_import_fragment`): frontend parser must not import compat diagnostic storage
- `AR-TXT-023` (`forbidden_call`): driver must not publish compat diagnostics
- `AR-TXT-024` (`forbidden_call`): tools must not publish compat diagnostics
- `AR-TXT-025` (`forbidden_call`): frontend parser must not publish compat diagnostics

### PC-ERROR-CATALOG: The error catalog must remain complete, unique, and ordered.

- Class: Internal Architecture
- Enforcement: blocking
- Parent: DC-C-002
- Primary Gates: project-contract check
- Secondary Gates: integration tests
- Direct Static Policies: 1
- Rationale: Generated documentation and stable diagnostics depend on one mechanically validated catalog.

Policies:

- `AR-CAT-001` (`catalog_integrity`): error catalog consistency

### PC-MODULE-STRUCTURE: Scanned files, Build roots, named imports, facades, and aggregators must preserve their declared module shapes.

- Class: Internal Architecture
- Enforcement: blocking
- Parent: DC-A-001
- Primary Gates: project-contract check
- Secondary Gates: review checklist
- Direct Static Policies: 7
- Rationale: Build wiring and source shape are extracted from the same single-parse snapshot, so dynamic roots, uncovered files, ambiguous module contexts, and implementation-heavy facades fail closed.

Policies:

- `AR-LINE-001` (`file_budget`): single code files must stay within the hard line budget
- `AR-AST-001` (`module_shape`): facade entry must stay implementation-free
- `AR-AST-002` (`module_shape`): thin entry must keep only approved thin local functions
- `AR-AST-003` (`module_shape`): test aggregator entry must stay import-and-test only
- `PC-DOMAIN-001` (`domain_coverage`): every scanned source file must have one architecture domain
- `PC-IMPORT-001` (`local_import_integrity`): imports must be literal and local Zig imports must resolve inside the project snapshot
- `PC-BUILD-001` (`build_graph_integrity`): Build roots and required local named-module wiring must be static, covered, and unambiguous

### PC-DUPLICATE-BUDGET: Lexical blocking and AST advisory duplicate budgets must not grow.

- Class: Internal Architecture
- Enforcement: blocking
- Parent: DC-A-002
- Primary Gates: project-contract check
- Secondary Gates: review checklist
- Direct Static Policies: 1
- Rationale: Both fingerprints are computed from the single project snapshot; advisory growth is blocking and baseline refresh refuses growth.

Policies:

- `PC-DUP-001` (`duplicate_budget`): duplicate fingerprint budgets must not grow

### PC-ROT-BUDGET: Quiet failures and debug leftovers may only shrink.

- Class: Internal Architecture
- Enforcement: blocking
- Parent: DC-A-001
- Primary Gates: project-contract check
- Secondary Gates: review checklist
- Direct Static Policies: 10
- Rationale: A swallowed error or a debug print survives review because nothing counts it; a token-level ratchet makes the count reviewable and blocks the next one.

Policies:

- `ROT-QUIET-FAILURE` (`token_budget`): a catch arm that swallows its error must not grow
- `ROT-HIDDEN-FAILURE` (`token_budget`): a catch arm may not assert a failure away
- `ROT-DEBUG-PRINT-SEMANTIC` (`token_budget`): semantic analysis must not ship debug printing
- `ROT-DEBUG-PRINT-CODEGEN` (`token_budget`): code generation must not ship debug printing
- `ROT-PANIC` (`token_budget`): a panic is reserved for unrecoverable runtime contract violations
- `ROT-TODO` (`comment_budget`): unfinished-work markers may only shrink
- `ROT-ORELSE-SEMANTIC` (`token_budget`): a silent null fallback in semantic analysis must not grow
- `ROT-ORELSE-CODEGEN` (`token_budget`): a silent null fallback in code generation must not grow
- `ROT-ORELSE-DRIVER` (`token_budget`): a silent null fallback in the driver must not grow
- `ROT-ORELSE-RUNTIME` (`token_budget`): a silent null fallback in the runtime must not grow

### PC-DEAD-CODE: Every scanned source file must be reachable from a build root.

- Class: Internal Architecture
- Enforcement: blocking
- Parent: DC-F-001
- Primary Gates: project-contract check
- Secondary Gates: review checklist
- Direct Static Policies: 1
- Rationale: A file nothing imports keeps compiling against stale APIs and hides real ownership; freezing today's orphans makes the next one a gate failure while the debt is paid down.

Policies:

- `DEAD-ORPHAN` (`reachability`): every source file must be reachable from a build root

### PC-COMMON-DEFINITION-OWNERS: Common compiler helpers have exact definition owners.

- Class: Internal Architecture
- Enforcement: blocking
- Parent: DC-F-001
- Primary Gates: project-contract check
- Secondary Gates: review checklist
- Direct Static Policies: 4
- Rationale: The authoritative definition must exist exactly once at its declared owner; any parallel definition or missing owner is a blocking architecture failure.

Policies:

- `AR-OWN-001` (`definition_owner`): StringContext type owner
- `AR-OWN-027` (`definition_owner`): procedure pass argument index helper owner
- `AR-OWN-031` (`definition_owner`): type declaration type-spec helper owner
- `AR-OWN-032` (`definition_owner`): procedure type-spec helper owner

### PC-DIAGNOSTIC-DEFINITION-OWNERS: Diagnostic models and source helpers have exact definition owners.

- Class: Internal Architecture
- Enforcement: blocking
- Parent: DC-C-001
- Primary Gates: project-contract check
- Secondary Gates: review checklist
- Direct Static Policies: 3
- Rationale: The authoritative definition must exist exactly once at its declared owner; any parallel definition or missing owner is a blocking architecture failure.

Policies:

- `AR-OWN-041` (`definition_owner`): compiler Diagnostic type owner
- `AR-OWN-005` (`definition_owner`): semantic test DiagCapture owner
- `AR-OWN-028` (`definition_owner`): single-note source diagnostic helper owner

### PC-TYPESPEC-DEFINITION-OWNER: TypeSpec has one exact definition owner.

- Class: Internal Architecture
- Enforcement: blocking
- Parent: DC-B-003
- Primary Gates: project-contract check
- Secondary Gates: review checklist
- Direct Static Policies: 1
- Rationale: The authoritative definition must exist exactly once at its declared owner; any parallel definition or missing owner is a blocking architecture failure.

Policies:

- `AR-OWN-051` (`definition_owner`): TypeSpec type owner

### PC-KNOWN-SIGNATURE-DEFINITION-OWNERS: Known cross-unit procedure metadata has exact definition owners.

- Class: Internal Architecture
- Enforcement: blocking
- Parent: DC-B-010
- Primary Gates: project-contract check
- Secondary Gates: review checklist
- Direct Static Policies: 7
- Rationale: The authoritative definition must exist exactly once at its declared owner; any parallel definition or missing owner is a blocking architecture failure.

Policies:

- `AR-OWN-052` (`definition_owner`): KnownFunctionType type owner
- `AR-OWN-053` (`definition_owner`): KnownProcedureSig type owner
- `AR-OWN-033` (`definition_owner`): procedure shape-signature helper owner
- `AR-OWN-057` (`definition_owner`): known procedure seed helper owner
- `AR-OWN-058` (`definition_owner`): program procedure inference helper owner
- `AR-OWN-059` (`definition_owner`): explicit interface installation helper owner
- `AR-OWN-060` (`definition_owner`): single-target generic interface installation helper owner

### PC-FRONTEND-DEFINITION-OWNERS: Frontend shared helpers have exact definition owners.

- Class: Internal Architecture
- Enforcement: blocking
- Parent: DC-F-001
- Primary Gates: project-contract check
- Secondary Gates: review checklist
- Direct Static Policies: 1
- Rationale: The authoritative definition must exist exactly once at its declared owner; any parallel definition or missing owner is a blocking architecture failure.

Policies:

- `AR-OWN-029` (`definition_owner`): parser end-keyword helper owner

### PC-ARRAY-PLAN-DEFINITION-OWNERS: ArrayActualPlan and its validator have exact definition owners.

- Class: Internal Architecture
- Enforcement: blocking
- Parent: DC-B-004
- Primary Gates: project-contract check
- Secondary Gates: review checklist
- Direct Static Policies: 2
- Rationale: The authoritative definition must exist exactly once at its declared owner; any parallel definition or missing owner is a blocking architecture failure.

Policies:

- `AR-OWN-002` (`definition_owner`): ArrayActualPlan type owner
- `AR-OWN-044` (`definition_owner`): validated array actual helper owner

### PC-CHARACTER-PLAN-DEFINITION-OWNERS: CharacterValuePlan and its validator have exact definition owners.

- Class: Internal Architecture
- Enforcement: blocking
- Parent: DC-B-005
- Primary Gates: project-contract check
- Secondary Gates: review checklist
- Direct Static Policies: 2
- Rationale: The authoritative definition must exist exactly once at its declared owner; any parallel definition or missing owner is a blocking architecture failure.

Policies:

- `AR-OWN-003` (`definition_owner`): CharacterValuePlan type owner
- `AR-OWN-045` (`definition_owner`): validated character value plan helper owner

### PC-FORMAT-PLAN-DEFINITION-OWNERS: PreparedExecutionFormatPlan and its constructor have exact definition owners.

- Class: Internal Architecture
- Enforcement: blocking
- Parent: DC-B-006
- Primary Gates: project-contract check
- Secondary Gates: review checklist
- Direct Static Policies: 2
- Rationale: The authoritative definition must exist exactly once at its declared owner; any parallel definition or missing owner is a blocking architecture failure.

Policies:

- `AR-OWN-004` (`definition_owner`): PreparedExecutionFormatPlan type owner
- `AR-OWN-046` (`definition_owner`): prepared execution format plan helper owner

### PC-UNIT-PREP-DEFINITION-OWNERS: Codegen prelude preparation helpers have exact definition owners.

- Class: Internal Architecture
- Enforcement: blocking
- Parent: DC-D-002
- Primary Gates: project-contract check
- Secondary Gates: review checklist
- Direct Static Policies: 3
- Rationale: The authoritative definition must exist exactly once at its declared owner; any parallel definition or missing owner is a blocking architecture failure.

Policies:

- `AR-OWN-054` (`definition_owner`): codegen prelude collection helper owner
- `AR-OWN-055` (`definition_owner`): codegen owner-decl prelude merge helper owner
- `AR-OWN-056` (`definition_owner`): codegen explicit interface prelude signature installer owner

### PC-PIPELINE-DEFINITION-OWNERS: PipelineOptions and PipelineResult have exact definition owners.

- Class: Internal Architecture
- Enforcement: blocking
- Parent: DC-B-002
- Primary Gates: project-contract check
- Secondary Gates: review checklist
- Direct Static Policies: 2
- Rationale: The authoritative definition must exist exactly once at its declared owner; any parallel definition or missing owner is a blocking architecture failure.

Policies:

- `AR-OWN-042` (`definition_owner`): PipelineOptions type owner
- `AR-OWN-043` (`definition_owner`): PipelineResult type owner

### PC-SEMANTIC-COMPATIBILITY-OWNER: Intrinsic assignment compatibility has one semantic owner.

- Class: Internal Architecture
- Enforcement: blocking
- Parent: DC-B-001
- Primary Gates: project-contract check
- Secondary Gates: review checklist
- Direct Static Policies: 1
- Rationale: The authoritative definition must exist exactly once at its declared owner; any parallel definition or missing owner is a blocking architecture failure.

Policies:

- `AR-OWN-006` (`definition_owner`): intrinsic assignment compatibility helper owner

### PC-STORAGE-MODEL-DEFINITION-OWNERS: COMMON and EQUIVALENCE storage helpers have exact definition owners.

- Class: Internal Architecture
- Enforcement: blocking
- Parent: DC-B-007
- Primary Gates: project-contract check
- Secondary Gates: review checklist
- Direct Static Policies: 4
- Rationale: The authoritative definition must exist exactly once at its declared owner; any parallel definition or missing owner is a blocking architecture failure.

Policies:

- `AR-OWN-047` (`definition_owner`): storage model common block builder owner
- `AR-OWN-048` (`definition_owner`): storage model common block deinit owner
- `AR-OWN-049` (`definition_owner`): storage model equivalence group builder owner
- `AR-OWN-050` (`definition_owner`): storage model equivalence group deinit owner

### PC-SHARED-IMPLEMENTATION-DEFINITION-OWNERS: Codegen and runtime shared helpers have exact definition owners.

- Class: Internal Architecture
- Enforcement: blocking
- Parent: DC-F-001
- Primary Gates: project-contract check
- Secondary Gates: review checklist
- Direct Static Policies: 28
- Rationale: The authoritative definition must exist exactly once at its declared owner; any parallel definition or missing owner is a blocking architecture failure.

Policies:

- `AR-OWN-007` (`definition_owner`): implied-do identifier scan helper owner
- `AR-OWN-008` (`definition_owner`): implied-do dimension helper owner
- `AR-OWN-009` (`definition_owner`): implied-do symbol stride helper owner
- `AR-OWN-010` (`definition_owner`): implied-do extent stride helper owner
- `AR-OWN-030` (`definition_owner`): stream chunk loop helper owner
- `AR-OWN-034` (`definition_owner`): collapsed range subscript helper owner
- `AR-OWN-035` (`definition_owner`): collapsed substring section helper owner
- `AR-OWN-036` (`definition_owner`): collapsed whole-array fallback helper owner
- `AR-OWN-037` (`definition_owner`): io array element count helper owner
- `AR-OWN-038` (`definition_owner`): llvm memset helper owner
- `AR-OWN-039` (`definition_owner`): llvm memcpy helper owner
- `AR-OWN-040` (`definition_owner`): array shape equality check helper owner
- `AR-OWN-011` (`definition_owner`): runtime argument count helper owner
- `AR-OWN-012` (`definition_owner`): runtime argument pointer helper owner
- `AR-OWN-013` (`definition_owner`): runtime argument kind helper owner
- `AR-OWN-014` (`definition_owner`): runtime argument length helper owner
- `AR-OWN-015` (`definition_owner`): runtime checked add helper owner
- `AR-OWN-016` (`definition_owner`): runtime checked multiply helper owner
- `AR-OWN-017` (`definition_owner`): runtime checked i64 multiply helper owner
- `AR-OWN-018` (`definition_owner`): runtime mutable byte offset helper owner
- `AR-OWN-019` (`definition_owner`): runtime const byte offset helper owner
- `AR-OWN-020` (`definition_owner`): runtime element offset helper owner
- `AR-OWN-021` (`definition_owner`): runtime complex element offset helper owner
- `AR-OWN-022` (`definition_owner`): runtime c string length helper owner
- `AR-OWN-023` (`definition_owner`): runtime bounded c string length helper owner
- `AR-OWN-024` (`definition_owner`): runtime raw c string length helper owner
- `AR-OWN-025` (`definition_owner`): runtime mutable c string cast helper owner
- `AR-OWN-026` (`definition_owner`): runtime const c string cast helper owner

### PC-SHARED-IMPLEMENTATION-ROUTES: Runtime, I/O, and runner helpers stay behind their shared facade routes.

- Class: Internal Architecture
- Enforcement: blocking
- Parent: DC-F-001
- Primary Gates: project-contract check
- Secondary Gates: review checklist
- Direct Static Policies: 51
- Rationale: AST call, alias, and import facts must match the declared shared route; comments, literals, and whitespace cannot satisfy this contract.

Policies:

- `AR-CALL-001` (`symbol_route`): io_binary_v runtime helper use must stay behind the shared facade
- `AR-CALL-002` (`symbol_route`): io_binary_v runtime helper use must stay behind the shared facade
- `AR-CALL-003` (`symbol_route`): io_binary_v runtime helper use must stay behind the shared facade
- `AR-CALL-004` (`symbol_route`): io_binary_v runtime helper use must stay behind the shared facade
- `AR-CALL-005` (`symbol_route`): io_binary_v runtime helper use must stay behind the shared facade
- `AR-CALL-006` (`symbol_route`): io_binary_v runtime helper use must stay behind the shared facade
- `AR-CALL-007` (`symbol_route`): io_binary_v runtime helper use must stay behind the shared facade
- `AR-CALL-008` (`symbol_route`): io_binary_v runtime helper use must stay behind the shared facade
- `AR-CALL-009` (`symbol_route`): io_binary_v runtime helper use must stay behind the shared facade
- `AR-CALL-010` (`symbol_route`): io_binary_v runtime helper use must stay behind the shared facade
- `AR-CALL-011` (`symbol_route`): io_binary_v runtime helper use must stay behind the shared facade
- `AR-CALL-012` (`symbol_route`): implied-do helper use must import the shared helper module and bind aliases to the owner
- `AR-CALL-013` (`symbol_route`): implied-do helper use must import the shared helper module
- `AR-CALL-014` (`symbol_route`): implied-do helper use must import the shared helper module
- `AR-CALL-015` (`symbol_route`): runtime argument helper use must import the shared helper module and bind aliases to runtime_args
- `AR-CALL-016` (`symbol_route`): runtime argument helper use must import the shared helper module and bind aliases to runtime_args
- `AR-CALL-017` (`symbol_route`): runtime argument helper use must import the shared helper module and bind aliases to runtime_args
- `AR-CALL-018` (`symbol_route`): runtime argument helper use must import the shared helper module and bind aliases to runtime_args
- `AR-CALL-019` (`symbol_route`): runtime memory helper use must import the shared helper module and bind aliases to runtime_memory
- `AR-CALL-020` (`symbol_route`): runtime memory helper use must import the shared helper module and bind aliases to runtime_memory
- `AR-CALL-021` (`symbol_route`): runtime memory helper use must import the shared helper module and bind aliases to runtime_memory
- `AR-CALL-022` (`symbol_route`): runtime memory helper use must import the shared helper module and bind aliases to runtime_memory
- `AR-CALL-023` (`symbol_route`): runtime memory helper use must import the shared helper module and bind aliases to runtime_memory
- `AR-CALL-024` (`symbol_route`): runtime stride helper use must import the shared helper module and bind aliases to runtime_stride
- `AR-CALL-025` (`symbol_route`): runtime stride helper use must import the shared helper module and bind aliases to runtime_stride
- `AR-CALL-026` (`symbol_route`): runtime text helper use must import the shared helper module and bind aliases to runtime_text
- `AR-CALL-027` (`symbol_route`): runtime text helper use must import the shared helper module and bind aliases to runtime_text
- `AR-CALL-028` (`symbol_route`): runtime text helper use must import the shared helper module and bind aliases to runtime_text
- `AR-CALL-029` (`symbol_route`): runtime text helper use must import the shared helper module and bind aliases to runtime_text
- `AR-CALL-030` (`symbol_route`): runtime text helper use must import the shared helper module and bind aliases to runtime_text
- `AR-CALL-031` (`symbol_route`): io_list_read shared helper use must import the shared facade module and bind aliases to shared
- `AR-CALL-032` (`symbol_route`): io_list_read shared helper use must import the shared facade module and bind aliases to shared
- `AR-CALL-033` (`symbol_route`): io_list_read shared helper use must import the shared facade module and bind aliases to shared
- `AR-CALL-034` (`symbol_route`): io_list_read shared helper use must import the shared facade module and bind aliases to shared
- `AR-CALL-035` (`symbol_route`): io_list_read shared helper use must import the shared facade module and bind aliases to shared
- `AR-CALL-036` (`symbol_route`): io_list_read shared helper use must import the shared facade module and bind aliases to shared
- `AR-CALL-037` (`symbol_route`): io_list_read shared helper use must import the shared facade module and bind aliases to shared
- `AR-CALL-038` (`symbol_route`): io_list_read shared helper use must import the shared facade module and bind aliases to shared
- `AR-CALL-039` (`symbol_route`): io_list_read shared helper use must import the shared facade module and bind aliases to shared
- `AR-CALL-040` (`symbol_route`): io_list_read shared helper use must import the shared facade module and bind aliases to shared
- `AR-CALL-068` (`symbol_route`): list-directed implied stride alias must bind to implied_helpers
- `AR-CALL-069` (`symbol_route`): streaming implied stride alias must bind to implied_helpers
- `AR-CALL-070` (`symbol_route`): special write implied stride alias must bind to implied_helpers
- `AR-CALL-071` (`symbol_route`): unformatted implied stride alias must bind to implied_helpers
- `AR-CALL-072` (`symbol_route`): verify runner root entry must stay wired through dedicated submodules
- `AR-CALL-073` (`symbol_route`): verify runner root entry must stay wired through dedicated submodules
- `AR-CALL-074` (`symbol_route`): blas runner root entry must stay wired through dedicated submodules
- `AR-CALL-075` (`symbol_route`): blas runner root entry must stay wired through dedicated submodules
- `AR-CALL-076` (`symbol_route`): gcc dg runner root entry must stay wired through dedicated submodules
- `AR-CALL-077` (`symbol_route`): gcc dg runner root entry must stay wired through dedicated submodules
- `AR-CALL-078` (`symbol_route`): gcc dg runner root entry must stay wired through dedicated submodules

### PC-ARRAY-PLAN-ROUTES: ArrayActualPlan validation and TRANSFER lowering stay on shared routes.

- Class: Internal Architecture
- Enforcement: blocking
- Parent: DC-B-004
- Primary Gates: project-contract check
- Secondary Gates: review checklist
- Direct Static Policies: 2
- Rationale: AST call, alias, and import facts must match the declared shared route; comments, literals, and whitespace cannot satisfy this contract.

Policies:

- `AR-CALL-079` (`symbol_route`): array actual validation must stay behind the shared array-actual module
- `AR-SEM-ENTRY-007` (`symbol_route`): TRANSFER array actual lowering must stay behind the shared transfer intrinsic entrypoint

### PC-CHARACTER-PLAN-ROUTES: CharacterValuePlan validation stays on its shared route.

- Class: Internal Architecture
- Enforcement: blocking
- Parent: DC-B-005
- Primary Gates: project-contract check
- Secondary Gates: review checklist
- Direct Static Policies: 1
- Rationale: AST call, alias, and import facts must match the declared shared route; comments, literals, and whitespace cannot satisfy this contract.

Policies:

- `AR-CALL-080` (`symbol_route`): character value plan validation must stay behind the shared character module

### PC-STORAGE-MODEL-ROUTES: COMMON and EQUIVALENCE storage decisions stay on storage_model routes.

- Class: Internal Architecture
- Enforcement: blocking
- Parent: DC-B-007
- Primary Gates: project-contract check
- Secondary Gates: review checklist
- Direct Static Policies: 4
- Rationale: AST call, alias, and import facts must match the declared shared route; comments, literals, and whitespace cannot satisfy this contract.

Policies:

- `AR-CALL-081` (`symbol_route`): storage model helper use must stay behind the storage_model module
- `AR-CALL-082` (`symbol_route`): storage model helper use must stay behind the storage_model module
- `AR-CALL-083` (`symbol_route`): storage model helper use must stay behind the storage_model module
- `AR-CALL-084` (`symbol_route`): storage model helper use must stay behind the storage_model module

### PC-UNIT-PREP-ROUTES: Codegen prelude metadata stays on unit_prep routes.

- Class: Internal Architecture
- Enforcement: blocking
- Parent: DC-D-002
- Primary Gates: project-contract check
- Secondary Gates: review checklist
- Direct Static Policies: 2
- Rationale: AST call, alias, and import facts must match the declared shared route; comments, literals, and whitespace cannot satisfy this contract.

Policies:

- `AR-CALL-085` (`symbol_route`): codegen module pipeline must consume shared prelude metadata entrypoints
- `AR-CALL-086` (`symbol_route`): codegen module pipeline must consume shared prelude metadata entrypoints

### PC-SEMANTIC-ENTRY-ROUTES: Procedure actual and ISO C compatibility stay behind semantic entry routes.

- Class: Internal Architecture
- Enforcement: blocking
- Parent: DC-B-001
- Primary Gates: project-contract check
- Secondary Gates: review checklist
- Direct Static Policies: 6
- Rationale: AST call, alias, and import facts must match the declared shared route; comments, literals, and whitespace cannot satisfy this contract.

Policies:

- `AR-SEM-ENTRY-001` (`symbol_route`): procedure actual matching must stay behind the shared actuals entrypoints
- `AR-SEM-ENTRY-002` (`symbol_route`): procedure actual matching must stay behind the shared actuals entrypoints
- `AR-SEM-ENTRY-003` (`symbol_route`): procedure actual matching must stay behind the shared actuals entrypoints
- `AR-SEM-ENTRY-004` (`symbol_route`): ISO C binding checks must stay behind the shared intrinsic checker entrypoints
- `AR-SEM-ENTRY-005` (`symbol_route`): ISO C binding checks must stay behind the shared intrinsic checker entrypoints
- `AR-SEM-ENTRY-006` (`symbol_route`): ISO C binding checks must stay behind the shared intrinsic checker entrypoints

