# Performance Dashboard

Auto-generated from the weekly performance workflow.

- Latest run: `2026-12-07`
- Commit: `020994a047bdb1f4a46944cd73c40e81cf876f74`
- Samples: iterations `3`, warmup `1`

## Latest Snapshot

| Case | Median (ms) | Mean (ms) | Previous Median (ms) | Delta |
| --- | ---: | ---: | ---: | ---: |
| `blas:xblat3d` | 767.000 | 767.333 | 565.000 | 35.75% |
| `lapack:xlintstds` | 3221.000 | 3220.333 | 3532.000 | -8.81% |

## Trend Charts (Last 12 Runs)

### `blas:xblat3d`

```mermaid
xychart-beta
    title "blas:xblat3d median ms"
    x-axis ["2026-03-13", "2026-03-16", "2026-03-23", "2026-03-23", "2026-03-30", "2026-04-06", "2026-04-13", "2026-04-14", "2026-04-20", "2026-04-27", "2026-11-30", "2026-12-07"]
    y-axis "Median ms" 0 --> 1586
    line [1252, 1256, 1281, 1282, 1270, 1321, 1286, 1289, 1291, 1289, 565, 767]
```

### `lapack:xlintstds`

```mermaid
xychart-beta
    title "lapack:xlintstds median ms"
    x-axis ["2026-03-13", "2026-03-16", "2026-03-23", "2026-03-23", "2026-03-30", "2026-04-06", "2026-04-13", "2026-04-14", "2026-04-20", "2026-04-27", "2026-11-30", "2026-12-07"]
    y-axis "Median ms" 0 --> 4270
    line [3425, 3430, 3505, 3457, 3488, 3493, 3509, 3558, 3509, 3510, 3532, 3221]
```

## Recent History (Last 12 Runs)

| Run | Commit | `blas:xblat3d` | `lapack:xlintstds` |
| --- | --- | ---: | ---: |
| `2026-03-13` | `e09f5c7cee5bce7c2e1d3a32eefe07f08273216f` | 1252.000 | 3425.000 |
| `2026-03-16` | `3ae72d38f143500a2f3d9a0c76e09fec2f4191e4` | 1256.000 | 3430.000 |
| `2026-03-23` | `5e09dbc138efaab08e29d1c3c5dde3bb3cd94622` | 1281.000 | 3505.000 |
| `2026-03-23` | `5efee15b4373ee7ca2f9119ec04d8eb0aeb67d93` | 1282.000 | 3457.000 |
| `2026-03-30` | `a802e505b2e0cc2e63fa48fd883a396939f6eb8a` | 1270.000 | 3488.000 |
| `2026-04-06` | `365f48763596e52f6b6c6c5f8b4752f1362509f8` | 1321.000 | 3493.000 |
| `2026-04-13` | `522e82f19ec1d455c749d47ea7a0af580bde91cb` | 1286.000 | 3509.000 |
| `2026-04-14` | `3d030d5214fb73b93b79bf5caec908fb9492adbe` | 1289.000 | 3558.000 |
| `2026-04-20` | `5b7181db24747b0444b6edc428b97501ccffc4e7` | 1291.000 | 3509.000 |
| `2026-04-27` | `f815d7b444422afd7159c873dbe7dfee4bcf30be` | 1289.000 | 3510.000 |
| `2026-11-30` | `ef3d51bbd7a1e1da5df45a95e43c85a420bc9e58` | 565.000 | 3532.000 |
| `2026-12-07` | `020994a047bdb1f4a46944cd73c40e81cf876f74` | 767.000 | 3221.000 |
