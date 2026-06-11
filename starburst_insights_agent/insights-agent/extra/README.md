# Monitoring Deployment

This folder contains everything needed to get up and running with
- Insights Agent
- Prometheus
- Grafana
- Default Dashboard for Starburst cluster metrics and Insights query metrics

## Insights Agent

The Insights Agent is a process that collects information from Starburst Insights database and pre-aggregates it into a separate set of tables in different schema in the Starburst Insights databse. This folder contains a Helm chart which can deploy the service easily, and currently pulls the image from a public ECR repository. Currently only Postgres is supported as a backend service.

`values/insightsagent_values.yaml` contains a template to get started. Appropriate database info needs to be filled in to the `postgres` block. The `schemas` block defines which schema the Insights tables are currently in (typically `public`) which schema to create new tables for dashboarding in (recommended default: `metrics`)

To deploy the insights agent chart:
```
helm upgrade -i insights-agent ./insights-agent \
    --values values/insightsagent_values.yaml
```

## Starburst Metrics Configuration

The Starburst chart needs be configured to report all available metrics on the metrics endpoint:
```
prometheus:
  enabled: true
  rules:
  - pattern:  "^(?!.*planner).*"
```

## Prometheus + Grafana Stack

This deployment uses https://github.com/prometheus-community/helm-charts/tree/main/charts/kube-prometheus-stack to deploy Prometheus and Grafana together. To get started add the repo:
```
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo update
```

The values YAML `values_yamls/prometheus_grafana_values.yaml` contains a starter set of configurations. The `additionalDataSources` block needs to be filled out with the appropriate configs to connect to the Insights database and Starburst coordinator. To persist dashboards, a PVC will need to be provisioned by configuring the `grafana.persistence` secion. In order to send email alerts, access to an SMTP server can be configured in the `grafana.grafana.ini` section. The default admin password is set via `grafana.adminPassword`. The default username is `admin`. You will be prompted to change your password on your first login.

To deploy the stack:

```
helm upgrade -i prometheus-stack prometheus-community/kube-prometheus-stack \
    --values values/prometheus_grafana_values.yaml
```

In order to access the WebUIs for each of these services, ingress can be configured in `prometheus.ingress` and `grafana.ingress` in `values_yamls/prometheus_grafana_values.yaml` with the appropriate hostnames, ingress class, and annotations for the target enviroment. 


The services should now be available at the specified hostnames. If the DNS records for the hostnames have not yet been provisioned, use port forwarding to interact with the webUI:
```
kubectl port-forward svc/prometheus-stack-grafana 3000:80
```
```
kubectl port-forward svc/prometheus-stack-kube-prom-prometheus 9090:9090
```
The Grafana UI will then be resolvable at `localhost:3000`, and the Prometheus UI at `localhost:9090`.

## Starburst Service Monitor

In order to make the Starburst Pods known to Prometheus, we need to deploy a ServiceMonitor. Namespaces to be monitored need to be updated in `namespaceSelector.matchNames` in the file `values_yamls/starburst-servicemonitor.yaml`. Additionally, `metadata.labels.release` must match the name of the Helm release (`prometheus-stack` in the previous example).

Then it can be deployed via:

```
kubectl apply -f values/starburst-servicemonitor.yaml
```

If successful, `serviceMonitor/<namespace>/starburst-monitor` will show up in the Prometheus UI at Status > Service Discovery

## Grafana Configuration

The dashboards will be loaded via the Grafana UI, though they can also be loaded programmatically via Grafana's API

To get started, open the menu via the hamburger icon in the top left, and go to Connections > Data Sources > Starburst Insights, click `Save and test` to confirm that the datasource connection was configured correctly. Repeat for the datasource Starburst Enterprise

Once that connection is confirmed, navigate to Dashboards in the Home menu, and click `New` on the right-hand side. Select `Import`. Select `dashboard-templates/comprehensive.json` and Load. This dashboard uses Prometheus, Starburst Insights and Starburst Enterprise datasources to populate its visualizations. Open the dashboard and confirm that data are being read from all sources. The default time window is `90d`, which can cause some tiles to show No Data. Reducing this window to a few hours or days should show the expected results.

## Import Alerts

The directory `alerts-api` contains a script `provision-alerts.sh`. Running this will create a folder in Grafana named `Starburst Enterprise` and create an example alert rule for coordinator CPU utilization > 80%. The file `coordinator_cpu_alert.json` gives an example POST data to create an alert. The `data` section can me modified for other example alerts. 

Additional areas that can be automated are creating Contacts (`alert-contact.json`) as well as groups. Initial dashboards can also be imported via the API
