#!/bin/bash

set -e

python_version=3.10.14
base_path=${HOME}/local/opt/python
install_path=${base_path}/miniforge3/${python_version}-ql

wget https://github.com/conda-forge/miniforge/releases/download/24.3.0-0/Miniforge3-24.3.0-0-Linux-x86_64.sh

bash Miniforge3-22.9.0-1-Linux-x86_64.sh -b -p "${install_path}"

module load python/mforge-3.10.14-ql

conda update --all
conda install aiobotocore aiohttp aioitertools aiosignal annotated-types antlr4-python3-runtime async-timeout autopep8 azure-core azure-identity azure-storage-blob backoff botocore cirq-core cirq-ionq click colorful cppcheck cpplint deprecated distlib filelock frozenlist fsspec googleapis-common-protos google-api-core google-auth grpcio ipycytoscape isort jmespath jupyter linkify-it-py markdown markdown-it-py matplotlib mdit-py-plugins mdurl memray mpmath msgpack-python multidict networkx=3.2.1 opencensus opencensus-context openqasm3 opentelemetry-api opentelemetry-exporter-otlp-proto-common opentelemetry-exporter-otlp-proto-grpc opentelemetry-instrumentation opentelemetry-instrumentation-requests opentelemetry-proto opentelemetry-sdk opentelemetry-semantic-conventions opentelemetry-util-http pandas pbr pennylane plotly protobuf proto-plus pyarrow pyasn1 pyasn1-modules pycodestyle pydantic pydot pylatexenc pylint pyspnego pytest python-markdown-math py-spy requests requests_ntlm rich rsa seaborn shellcheck smart-open stevedore sympy s3fs textual typeguard uc-micro-py virtualenv yarl wrapt websockets
pip install 'qiskit[visualization]'==1.0.2
pip install qiskit_aer
pip install qiskit-transpiler-service
pip install qiskit_ibm_runtime
pip install circuit-knitting-toolbox
pip install qiskit-code-assistant-jupyterlab
pip install qiskit-serverless
pip install prototype-zne
pip install git+https://github.com/qiskit-community/Quantum-Challenge-Grader.git

conda clean -y -a
pip cache purge

exit
