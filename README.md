🔨 Commit-Craft: A crafted bash script for interactive & conventional Git commits

## Usage

portable usage, copy `commit-craft.sh` to your repo and run:
```
./commit-craft.sh
```

or install globally, run install script and then use `commit-craft` command:
```
./install.sh
commit-craft
```

## Pipeline

```mermaid 
flowchart TD
    A[Start] --> B{Run git add?}
    B -->|Yes| C[Enter File/Dir to Add]
    B -->|No| D[Skip git add]
    C --> E{Path Valid?}
    E -->|No| C
    E -->|Yes| F[Confirm Path]
    F -->|Yes| G[Run git add]
    F -->|No| C
    G --> H[Display Commit Types]
    D --> H
    H --> I[Enter Commit Type]
    I --> J{Type Valid?}
    J -->|No| I
    J -->|Yes| K[Input Summary]
    K --> L[Input Details]
    L --> M{Enter 'xxx'?}
    M -->|Yes| N[Build Commit Message]
    M -->|No| L
    N --> O[Commit via Temp File]
    O --> P[Show Commit Preview]
    P --> Q[Display Push Command]
    Q --> R[End]

    classDef safe fill:#4CAF50,stroke:#388E3C;
    classDef warning fill:#FF5252,stroke:#D32F2F;
    classDef process fill:#2196F3,stroke:#1976D2;

    class B,J,M safe;
    class C,E,F,G,H,I,K,L,N,O,P,Q process;
```

