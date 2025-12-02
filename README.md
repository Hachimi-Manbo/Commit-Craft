🔨 Commit-Craft: A crafted bash script for interactive & conventional Git commits

## Usage

```
./commit-craft.sh
```

## Pipeline

```mermaid 
flowchart TD
    A[Start] --> B{README Updated?}
    B -->|Yes| C[Run git add .]
    B -->|No| D[Exit Script]
    C --> E[Display Commit Types]
    E --> F[Enter Commit Type]
    F --> G{Type Valid?}
    G -->|No| F
    G -->|Yes| H[Input Summary]
    H --> I[Input Details]
    I --> J{Enter 'xxx'?}
    J -->|Yes| K[Build Commit Message]
    J -->|No| I
    K --> L[Commit via Temp File]
    L --> M[Show Commit Preview]
    M --> N[Display Push Command]
    D --> O[Exit]
    O --> Z[End]

    classDef safe fill:#4CAF50,stroke:#388E3C;
    classDef warning fill:#FF5252,stroke:#D32F2F;
    classDef process fill:#2196F3,stroke:#1976D2;

    class B,G,J safe;
    class D,C,E,F,H,I,K,L,M,N process;
```