```mermaid
flowchart LR
    subgraph Client ["Client / Tim (Browser)"]
        U["Laptop Anggota<br/>(Tailscale Client)"]
    end

    subgraph Server ["Ubuntu Server (100.115.49.71)"]
        subgraph Firewall ["UFW Firewall (tailscale0)"]
            F5001["Allow Port 5001/TCP"]
            F8085["Allow Port 8085/TCP"]
        end

        subgraph Docker ["Docker Stack (uas-komputasi-awan-klp6)"]
            Portal["notaris-portal<br/>(Node.js)<br/>Port 5001"]
            NC["notaris-nextcloud<br/>(Nextcloud 30.0.17.2)<br/>Port 8085"]
            DB[("notaris-nc-db<br/>(MariaDB 11)<br/>Host: db")]
        end
    end

    U -- "HTTP via Tailscale" --> F5001
    U -- "HTTP via Tailscale" --> F8085
    F5001 --> Portal
    F8085 --> NC
    NC -- "SQL Connection" --> DB
```
