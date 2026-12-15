Service.yml
apiVersion: v1
kind: Service

metadata:
  name: kd

spec:
  type: NodePort

  selector:
    app: kd

  ports:
    - port: 80
      targetPort: 80
      nodePort: 30089


Deployment.yml
apiVersion: apps/v1
kind: Deployment

metadata:
  name: kd

spec:
  replicas: 3

  selector:
    matchLabels:
      app: kd

  template:
    metadata:
      labels:
        app: kd

    spec:
      containers:
        - name: kd
          image: kd
          imagePullPolicy: Never
          ports:
            - containerPort: 80
