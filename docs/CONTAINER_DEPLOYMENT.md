# Container Deployment

## Podman Setup

### Prerequisites

- Podman installed
- Rootless container support enabled

### Building Images

```bash
podman build -t langraph-node-map:latest .
```

### Running Containers

```bash
podman run -d --name langraph-node-map \
  -v ./config:/config:z \
  -p 8080:8080 \
  langraph-node-map:latest
```

## HPCC Cluster Integration

### Configuration

Create `config/hpcc-config.yaml`:

```yaml
cluster:
  url: "https://hpcc-cluster.example.com"
  auth_token: "${HPCC_AUTH_TOKEN}"
  timeout: 300

nodes:
  - host: "node1.hpcc.local"
    port: 8010
  - host: "node2.hpcc.local"
    port: 8010
```

### Deployment

```bash
podman-compose up -d
```

### Monitoring

```bash
podman logs -f langraph-node-map
```
