# Geth-to-Elasticsearch Data Pipeline (PoA Network)

## Project Description
This project implements a private Ethereum (Geth) Proof-of-Authority (PoA) network on Debian, with a real-time observability pipeline that ingests blockchain logs into an Elasticsearch Data Lake.

## 🏗 System Architecture
1. **Blockchain Layer**: Geth v1.13.14 running Clique PoA consensus.
2. **Orchestration Layer**: Systemd managing the node lifecycle as a persistent service.
3. **Ingestion Layer**: Filebeat monitoring the system journal for mining events.
4. **Analytics Layer**: Elasticsearch & Kibana for log parsing (Grok) and visualization.

## 🛠 Setup Instructions
1. **Geth**: Initialize using `blockchain/genesis.json` and start via `systemd/geth-clique.service`.
2. **Filebeat**: Configure using `elastic/filebeat.yml` to track the Geth service.
3. **Elasticsearch**: Import the Grok pipeline from `elastic/ingest-pipeline.json` via Dev Tools.

## 📊 Monitoring
Logs are structured into `log.level` and `log.event`. Search for `Successfully sealed new block` in Kibana to monitor block propagation.
